-- SPDX-License-Identifier: Apache-2.0
begin;
create extension if not exists pgtap with schema extensions;
set local search_path = extensions, public;
\ir support/fixtures.inc
select plan(3);
set local role authenticated;
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='manager-only'),0::bigint,'staff cannot see manager source');
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='draft'),0::bigint,'draft excluded');
reset role;
update rag.sources set classification='restricted' where source_name='global-high';
set local role authenticated;
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='global-high'),0::bigint,'unconfigured restricted classification fails closed');
reset role;
select * from finish();
rollback;
