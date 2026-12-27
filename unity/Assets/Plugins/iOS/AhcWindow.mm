// The game fills the iPad screen when it opens (B1798). Built with the iOS 27 SDK, iPadOS opens every app in a window and
// ignores the old full-screen-only setting. Apple has no "open maximized" call, so this asks for a smallest window as big
// as the screen while the game opens, then lets go, leaving a smallest size where every button still fits.
// It is a request: iPadOS may not follow it, and it remembers the size the player last chose.
// Does nothing on an iPhone, or where windows can't be resized (sizeRestrictions is nil).
#import <UIKit/UIKit.h>

static const CGFloat kSmallestSide = 600;   // points
static const double kLetGoAfter = 2.0;      // seconds after the game is on screen

// The whole screen in points, turned the way the window is. A windowed app can be told its window is the screen, so take
// the largest of what iPadOS reports.
static CGSize AhcWholeScreen(UIWindowScene *scene)
{
    UIScreen *screen = scene.screen;
    CGFloat shortSide = 0, longSide = 0;
    CGFloat scale = MAX(screen.nativeScale, 1);
    NSMutableArray<NSValue *> *sizes = [NSMutableArray array];
    [sizes addObject:[NSValue valueWithCGSize:screen.bounds.size]];
    [sizes addObject:[NSValue valueWithCGSize:CGSizeMake(screen.nativeBounds.size.width / scale, screen.nativeBounds.size.height / scale)]];
    for (UIScreenMode *mode in screen.availableModes)
        [sizes addObject:[NSValue valueWithCGSize:CGSizeMake(mode.size.width / scale, mode.size.height / scale)]];
    for (NSValue *value in sizes)
    {
        CGSize s = value.CGSizeValue;
        shortSide = MAX(shortSide, MIN(s.width, s.height));
        longSide = MAX(longSide, MAX(s.width, s.height));
    }
    return UIInterfaceOrientationIsLandscape(scene.interfaceOrientation)
        ? CGSizeMake(longSide, shortSide) : CGSizeMake(shortSide, longSide);
}

@interface AhcWindow : NSObject
@end

@implementation AhcWindow

+ (void)load
{
    NSNotificationCenter *center = [NSNotificationCenter defaultCenter];
    [center addObserverForName:UISceneWillConnectNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
        [AhcWindow ask:note.object];
    }];
    __block BOOL shown = NO;
    [center addObserverForName:UISceneDidActivateNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
        if (shown) return;
        shown = YES;
        id scene = note.object;
        [AhcWindow ask:scene];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(kLetGoAfter * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [AhcWindow letGo:scene];
        });
    }];
}

+ (UISceneSizeRestrictions *)limitsOf:(id)scene
{
    if (UIDevice.currentDevice.userInterfaceIdiom != UIUserInterfaceIdiomPad) return nil;
    if (![scene isKindOfClass:[UIWindowScene class]]) return nil;
    return ((UIWindowScene *)scene).sizeRestrictions;
}

+ (void)ask:(id)scene
{
    UISceneSizeRestrictions *limits = [self limitsOf:scene];
    if (limits == nil) return;
    CGSize whole = AhcWholeScreen(scene);
    limits.minimumSize = whole;
    NSLog(@"[Window] asked for %.0fx%.0f, window is %.0fx%.0f", whole.width, whole.height,
          ((UIWindowScene *)scene).coordinateSpace.bounds.size.width, ((UIWindowScene *)scene).coordinateSpace.bounds.size.height);
}

+ (void)letGo:(id)scene
{
    UISceneSizeRestrictions *limits = [self limitsOf:scene];
    if (limits == nil) return;
    limits.minimumSize = CGSizeMake(kSmallestSide, kSmallestSide);
    CGSize now = ((UIWindowScene *)scene).coordinateSpace.bounds.size;
    NSLog(@"[Window] opened at %.0fx%.0f", now.width, now.height);
}

@end
