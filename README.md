# GitHub Pages 部署说明

本仓库已包含 GitHub Pages 自动部署工作流：
- 文件：`.github/workflows/deploy-pages.yml`
- 触发：`push` 与 `workflow_dispatch`
- 实际部署条件：仅当推送分支是仓库默认分支时执行发布

## 一次性配置（GitHub 网页）
1. 进入仓库 `Settings` → `Pages`
2. `Source` 选择 **GitHub Actions**

## 上线（推荐）
```bash
./scripts/go-live.sh
```

如果提示未配置远程仓库，先执行：
```bash
git remote add origin <你的仓库地址>
```

## 手动推送上线
```bash
git push -u origin $(git branch --show-current)
```

## 本地验证
```bash
python3 -m http.server 8000
# 打开 http://127.0.0.1:8000
```

页面文件：`index.html`
