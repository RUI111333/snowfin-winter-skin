# 雪鲸冬装 6.5 · dsh-pet / Lysmor 双素材包

雪鲸冬装 6.5 的公开素材包：给已安装 **dsh-pet** 或 **Lysmor** 的用户使用的透明动画换肤素材。

![雪鲸冬装双形态预览](assets/preview.png)

## 下载

两个压缩包已切成 9 个分卷，全部作为 GitHub Releases 附件发布：[**v6.5 下载页**](https://github.com/RUI111333/snowfin-winter-skin/releases/tag/v6.5)。

| 素材包（合并后） | Releases 分卷附件 | 合并后大小 | 合并后 SHA-256 |
| --- | --- | ---: | --- |
| 雪鲸-dsh-pet整套冬装.zip | `snowfin-dsh-pet-winter.zip.001` – `.005`（5 卷） | 801.9 MiB | `28C013F0EC00A4531656D5C994C3837F42D751E3DBC16ABE4195F4F4C441D2C3` |
| 雪鲸-Lysmor双素材包.zip | `snowfin-lysmor-winter.zip.001` – `.004`（4 卷） | 572.9 MiB | `E229CCE853C551D9568E60C5724E060E66B861A5D9A49EB1AECF051DBD885F7C` |

**合并方法**：把同一个包的全部分卷下载到同一个文件夹，然后双击 [合并分卷.cmd](合并分卷.cmd)（或运行 [merge-parts.ps1](merge-parts.ps1)）。脚本按序号合并并用 SHA-256 校验，成功后得到原始文件名 `雪鲸-dsh-pet整套冬装.zip` / `雪鲸-Lysmor双素材包.zip`。逐卷校验值见 [SHA256SUMS.txt](SHA256SUMS.txt)。

> 分卷原因：从本机到 GitHub 的上传连接约 5 分钟会被断开，所以按 150–170 MB 分卷上传。合并后的 zip 与原始文件逐字节一致（SHA-256 见上表）。

合并后可再核对：

```powershell
certutil -hashfile .\雪鲸-dsh-pet整套冬装.zip SHA256
certutil -hashfile .\雪鲸-Lysmor双素材包.zip SHA256
```

## 包里有什么

### 雪鲸-dsh-pet整套冬装.zip

给已有的 dsh-pet 换肤。按 PC2005-cloud/dsh-pet v0.4.14 的默认角色动作名制作。

- `main-animation/webm/`：115 段透明 WebM 动作
- `compare/`、`preview/`：115 段原片对照与预览
- `原片同步对照.html`、`动作图鉴.html`：离线查看、逐帧慢放
- `换肤或还原.cmd`：备份 / 换肤 / 还原工具（需 Python 3，仅标准库，无需联网）
- `先看这里.txt`：完整说明

### 雪鲸-Lysmor双素材包.zip

给 Lysmor 的视频通话 Live2D 模型和桌宠形象，与 dsh-pet 包共用同一批 115 段透明动画。

- `companion_full/`：Live2D 模型（model3.json、Snowfin.moc3、图集、物理、待机动作等 7 个文件）
- `whale/`：桌宠形象（figure.js、model.json、海报、115 段 WebM，共 118 个文件）
- `放置或还原.cmd`：放置 / 还原工具（需 Python 3，仅标准库）
- `使用说明.txt`：完整说明

## 使用方法

1. 完整解压到新目录。
2. 先读包内的 `先看这里.txt`（dsh-pet 包）或 `使用说明.txt`（Lysmor 包）。
3. 完全退出正在运行的桌宠后，再运行对应的 `.cmd` 工具。工具校验文件后会先备份原名文件，可以再次运行并选还原。

## 对照图

| 毛绒发箍细节 | 三段衣服同步对照 |
| --- | --- |
| ![毛绒发箍对照](assets/headband-compare.png) | ![三段衣服同步对照](assets/costume-compare.png) |

## 来源与署名

- 动画依据用户提供的「dsh-pet-角色素材.zip」改编，原项目：[PC2005-cloud/dsh-pet @ 41adc398](https://github.com/PC2005-cloud/dsh-pet/tree/41adc398ee51c7cd966e01f8d97a906c7a363199)。
- Lysmor 参考版本：[Lingximo/Lysmor @ 37de7923](https://github.com/Lingximo/Lysmor/tree/37de7923cb6c675dcf1cbf1f6a126eac9bfc3090)。
- DeepSeek 大肥鱼女仆形象：@ZipZipPipe，https://space.bilibili.com/4168597
- 原型溟月：@上善无形，https://space.bilibili.com/4456176
- 改动：根据用户提供的雪鲸三视图重制冬装、头饰和鞋饰，并生成动作对照。

原角色及改编动画沿用 **CC BY-NC-SA 4.0**（署名、仅限非商业使用、相同方式共享）：https://creativecommons.org/licenses/by-nc-sa/4.0/deed.zh-hans
