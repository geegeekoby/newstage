ARCHS = arm64 arm64e
TARGET = iphone:clang:16.5:15.0
INSTALL_TARGET_PROCESSES = SpringBoard
THEOS_PACKAGE_SCHEME = rootless

SUBPROJECTS = Tweak

include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/aggregate.mk

# package-wsl: Build and package .deb on WSL using /tmp to avoid NTFS 777 permission errors
package-wsl:
	@echo "Packaging via WSL /tmp staging..."
	@$(MAKE) -C Tweak stage
	@rm -rf /tmp/deb_stage && mkdir -p /tmp/deb_stage
	@cp -r .theos/_/* /tmp/deb_stage/ 2>/dev/null || true
	@mkdir -p /tmp/deb_stage/DEBIAN
	@cp control /tmp/deb_stage/DEBIAN/control
	@sed -i 's/\$${LIBSWIFT}/libswift (>= 5.0)/g' /tmp/deb_stage/DEBIAN/control
	@sed -i 's/\$${LIBSWIFT_VERSION}/5.0/g' /tmp/deb_stage/DEBIAN/control
	@sed -i 's/\$${ORION}/dev.theos.orion (>= 1.0.0)/g' /tmp/deb_stage/DEBIAN/control
	@chmod -R 0755 /tmp/deb_stage/DEBIAN
	@chmod 0644 /tmp/deb_stage/DEBIAN/control
	@if [ -f postinst ]; then cp postinst /tmp/deb_stage/DEBIAN/postinst && chmod 0755 /tmp/deb_stage/DEBIAN/postinst; fi
	@mkdir -p packages
	@dpkg-deb -Zxz -b /tmp/deb_stage packages/
	@ls -lh packages/*.deb

# deploy: Copy .deb to iPhone (192.168.68.51), install via /var/jb/usr/bin/dpkg -i, respring with killall -9 SpringBoard
# Uses sshpass for non-interactive auth (password: alpine)
# NathanLR standard: dpkg from /var/jb/usr/bin, PATH includes /var/jb/usr/bin:/var/jb/bin:/var/jb/basebin, respring with killall -9 SpringBoard
deploy:
	@echo "Deploying to 192.168.68.51 (NathanLR)..."
	@DEB=$$(ls -t packages/*.deb | head -n 1); \
	sshpass -p "alpine" scp -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -P 22 "$$DEB" root@192.168.68.51:/tmp/newstage.deb; \
	sshpass -p "alpine" ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -p 22 root@192.168.68.51 "/var/jb/usr/bin/dpkg -i /tmp/newstage.deb && rm -f /tmp/newstage.deb"; \
	sshpass -p "alpine" ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -p 22 root@192.168.68.51 "export PATH=/var/jb/usr/bin:/var/jb/bin:/var/jb/basebin:/usr/bin:/bin:\$$PATH; killall -9 SpringBoard || launchctl kickstart -k system/com.apple.SpringBoard"; \
	@echo "Deploy complete. Tweak installed via /var/jb/usr/bin/dpkg, SpringBoard resprung via killall -9 SpringBoard."
