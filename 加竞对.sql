-- ============================================================
-- 加竞对专用。只跑这一段,永远不要重跑 schema.sql 的整段。
-- 账号名:纯账号名,不要 @,不要链接。重复跑不会报错。
-- ============================================================
insert into competitors (username, tracker, active) values
  ('新竞对1', 'IG', true),
  ('新竞对2', 'IG', true),
  ('新竞对3', 'IG', true)
on conflict do nothing;

-- ---------- Facebook 专页 ----------
-- tracker 填 'FB'。username 填专页网址里 facebook.com/ 后面那段,
-- 或直接贴专页网址(profile.php?id=123 那种也可以)。不要贴帖子链接。
-- 同一个品牌 IG 和 FB 都想追,就各加一行。
insert into competitors (username, tracker, active) values
  ('FB专页名1', 'FB', true),
  ('https://www.facebook.com/FB专页名2', 'FB', true)
on conflict do nothing;

-- 想停掉某个竞对(保留数据,只是不再抓):
-- update competitors set active = false where lower(username) = lower('要停的账号名');

-- 看现在在追踪哪些:
-- select username, tracker, active, notes from competitors order by active desc, username;
