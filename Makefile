ARCHS = arm64
TARGET = iphone:clang:15.0:15.0
INSTALL_TARGET_PROCESSES =

THEOS_PACKAGE_SCHEME = rootless
FINALPACKAGE = 1

include $(THEOS)/makefiles/common.mk

LIBRARY_NAME = HvfUnlock
HvfUnlock_FILES = Tweak.xm
HvfUnlock_CFLAGS = -fobjc-arc
HvfUnlock_FRAMEWORKS = UIKit Foundation

include $(THEOS_MAKE_PATH)/library.mk