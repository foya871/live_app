#!/bin/bash

set -e
# set -x

# 从pub.dev同步tencent_cloud_chat到github

GITHUB_TOKEN=$1

if [[ -z "$GITHUB_TOKEN" ]]; then
  echo "TOKEN没有..."
  exit 1
fi

echo ""
echo ""
./tencent_pub_mirror.sh tencent_cloud_chat_common "https://$GITHUB_TOKEN@github.com/kebdanimendhy/tencent_cloud_chat_common.git"

echo ""
echo ""
./tencent_pub_mirror.sh tencent_cloud_chat_message "https://$GITHUB_TOKEN@github.com/kebdanimendhy/tencent_cloud_chat_message.git"

echo ""
echo ""
./tencent_pub_mirror.sh tencent_cloud_chat_conversation "https://$GITHUB_TOKEN@github.com/kebdanimendhy/tencent_cloud_chat_conversation.git"

echo ""
echo ""
./tencent_pub_mirror.sh tencent_cloud_chat_contact "https://$GITHUB_TOKEN@github.com/kebdanimendhy/tencent_cloud_chat_contact.git"

# echo ""
# echo ""
# ./tencent_pub_mirror.sh tencent_cloud_chat_sdk "https://$GITHUB_TOKEN@github.com/kebdanimendhy/tencent_cloud_chat_sdk.git"


echo ""
echo ""
./tencent_pub_mirror.sh tencent_calls_uikit "https://$GITHUB_TOKEN@github.com/kebdanimendhy/tencent_calls_uikit.git"