#!/bin/bash
#
# diy-part1.sh —— 在 ./scripts/feeds update 之前执行
# 作用：追加第三方软件源（OpenClash 来自 kenzok8/small）
#

# 追加 small 源（提供 luci-app-openclash 及依赖）
sed -i '$a src-git-full small https://github.com/kenzok8/small' feeds.conf.default
