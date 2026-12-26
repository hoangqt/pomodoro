#import <AppKit/AppKit.h>
#include <stdint.h>

void pomodoro_set_dock_badge(uint64_t count) {
    dispatch_block_t update = ^{
        NSString *label = count == 0
            ? nil
            : [NSString stringWithFormat:@"%llu", (unsigned long long)count];
        NSApp.dockTile.badgeLabel = label;
        [NSApp.dockTile display];
    };
    if (NSThread.isMainThread) update();
    else dispatch_async(dispatch_get_main_queue(), update);
}
