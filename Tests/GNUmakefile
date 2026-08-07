#
# SmallCal unit tests
# Build from SmallCal: make -f Tests/GNUmakefile
# Run: ./Tests/obj/test_SmallCal
#

include $(GNUSTEP_MAKEFILES)/common.make

# SmallStep framework (shared discovery - SmallStepLib/GNUmakefile.include)
-include ../../SmallStepLib/GNUmakefile.include

TOOL_NAME = test_SmallCal
test_SmallCal_OBJC_FILES = \
	SmallCalTests.m \
	../App/AppDelegate.m \
	../UI/CalendarWindow.m \
	../Model/ICalEvent.m \
	../Model/ICalParser.m \
	../Model/CalDAVClient.m

test_SmallCal_INCLUDE_DIRS = -I.. -I../App -I../UI -I../Model
test_SmallCal_INCLUDE_DIRS += $(SMALLSTEP_INCLUDE_DIRS)
test_SmallCal_INCLUDE_DIRS += -I../../SmallStepLib/Tests
test_SmallCal_TOOL_LIBS = -lSmallStep -lgnustep-gui -lgnustep-base -lobjc
test_SmallCal_LDFLAGS = $(SMALLSTEP_LIB_PATH) $(SMALLSTEP_LDFLAGS) -Wl,--allow-shlib-undefined

before-all::
	$(MAKE) -C ../../SmallStepLib

include $(GNUSTEP_MAKEFILES)/tool.make
