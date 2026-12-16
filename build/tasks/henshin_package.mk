# SPDX-FileCopyrightText: 2026 Gustyx-Power
# SPDX-License-Identifier: GPL-3.0-only

# Name the OTA package after HenshinOS, for example
#     HenshinOS-1.1-marble-20261216-OFFICIAL-GMS.zip
#
# This file is read before vendor/lineage/build/tasks/bacon.mk, which then builds the package under
# this name. "override" makes its own assignment have no effect, so vendor/lineage stays unchanged.

# Keep in sync with IosHenshinVersion in packages/apps/Settings.
HENSHIN_VERSION ?= 1.1

# Official by the same rule as the seal in Settings: the device is listed with the certificate that
# signs this build.
HENSHIN_OFFICIAL_LIST := packages/apps/Settings/res/values/henshin_devices.xml
HENSHIN_CERTIFICATE := $(firstword $(shell openssl x509 -outform DER \
    -in $(dir $(DEFAULT_SYSTEM_DEV_CERTIFICATE))platform.x509.pem | sha256sum))
HENSHIN_RELEASE := COMMUNITY
ifneq ($(HENSHIN_CERTIFICATE),)
ifneq ($(shell grep -E "<item>$(LINEAGE_BUILD)\|[^|]*\|$(HENSHIN_CERTIFICATE)</item>" $(HENSHIN_OFFICIAL_LIST)),)
HENSHIN_RELEASE := OFFICIAL
endif
endif

HENSHIN_APPS := $(if $(filter true,$(WITH_GMS)),GMS,VANILLA)

override LINEAGE_TARGET_PACKAGE := $(PRODUCT_OUT)/HenshinOS-$(HENSHIN_VERSION)-$(LINEAGE_BUILD)-$(LINEAGE_BUILD_DATE)-$(HENSHIN_RELEASE)-$(HENSHIN_APPS).zip
