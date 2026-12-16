#!/bin/bash
#
# diy-part1.sh —— 在 ./scripts/feeds update 之前执行
# 说明：不追加 kenzok8/small 第三方源。
# 原因：small 源含 passwall2/nikki/homeproxy/momo 等大量依赖 firewall4(nftables) 的包，
#       与 hanwckf 21.02（fw3+iptables）在 make defconfig 时产生递归依赖导致 kconfig 崩溃。
#       OpenClash 改为在 diy-part2.sh 直接 git clone。
#
