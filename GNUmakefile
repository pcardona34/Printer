include $(GNUSTEP_MAKEFILES)/common.make

#
# Application
#
VERSION = 0.3
PACKAGE_NAME = Printer
APP_NAME = Printer
Printer_APPLICATION_ICON = Printer.tiff


#
# Resource files
#
Printer_RESOURCE_FILES = \
Resources/Printer.tiff \
Resources/Menu-GNUstep.gsmarkup \
Resources/Menu-OSX.gsmarkup \
Resources/PrinterWindow.gsmarkup

#
# Header files
#
Printer_HEADER_FILES = \
MyDelegate.h

#
# Objective-C Class files
#
Printer_OBJC_FILES = \
MyDelegate.m

#
# Other sources
#
Printer_OBJC_FILES += \
Main.m

#
# Localization
#
Printer_LANGUAGES = English French
Printer_LOCALIZED_RESOURCE_FILES = \
Menu-GNUstep.strings \
Menu-OSX.strings \
Printer.help \
InfoPlist.strings \
PrinterWindow.strings

#
#  Lib Renaissance
#
ifeq ($(FOUNDATION_LIB), apple)
  ADDITIONAL_INCLUDE_DIRS += -framework Renaissance
  ADDITIONAL_GUI_LIBS += -framework Renaissance
else
  ADDITIONAL_LIB_DIRS += -L$(GNUSTEP_LOCAL_LIBRARIES)
  ADDITIONAL_GUI_LIBS += -Wl,--no-as-needed -lRenaissance -Wl,--as-needed

endif

#
# Makefiles
#
include $(GNUSTEP_MAKEFILES)/application.make
