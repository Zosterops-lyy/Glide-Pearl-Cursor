// Glide Pearl for macOS. MIT. Positions are in points with Y increasing downwards.
#pragma once
#include <math.h>
#include <stdint.h>
#include <string.h>

enum { GPHistory = 40, GPClicks = 4 };
typedef struct { double x,y,t; } GPPoint;
typedef struct { GPPoint p; int right; } GPClick;
typedef struct {
    GPPoint points[GPHistory];
    GPClick clicks[GPClicks];
    int count, buttons, next;
    double lastMove;
} GPState;
typedef struct { uint8_t r,g,b,a; } GPPixel;
typedef struct { float x,y,f; } GPKnot;
typedef struct {
    GPPixel *pixels;
    int side;
    double left,top,scale;
} GPTile;
static const double GPDuration[] = {0,.088,.132,.18};
static const float GPReach[] = {0,68,110,156};

static float smoothGP(float x) {
    x=fminf(1,fmaxf(0,x));
    return x*x*(3-2*x);
}
static void sampleGP(GPState *s, GPPoint now, int buttons, int clicks) {
    if (s->count) {
        GPPoint prev=s->points[0];
        double dist=hypot(now.x-prev.x,now.y-prev.y);
        if (now.t-prev.t>.21 || now.t<=prev.t || dist>220) s->count=0;
        else if (dist>.01) s->lastMove=now.t;
    }
    if (!s->count) {
        s->lastMove=-1;
        s->buttons=buttons;
    }
    int pressed=buttons & ~s->buttons;
    s->buttons=buttons;
    if (clicks && (pressed&3)) {
        s->clicks[s->next]=(GPClick){now,!!(pressed&2)};
        s->next=(s->next+1)%GPClicks;
    }
    if (s->count<GPHistory) s->count++;
    memmove(s->points+1,s->points,(s->count-1)*sizeof(GPPoint));
    s->points[0]=now;
}
static int activeGP(const GPState *s, double time, int length) {
    if (length && s->count>1 && time-s->lastMove<GPDuration[length]) return 1;
    for (int i=0;i<GPClicks;i++)
        if (s->clicks[i].p.t>0 && time-s->clicks[i].p.t<.36) return 1;
    return 0;
}
static int curveGP(GPState *s, GPTile o, int length, GPKnot *k) {
    if (!length || s->count<2) return 0;
    double limit=GPReach[length],age=GPDuration[length],now=s->points[0].t;
    float stop=1-smoothGP((now-s->lastMove)/age);
    if (stop<=0) return 0;
    double used=0;
    int n=0;
    for (int i=0;i<s->count;i++) {
        GPPoint p=s->points[i];
        if (i) {
            GPPoint a=s->points[i-1];
            double d=hypot(p.x-a.x,p.y-a.y);
            if (d<.001) continue;
            double q=fmin(1,fmin((limit-used)/d,(age-now+a.t)/(a.t-p.t)));
            if (q<=0) break;
            p=(GPPoint){a.x+q*(p.x-a.x),a.y+q*(p.y-a.y),a.t+q*(p.t-a.t)};
            used+=q*d;
        }
        float f=fmax(0,1-fmax(used/limit,(now-p.t)/age));
        k[n++]=(GPKnot){p.x-o.left+6,p.y-o.top+6,f*(.78f+.22f*f)};
        if (used>=limit || now-p.t>=age) break;
    }
    if (used<1) return 0;
    for (int pass=0;pass<2;pass++) {
        GPKnot prev=k[0];
        for (int i=1;i<n-1;i++) {
            GPKnot c=k[i];
            k[i].x=.5f*c.x+.25f*(prev.x+k[i+1].x);
            k[i].y=.5f*c.y+.25f*(prev.y+k[i+1].y);
            prev=c;
        }
    }
    for (int i=0;i<n;i++) k[i].f*=stop*smoothGP(used/23);
    return n;
}
static void segmentGP(GPTile o,GPKnot a,GPKnot b) {
    float z=o.scale;
    float dx=b.x-a.x,dy=b.y-a.y,len=hypotf(dx,dy);
    if (len<.001f) return;
    dx/=len; dy/=len;
    float r=4+7*a.f;
    int x0=fmaxf(0,(fminf(a.x,b.x)-r)*z),x1=fminf(o.side,(fmaxf(a.x,b.x)+r)*z+1);
    int y0=fmaxf(0,(fminf(a.y,b.y)-r)*z),y1=fminf(o.side,(fmaxf(a.y,b.y)+r)*z+1);
    for(int y=y0;y<y1;y++) for(int x=x0;x<x1;x++) {
        float u=(x+.5f)/z-a.x,v=(y+.5f)/z-a.y;
        float along=u*dx+v*dy,cross=v*dx-u*dy;
        float at=fmaxf(0,fminf(len,along)),cap=along-at;
        float f=a.f+(b.f-a.f)*(at/len),width=.42f+3.96f*f;
        float d=sqrtf(cross*cross+cap*cap),bloom=3.15f+2.55f*f;
        if (d>width+bloom) continue;
        float core=.95f*f*smoothGP((width+.82f-d)/1.74f);
        float haze=smoothGP((width+bloom-d)/(bloom+1.18f));
        float opacity=core+(1-core)*.31f*f*(.64f+.36f*f)*haze*haze;
        int alpha=lroundf(255*opacity*(1-smoothGP(fabsf(cap)/(width+1.5f))));
        GPPixel *pixel=o.pixels+(size_t)y*o.side+x;
        // Select coverage once, even when the path crosses or reverses.
        if (pixel->a>=alpha) continue;
        float side=fabsf(cross)/fmaxf(.88f,width);
        float edge=smoothGP((side-.24f)/.54f)*(.79f+.21f*smoothGP(1-fabsf(f-.56f)*2));
        float lilac=smoothGP((side-.72f)/.72f);
        float red=cross<0 ? 76*lilac : 118;
        float green=cross<0 ? 117 : 28;
        float blue=cross<0 ? 65*(1-lilac) : 0;
        *pixel=(GPPixel){lroundf(alpha*(1-edge*red/255)),lroundf(alpha*(1-edge*green/255)),
                         lroundf(alpha*(1-edge*blue/255)),alpha};
    }
}
static void clickGP(GPTile o,GPClick c,double time) {
    float t=(time-c.p.t)/(c.right?.355:.295);
    if (c.p.t<=0 || t>=1 || t<0) return;
    float open=1-(1-t)*(1-t)*(1-t),rad=(c.right?10.6f:12.1f)*open;
    float strength=smoothGP(t*12)*(1-smoothGP(t)),z=o.scale;
    float cx=c.p.x-o.left,cy=c.p.y-o.top;
    int x0=fmaxf(0,(cx-26)*z),x1=fminf(o.side,(cx+26)*z+1);
    int y0=fmaxf(0,(cy-26)*z),y1=fminf(o.side,(cy+26)*z+1);
    for(int y=y0;y<y1;y++) for(int x=x0;x<x1;x++){
        float u=(x+.5f)/z-cx,v=(y+.5f)/z-cy,d=hypotf(u,v);
        float t1=(d-rad)/(6+5*open),soft=fmaxf(0,1-t1*t1);
        float a=.6f*strength*soft*soft*soft;
        if(a<.002f) continue;
        float hue=smoothGP(.5f+(.86f*u-.5f*v)/(12+12*open));
        float red=c.right?168-111*hue:255-102*hue;
        float green=c.right?132+91*hue:115-9*hue;
        float blue=c.right?255-32*hue:173+82*hue;
        GPPixel *p=o.pixels+(size_t)y*o.side+x;
        *p=(GPPixel){lroundf(red*a+p->r*(1-a)),lroundf(green*a+p->g*(1-a)),
                     lroundf(blue*a+p->b*(1-a)),lroundf(255*a+p->a*(1-a))};
    }
}
static void drawGP(GPTile o,GPState *s,int length){
    memset(o.pixels,0,(size_t)o.side*o.side*sizeof(GPPixel));
    if (!s->count) return;
    GPKnot k[GPHistory];int n=curveGP(s,o,length,k);
    for(int i=1;i<n;i++) segmentGP(o,k[i-1],k[i]);
    for(int i=0;i<GPClicks;i++) clickGP(o,s->clicks[i],s->points[0].t);
}
