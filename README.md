# AGY 监测面板 — 五境观测录主题包 (`five-realms`)

本仓库是 **[agy-telemetry-monitor](https://github.com/ultraman-xiaoxin/agy-telemetry-monitor)** 的**独立可选 UI 主题扩展包（DLC）**，由原 `feat/five-realms-ui` 前端拆包重构而来，可按需选择性安装至 `${PLUGIN_DATA}/themes/`，**不占用主仓库与基础安装包体积**。

---

## 主题特性

- **五大独立沉浸场景**：将「总览、调用与进程、活动热力图、模型参考费用、免 TUN 代理」五大核心监测页面融入五境美术场景，支持方向感知转场与「隐藏面板」背景欣赏模式。
- **按需懒加载媒体架构**：将原内联在 HTML 中的约 79 MiB 资源拆分为独立 `.webp` 立绘与按场景按需加载的 `.webm` 宽屏循环背景视频，使 `index.html` 体积由 ~79.35 MiB 精简至约 **26 KB**。
- **2.5D WebGL 动效 & 窄侧栏自适应**：宽屏展示完整动态背景与半透明数据面板，窄侧栏自动切换为上方立绘 + 下方数据布局，并支持「减少动态」无障碍控制与「详细监测与配置」展开抽屉。
- **一键自然渐变切换**：安装后可在主面板侧边栏「界面皮肤」一键切换至本主题，并可随时通过顶部「**切换默认主题**」按钮伴随全屏渐变幕布丝滑返回原版 Crisp Bento 面板。
- **100% 本地闭环合规**：零外链 CDN、零遥测上传、零客户端文件修改。

---

## 五境场景与实机效果预览

### 01 总览 · 晨光茶室 (`Morning Tea`)

> 「将今天的工作，慢慢展开」—— 暖阳茶雾映照跨会话 Token 总量、调用次数、参考费用、活跃进程及每日趋势微图。

![01 总览 · 晨光茶室](./docs/images/scene-01-morning-tea.png)

---

### 02 调用与进程 · 月下协奏 (`Nocturne`)

> 「每次响应，皆有回声」—— 深邃夜幕下以五线谱音符动态呈现最新 AI 模型调用轨迹、工具使用与本地进程内存占用。

![02 调用与进程 · 月下协奏](./docs/images/scene-02-nocturne.png)

---

### 03 活动热力图 · 潮汐庭院 (`Tidal Garden`)

> 「让日常留下涟漪」—— 清澈水波纹界面中展示近 84 天活跃天数、当前连续活跃与每日请求/Token 热力分布。

![03 活动热力图 · 潮汐庭院](./docs/images/scene-03-tidal-garden.png)

---

### 04 模型参考费用 · 月门账阁 (`Moon Gate`)

> 「一笔一划，皆有来处」—— 账阁青花韵味卡片呈现官方 API 等效参考估算费用、USD/CNY 一键切换及主力模型消费明细。

![04 模型参考费用 · 月门账阁](./docs/images/scene-04-moon-gate.png)

---

### 05 免 TUN 代理 · 银白结界 (`Silver Ward`)

> 「让连接有序通行」—— 银白星环结界呈现免 TUN 代理一键开关、回环冲突保护状态、本地端口状态与连通性测试。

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

1. 安装后，在 AGY 监测面板侧边栏底部「**界面皮肤**」点击刷新图标（或重新打开面板），点击 **五境观测录** 即可伴随自然渐变过渡效果一键切换。
2. 如需切回原版极简 Bento 面板，只需点击顶部工具栏中的 **切换默认主题** 按钮即可丝滑恢复。

---

## 卸载恢复默认

卸载主题包后，监测面板会自动无感回退至默认 Crisp Bento 主题：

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
