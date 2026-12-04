-- Run in the chosen Supabase project's SQL Editor before enabling cloud mode.
create table if not exists public.expenses (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  merchant text not null check (length(trim(merchant)) between 1 and 100),
  amount numeric(12,2) not null check (amount > 0),
  spent_on date not null,
  category text not null check (category in ('Food','Fuel','Fun','Shopping','Bills','Health','Travel','Education','Other')),
  document_path text,
  document_name text,
  created_at timestamptz not null default now()
);
grant select, insert, update, delete on public.expenses to authenticated;
create index if not exists expenses_user_date_idx on public.expenses(user_id, spent_on desc);
alter table public.expenses enable row level security;
create policy "Users read their expenses" on public.expenses for select to authenticated using ((select auth.uid()) = user_id);
create policy "Users add their expenses" on public.expenses for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Users edit their expenses" on public.expenses for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Users delete their expenses" on public.expenses for delete to authenticated using ((select auth.uid()) = user_id);

create table if not exists public.income (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  source text not null check (length(trim(source)) between 1 and 100),
  amount numeric(12,2) not null check (amount > 0),
  received_on date not null,
  type text not null check (type in ('Salary','Freelance','Business','Investment','Gift','Other')),
  created_at timestamptz not null default now()
);
grant select, insert, update, delete on public.income to authenticated;
create index if not exists income_user_date_idx on public.income(user_id, received_on desc);
alter table public.income enable row level security;
create policy "Users read their income" on public.income for select to authenticated using ((select auth.uid()) = user_id);
create policy "Users add their income" on public.income for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Users edit their income" on public.income for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Users delete their income" on public.income for delete to authenticated using ((select auth.uid()) = user_id);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('invoices', 'invoices', false, 10485760, array['image/jpeg','image/png','application/pdf'])
on conflict (id) do nothing;
create policy "Users read their documents" on storage.objects for select to authenticated
using (bucket_id = 'invoices' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "Users upload their documents" on storage.objects for insert to authenticated
with check (bucket_id = 'invoices' and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "Users delete their documents" on storage.objects for delete to authenticated
using (bucket_id = 'invoices' and (storage.foldername(name))[1] = (select auth.uid())::text);
