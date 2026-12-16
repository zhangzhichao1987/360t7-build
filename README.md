# 360T7 云编译固件（OpenClash + mwan3 + vnt）

一键 GitHub Actions 云编译，产出 **360T7 108M 大分区** 固件，内置三大功能：

| 功能 | 插件 | 说明 |
|---|---|---|
| 代理 | `luci-app-openclash` | OpenClash（来自 kenzok8/small 源） |
| 多WAN | `luci-app-mwan3` + `mwan3` | 多宽带叠加 / 负载均衡 / 故障切换 |
| 内网穿透 | `luci-app-vnt` + `vnt` + `vnts` | vnt（Virtual Network Tunnel）P2P 组网 |

- 源码：hanwckf/immortalwrt-mt798x（`openwrt-21.02`，闭源 MTK WiFi 驱动 + 硬件 NAT）
- 分区：108M UBI 大分区（对应 hanwckf bl-mt798x 不死 U-Boot）
- 默认后台：`http://192.168.77.1`（root / 空密码，首次登录后请改密码）
- 主机名：`360T7`

## 使用方法（第一次）

1. **新建仓库**：把本目录推送到你自己的 GitHub 仓库（或 Fork 到你的账号）。
2. **启用 Actions**：仓库 → `Actions` 标签页 → 点击绿色按钮启用。
3. **触发编译**：`Actions` → 左侧 `Build 360T7 (OpenClash + mwan3 + vnt)` → `Run workflow`。
4. **下载产物**：编译约 1~2 小时完成后，在该次运行页面的 **Artifacts** 下载
   `360T7-108M-OpenClash-mwan3-vnt`，解压后取用：
   - `immortalwrt-mediatek-mt7981-mt7981-360-t7-108M-squashfs-factory.bin` ← **首次/刷机用这个**
   - `immortalwrt-mediatek-mt7981-mt7981-360-t7-108M-squashfs-sysupgrade.bin` ← 以后在线升级用

## 刷机（已刷不死 U-Boot 的情况下）

1. 断电，按住 **reset** 不放，上电，等约 10 秒松开。
2. 电脑网线连路由器，浏览器打开 `http://192.168.1.1`（不死 U-Boot 的 FIRMWARE UPDATE 页）。
3. 选 `...-factory.bin` → Upload → 点 Update，等它自动重启。
4. 浏览器访问 `http://192.168.77.1` 进入后台。

> 若还是原厂系统、尚未刷不死 U-Boot，请先刷 hanwckf/bl-mt798x 不死引导再刷本固件。

## 各功能位置（刷好后）

- **多WAN**：网络 → 接口，把第二个 WAN 口加进来 → 网络 → 负载均衡（mwan3）里配置策略。
- **代理**：服务 → OpenClash。
- **vnt**：服务 → VNT（或 vnt），填 token 即可与其他设备组网。

## 注意事项

- OpenClash 透明代理与 MTK 硬件 NAT（HNAT）有冲突，本配置已显式关闭软转发卸载
  （`kmod-nf-flow` / `kmod-ipt-offload`），确保代理流量不被旁路。
- 若 mwan3 与 OpenClash 同时使用，注意策略路由规则顺序：代理流量走代理、多线流量走
  多线，避免两者 mark 互相覆盖。
- 想要再加其他插件：编辑 `config/360t7-108m.config`（加 `CONFIG_PACKAGE_xxx=y`），
  或改 `diy-part2.sh` 追加第三方包，再重新 Run workflow 即可。
