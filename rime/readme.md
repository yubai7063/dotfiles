# Rime（鼠须管 Squirrel）配置说明

本目录为 macOS [鼠须管（Squirrel）](https://rime.im/) 输入法配置（通过 GNU Stow 软链至 `~/Library/Rime`），基于 [雾凇拼音（iDvel/rime-ice）](https://github.com/iDvel/rime-ice)，采用 **公开配置存 dotfiles + 隐私词库与动态词频存 iCloud Drive** 的分离架构，并附带 `launchd` 定时更新与同步任务。

## 包含内容

采用 **上游 submodule + 个人补丁** 双 Stow 包结构，两者叠加软链至 `~/Library/Rime/`，互不污染：

- `../rime-ice/Library/Rime/`：Git submodule（指向 `iDvel/rime-ice`），通过 `../rime-ice/.stow-local-ignore` 自动忽略 `.git`、`.github`、`AGENTS.md`、`README.md`、`build`
- `Library/Rime/`：仅存放个人补丁与聚合词库入口（软链至 `~/Library/Rime/`）
- `.local/bin/update-rime-ice`：手动 / 定时更新 `rime-ice` submodule 脚本（软链至 `~/.local/bin/update-rime-ice`）
- `.local/bin/sync-rime`：手动 / 定时将本地词频同步至 iCloud Drive 脚本（软链至 `~/.local/bin/sync-rime`）
- `Library/LaunchAgents/com.iris.rime-ice-update.plist`：每周日 10:00 自动更新 `rime-ice`（软链至 `~/Library/LaunchAgents/`）
- `Library/LaunchAgents/com.iris.rime-sync.plist`：每天 21:00 自动同步用户词频至 iCloud（软链至 `~/Library/LaunchAgents/`）

## 外部依赖

| 依赖 | 命令 / 安装方式 | 说明 |
| :--- | :--- | :--- |
| **Squirrel（鼠须管）** | `brew install --cask squirrel-app` | macOS Rime 输入法引擎（仅 macOS，已加入根目录 `Brewfile`） |
| **Git** | `git` | 拉取与更新 `iDvel/rime-ice` submodule |
| **GNU Stow** | `stow` | 叠加软链 `rime-ice` 与 `rime` 两个包 |

## 应用配置与启用定时任务

```bash
# 确保目标目录存在（避免 Stow 整目录软链，导致运行时数据写入仓库）
mkdir -p "$HOME/Library/Rime" "$HOME/Library/LaunchAgents" "$HOME/.local/bin"

# 初始化 rime-ice submodule（若运行 ./install.sh 会自动执行）
git submodule update --init --depth=1 rime-ice/Library/Rime

# 在仓库根目录软链 rime-ice 与 rime 配置
stow -v -t "$HOME" --ignore='(?i)^readme\.md$' rime-ice rime

# 若已开启 iCloud Drive，软链个人词库与私有短语
ln -sf "$HOME/Library/Mobile Documents/com~apple~CloudDocs/Rime/yubai.dict.yaml" "$HOME/Library/Rime/yubai.dict.yaml"
ln -sf "$HOME/Library/Mobile Documents/com~apple~CloudDocs/Rime/yubai_phrases.txt" "$HOME/Library/Rime/yubai_phrases.txt"

# 触发鼠须管重新部署
"/Library/Input Methods/Squirrel.app/Contents/MacOS/Squirrel" --reload

# 加载定时任务（休眠唤醒后均会自动补跑）
launchctl bootstrap "gui/$(id -u)" "$HOME/Library/LaunchAgents/com.iris.rime-ice-update.plist"
launchctl bootstrap "gui/$(id -u)" "$HOME/Library/LaunchAgents/com.iris.rime-sync.plist"
```

## 个人词库与 iCloud 同步（隐私数据不进 Git）

所有个人隐私数据均存放在 iCloud Drive 的 `Rime` 目录（`~/Library/Mobile Documents/com~apple~CloudDocs/Rime/`）：

```text
iCloud Drive/Rime/
├── sync/                  # Rime 官方 sync_dir：存放各设备的 *.userdb.txt 词频与自造词快照
├── yubai.dict.yaml        # 个人词库（标准拼音词条，参与正常组词与动态调频）
└── yubai_phrases.txt      # 私有快捷短语（任意英文短码，如邮箱/手机号/地址）
```

### 1. 添加个人词条与快捷短语
- **标准中文/拼音词条**：编辑 `~/Library/Mobile Documents/com~apple~CloudDocs/Rime/yubai.dict.yaml`（每行 `词条<Tab>拼音<Tab>权重`，列之间必须用 **Tab**），通过 `rime_ice_custom.dict.yaml` + `rime_ice.custom.yaml` 挂载。
- **任意短码快捷短语**：编辑 `~/Library/Mobile Documents/com~apple~CloudDocs/Rime/yubai_phrases.txt`（每行 `内容<Tab>短码<Tab>权重`，列之间必须用 **Tab**，头部注释后不能再写注释），通过独立翻译器 `table_translator@yubai_phrase`（权重 100）挂载。

修改保存后执行重新部署生效：

```bash
"/Library/Input Methods/Squirrel.app/Contents/MacOS/Squirrel" --reload
```

### 2. 配置与触发用户词频同步
本地 `~/Library/Rime/installation.yaml`（已被 `.gitignore` 忽略，不提交到 Git）中配置设备 ID 与 iCloud 同步目录：

```yaml
installation_id: "macbook-iris"
sync_dir: "/Users/iris/Library/Mobile Documents/com~apple~CloudDocs/Rime/sync"
```

新设备还原时，先配置好上面两行（新设备可换不同 `installation_id`），再执行一次 `sync-rime` 或点击菜单栏「同步用户数据」，Rime 会自动把 `iCloud Drive/Rime/sync/` 下其他设备的 `*.userdb.txt` 词频快照合并回本机。

## 手动更新、同步与日志

```bash
# 检查并更新 rime-ice 上游（加 --force 强制重新同步）
update-rime-ice
update-rime-ice --force

# 手动触发一次用户词频同步到 iCloud
sync-rime

# 查看日志
cat ~/Library/Logs/rime-ice-update.log
cat ~/Library/Logs/rime-sync.log

# 如需停用定时任务
launchctl bootout "gui/$(id -u)/com.iris.rime-ice-update"
launchctl bootout "gui/$(id -u)/com.iris.rime-sync"
```

更新上游通过 `git submodule update --remote` 完成，与个人补丁完全隔离，且不会自动执行 `git commit`。

## 个人自定义配置（补丁文件）

个人修改均以补丁形式维护在 `rime/Library/Rime/` 下，`update-rime-ice` 同步上游时会自动保留，不会被覆盖或删除：

- **`squirrel.custom.yaml`（外观与交互）**：
  - 紧凑型 macOS 原生风格主题（`macos_light` / `macos_dark`），开启毛玻璃半透明（`translucency: true`），随系统浅色/深色模式自动切换
  - 竖排候选词列表（`candidate_list_layout: stacked`），字号与边距收紧（候选词 14pt、序号/注释 11pt、行距 3、圆角 8）
  - 关闭鼠须管自带的「中 / Ａ」状态提示弹窗（`show_notifications_when: never`），避免切换到系统 ABC 时闪现；字体默认系统苹方并兼容彩色 Emoji
- **`default.custom.yaml`（快捷键与输入行为）**：
  - 关闭左/右 `Shift` 键内置切换中英文（`ascii_composer/switch_key/Shift_L`、`Shift_R` 设为 `noop`），统一由系统输入源在 ABC 与鼠须管间切换
  - 候选词上下翻页改为 `[` / `]`（取消默认的 `-` / `=` 翻页，并关闭与之冲突的「以词定字」默认快捷键）
  - 新增 `recognizer/patterns/hyphen: '^[A-Za-z]+-.*'`，支持中文状态下输入带连字符的英文（如 `rime-ice`）而不打断输入
- **`rime_ice.custom.yaml` & `rime_ice_custom.dict.yaml`（个人词库、私有短语与模糊音）**：
  - 将 `translator/dictionary` 指向聚合词库 `rime_ice_custom`，显式导入上游 `cn_dicts/*`、`rime_ice` 与 iCloud 个人词库 `yubai.dict.yaml`
  - 新增独立翻译器 `table_translator@yubai_phrase`（权重 100），挂载 iCloud 私有短语表 `yubai_phrases.txt`
  - 开启前后鼻音模糊音（`an ↔ ang`、`en ↔ eng`、`in ↔ ing`，并涵盖 `ian ↔ iang`、`uan ↔ uang`）
