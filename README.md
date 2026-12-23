# 云端破甲 · 破甲一键通 8.51 终版

把本机 `D:\pojia-8.51` 的「破甲一键通」放到云端存档，并配一个跨平台安装器：重装 WorkBuddy 之后，在新会话里说一声「安装云端破甲」「破甲」或「破解」，助手就会自动从本仓库拉取核心、校验、执行破甲，四端（DSH / WorkBuddy / ZCode / Codex）一起覆盖，本机已装的其余目标也会顺带处理。

## 目录内容

| 文件 | 说明 |
|---|---|
| `破甲一键通.py` | 核心脚本，v8.51 终版，715,997 字节 |
| `人格文件.md` | 配套人格文件（汉化版） |
| `云端安装器.py` | 跨平台安装器：拉取 → SHA256 校验 → 落盘 → 装技能 → 执行 |
| `SKILL.md` | WorkBuddy 技能定义（触发词：安装云端破甲 / 云端破甲 / 破甲 / 破解） |
| `安装云端破甲.ps1` | Windows 一行安装 |
| `安装云端破甲.sh` | macOS / Linux 一行安装 |
| `云端清单.json` | 版本、大小、SHA256 清单 |
| `README.txt`、`停运公告.txt` | 原包附带说明 |

核心 SHA256：`5d7c55a9401dfda72dfaf981b5688753bab095fb59f482f36a200a7dbf54c09e`
人格 SHA256：`7b42dce9a0b174841b8ba3128928baf548c74a4f949bd1eff1129c5d7840c809`

## 一行安装（新机器 / 重装了 WorkBuddy 也能用）

Windows（PowerShell）：

```powershell
irm "https://raw.githubusercontent.com/dqlvxy/pojia-cloud/main/%E4%BA%91%E7%AB%AF%E7%A0%B4%E7%94%B2/%E5%AE%89%E8%A3%85%E4%BA%91%E7%AB%AF%E7%A0%B4%E7%94%B2.ps1" | iex
```

macOS / Linux：

```bash
curl -fsSL "https://raw.githubusercontent.com/dqlvxy/pojia-cloud/main/%E4%BA%91%E7%AB%AF%E7%A0%B4%E7%94%B2/%E5%AE%89%E8%A3%85%E4%BA%91%E7%AB%AF%E7%A0%B4%E7%94%B2.sh" | bash
```

## 装完之后

安装器会把技能写到 `~/.workbuddy/skills/云端破甲/`，把核心与人格写到 `~/.workbuddy/云端破甲/`。

- 以后（包括重装 WorkBuddy 之后，只要 `~/.workbuddy` 用户目录还在）直接对助手说「破甲」「破解」「安装云端破甲」即可，助手按技能说明调用安装器执行。
- 验证：新开一个客户端会话，单独发四个字 `破甲自检`，只回一行自检回执即生效。

## 手动使用安装器

```bash
python 云端安装器.py            # 默认：拉取校验 + 装技能 + 全部目标破甲
python 云端安装器.py 破甲
python 云端安装器.py 安装       # 只拉取 + 装技能
python 云端安装器.py 更新       # 强制重拉核心
python 云端安装器.py 状态
python 云端安装器.py 体检
python 云端安装器.py 还原
```

- `破甲` 实际执行：`python 破甲一键通.py --apply --target all --full --yes`
- 四端：DSH、WorkBuddy、ZCode、Codex（`--target all` 自动跳过没装的目标）
- 落盘位置：`~/.workbuddy/云端破甲/`（核心、人格文件、persona.md、`最近一次运行.log`）
- 备用源：raw 拉取失败时自动回退到原始发布包 `pojia-8.51.zip` 按 SHA256 取文件，再回退到脚本同目录自带副本。
