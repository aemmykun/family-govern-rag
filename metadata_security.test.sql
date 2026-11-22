-- SPDX-License-Identifier: Apache-2.0
begin;
create extension if not exists pgtap with schema extensions;
set local search_path = extensions, public;
\ir support/fixtures.inc
select plan(2);
set local role authenticated;
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='other-family'),0::bigint,'metadata cannot expand family scope');
reset role;
select ok(not has_table_privilege('authenticated','rag.chunk_metadata','SELECT'),'metadata table not directly selectable');
set local role authenticated;
reset role;
select * from finish();
rollback;
