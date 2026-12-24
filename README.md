# AGY 监测面板 — 五境观测录主题包 (`five-realms` v1.1.0)

本仓库是 **[agy-telemetry-monitor](https://github.com/ultraman-xiaoxin/agy-telemetry-monitor)** 的独立可选 UI 主题扩展包（DLC），可按需安装至 `${PLUGIN_DATA}/themes/`，不占用主仓库与基础安装包体积。

---

## v1.1.0 变更说明

- **提示词缓存命中率与费用节省估算（对齐主插件 `v2.8.1`）**：
  - **01 总览 · 晨光茶室**：指标区升级为 6 项数据网格，新增「**缓存命中率（%）**」与「**生成速率（`tok/s`）**」；顶部栏新增当前焦点会话的**实时模型徽章**（例如 `Gemini 4 Neon (High)`、`Gemini Helium (High)`）。
  - **02 调用与进程 · 月下协奏**：每条调用记录副标题同步展示单轮**缓存命中率（%）**、输出速率（`tok/s`）及工具名称。
  - **04 模型参考费用 · 月门账阁**：主力模型明细显示各模型**缓存命中率与按官方 API 公开单价差额估算的节省金额**，并在汇总区新增「**缓存估算节省**」行（支持 `USD ↔ CNY` 同步换算，标注非官方账单）。
  - **详细监测与配置抽屉**：总览新增「缓存命中率」KPI 卡片与顶栏实时模型徽章；实时调用流新增「缓存命中」「速率」列；模型费用表新增「缓存命中 / 节省」列；旧版后端进程未重启时显示重载提示。
- **前端首屏缓存与按需渲染优化**：
  - 使用 `localStorage` 实现 Stale-While-Revalidate 快照缓存，减少打开面板时的首屏等待时间；「详细监测与配置」抽屉默认折叠时跳过隐藏标签页 DOM 构建，仅在展开或切换标签页时按需渲染。

---

## 主题特性

- **五个独立视图场景**：将「总览、调用与进程、活动热力图、模型参考费用、免 TUN 代理」五个监测视图融入五境美术场景，支持方向感知转场与「隐藏面板」背景浏览模式。
- **按需懒加载媒体架构**：将原内联在 HTML 中的约 79 MiB 资源拆分为独立 `.webp` 静态图像与按场景按需加载的 `.webm` 背景视频，`index.html` 体积约 **27 KB**。
- **2.5D WebGL 动效与窄侧栏自适应**：宽屏展示动态背景与半透明数据面板，窄侧栏自动切换为上方立绘 + 下方数据布局，提供「减少动态」无障碍控制与「详细监测与配置」展开抽屉。
- **默认主题双向切换**：安装后可在主面板侧边栏「界面皮肤」切换至本主题，并可通过顶部「**切换默认主题**」按钮返回 Crisp Bento 面板。
- **本地只读合规**：零外链 CDN、零遥测上传、零客户端文件修改。

---

## 五境场景与实机效果预览

### 01 总览 · 晨光茶室 (`Morning Tea`)

> 「将今天的工作，慢慢展开」—— 展示当前实时模型、Token 总量、提示词缓存命中率、生成速率（`tok/s`）、调用次数、参考费用、活跃进程及每日趋势微图。

![01 总览 · 晨光茶室](./docs/images/scene-01-morning-tea.png)

---

### 02 调用与进程 · 月下协奏 (`Nocturne`)

> 「每次响应，皆有回声」—— 呈现最新 AI 模型调用轨迹（含动态格式化模型名、单轮缓存命中率、`tok/s` 与工具调用）及本地进程内存占用。

![02 调用与进程 · 月下协奏](./docs/images/scene-02-nocturne.png)

---

### 03 活动热力图 · 潮汐庭院 (`Tidal Garden`)

> 「让日常留下涟漪」—— 展示近 84 天活跃天数、当前连续活跃与每日请求/Token 热力分布。

![03 活动热力图 · 潮汐庭院](./docs/images/scene-03-tidal-garden.png)

---

### 04 模型参考费用 · 月门账阁 (`Moon Gate`)

> 「一笔一划，皆有来处」—— 呈现官方 API 等效参考估算费用、缓存估算节省金额、`USD ↔ CNY` 切换及主力模型缓存命中率与消费明细。

![04 模型参考费用 · 月门账阁](./docs/images/scene-04-moon-gate.png)

---

### 05 免 TUN 代理 · 银白结界 (`Silver Ward`)

> 「让连接有序通行」—— 呈现免 TUN 代理开关、回环地址保护状态、本地端口状态与连通性测试。

![05 免 TUN 代理 · 银白结界](./docs/images/scene-05-silver-ward.png)

---

## 安装方式（按需可选，不影响主项目体积）

> 前置要求：已安装 **[agy-telemetry-monitor](https://github.com/ultraman-xiaoxin/agy-telemetry-monitor)** 主插件。

### Windows (PowerShell)

```powershell
git clone https://github.com/ultraman-xiaoxin/agy-telemetry-theme-five-realms.git
cd agy-telemetry-theme-five-realms
.\scripts\install-theme.ps1
```

### macOS / Linux

```bash
git clone https://github.com/ultraman-xiaoxin/agy-telemetry-theme-five-realms.git
cd agy-telemetry-theme-five-realms
bash ./scripts/install-theme.sh
```

安装脚本会将主题包复制至：
`~/.gemini/antigravity/plugin_data/agy-telemetry-monitor/themes/five-realms/`

### 切换使用

1. 安装后，在 AGY 监测面板侧边栏底部「**界面皮肤**」点击刷新图标（或重新打开面板），点击 **五境观测录** 即可切换。
2. 如需切回默认 Bento 面板，点击顶部工具栏中的 **切换默认主题** 按钮即可恢复。

---

## 卸载恢复默认

卸载主题包后，监测面板会自动回退至默认 Crisp Bento 主题：

```powershell
# Windows
.\scripts\uninstall-theme.ps1
```

```bash
# macOS / Linux
bash ./scripts/uninstall-theme.sh
```

---

## 致谢与协议

- 主题界面设计与美术资源原案由 **[sphnix-lab](https://github.com/sphnix-lab)** 贡献。
- 基于 [MIT License](./LICENSE) 开源。
