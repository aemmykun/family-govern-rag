-- SPDX-License-Identifier: Apache-2.0
begin;
create extension if not exists pgtap with schema extensions;
set local search_path = extensions, public;
\ir support/fixtures.inc
select plan(2);
set local role authenticated;
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='assigned-child'),1::bigint,'whitelisted assigned child included');
reset role; update rag.override_whitelist set allowed=false where topic_key='child'; set local role authenticated;
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='assigned-child'),0::bigint,'disabled whitelist suppresses child');
reset role;
select * from finish();
rollback;
