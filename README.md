# AMPADS-iOS

用于通过 **GitHub 私有仓库 + Release 压缩包** 分发 `AMPADS` 聚合广告 SDK（含 ASNP / BZ / FG / GDT / GM / KS / PTG / UBiX 与 BUTTSDKFramework），避免主工程仓库触发 Git 单文件 100 MB 限制。

## 本地目录结构

- `AMPADS.podspec`：CocoaPods 规范（包含 34 个 `.xcframework`、4 个 `.bundle`、`ttplayer.metallib` 与 TTSDK 辅助源码/头文件）。
- `scripts/package_ampads.sh`：非破坏性打包脚本（输出 `dist/AMPADS-<version>.zip`，排除 `.DS_Store`，不改动源目录）。
- `.gitignore`：忽略 `dist/` 与 `*.zip`，防止压缩包被误提交。

## 打包命令

```bash
chmod +x scripts/package_ampads.sh
./scripts/package_ampads.sh 1.0.0
```

默认读取 `../poseidonForecast/PFAFoundation/Framework/AMPADS`，也可传入自定义源目录作为第二个参数：

```bash
./scripts/package_ampads.sh 1.0.0 /path/to/AMPADS
```

## 验证状态说明

### 已完成（本地静态 / 语法 / 压缩包检查）
- `ruby -c AMPADS.podspec` 与 `pod ipc spec AMPADS.podspec`：语法及 Podspec JSON 解析通过。
- `bash -n scripts/package_ampads.sh`：脚本语法通过。
- 声明路径全量核对：34 个 `.xcframework`、4 个 `.bundle`、`ttplayer.metallib` 与 39 个源码/头文件均与本地 `AMPADS` 目录匹配。
- `dist/AMPADS-1.0.0.zip`（321 MB）：已生成并通过 `unzip -tq` 完整性校验。

### 尚未执行 / 待验证
- **私有 GitHub Release 下载认证**：尚未做端到端验证（不同 CocoaPods/curl 下载路径下仅配 `~/.netrc` 是否可用未经实测，可能需要使用 GitHub API asset 下载或改用对象存储 URL）。
- **`pod install` 集成验证**：尚未在真实仓库 URL 上执行 `pod install` / `pod spec lint`。
- **真机与模拟器构建验证**：尚未将主工程切换到该 Pod 后执行 `xcodebuild` 编译与运行时验证。

## 架构兼容性核实记录

- 主工程 `project.pbxproj` 的 `Debug` 配置已存在：
  `"EXCLUDED_ARCHS[sdk=iphonesimulator*]" = "arm64 x86_64";`
- `AMPADS` 中有 **13 个 `.xcframework` 不含 `arm64` 模拟器切片**（仅含 `x86_64` 模拟器切片）：
  - `GDTMobSDK.xcframework`（`ios-x86_64-simulator`）
  - `Tquic.xcframework`（`ios-i386_x86_64-simulator`）
  - 全部 11 个 `TTSDK`/`Volc`/`TTFFmpeg` xcframework（`ios-x86_64-simulator`）
- 因此 `AMPADS.podspec` **不再**设置或清空 `EXCLUDED_ARCHS[sdk=iphonesimulator*]`，避免覆盖主工程既有配置。

## 待确认项（正式发布前）

1. **仓库名与版本号**：`AMPADS.podspec` 中的 `homepage`、`source` URL 与 `version` 目前使用占位值 `FonChY/AMPADS-iOS` 和 `1.0.0`。
2. **Release 下载认证方案**：若使用私有仓库 GitHub Release，需在真实环境端到端验证下载认证；或者改用对象存储直链/签名链接。
3. **是否需要保留多架构模拟器切片**：如后续仅关注减小包体，可评估是否剔除 `x86_64` / `armv7` 等历史切片；当前脚本完整保留所有原始切片。
4. **接入主工程 Podfile**：正式上传 Release 并完成下载验证后，在主工程 `Podfile` 添加：
   ```ruby
   pod 'AMPADS', :git => 'https://github.com/FonChY/AMPADS-iOS.git', :tag => 'v1.0.0'
   ```
   并同步移除 `poseidonForecast.xcodeproj` 中对本地 `AMPADS/` 文件的直接引用（避免重复符号/重复 Embed）。
