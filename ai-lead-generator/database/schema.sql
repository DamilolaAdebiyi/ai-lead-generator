-- Run this once in your Postgres database (Supabase: SQL Editor > New query > Run).
create table if not exists leads (
  id               bigint generated always as identity primary key,
  business_id      text not null,
  dedupe_key       text not null,              -- phone number, or email if there is no phone number
  name             text not null,
  phone            text,
  email            text,
  interest         text,
  budget           text,
  timeline         text,
  message          text,                       -- first message
  last_message     text,                       -- most recent message
  source           text,
  priority         text check (priority in ('hot', 'warm', 'cold')),
  score            int  check (score between 0 and 100),
  score_reason     text,
  reply_draft      text,
  scored_by        text check (scored_by in ('ai', 'rules')),
  enquiry_count    int not null default 1,
  status           text not null default 'new' check (status in ('new', 'contacted', 'won', 'lost')),
  created_at       timestamptz not null default now(),
  last_enquiry_at  timestamptz not null default now(),
  alerted_at       timestamptz,
  unique (business_id, dedupe_key)             -- this is what stops duplicates
);

alter table leads enable row level security;
