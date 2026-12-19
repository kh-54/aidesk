# aidesk

![aidesk](distribution/web/aidesk.svg)

2026-12-20 更新应用和安装包图标。GitHub Actions 仅允许手动启动构建。

远程协助桌面客户端。默认信令服务器 desk.16888.work:443。对方需要主动提供授权。仅向信任的人提供临时密码。

基于 [CrossDesk v1.7.13-2-20261219](https://github.com/kunkundi/crossdesk/tree/a3e9a43d6a58842789bedf31dfb639f565ee5c81)，保留原作者和贡献者的版权，遵循 GPL-3.0-only。2026-12-19 修改了桌面界面、赞助区域、产品标识、默认连接和更新入口。这是独立发行版。请手动检查本站更新。

使用 git clone --recursive 获取依赖。构建和测试命令见 .github/workflows/build.yml。macOS 采用本地签名，无开发者公证。Windows 为当前用户安装，未提供商业代码签名。

## 打包与验证

先运行 `python3 distribution/check.py`，检查界面、默认服务器和安装器配置。macOS 需要 Xcode、pkgconf 和 Xmake 3.1.1 或更高版本，按处理器选择脚本。

```sh
xmake f --target_minver=13.0 -m release --CROSSDESK_VERSION=v1.7.13-2-20261220 --USE_CUDA=false -y
xmake b -y crossdesk
bash apps/desktop/scripts/macos/pkg_arm64.sh v1.7.13-2-20261220
```

Intel Mac 使用 pkg_x64.sh。Windows 在原生 PowerShell 中构建，使用 Visual Studio 2022、Xmake 和 NSIS。按工作流的 Stage Windows 步骤复制所需文件，并将主程序命名为 aidesk.exe。在干净的 Windows 测试环境内运行 distribution/windows/test.ps1 将安装到当前用户目录并读取服务器配置。安装器不注册后台服务。Windows 便携模式配置在程序目录的 data/config.ini，卸载保留数据。Mac 配置位于 ~/.cache/aidesk。

界面和资源由 Slint 构建，协议及设备授权机制沿用上游。旧版用户应核对新设备 ID。远程会话需要对方授权。上游对第三方组件的声明见应用内的开源许可。aidesk 默认信令服务独立运营，隐私说明中的上游公共服务器条款仅适用于选择该公共服务的情况。
