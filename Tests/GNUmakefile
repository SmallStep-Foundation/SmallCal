#
# SmallCal unit tests
# Build from SmallCal: make -f Tests/GNUmakefile
# Run: ./Tests/obj/test_SmallCal
#

include $(GNUSTEP_MAKEFILES)/common.make

SMALLSTEP_FRAMEWORK := $(shell find ../../SmallStepLib -name "SmallStep.framework" -type d 2>/dev/null | head -1)
ifneq ($(SMALLSTEP_FRAMEWORK),)
  SMALLSTEP_LIB_DIR := $(shell cd $(SMALLSTEP_FRAMEWORK)/Versions/0 2>/dev/null && pwd)
  SMALLSTEP_LIB_PATH := -L$(SMALLSTEP_LIB_DIR)
  SMALLSTEP_LDFLAGS := -Wl,-rpath,$(SMALLSTEP_LIB_DIR)
else
  SMALLSTEP_LIB_PATH :=
  SMALLSTEP_LDFLAGS :=
endif

TOOL_NAME = test_SmallCal
test_SmallCal_OBJC_FILES = \
	SmallCalTests.m \
	../Model/ICalEvent.m \
	../Model/ICalParser.m

test_SmallCal_INCLUDE_DIRS = -I.. -I../App -I../UI -I../Model
test_SmallCal_INCLUDE_DIRS += -I../../SmallStepLib/SmallStep/Core -I../../SmallStepLib/SmallStep/Platform/Linux
test_SmallCal_INCLUDE_DIRS += -I../../SmallStepLib/Tests
test_SmallCal_TOOL_LIBS = -lgnustep-gui -lgnustep-base -lobjc
test_SmallCal_LDFLAGS = $(SMALLSTEP_LIB_PATH) $(SMALLSTEP_LDFLAGS)

include $(GNUSTEP_MAKEFILES)/tool.make
