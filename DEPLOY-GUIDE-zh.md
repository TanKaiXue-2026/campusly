# 把 Campusly 放上 Render（关电脑也能打开）

这个文件夹是专门给线上 demo 用的副本，不是要交的作业。
- 没有 API key，AI 功能会用 Java 的后备答案。
- 只有示范帐号，你自己的帐号和朋友注册的帐号已经删掉。
- Render 免费方案：15 分钟没人用会休眠，下一个人打开要等大约 1 分钟；每次休眠或重启，数据都会回到初始状态。

## 第一步：放到 GitHub（用 GitHub Desktop）
1. 打开 GitHub Desktop，登入你的 GitHub 帐号。
2. File → Add local repository → 选 `C:\Users\user\Desktop\campusly-render`。
   它会说这不是 repository，点 "create a repository"，名字填 `campusly-demo`，按 Create repository。
3. 左下角 Summary 写 `Campusly online demo`，按 Commit to main。
4. 按上方 Publish repository。
   **建议勾选 "Keep this code private"**：作业 12 月 10 日才截止，公开的话别人可以直接抄你们的代码。Render 也能部署私人 repo。

## 第二步：在 Render 部署
1. 打开 https://render.com ，用 GitHub 登入（Sign in with GitHub），帐号要你自己注册。
2. 右上角 New → Web Service。
3. 选 "Git Provider" → 连接 GitHub，只允许它读 `campusly-demo` 这个 repo 就好。
4. 设定：
   - Name：`campusly-um`（网址会变成 `campusly-um.onrender.com`，名字被用了就换一个）
   - Language / Runtime：**Docker**
   - Branch：main
   - Region：Singapore（离马来西亚最近）
   - Instance Type：**Free**
5. 按 Deploy Web Service。第一次大约 3–5 分钟，看到 "Your service is live" 就完成了。
6. 打开页面上方的 `https://xxxx.onrender.com` 网址测试。

## 以后要更新
改好这个文件夹的文件 → GitHub Desktop 里 Commit → Push origin。Render 会自动重新部署。

## 注意
- 不要把 `C:\Users\user\Desktop\campusly-public` 或主项目的 `config.txt`、`admin-password.txt` 放进这个文件夹。
- 小红书笔记正文不要放链接，放在个人简介，或私信给想试的人，并提醒"第一次打开要等 1 分钟"。
