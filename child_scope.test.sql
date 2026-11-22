-- SPDX-License-Identifier: Apache-2.0
begin;
create extension if not exists pgtap with schema extensions;
set local search_path = extensions, public;
\ir support/fixtures.inc
select plan(3);
set local role authenticated;
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='assigned-child'),1::bigint,'assigned child eligible');
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='unassigned-child'),0::bigint,'unassigned child excluded');
reset role;
delete from rag.user_assignments where user_id='20000000-0000-0000-0000-000000000001';
set local role authenticated;
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='assigned-child'),0::bigint,'assignment removal visible on next statement');
reset role;
select * from finish();
rollback;
