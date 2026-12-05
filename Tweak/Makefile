ARCHS = arm64 arm64e
TARGET = iphone:clang:16.5:15.0
INSTALL_TARGET_PROCESSES = SpringBoard
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = DynamicStage
DynamicStage_FILES = Tweak.m DSBootstrap.m DSHomeReady.m $(wildcard ../UI/*.m) $(wildcard ../Managers/*.m) $(wildcard ../Preferences/*.m)
DynamicStage_CFLAGS = -fno-modules -fobjc-arc -D_Nullable_result= -DNS_SWIFT_SENDABLE= -DNS_FORMAT_ARGUMENT\(A\)= -Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-function -Wno-objc-designated-initializers -Wno-objc-protocol-property-synthesis -I../UI -I../Managers -I../Preferences
DynamicStage_OBJCFLAGS = -fno-modules
DynamicStage_OBJCCFLAGS = -fno-modules
DynamicStage_CCFLAGS = -fno-modules
DynamicStage_FRAMEWORKS = UIKit CoreGraphics QuartzCore
DynamicStage_LDFLAGS = -lsubstrate -lc++abi

include $(THEOS_MAKE_PATH)/tweak.mk

# package-wsl: Build and package .deb on WSL using /tmp to avoid NTFS 777 permission errors
package-wsl: stage
	@echo "Packaging via WSL /tmp staging..."
	@rm -rf /tmp/deb_stage && mkdir -p /tmp/deb_stage
	@cp -r $(THEOS_STAGING_DIR)/* /tmp/deb_stage/
	@mkdir -p /tmp/deb_stage/DEBIAN
	@cp $(THEOS_PROJECT_DIR)/control /tmp/deb_stage/DEBIAN/control
	@sed -i 's/\$${LIBSWIFT}/libswift (>= 5.0)/g' /tmp/deb_stage/DEBIAN/control
	@sed -i 's/\$${LIBSWIFT_VERSION}/5.0/g' /tmp/deb_stage/DEBIAN/control
	@sed -i 's/\$${ORION}/dev.theos.orion (>= 1.0.0)/g' /tmp/deb_stage/DEBIAN/control
	@echo "Architecture: $(THEOS_PACKAGE_ARCH)" >> /tmp/deb_stage/DEBIAN/control
	@echo "Version: $(_THEOS_INTERNAL_PACKAGE_VERSION)" >> /tmp/deb_stage/DEBIAN/control
	@chmod -R 0755 /tmp/deb_stage/DEBIAN
	@chmod 0644 /tmp/deb_stage/DEBIAN/control
	@if [ -f $(THEOS_PROJECT_DIR)/postinst ]; then cp $(THEOS_PROJECT_DIR)/postinst /tmp/deb_stage/DEBIAN/postinst && chmod 0755 /tmp/deb_stage/DEBIAN/postinst; fi
	@mkdir -p $(THEOS_PROJECT_DIR)/packages
	@dpkg-deb -Zxz -b /tmp/deb_stage $(THEOS_PROJECT_DIR)/packages/
	@ls -lh $(THEOS_PROJECT_DIR)/packages/*.deb
