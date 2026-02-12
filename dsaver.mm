#import <ScreenSaver/ScreenSaver.h>
#import <AppKit/AppKit.h>
#include <string>

@interface dsaverView : ScreenSaverView
@end

@implementation dsaverView

- (instancetype)initWithFrame:(NSRect)frame isPreview:(BOOL)isPreview {
    self = [super initWithFrame:frame isPreview:isPreview];
    if (self) {
        [self setAnimationTimeInterval:1.0/30.0];
    }
    return self;
}

- (void)startAnimation {
    [super startAnimation];
}

- (void)stopAnimation {
    [super stopAnimation];
}

- (void)drawRect:(NSRect)rect {
    [super drawRect:rect];
    
    // black bg (obvious)
    [[NSColor blackColor] setFill];
    NSRectFill(rect);

    // white text (obvious)
    NSString *text = @"dsaver Skeleton";
    NSDictionary *attr = @{ 
        NSForegroundColorAttributeName: [NSColor whiteColor], 
        NSFontAttributeName: [NSFont systemFontOfSize:50] 
    };
    
    CGSize size = [text sizeWithAttributes:attr];
    NSRect textRect = NSMakeRect(
        (rect.size.width - size.width) / 2, 
        (rect.size.height - size.height) / 2, 
        size.width, 
        size.height
    );
    
    [text drawInRect:textRect withAttributes:attr];
}

- (void)animateOneFrame {
    [self setNeedsDisplay:YES];
    return;
}

- (BOOL)hasConfigureSheet {
    return NO;
}

- (NSWindow*)configureSheet {
    return nil;
}

@end
