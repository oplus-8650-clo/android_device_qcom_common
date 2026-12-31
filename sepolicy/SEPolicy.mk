COMMON_SEPOLICY_PATH := device/qcom/common/sepolicy

ifeq ($(TARGET_SEPOLICY_DIR),)
    TARGET_SEPOLICY_DIR := $(TARGET_BOARD_PLATFORM)
endif

BOARD_VENDOR_SEPOLICY_DIRS += \
    $(COMMON_SEPOLICY_PATH)/generic/vendor/common \
    $(COMMON_SEPOLICY_PATH)/qva/vendor/common \
    $(COMMON_SEPOLICY_PATH)/generic/vendor/$(TARGET_SEPOLICY_DIR) \
    $(COMMON_SEPOLICY_PATH)/qva/vendor/$(TARGET_SEPOLICY_DIR)

# Use the platform USB supply label when Qualcomm already labels UCSI.
ifeq (,$(filter niobe pineapple pitti pitti_32go seraph volcano,$(TARGET_SEPOLICY_DIR)))
    BOARD_VENDOR_SEPOLICY_DIRS += $(COMMON_SEPOLICY_PATH)/generic/vendor/ucsi
endif

# Some Qualcomm platforms provide the service and app policies independently.
ifeq (,$(wildcard device/qcom/sepolicy_vndr/generic/vendor/$(TARGET_SEPOLICY_DIR)/poweroptservice.te))
    BOARD_VENDOR_SEPOLICY_DIRS += $(COMMON_SEPOLICY_PATH)/generic/vendor/poweropt
endif
ifeq (,$(wildcard device/qcom/sepolicy_vndr/qva/vendor/$(TARGET_SEPOLICY_DIR)/powermodule_app.te))
    BOARD_VENDOR_SEPOLICY_DIRS += $(COMMON_SEPOLICY_PATH)/qva/vendor/powermodule
endif

ifneq (,$(filter userdebug eng, $(TARGET_BUILD_VARIANT)))
    SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
        $(COMMON_SEPOLICY_PATH)/qva/vendor/test
endif

# Common system policies
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    $(COMMON_SEPOLICY_PATH)/common/private \
    $(COMMON_SEPOLICY_PATH)/generic/private
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    $(COMMON_SEPOLICY_PATH)/common/public

# AOSPA-QCOM Specific Required SEPolicy
ifneq ($(AOSPA_BUILD),)
    SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
        $(COMMON_SEPOLICY_PATH)/aospa/private \
        $(COMMON_SEPOLICY_PATH)/pixel/private
endif
