-- Copyright 2026 Arthit Pukhampuang. SPDX-License-Identifier: Apache-2.0
create schema if not exists extensions;
create extension if not exists vector with schema extensions;
create schema if not exists rag;
revoke all on schema rag from public, anon, authenticated;
create table rag.embedding_config (
  singleton boolean primary key default true check (singleton),
  embedding_model text not null, embedding_version text not null,
  embedding_dimensions integer not null check (embedding_dimensions between 1 and 16000)
);
-- Deployments MUST replace these bootstrap values before their first migration.
-- Do not edit this row after chunks exist; a dimension change requires a new
-- column, re-embedding, index build, cutover, and retirement of the old column.
insert into rag.embedding_config values (true, 'example-model', 'example-v1', 1536);
