# Supabase 接入步骤

只需要做一次，全部在网页控制台完成，免费档足够（500 MB 数据库 / 5 万月活）。

## 1. 建项目

1. 打开 https://supabase.com ，用 GitHub 账号登录（AkiraChan86）。
2. New project：名称 `kantanplan`，数据库密码自己设一个强密码（存好），区域选 **Southeast Asia (Singapore)** 或 **Northeast Asia (Tokyo)**（离国内最近，延迟低）。
3. 等 1–2 分钟项目就绪。

## 2. 建表与权限

1. 左侧 **SQL Editor** → New query → 把仓库里 `supabase/schema.sql` 整段粘进去 → Run。
2. 成功标志：Database → Tables 里能看到 `lists`、`tags`、`tasks` 三张表，且每张表 RLS 状态为 Enabled。

## 3. 账号设置（自用建议）

Authentication → Sign In / Providers → Email：

- 关闭 **Confirm email**（否则注册后要收邮件点确认才能登录；自用没必要，且桌面端处理回调麻烦）。
- 其余保持默认。

## 4. 拿连接信息

Project Settings → API：

- **Project URL** → 填到 `.env.local` 的 `VITE_SUPABASE_URL`
- **anon / public key** → 填到 `.env.local` 的 `VITE_SUPABASE_ANON_KEY`

anon key 会打进客户端安装包，本来就是公开的；数据安全由 RLS 保证（每个账号只能读写自己的行）。

`.env.local` 不提交到 Git，仓库里只有 `.env.example`。

## 5. 验证

在前端 `lib/supabase.ts` 里做一次 `select 1` 或直接注册一个测试账号，能在 Authentication → Users 里看到该账号即通。

## 注意

- 免费项目连续约 7 天无任何请求会被暂停（Paused），控制台点 Restore 即可恢复，数据不丢。
- 忘记密码：自用先到控制台 Authentication → Users 手动处理，不做自助找回。
