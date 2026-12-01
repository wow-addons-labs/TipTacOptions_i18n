# TipTacOptions_i18n

为 TipTac 的 `TipTacOptions` 设置界面提供简体中文本地化，同时支持官方 [TipTac Reborn](https://github.com/frozn/TipTac) 与 [TipTac Forever](https://www.curseforge.com/wow/addons/tiptac-forever)。

- 不修改 TipTac 的任何文件，运行时覆盖翻译选项标签、悬停说明、下拉选项、布局/配置界面和弹窗。
- 进入游戏后自动生效。
- `/ttzh missing` 打印尚未翻译的字符串，方便补充词条。
- `/ttzh status` 打印本地化状态（是否找到 TipTacOptions、按钮文案、错误数），用于排查。

## 安装

需要先安装 `TipTac` 和 `TipTacOptions`（本插件的 TOC 已声明依赖）。

把 `TipTacOptions_i18n` 文件夹放进 `Interface/AddOns`，然后 `/reload`。

## 自动发布包

仓库的 Releases 有两条互不影响的发布线，各自使用独立的标签：

| 发布线 | 上游 | 标签 | 触发方式 |
| --- | --- | --- | --- |
| 官方 TipTac Reborn | GitHub `frozn/TipTac` 最新 Release | `reborn-v<版本>` | 每天自动检查上游 + 手动触发 |
| TipTac Forever | CurseForge `tiptac-forever` 最新文件 | `forever-v<版本>` | 每天自动检查上游 + 手动触发 |

两条发布线都从上游下载基线，再把本插件的文件一起放进 `TipTacOptions_i18n` 文件夹打包：

1. Reborn：通过 GitHub API 读取 `frozn/TipTac` 的最新 Release，下载对应的 zip（优先 `*-Forever.zip`），上游文件保持原样；
2. Forever：通过 CurseForge 元数据读取 `tiptac-forever` 的最新文件并下载，上游文件保持原样；
3. 输出 `TipTac-Reborn-<版本>-zhCN.zip` 或 `TipTac-Forever-<版本>-zhCN.zip`；
4. 以对应的 `reborn-v<版本>` / `forever-v<版本>` 标签发布到本仓库。

解压后共有 `TipTac`、`TipTacItemRef`、`TipTacOptions`、`TipTacTalents`、`TipTacOptions_i18n` 五个文件夹。

手动触发：Actions → **Bundle Reborn Release** / **Bundle Forever Release** → Run workflow。

- 默认情况：只有上游出现新版本时才打包发布，已有同版本标签会跳过。
- 勾选 `force`：即使上游版本没变也重新打包，并**覆盖**已有标签的发布资产（适合只改了本地化词条的情况）。

两条线都每天检查一次上游，新版本会自动打包发布；仓库里不缓存任何上游文件。

`TipTacOptions_i18n` 的词条同时覆盖官方 Reborn 与 Forever 两套文案，两边的设置界面都会完整显示中文。
