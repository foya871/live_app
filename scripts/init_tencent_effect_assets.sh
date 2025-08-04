#! /bin/sh

set -e
# set -x

WORK_DIR=$TMPDIR
YES=y
NO=n
LUT_ONLY=$YES # 只拷贝基础美颜

cd ../android/app/src/main
ANDROID_ASSETS_DIR=$(pwd)/assets
ANDROID_ASSETS_LUT_DIR=$ANDROID_ASSETS_DIR/lut
cd -

cd ../ios/Runner
IOS_ASSERTS_DIR=$(pwd)/xmagic
IOS_ASSERTS_LUT_DIR=$IOS_ASSERTS_DIR/lut.bundle
cd -

cd $WORK_DIR

rm -rf TencentEffect_Flutter
git clone https://github.com/Tencent-RTC/TencentEffect_Flutter

# android
rm -rf $ANDROID_ASSETS_DIR
mkdir $ANDROID_ASSETS_DIR
if [ "$LUT_ONLY" == "$YES" ]; then
    mkdir $ANDROID_ASSETS_LUT_DIR
    cp -a TencentEffect_Flutter/demo/android/app/src/main/assets/lut/* $ANDROID_ASSETS_LUT_DIR
    echo "Android Done.(LUT-ONLY)"
else
    cp -a TencentEffect_Flutter/demo/android/app/src/main/assets/* $ANDROID_ASSETS_DIR
    echo "Android Done.(ALL)"
fi

#ios
rm -rf $IOS_ASSERTS_DIR
mkdir $IOS_ASSERTS_DIR
if [ "$LUT_ONLY" == "$YES" ]; then
    mkdir $IOS_ASSERTS_LUT_DIR
    cp -a TencentEffect_Flutter/demo/ios/Runner/xmagic/lut.bundle/* $IOS_ASSERTS_LUT_DIR
    echo "iOS Done.(LUT-ONLY)"
else
    cp -a TencentEffect_Flutter/demo/ios/Runner/xmagic/* $IOS_ASSERTS_DIR
    echo "iOS Done.(ALL)"
fi
