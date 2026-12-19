-- KanTanPlan P0 schema
-- 用法：Supabase Dashboard -> SQL Editor -> 新建查询 -> 整段粘贴 -> Run
-- 说明：updated_at 用客户端毫秒时间戳（bigint），作为 LWW 合并依据；
--       deleted_at 为软删除墓碑，行不物理删除。

-- ---------- 表 ----------

create table if not exists public.lists (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 60),
  color text not null default '#6b7280',
  position double precision not null default 0,
  created_at timestamptz not null default now(),
  updated_at bigint not null,
  deleted_at timestamptz
);

create table if not exists public.tags (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 30),
  color text not null default '#6b7280',
  created_at timestamptz not null default now(),
  updated_at bigint not null,
  deleted_at timestamptz
);

create table if not exists public.tasks (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  list_id uuid references public.lists(id) on delete set null,
  title text not null check (char_length(title) between 1 and 200),
  note text not null default '',
  due_at timestamptz,
  priority smallint not null default 2 check (priority in (1, 2, 3)),  -- 1 低 / 2 中 / 3 高
  tag_ids uuid[] not null default '{}',
  completed_at timestamptz,                                             -- null = 未完成
  created_at timestamptz not null default now(),
  updated_at bigint not null,
  deleted_at timestamptz
);

-- ---------- 索引（加速 pull 游标与列表查询） ----------

create index if not exists lists_user_updated_idx on public.lists (user_id, updated_at);
create index if not exists tags_user_updated_idx  on public.tags  (user_id, updated_at);
create index if not exists tasks_user_updated_idx on public.tasks (user_id, updated_at);
create index if not exists tasks_user_due_idx     on public.tasks (user_id, due_at) where deleted_at is null;

-- ---------- RLS：每个用户只能读写自己的行 ----------

alter table public.lists enable row level security;
alter table public.tags  enable row level security;
alter table public.tasks enable row level security;

drop policy if exists "lists_own" on public.lists;
create policy "lists_own" on public.lists
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "tags_own" on public.tags;
create policy "tags_own" on public.tags
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "tasks_own" on public.tasks;
create policy "tasks_own" on public.tasks
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
