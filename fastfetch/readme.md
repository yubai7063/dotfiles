# Fastfetch 配置说明

本目录为 [Fastfetch](https://github.com/fastfetch-cli/fastfetch) 配置（通过 GNU Stow 软链至 `~/.config/fastfetch/`），用于在交互式终端启动时展示自定义 Logo 与系统概览信息（MOTD）。

## 依赖说明

- **必需**：`fastfetch`（macOS 可通过 `brew install fastfetch` 安装）

## 文件说明

- [`.config/fastfetch/config.jsonc`](./.config/fastfetch/config.jsonc)：主配置文件，定义顶部自定义引言、系统信息模块（OS、Host、Uptime、Shell、Term、CPU、GPU、Memory、Disk、Battery、IP）与配色样式。
- [`.config/fastfetch/logo.ansi`](./.config/fastfetch/logo.ansi)：左侧展示的彩色 ANSI 字符画 Logo。

## 触发方式

- **自动触发**：由 [`zsh/.zshrc`](../zsh/.zshrc) 末尾的 `# Terminal MOTD` 块在打开新的交互式终端时自动调用。
- **手动运行**：在终端直接执行 `fastfetch`。
