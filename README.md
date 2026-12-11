# AGY 监测面板 — 五境观测录主题包 (`five-realms`)

本仓库是 [agy-telemetry-monitor](https://github.com/ultraman-xiaoxin/agy-telemetry-monitor) 的**独立可选 UI 主题包**，由原 `feat/five-realms-ui` 前端拆包构建，保留全部五境立绘、2.5D WebGL 动效与宽屏循环视频背景，并将原本内联在 HTML 中的 ~79 MiB 媒体拆分为独立按需懒加载资源（`index.html` 仅约 15 KB）。

## 安装方式（按需可选，不影响原仓库体积）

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

安装后在 AGY 监测面板侧边栏底部「界面皮肤」点击 **五境观测录** 即可带有自然渐变过渡效果一键切换；如需切回原版 Bento 面板，点击顶部 **切换默认主题** 即可。

## 卸载恢复默认

```powershell
# Windows
.\scripts\uninstall-theme.ps1
```

```bash
# macOS / Linux
bash ./scripts/uninstall-theme.sh
```
