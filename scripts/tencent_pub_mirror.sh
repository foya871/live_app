#!/bin/bash

# 使用方式: ./tencent_pub_mirror.sh <package_name> [git_remote_url]

set -e
# set -x



PACKAGE_NAME=$1
GIT_REMOTE=$2

WORK_DIR=$TMPDIR

LATEST_VERSION=$(curl -s https://pub.dev/api/packages/$PACKAGE_NAME | jq -r '.latest.version')
PACKAGE_VERSION=$LATEST_VERSION
# PACKAGE_VERSION=2.1.0

if [[ -z "$PACKAGE_NAME" || -z "$PACKAGE_VERSION" || -z "$GIT_REMOTE" ]]; then
  echo " Usage: $0 <package_name> [git_remote_url]"
  exit 1
fi

TARBALL_URL="https://pub.dev/packages/${PACKAGE_NAME}/versions/${PACKAGE_VERSION}.tar.gz"
PACKAGE_DIR="${PACKAGE_NAME}_mirror"
TAG="v${PACKAGE_VERSION}"

TAG_REMOTE_EXIST=$(git ls-remote --tags "$GIT_REMOTE" | grep "refs/tags/$TAG" || true)
if [[ ! -z "$TAG_REMOTE_EXIST" ]]; then
  echo "🤪🤪🤪 $PACKAGE_NAME@${PACKAGE_VERSION}远端已存在,跳过..."
  exit 0
fi

echo "😭😭😭 检查到更新$PACKAGE_NAME@$PACKAGE_VERSION..."

cd $WORK_DIR

rm -rf $PACKAGE_DIR

# 初始化目录
git clone $GIT_REMOTE $PACKAGE_DIR

cd "$PACKAGE_DIR"

# 全部删除
git rm -rf . >/dev/null 2>&1 || true

# 下载和解压
echo "🙃🙃🙃下载pub$PACKAGE_NAME@$PACKAGE_VERSION 中..."
curl -L -o "${PACKAGE_NAME}.tar.gz" "$TARBALL_URL"
tar -xzf "${PACKAGE_NAME}.tar.gz"

rm -rf "${PACKAGE_NAME}.tar.gz"

git add .

git commit -m "mirror: $PACKAGE_NAME@$PACKAGE_VERSION"
echo "🥳🥳🥳 $PACKAGE_NAME@$PACKAGE_VERSION Commit成功"

git tag "$TAG"

git push origin main --tags


echo "😘😘😘 $PACKAGE_NAME@$PACKAGE_VERSION Push远端成功."
