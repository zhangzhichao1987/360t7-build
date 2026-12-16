#!/bin/bash
#
# diy-part2.sh —— 在 ./scripts/feeds install -a 之后、make defconfig 之前执行
# 作用：克隆 vnt 包、修改默认后台地址/主机名
#

# 1) vnt（Virtual Network Tunnel）：vnt 客户端 / vnts 服务端 / luci-app-vnt 界面
git clone --depth=1 https://github.com/lmq8267/luci-app-vnt.git package/vnt

# 2) 默认后台地址 192.168.1.1 -> 192.168.77.1（避免和上级光猫/主路由冲突）
sed -i 's/192.168.1.1/192.168.77.1/g' package/base-files/files/bin/config_generate

# 3) 主机名
sed -i 's/hostname="ImmortalWrt"/hostname="360T7"/g' package/base-files/files/bin/config_generate
