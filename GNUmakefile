# GNUmakefile for SmallCal (Linux/GNUstep)
#
# Calendar app with .ics and CalDAV support. Uses SmallStepLib for app
# lifecycle, menus, window style, and file dialogs.
#
# Build SmallStepLib first: cd ../SmallStepLib && make && make install
# Then: make

include $(GNUSTEP_MAKEFILES)/common.make

# Guard: always build the app by default. An explicit .DEFAULT_GOAL makes
# plain 'make' immune to reordering of rules below (e.g. a before-all::
# block before the application.make include would otherwise become the
# default goal and silently skip the app build).
.DEFAULT_GOAL := all

APP_NAME = SmallCal

SmallCal_OBJC_FILES = \
	main.m \
	App/AppDelegate.m \
	UI/CalendarWindow.m \
	Model/ICalEvent.m \
	Model/ICalParser.m \
	Model/CalDAVClient.m

SmallCal_HEADER_FILES = \
	App/AppDelegate.h \
	UI/CalendarWindow.h \
	Model/ICalEvent.h \
	Model/ICalParser.h \
	Model/CalDAVClient.h

SmallCal_INCLUDE_DIRS = \
	-I. \
	-IApp \
	-IUI \
	-IModel \
	$(SMALLSTEP_INCLUDE_DIRS)

# SmallStep framework (shared discovery - SmallStepLib/GNUmakefile.include)
-include ../SmallStepLib/GNUmakefile.include

SmallCal_LIBRARIES_DEPEND_UPON = -lobjc -lgnustep-gui -lgnustep-base
SmallCal_LDFLAGS = $(SMALLSTEP_LIB_PATH) $(SMALLSTEP_LDFLAGS) -Wl,--allow-shlib-undefined
SmallCal_ADDITIONAL_LDFLAGS = $(SMALLSTEP_LIB_PATH) $(SMALLSTEP_LDFLAGS) -lSmallStep
SmallCal_TOOL_LIBS = -lSmallStep -lobjc

SmallCal_RESOURCE_FILES = \
	Resources/SmallCal.png \
	Resources/logo.png
# Application icon (bare filename; copied into the bundle Resources dir)
SmallCal_APPLICATION_ICON = SmallCal.png


include $(GNUSTEP_MAKEFILES)/application.make

# Copy the shared logo into Resources before the build (defined after
# the application.make include so it is not the makefile default goal)
before-all::
	mkdir -p Resources && cp -f ../SmallStepLib/Resources/logo.png Resources/logo.png 2>/dev/null || true

