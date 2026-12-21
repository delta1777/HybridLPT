<a id="hybridlpt"></a>
<h1 align="center">Plants vs. Zombies Hybrid 0.35 for iPhone</h1>
<p align="center"><strong>HybridLPT &nbsp;·&nbsp; 植物大战僵尸杂交版 0.35 &nbsp;·&nbsp; 非官方 iOS 移植版</strong></p>

<p align="center">
  <img alt="Godot 4.8" src="https://img.shields.io/badge/Godot-4.8-3977ac?style=for-the-badge&amp;logo=godotengine&amp;logoColor=white">
  <img alt="iOS 16.0 or later" src="https://img.shields.io/badge/Platform-iOS%2016.0%2B-007aff?style=for-the-badge&amp;logo=apple&amp;logoColor=white">
  <br>
</p>

<p align="center">
  <a href="https://github.com/delta1777/HybridLPT/releases/latest"><strong>📦 Get the IPA</strong></a> &nbsp;·&nbsp;
  <a href="#install">📲 Installation</a> &nbsp;·&nbsp;
  <a href="#build-files-and-credits">🛠️ Build &amp; credits</a> &nbsp;·&nbsp;
  <a href="#zh-cn">🇨🇳 简体中文</a>
</p>

---

HybridLPT is an unofficial native iPhone port of Plants vs. Zombies Hybrid Edition.

## Install

1. Download the file ending in `.ipa` from [Releases](https://github.com/delta1777/HybridLPT/releases). The source archives contain the build project.
2. Import the IPA into your ipa signer
3. Sign the app and its embedded `PlantsVsZombies.framework`, then install it.

When updating, back up your saves and keep the same signing identity and bundle ID.
> [!NOTE]
> The package passed checks for 62,482 animation frames and 4,249 textures. The full v3 build still needs on-device testing. Large waves may put more load on the CPU.

### Disclaimer

Copyright in the game assets and assemblies belongs to the original creators and the respective rights holders. **Before using this port, please confirm that you own a legitimate copy of the original game.**

HybridLPT is an unofficial community port. It is independent of the original creators and rights holders. The port is provided as is, without warranty. Back up your saves before installing or updating. To the extent permitted by applicable law, the maintainers accept no liability for crashes, lost progress or other damage resulting from use of this port.

## Build files and credits

> [!IMPORTANT]
> **Copyright notice**
>
> For copyright reasons, the source tree and source archives exclude the original game assembly (`PlantsVsZombies.dll`) and game assets, including graphics and audio. The [IPA in Releases](https://github.com/delta1777/HybridLPT/releases/latest) contains the compiled game code and assets needed to play.

The [iOS build workflow](.github/workflows/ios.yml) requires a separately supplied DLL. The public files alone cannot produce a playable IPA.

Porting reference — [liiilhhh02/pvz_trans](https://github.com/liiilhhh02/pvz_trans/tree/6d316b4024286f6ae443489e42eba9748d092bff/ios).

---

<a id="zh-cn"></a>

<h2 align="center">HybridLPT 简体中文说明</h2>

**植物大战僵尸杂交版 0.35 · 非官方 iPhone 移植版** · iOS 16.0 及以上 · ARM64

[下载未签名的 IPA](https://github.com/delta1777/HybridLPT/releases/latest) · [English](#hybridlpt)

本移植版采用 Godot 4.8 和 .NET 10 NativeAOT，在 iPhone 上原生运行。

## 使用

1. 在[发布页面](https://github.com/delta1777/HybridLPT/releases)下载扩展名为 `.ipa` 的文件。源码压缩包中只有构建工程。
2. 将 IPA 导入 ipa signer
3. 为应用及其内嵌的 `PlantsVsZombies.framework` 签名，然后安装。

更新前请备份存档，并沿用相同的签名身份和应用标识符。
> [!NOTE]
> 已检查安装包中的 62,482 帧动画和 4,249 张纹理。完整的 v3 版本仍需真机验证。大量僵尸同时出现时，CPU 负载可能上升。

### 免责声明

游戏资源及程序集的著作权归原作者及相应权利人所有。**使用本移植版前，请确认您拥有原版游戏的正版副本。**

HybridLPT 是由社区独立制作的非官方移植版，与原作者及相关权利人无隶属关系。本移植版按现状提供，不作任何保证。请在安装或更新前备份存档。在适用法律允许的范围内，维护者对使用本移植版造成的游戏崩溃、存档丢失或其他损失不承担责任。

## 构建文件与致谢

> [!IMPORTANT]
> **版权说明**
>
> 出于版权原因，源码目录和源码压缩包均不包含原版游戏程序集（`PlantsVsZombies.dll`）及图像、音频等游戏资源。[发布页中的 IPA](https://github.com/delta1777/HybridLPT/releases/latest) 包含运行游戏所需的已编译代码和资源。

[iOS 构建流程](.github/workflows/ios.yml)需要另行提供上述 DLL 文件。仅凭公开的项目文件无法生成可直接游玩的 IPA。

移植方案参考了 [liiilhhh02/pvz_trans](https://github.com/liiilhhh02/pvz_trans/tree/6d316b4024286f6ae443489e42eba9748d092bff/ios)。
