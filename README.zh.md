# NVTO recipes（中文说明）

用来配置 [NVTO](https://nvto.com) 租用 Mac 的脚本和智能体技能。租到的机器只有一个干净的 macOS，用这些脚本几条命令就能装好开发环境，版本由你自己选。

所有脚本都只在**你自己租的机器里**、以你的账号、在你主动运行时执行。机主和 NVTO 都不会替你安装任何东西，这些脚本也碰不到机主的 Mac。

**状态：**每个脚本都已在 NVTO 租约（macOS 27.2.1，2026 年 12 月）上从全新机器各跑过两次。遇到问题请提 Issue，附上输出和机器的 macOS 版本。

## 脚本

| 脚本 | 作用 | 前提 |
|---|---|---|
| `dev-tools.sh` | 苹果命令行工具（git、clang、make、swift）和 Homebrew，从苹果下载约 1 GB | 无 |
| `node.sh [版本]` | 用 fnm 安装指定版本的 Node.js（默认最新 LTS） | dev-tools |
| `python.sh [版本]` | 用 uv 安装指定版本的 Python | dev-tools |
| `tmux.sh` | tmux，断开连接后构建和智能体继续运行 | dev-tools |
| `coding-agents.sh [claude] [codex]` | Claude Code 和/或 OpenAI Codex CLI，登录由你自己完成 | dev-tools |
| `agent-context.sh` | 安装 `nvto-machine` 技能，让 Claude Code 和 Codex 了解这台机器：网络限制、租期结束会清除、密钥该放在哪 | 无 |

除此之外什么都不预装，每种语言都可以装你项目需要的版本。其他工具在运行 `dev-tools.sh` 之后用 `brew install` 安装。

## 用法

通过 SSH 连上租约，或在远程桌面里打开终端。然后下载脚本、看一遍、再运行：

```sh
curl -fsSLO https://raw.githubusercontent.com/nvtohq/recipes/main/recipes/dev-tools.sh
less dev-tools.sh
bash dev-tools.sh
```

想固定使用某个版本的脚本，把 `main` 换成标签或提交号。

下载走的是机主的网络，机主设了带宽上限，所以可能比数据中心慢。`dev-tools.sh` 最大，在网速快的线路上不到 2 分钟；其他几个只要几秒。

## 注意

- 租约结束时机器会被**清除**，请提前把成果推到别处。
- 机器运行时，机主能接触到硬件。请使用短期、受限的凭证；重要的文件和密钥放在 `~/Private`（NVTO Connect 解锁的加密磁盘镜像），不要放进 macOS 钥匙串。
- 你的账号用 `sudo` 不需要密码。脚本能做你账号能做的任何事，运行前请先看一遍，不管是这里的还是别人的。

## 贡献

欢迎租户和机主提交脚本和技能，请先阅读 [CONTRIBUTING.md](CONTRIBUTING.md)。每个改动合并前都会人工审核。

## 许可

[MIT](LICENSE)，可以随意复制和修改。
