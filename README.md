# Social Media Post Tracker
# 社媒帖子抓取与追踪工具

本项目是一个本地运行的 FastAPI 工具，用来抓取公开的 TikTok / YouTube / Facebook / Instagram 帖子数据，并在同一页面里按品牌、SKU 做归档和导出。

## 技术栈

- 后端：FastAPI + Uvicorn
- 抓取：httpx + BeautifulSoup4
- 浏览器兜底：Playwright + Chromium
- 存储：SQLite
- 前端：单文件 HTML + CSS + 原生 JavaScript
- 导出：CSV / 浏览器端 XLSX

## 支持能力

- TikTok / YouTube / Facebook / Instagram 多平台抓取
- 品牌 -> SKU -> 平台分组展示
- TikTok 历史记录和定时追踪
- 历史记录 CSV 导出
- 浏览器本地 `localStorage` 工作台状态保存

## 目录说明

- [app](C:\Users\shenh\Desktop\版本\tiktok-python-1\tiktok-python-1\app)：主应用代码
- [requirements.txt](C:\Users\shenh\Desktop\版本\tiktok-python-1\tiktok-python-1\requirements.txt)：Python 依赖
- [start_local.ps1](C:\Users\shenh\Desktop\版本\tiktok-python-1\tiktok-python-1\start_local.ps1)：项目内启动脚本
- [Start_Social_Media_Tracker.cmd](C:\Users\shenh\Desktop\版本\tiktok-python-1\Start_Social_Media_Tracker.cmd)：双击启动入口
- [Stop_Social_Media_Tracker.cmd](C:\Users\shenh\Desktop\版本\tiktok-python-1\Stop_Social_Media_Tracker.cmd)：双击停止入口
- [exe\dist\TrackerLauncher](C:\Users\shenh\Desktop\版本\tiktok-python-1\exe\dist\TrackerLauncher)：免 Python 的 EXE 版本
- [release\build_release.ps1](C:\Users\shenh\Desktop\版本\tiktok-python-1\release\build_release.ps1)：生成发布包

## 最简单的使用方式

### 方式 1：源码版

适合自己开发、修改代码、看日志。

1. 电脑安装 Python 3.12 或更高版本。
2. 双击 [Start_Social_Media_Tracker.cmd](C:\Users\shenh\Desktop\版本\tiktok-python-1\Start_Social_Media_Tracker.cmd)。
3. 第一次运行会自动：
   - 创建 `.venv`
   - 安装依赖
   - 安装 Playwright Chromium
4. 启动后访问：
   - `http://127.0.0.1:8000`
   - `http://127.0.0.1:8000/health`
5. 停止时双击 [Stop_Social_Media_Tracker.cmd](C:\Users\shenh\Desktop\版本\tiktok-python-1\Stop_Social_Media_Tracker.cmd)。

### 方式 2：EXE 版

适合直接发给别人使用，不要求对方安装 Python。

1. 打开 [exe\dist\TrackerLauncher](C:\Users\shenh\Desktop\版本\tiktok-python-1\exe\dist\TrackerLauncher)。
2. 双击 [TrackerLauncher.exe](C:\Users\shenh\Desktop\版本\tiktok-python-1\exe\dist\TrackerLauncher\TrackerLauncher.exe)。
3. 第一次运行需要联网下载 Playwright Chromium。
4. 配置文件在 [tracker_config.json](C:\Users\shenh\Desktop\版本\tiktok-python-1\exe\dist\TrackerLauncher\tracker_config.json)。

## 新电脑需要什么环境

### 源码版

- Windows
- Python 3.12+
- 网络连接
  第一次需要安装 Python 依赖和 Playwright Chromium

### EXE 版

- Windows
- 网络连接
  第一次需要下载 Playwright Chromium
- 不需要单独安装 Python

## 配置项

### 源码版

可通过环境变量控制：

- `DATA_DIR`
- `FACEBOOK_COOKIE`

### EXE 版

在 [tracker_config.json](C:\Users\shenh\Desktop\版本\tiktok-python-1\exe\dist\TrackerLauncher\tracker_config.json) 里修改：

- `host`
- `port`
- `data_dir`
- `auto_open_browser`
- `facebook_cookie`
- `playwright_browsers_dir`

## API 概览

### Common

- `GET /`
- `GET /health`
- `GET /api/image-proxy?url=...`

### TikTok

- `POST /api/tiktok/extract`
- `POST /api/tiktok/extract-batch`
- `GET /api/tiktok/history`
- `GET /api/tiktok/history.csv`
- `POST /api/tiktok/tracks`
- `GET /api/tiktok/tracks`
- `POST /api/tiktok/tracks/{job_id}/run-now`
- `POST /api/tiktok/tracks/{job_id}/stop`
- `GET /api/tiktok/tracks/{job_id}/trend`

### YouTube

- `POST /api/youtube/extract`
- `POST /api/youtube/extract-batch`
- `GET /api/youtube/history`
- `GET /api/youtube/history.csv`

### Facebook

- `POST /api/facebook/extract`
- `POST /api/facebook/extract-batch`
- `GET /api/facebook/history`
- `GET /api/facebook/history.csv`
- `GET /api/facebook/cookie-status`

### Instagram

- `POST /api/instagram/extract`
- `POST /api/instagram/extract-batch`
- `GET /api/instagram/history`
- `GET /api/instagram/history.csv`

## 生成发布包

运行：

```powershell
cd C:\Users\shenh\Desktop\版本\tiktok-python-1\release
.\build_release.ps1
```

生成结果在：

- [release\out\SocialMediaTracker-Source](C:\Users\shenh\Desktop\版本\tiktok-python-1\release\out\SocialMediaTracker-Source)
- [release\out\SocialMediaTracker-EXE](C:\Users\shenh\Desktop\版本\tiktok-python-1\release\out\SocialMediaTracker-EXE)
- [release\out\SocialMediaTracker-Source.zip](C:\Users\shenh\Desktop\版本\tiktok-python-1\release\out\SocialMediaTracker-Source.zip)
- [release\out\SocialMediaTracker-EXE.zip](C:\Users\shenh\Desktop\版本\tiktok-python-1\release\out\SocialMediaTracker-EXE.zip)

## 说明

- 本项目面向公开页面数据，不保证所有平台字段都完整返回。
- Facebook / TikTok 受平台风控影响更大，部分链接可能失败或变慢。
- 前端工作台状态保存在浏览器 `localStorage`。
- 仅供学习与研究使用，使用前请遵守平台条款和当地法律。
