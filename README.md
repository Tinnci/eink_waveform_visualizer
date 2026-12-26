# E-Ink Waveform Visualizer & Parser

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Linux%20%7C%20macOS-blue?style=for-the-badge)

这是一个硬核的 E-Ink 电子纸波形文件可视化与分析工具，专为开发者、驱动工程师和显示器极客设计。它能够读取、解析并动态展示用于驱动墨水屏粒子的电压序列（LUT）。

## 🌟 核心功能

- **双格式解析引擎**：支持 `PVI` (E-Ink Corp) 标准格式和 `RKF` (Rockchip) 自研格式。
- **动态波形展示**：实时绘制 16 级灰阶转换的电压脉冲（+15V, 0V, -15V），直观观察粒子“拉扯”过程。
- **光学仿真与预览**：内置 Electrophoretic Particle Model (EPM) 粒子模型，提供**虚拟像素实时预览**，模拟真实墨水响应。
- **可视化编辑器**：支持在图表中**点击交互**修改任意帧电压，设计自己的波形算法并即时验证。
- **交互式 LUT 矩阵**：16x16 的灰阶转换热力图，点击任一色块即可查看对应转换路径的电压逻辑。
- **内置 Hex Viewer**：支持二进制查看，针对波形命令字（如 `0xFF` 结束符, `0xFC` 特殊指令）进行语法高亮。
- **数据导出**：支持导出包含电压与**模拟光学亮度**的 CSV 数据，便于深入分析。
- **环境模拟**：支持多级温度区间切换和多种刷新模式（GC16, A2, DU 等）的过滤选择。
- **现代化 UI**：采用深色示波器风格设计，针对桌面端大屏显示进行响应式优化。
- **2026 工程化标准**：强制执行严格的静态分析、AI 友好的代码规范以及自动化合规检查。

## ♿ 无障碍与合规性 (Accessibility & Compliance)

本项目严格遵循 **WCAG 2.1 Level AA** 标准，作为 2026 年现代应用的出海与工业化基准：
- **色彩对比度**：全局文本与 UI 元素对比度均通过自动化审计 (> 4.5:1)。
- **触控目标**：所有交互组件确保不小于 48x48 逻辑像素（符合 2026 触控标准）。
- **语义化 (Semantics)**：深度适配屏幕阅读器（VoiceOver/TalkBack），为复杂图表提供结构化描述。
- **自动化门禁**：内置 `accessibility_test.dart` 进行持续集成检测。

## 🛠 技术深度

解析逻辑基于对瑞芯微（Rockchip）内核 EBC 驱动源码（`pvi_waveform_v8.S` 等）的逆向与还原，实现了：
- 三维 LUT 寻址：`LUT[旧灰阶][新灰阶][帧阶]`。
- 字节位域解压缩：将 2-bit 的电压指令从二进制流中完整提取。
- 校验和验证：确保波形文件的完整性。

## 🚀 快速开始

### 环境要求
- Flutter SDK (Beta channel 或 Stable >= 3.10)
- Desktop 开发环境支持 (Visual Studio with C++ workloads on Windows)

### 运行
```powershell
# 安装依赖
flutter pub get

# 运行应用 (Windows)
flutter run -d windows
```

## 📂 项目结构
- `/lib/services`: 核心解析算法与二进制协议逻辑。
- `/lib/models`: PVI/RKF 结构体定义。
- `/lib/widgets`: 自绘波形组件（CustomPainter）与 UI 元素。
- `/lib/providers`: 全局状态控制（Provider）。

## 🤝 贡献说明
如果你发现了新的波形变体（如新的 PVI 版本或特殊的 RKF 压缩算法），欢迎提交 Issue 或 PR。

## 📄 许可证
本程序采用 **[MIT + No Capture License (MITNC-1.1)](LICENSE)** 协议发布。
