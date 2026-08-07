//
//  SmallCalTests.m
//  SmallCal unit tests (ICalEvent, ICalParser)
//

#import <Foundation/Foundation.h>
#import <AppKit/AppKit.h>
#import "SSTestMacros.h"
#import "../Model/ICalEvent.h"
#import "../Model/ICalParser.h"
#import "../App/AppDelegate.h"
#import "../UI/CalendarWindow.h"

static void testICalEventFactory(void)
{
    CREATE_AUTORELEASE_POOL(pool);
    NSDate *start = [NSDate date];
    NSDate *end = [start dateByAddingTimeInterval:3600];
    ICalEvent *e = [ICalEvent eventWithSummary:@"Meeting" start:start end:end];
    SS_TEST_ASSERT(e != nil, "ICalEvent factory");
    SS_TEST_ASSERT_EQUAL_STR([e summary], @"Meeting", "summary");
    SS_TEST_ASSERT([e uid] != nil && [[e uid] length] > 0, "uid set");
#if defined(GNUSTEP) && !__has_feature(objc_arc)
    [e release];
#endif
    RELEASE(pool);
}

static void testICalParserMinimalICS(void)
{
    CREATE_AUTORELEASE_POOL(pool);
    NSString *ics = @"BEGIN:VCALENDAR\r\nVERSION:2.0\r\nBEGIN:VEVENT\r\nUID:test-1\r\nDTSTART:20250115T100000\r\nDTEND:20250115T110000\r\nSUMMARY:Test\r\nEND:VEVENT\r\nEND:VCALENDAR\r\n";
    NSData *data = [ics dataUsingEncoding:NSUTF8StringEncoding];
    NSArray *events = [ICalParser eventsFromICSData:data];
    SS_TEST_ASSERT(events != nil, "parse returns array");
    SS_TEST_ASSERT([events count] >= 1, "at least one event");
    if ([events count] > 0) {
        ICalEvent *ev = [events objectAtIndex:0];
        SS_TEST_ASSERT_EQUAL_STR([ev summary], @"Test", "summary");
    }
    RELEASE(pool);
}

static BOOL smallCalMenuContains(NSMenu *menu, NSString *title)
{
    for (NSMenuItem *i in [menu itemArray]) {
        if ([[i title] isEqualToString:title]) return YES;
        if ([i submenu] && smallCalMenuContains([i submenu], title)) return YES;
    }
    return NO;
}

static void testAppDelegateMenu(void)
{
    CREATE_AUTORELEASE_POOL(pool);
    AppDelegate *d = [[AppDelegate alloc] init];
    [d buildMenu];
    SS_TEST_ASSERT([NSApp mainMenu] != nil, "main menu built");
    SS_TEST_ASSERT(smallCalMenuContains([NSApp mainMenu], @"Export a Copy…"),
        "File > Export a Copy… present");
#if defined(GNUSTEP) && !__has_feature(objc_arc)
    [d release];
#endif
    RELEASE(pool);
}

static void testCalendarWindowExportCopy(void)
{
    CREATE_AUTORELEASE_POOL(pool);
    CalendarWindow *win = [[CalendarWindow alloc] init];
    NSString *path = [NSTemporaryDirectory() stringByAppendingPathComponent:@"SmallCalTests_copy.ics"];
    [[NSFileManager defaultManager] removeItemAtPath:path error:NULL];
    NSError *err = nil;
    SS_TEST_ASSERT([win writeCopyToPath:path error:&err], "export a copy writes a file");
    NSData *data = [NSData dataWithContentsOfFile:path];
    NSString *content = data ? [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding] : nil;
    SS_TEST_ASSERT(content != nil && [content hasPrefix:@"BEGIN:VCALENDAR"],
        "copy is a valid iCalendar file");
#if defined(GNUSTEP) && !__has_feature(objc_arc)
    [content release];
    [win release];
#endif
    [[NSFileManager defaultManager] removeItemAtPath:path error:NULL];
    RELEASE(pool);
}

int main(int argc, char **argv)
{
    (void)argc;
    (void)argv;
    CREATE_AUTORELEASE_POOL(pool);
    [NSApplication sharedApplication];
    testICalEventFactory();
    testICalParserMinimalICS();
    testAppDelegateMenu();
    testCalendarWindowExportCopy();
    SS_TEST_SUMMARY();
    RELEASE(pool);
    return SS_TEST_RETURN();
}
