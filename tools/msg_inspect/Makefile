export THEOS_PACKAGE_SCHEME = rootless
export TARGET = iphone:clang:14.5:14.0
export ARCHS = arm64e arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = DSMsgInspect

DSMsgInspect_FILES = DSMsgInspect.m
DSMsgInspect_CFLAGS = -fno-objc-arc -fno-modules -fno-cxx-modules -include /mnt/c/Users/Xx420/newstage/fix_sdk_macros.h
DSMsgInspect_OBJCFLAGS = -fno-objc-arc -fno-modules -fno-cxx-modules -include /mnt/c/Users/Xx420/newstage/fix_sdk_macros.h
DSMsgInspect_FRAMEWORKS = UIKit Foundation
DSMsgInspect_LOGOS_DEFAULT_GENERATOR = internal

include $(THEOS_MAKE_PATH)/tweak.mk

after-install::
	install.exec "killall -9 MobileSMS 2>/dev/null || true"
