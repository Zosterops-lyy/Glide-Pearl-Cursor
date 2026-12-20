// Glide Pearl Motion. MIT. Reads mouse position and current button states only.
#import <Cocoa/Cocoa.h>
#import "Ribbon.h"

enum { TileSize = 384 };
static GPPixel buffer[TileSize*2*TileSize*2];

@interface Surface : NSView
@property(nonatomic) GPState *state;
@property(nonatomic) int length;
@end

@implementation Surface
- (BOOL)isOpaque { return NO; }
- (void)drawRect:(NSRect)rect {
    NSWindow *w=self.window;
    int side=TileSize*(w.backingScaleFactor>=1.5?2:1);
    GPTile tile={buffer,side,NSMinX(w.frame),-NSMaxY(w.frame),side/(double)TileSize};
    drawGP(tile,self.state,self.length);
    CGContextRef ctx=NSGraphicsContext.currentContext.CGContext;
    CGContextClearRect(ctx,self.bounds);
    CGColorSpaceRef space=CGColorSpaceCreateWithName(kCGColorSpaceSRGB);
    CGContextRef bitmap=CGBitmapContextCreate(buffer,side,side,8,side*4,space,
                         kCGImageAlphaPremultipliedLast|kCGBitmapByteOrder32Big);
    if(bitmap){
        CGImageRef image=CGBitmapContextCreateImage(bitmap);
        if(image){
            CGContextDrawImage(ctx,self.bounds,image);
            CGImageRelease(image);
        }
        CGContextRelease(bitmap);
    }
    CGColorSpaceRelease(space);
}
@end

@interface Controller : NSObject <NSApplicationDelegate,NSMenuDelegate> {
    GPState _state;
    NSPanel *_panel;
    Surface *_surface;
    NSStatusItem *_item;
    NSMenuItem *_pause, *_clicks;
    NSMutableArray<NSMenuItem *> *_lengths;
    NSTimer *_timer;
    BOOL _paused, _inMenu, _showClicks;
    int _length;
}
@end

@implementation Controller
- (void)reset {
    memset(&_state,0,sizeof(_state));
    [_panel orderOut:nil];
}
- (void)step:(NSTimer *)timer {
    if (_paused || _inMenu) return;
    NSPoint p=NSEvent.mouseLocation;
    double now=NSProcessInfo.processInfo.systemUptime;
    sampleGP(&_state,(GPPoint){p.x,-p.y,now},(int)(NSEvent.pressedMouseButtons&3),_showClicks);
    if (!activeGP(&_state,now,_length)) {
        if (_panel.visible) [_panel orderOut:nil];
        return;
    }
    // AppKit uses a bottom-left desktop origin. The bitmap uses a top-left one.
    NSPoint origin=NSMakePoint(floor(p.x)-TileSize/2,floor(p.y)-TileSize/2);
    if (!NSEqualPoints(origin,_panel.frame.origin)) [_panel setFrameOrigin:origin];
    [_surface setNeedsDisplay:YES];
    [_surface displayIfNeeded];
    if (!_panel.visible) [_panel orderFrontRegardless];
}
- (void)startTimer {
    [_timer invalidate];
    _timer=nil;
    if (_paused || (!_showClicks && !_length)) return;
    _timer=[NSTimer timerWithTimeInterval:1.0/120.0 target:self selector:@selector(step:) userInfo:nil repeats:YES];
    _timer.tolerance=.001;
    [NSRunLoop.mainRunLoop addTimer:_timer forMode:NSRunLoopCommonModes];
}
- (void)syncMenu {
    _pause.title=_paused?@"Resume Effects":@"Pause Effects";
    _clicks.state=_showClicks?NSControlStateValueOn:NSControlStateValueOff;
    for(NSMenuItem *it in _lengths) it.state=(it.tag==_length)?NSControlStateValueOn:NSControlStateValueOff;
    _surface.length=_length;
    [self reset]; [self startTimer];
}
- (void)menuWillOpen:(NSMenu *)menu { _inMenu=YES;[self reset]; }
- (void)menuDidClose:(NSMenu *)menu { _inMenu=NO;[self reset]; }
- (void)pause:(id)sender { _paused=!_paused;[self syncMenu]; }
- (void)toggleClicks:(id)sender {
    _showClicks=!_showClicks;
    [NSUserDefaults.standardUserDefaults setBool:_showClicks forKey:@"ClickGlow"];
    [self syncMenu];
}
- (void)chooseLength:(NSMenuItem *)sender {
    _length=(int)sender.tag;
    [NSUserDefaults.standardUserDefaults setInteger:_length forKey:@"TrailLength"];
    [self syncMenu];
}
- (void)showCape:(id)sender {
    NSURL *url=[NSBundle.mainBundle URLForResource:@"Glide-Pearl" withExtension:@"cape"];
    if(url) [NSWorkspace.sharedWorkspace activateFileViewerSelectingURLs:@[url]];
}
- (void)about:(id)sender {
    NSAlert *a=[NSAlert new];
    a.messageText=@"Glide Pearl Motion 1.0";
    a.informativeText=@"This menu bar app draws the trail and click glow. For the matching pointers, import Glide-Pearl.cape in a compatible cursor manager. The two parts work independently.\n\nMotion reads the pointer position and button states in memory. It does not record the screen or send data.";
    [a addButtonWithTitle:@"OK"]; [a addButtonWithTitle:@"Reveal Theme"];
    [NSApp activateIgnoringOtherApps:YES];
    if([a runModal]==NSAlertSecondButtonReturn) [self showCape:nil];
}
- (NSMenuItem *)add:(NSString *)name action:(SEL)sel {
    NSMenuItem *entry=[_item.menu addItemWithTitle:name action:sel keyEquivalent:@""];
    entry.target=self;return entry;
}
- (void)applicationDidFinishLaunching:(NSNotification *)n {
    NSUserDefaults *prefs=NSUserDefaults.standardUserDefaults;
    [prefs registerDefaults:@{@"TrailLength":@2,@"ClickGlow":@YES}];
    NSInteger len=[prefs integerForKey:@"TrailLength"];
    _length=len>=0&&len<=3?(int)len:2;
    _showClicks=[prefs boolForKey:@"ClickGlow"];
    _panel=[[NSPanel alloc] initWithContentRect:NSMakeRect(0,0,TileSize,TileSize)
          styleMask:NSWindowStyleMaskBorderless|NSWindowStyleMaskNonactivatingPanel
          backing:NSBackingStoreBuffered defer:NO];
    _panel.opaque=NO;
    _panel.backgroundColor=NSColor.clearColor;
    _panel.hasShadow=NO;
    _panel.ignoresMouseEvents=YES;
    _panel.hidesOnDeactivate=NO;
    _panel.level=NSStatusWindowLevel+1;
    _panel.animationBehavior=NSWindowAnimationBehaviorNone;
    _panel.collectionBehavior=NSWindowCollectionBehaviorCanJoinAllSpaces|
        NSWindowCollectionBehaviorStationary|NSWindowCollectionBehaviorIgnoresCycle|
        NSWindowCollectionBehaviorFullScreenAuxiliary;
    _surface=[[Surface alloc] initWithFrame:NSMakeRect(0,0,TileSize,TileSize)];
    _surface.state=&_state;_panel.contentView=_surface;
    _item=[NSStatusBar.systemStatusBar statusItemWithLength:NSSquareStatusItemLength];
    NSImage *symbol=[NSImage imageWithSystemSymbolName:@"cursorarrow.rays" accessibilityDescription:@"Glide Pearl Motion"];
    if (symbol) _item.button.image=symbol; else _item.button.title=@"GP";
    _item.button.toolTip=@"Glide Pearl Motion";
    _item.menu=[[NSMenu alloc] initWithTitle:@"Glide Pearl Motion"];
    _item.menu.delegate=self;
    [self add:@"About Glide Pearl Motion" action:@selector(about:)];
    [self add:@"Reveal Cursor Theme…" action:@selector(showCape:)];
    [_item.menu addItem:NSMenuItem.separatorItem];
    _pause=[self add:@"Pause Effects" action:@selector(pause:)];
    _clicks=[self add:@"Click Glow" action:@selector(toggleClicks:)];
    [_item.menu addItem:NSMenuItem.separatorItem];
    _lengths=[NSMutableArray array];
    for (NSString *label in @[@"Trail Off",@"Short Trail",@"Medium Trail",@"Long Trail"]) {
        NSMenuItem *entry=[self add:label action:@selector(chooseLength:)];
        entry.tag=_lengths.count;[_lengths addObject:entry];
    }
    [_item.menu addItem:NSMenuItem.separatorItem];
    NSMenuItem *quit=[_item.menu addItemWithTitle:@"Quit Glide Pearl Motion" action:@selector(terminate:) keyEquivalent:@"q"];
    quit.target=NSApp;
    [self syncMenu];
    if([NSProcessInfo.processInfo.arguments containsObject:@"--smoke-test"]){
        [self step:nil];
        [self pause:nil];
        if(!_item.button || !_panel.ignoresMouseEvents || _panel.hasShadow || !_paused || _timer) exit(2);
        [NSApp terminate:nil];
    }
}
- (void)applicationWillTerminate:(NSNotification *)n { [_timer invalidate];[self reset]; }
@end
int main(int argc, const char *argv[]) {
    @autoreleasepool {
        NSApplication *application=NSApplication.sharedApplication;
        [application setActivationPolicy:NSApplicationActivationPolicyAccessory];
        __attribute__((objc_precise_lifetime)) Controller *controller=[Controller new];
        application.delegate=controller;
        [application run];
    }
    return 0;
}
