ARCHS = arm64 arm64e
TARGET = iphone:clang:15.6:15.0
INSTALL_TARGET_PROCESSES = Settings
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = DynamicStageSettings
DynamicStageSettings_BUNDLE_NAME = DynamicStage
DynamicStageSettings_FILES = main.m
DynamicStageSettings_INSTALL_PATH = /Library/PreferenceBundles
DynamicStageSettings_FRAMEWORKS = UIKit
DynamicStageSettings_PRIVATE_FRAMEWORKS = Preferences
DynamicStageSettings_CFLAGS = -fno-modules -fobjc-arc -D_Nullable_result= -DNS_SWIFT_SENDABLE= -DNS_FORMAT_ARGUMENT\(A\)= -Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-function
DynamicStageSettings_OBJCFLAGS = -fno-modules
DynamicStageSettings_OBJCCFLAGS = -fno-modules
DynamicStageSettings_CCFLAGS = -fno-modules

include $(THEOS_MAKE_PATH)/bundle.mk