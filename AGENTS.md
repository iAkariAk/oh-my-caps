# OMC 汉化项目指南

本文件面向在本仓库执行地图汉化任务的 Agent。
项目背景见 [README.md](README.md)，完整人类贡献规范见 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 项目结构

```plain
tools/   # 项目清理与配置脱敏脚本
maps/    # 翻译地图项目（每张地图一个同名子目录）
```

单张地图的项目结构已在 **MCT-SKILL** 中给出。

## 首要准备

1. 确保已经 fork 此项目并 clone 至本地磁盘。若没有，则使用`gh repo git@github.com:iAkariAk/oh-my-caps.git --clone`。
2. 确保 [MCT](https://github.com/iAkariAk/mct/tree/master/mct) 已经可用，并且版本为 CI 构建的最新版本。
3. 确保 [MCT-SKILL](https://github.com/iAkariAk/mct/tree/master/skills/mct) 已经在 Agent 环境中被加载。
4. 确保 [Nushell](https://www.nushell.sh/) 在环境中可用，执行 `use tools *` 导入项目工具。

## 新增翻译项目

使用 `mct project init -D <omc_maps_dir> --from <map_path> "<map_name>"` 初始化项目，
并根据 **MCT-SKILL** 指导填充 `mct.toml` 文件（在 `[map_info]` 中补全 `name`、`description`、`source`、`version`、`minecraft_version`、`authors`），完成地图汉化。

初始化后使用 `clarify_toml` 清理注释并脱敏配置。

## 汉化说明与注意事项

汉化流程、注意事项等按照 **MCT-SKILL** 即可。
另外，不得在 `mct.toml` 文件中写入不必要的的注释。

## GIT 提交说明

- 有关 ai 翻译的 `api_url`、`token`、`model` 配置要存储在**环境变量** `mct_api_url`、`mct_token`、`mct_model` 中，不得提交到git。
- 不要提交原始地图文件、缓存与构建成品（`src/`、`cache/`、`build/`）。
- 不要提交无关文件（比如自己写的tool脚本）。
- 不要提交有关破坏项目结构的更改。
- 提交前必须保证汉化的地图能够正常游玩，不存在排版上
- 涉及到某张地图的修改，只使用如下约束：
  - `add: <map_name>`
  - `update(<map_name>): <update_content>`
  - `remove(<map_name>): <reason>`
- 对项目本身做修改的，遵循约定式提交规范：
  - `ci:` 修改 CI 构建流程
  - `chore:` 修改构建流程或者工具配置
  - `docs:` 新增、修改文档
  - `fix:` 在代码库中修复了一个 bug
  - `feat:` 在代码库中新增了一个功能
  - `refactor`: 重构了代码库的架构
  - `style:` 修改代码的样式

## PR 提交规范

Fork 的仓库合并至原始仓库时，使用 `gh` 命令发起 PR，并遵循以下约束：

- **单一职责原则**：每个 PR 尽量只涉及单张地图的汉化。
- **PR 标题格式**：使用如下约定式提交规范：
  - `add: <map_name>`
  - `update(<map_name>): <update_content>`
  - `remove(<map_name>): <reason>`
- **PR 正文内容**：
  - **首次提交新地图**：在正文中补充该地图的名称、来源链接、简介、作者名、地图版本及适用的 Minecraft 游戏版本。
  - **后续更新汉化**：简述修改原因；若关联某个 Issue，在正文中使用 `#Issue编号`（如 `Fixes #42`）进行关联。
