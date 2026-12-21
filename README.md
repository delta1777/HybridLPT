<a id="hybridlpt"></a>
<h1 align="center">🌻 Plants vs. Zombies Hybrid 0.35 for iPhone</h1>
<p align="center"><strong>HybridLPT &nbsp;·&nbsp; 植物大战僵尸杂交版 0.35 &nbsp;·&nbsp; 非官方 iOS 移植版</strong></p>

<p align="center">
  <img alt="Godot 4.8" src="https://img.shields.io/badge/Godot-4.8-3977ac?style=for-the-badge&amp;logo=godotengine&amp;logoColor=white">
  <img alt="iOS 16.0 or later" src="https://img.shields.io/badge/Platform-iOS%2016.0%2B-007aff?style=for-the-badge&amp;logo=apple&amp;logoColor=white">
  <br>
  <img alt="LocalPose v3" src="https://img.shields.io/badge/LocalPose-v3-e37016?style=for-the-badge">
  <img alt=".NET 10 NativeAOT" src="https://img.shields.io/badge/.NET%2010-NativeAOT-7945bd?style=for-the-badge">
  <img alt="Unsigned IPA" src="https://img.shields.io/badge/IPA-Unsigned-087f83?style=for-the-badge">
</p>

<p align="center">
  <a href="https://github.com/delta1777/HybridLPT/releases/latest"><strong>📦 Get the IPA</strong></a> &nbsp;·&nbsp;
  <a href="#install-with-feather">📲 Installation</a> &nbsp;·&nbsp;
  <a href="#what-localpose-changes">🌱 Sprite fixes</a> &nbsp;·&nbsp;
  <a href="#build-files-and-credits">🛠️ Build &amp; credits</a> &nbsp;·&nbsp;
  <a href="#zh-cn">🇨🇳 简体中文</a>
</p>

---

HybridLPT is an unofficial native iPhone port of Plants vs. Zombies Hybrid Edition.

## Install

1. Download the file ending in `.ipa` from [Releases](https://github.com/delta1777/HybridLPT/releases). The source archives contain the build project.
2. Import the IPA into your signer
3. Sign the app and its embedded `PlantsVsZombies.framework`, then install it.

When updating, back up your saves and keep the same signing identity and bundle ID.
> [!NOTE]
> The package passed checks for 62,482 animation frames and 4,249 textures. The full v3 build still needs on-device testing. Large waves may put more load on the CPU.

## Build files and credits

The [manual workflow](.github/workflows/ios.yml) builds an unsigned iOS app on macOS. Its `Native.zip` is an intermediate build. The game resource pack and LocalPose changes were added separately for the release. The repository alone cannot reproduce the full IPA.

The original game and assets belong to their respective creators. This is an independent community port inspired by [liiilhhh02/pvz_trans](https://github.com/liiilhhh02/pvz_trans/tree/6d316b4024286f6ae443489e42eba9748d092bff/ios).

---

<a id="zh-cn"></a>

<h2 align="center">🌻 HybridLPT 简体中文说明</h2>

**植物大战僵尸杂交版 0.35 · 非官方 iPhone 移植版** · iOS 16.0 及以上 · ARM64

[下载未签名的 IPA](https://github.com/delta1777/HybridLPT/releases/latest) · [English](#hybridlpt)

本移植版采用 Godot 4.8 和 .NET 10 NativeAOT，在 iPhone 上原生运行。游戏保留原有的中文界面，项目说明和发布说明提供英文与简体中文两个版本。

## 使用

1. 在[发布页面](https://github.com/delta1777/HybridLPT/releases)下载扩展名为 `.ipa` 的文件。源码压缩包中只有构建工程。
2. 将 IPA 导入 Signer，选择适用于当前设备的有效签名证书和描述文件。
3. 为应用及其内嵌的 `PlantsVsZombies.framework` 签名，然后安装。

更新前请备份存档，并沿用相同的签名身份和应用标识符。
> [!NOTE]
> 已检查安装包中的 62,482 帧动画和 4,249 张纹理。完整的 v3 版本仍需真机验证。大量僵尸同时出现时，CPU 负载可能上升。

## 构建文件与致谢

[手动构建流程](.github/workflows/ios.yml)在 macOS 上生成未签名的 iOS 应用。`Native.zip` 为中间产物。正式发布的 IPA 另行加入了游戏资源包和 LocalPose 修复，仅凭本仓库中的文件无法生成完整的 IPA。

原游戏及素材的权利归各自的创作者所有。本项目为独立的社区移植项目，移植方案参考了 [liiilhhh02/pvz_trans](https://github.com/liiilhhh02/pvz_trans/tree/6d316b4024286f6ae443489e42eba9748d092bff/ios)。
