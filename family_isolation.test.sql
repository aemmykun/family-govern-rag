-- SPDX-License-Identifier: Apache-2.0
begin;
create extension if not exists pgtap with schema extensions;
set local search_path = extensions, public;
\ir support/fixtures.inc
select plan(2);
set local role authenticated;
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='other-family'),0::bigint,'other family excluded');
reset role;
select ok(not has_table_privilege('authenticated','rag.chunks','SELECT'),'chunk table not selectable directly');
set local role authenticated;
reset role;
select * from finish();
rollback;
