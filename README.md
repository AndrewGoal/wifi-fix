# wifi-fix

一条命令修复 Linux 桌面 Wi-Fi 断网 / 卡死的小工具。

路由器重启、休眠唤醒、换网卡之后，无线偶尔会「连不上、掉线、卡死」。这个脚本把常用的修复动作收进一个菜单：重启 NetworkManager、重载无线驱动、或整套重置。接口和驱动模块自动探测，兼容常见的 RTL / Intel / Atheros 等内核驱动（`rtl8xxxu`、`rtl8192ce`、`iwlwifi` 等）。

> 初衷：治 Realtek RTL8188CE 在路由器重启后卡死的问题。换用 Intel 6205 后依然可用，驱动重载已适配 `iwlwifi` 的模块依赖关系。

## 功能

| 选项 | 作用 | 适用场景 |
| --- | --- | --- |
| 1 重载无线驱动 | 卸载并重新加载无线驱动模块，最接近「重启」 | 驱动卡死、扫描不到 AP |
| 2 重启 NetworkManager | 只重启网络管理服务 | 最轻微，先试这个 |
| 3 完整重置 | 停 NM → 重载驱动 → 起 NM | 最强，前两个无效时 |
| 4 查看状态 | 显示接口、驱动、连接信息 | 排查用 |

## 安装

```sh
git clone https://github.com/AndrewGoal/wifi-fix.git
cd wifi-fix
./install.sh          # 安装到 ~/.local/bin
```

或手动：

```sh
install -m 0755 wifi-fix ~/.local/bin/wifi-fix
```

依赖：`NetworkManager`（`nmcli`）、`iw`；执行修复动作需要 `sudo`。

## 用法

交互菜单：

```sh
wifi-fix
```

命令行：

```sh
wifi-fix status    # 查看状态
wifi-fix nm        # 重启 NetworkManager
wifi-fix driver    # 重载无线驱动
wifi-fix all       # 完整重置
```

指定接口 / 驱动模块（可选，默认自动探测）：

```sh
WIFI_IFACE=wlp3s0 WIFI_MODULE=iwlwifi wifi-fix driver
```

日志：`~/.local/state/wifi-fix.log`

## Omarchy 菜单集成（可选）

把 `omarchy/wifi-fix.menu.jsonc` 里的条目并入 `~/.config/omarchy/extensions/omarchy-menu.jsonc`，即可在应用菜单里搜「wifi / 无线」调用。记得把 `action` 里的路径改成你本机脚本的实际位置。

## 说明

- 「重载驱动 / 完整重置」会让 Wi-Fi 短暂断开几秒后自动恢复，属正常现象。
- 对 `iwlwifi`（Intel）会按「先子后父」顺序卸载 `iwlmvm → iwldvm → iwlwifi`，再连同 companion 模块一起装回；其它驱动走单模块逻辑。
- 只做驱动 / 服务层面的重置，不改任何网络配置、不保存密码。

## License

MIT
