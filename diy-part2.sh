#!/bin/bash
#
# diy-part2.sh —— 在 make defconfig 之前执行
# 作用：克隆 OpenClash 与 vnt 包、修改默认后台地址/主机名
#

# 1) OpenClash（直接克隆，避免 kenzok8/small 与 21.02 的 firewall4 依赖冲突）
git clone --depth=1 https://github.com/vernesong/OpenClash.git package/luci-app-openclash

# 2) vnt（Virtual Network Tunnel）：vnt 客户端 / vnts 服务端 / luci-app-vnt 界面
git clone --depth=1 https://github.com/lmq8267/luci-app-vnt.git package/vnt

# 3) 默认后台地址 192.168.1.1 -> 192.168.77.1（避免和上级光猫/主路由冲突）
sed -i 's/192.168.1.1/192.168.77.1/g' package/base-files/files/bin/config_generate

# 4) 主机名
sed -i 's/hostname="ImmortalWrt"/hostname="360T7"/g' package/base-files/files/bin/config_generate
