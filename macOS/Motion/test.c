#include "Ribbon.h"
#include <assert.h>
#include <stdio.h>
static GPPixel data[768*768];
static int check(GPTile o){
 int n=0;
 for(int i=0;i<o.side*o.side;i++){
   GPPixel p=data[i];
   assert(p.r<=p.a && p.g<=p.a && p.b<=p.a);
   if(p.a) n++;
 }
 return n;
}
int main(void) {
 for(int z=1;z<=2;z++){
  GPTile o={data,z*384,0,0,z}; GPState s={0};
  for(int i=0;i<=20;i++) sampleGP(&s,(GPPoint){50+7*i,185,20+i/120.0},0,1);
  assert(activeGP(&s,s.points[0].t,2));
  drawGP(o,&s,2); assert(check(o)>250);
  GPPixel upper=data[(188*z)*o.side+172*z],lower=data[(193*z)*o.side+172*z];
  assert(upper.b>upper.r && lower.r>lower.g);
  drawGP(o,&s,0); assert(!check(o));
  for(int k=1;k<=2;k++){
   double t=21+k;
   sampleGP(&s,(GPPoint){200,190,t-.01},0,1);
   sampleGP(&s,(GPPoint){200,190,t},k,1);
   sampleGP(&s,(GPPoint){200,190,t+.08},0,1);
   drawGP(o,&s,0);assert(check(o)>80);
   sampleGP(&s,(GPPoint){200,190,t+.42},0,1);
   drawGP(o,&s,2);assert(!check(o)&&!activeGP(&s,t+.42,2));
  }
  for(int i=0;i<420;i++){
   GPPoint p={180+165*sin(i*.2),185+178*cos(i*.19),30+i/120.};
   sampleGP(&s,p,i%47==0?1:0,1);
   drawGP(o,&s,1+i%3);check(o);
  }
  sampleGP(&s,(GPPoint){-1000,2000,45},0,1);
  drawGP(o,&s,3); assert(!check(o));
 }
 puts("Motion tests passed at 1x and 2x.");
}
