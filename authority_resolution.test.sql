-- SPDX-License-Identifier: Apache-2.0
begin;
create extension if not exists pgtap with schema extensions;
set local search_path = extensions, public;
\ir support/fixtures.inc
select plan(2);
set local role authenticated;
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='global-high'),1::bigint,'higher authority retained');
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='global-low'),0::bigint,'lower authority removed before ranking');
reset role;
select * from finish();
rollback;
