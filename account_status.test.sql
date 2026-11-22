-- SPDX-License-Identifier: Apache-2.0
begin;
create extension if not exists pgtap with schema extensions;
set local search_path = extensions, public;
\ir support/fixtures.inc
select plan(4);
set local role authenticated;
reset role; update rag.users set status='suspended' where auth_user_id='30000000-0000-0000-0000-000000000001'; set local role authenticated;
select throws_ok('select * from public.governed_retrieve(public.test_vector(),20)', '42501', null, 'suspended subject denied');
reset role; update rag.users set status='active' where auth_user_id='30000000-0000-0000-0000-000000000001'; set local role authenticated;
select ok((select count(*) from public.governed_retrieve(public.test_vector(),20))>0,'active subject restored');
reset role;
update rag.users set role='manager' where auth_user_id='30000000-0000-0000-0000-000000000001';
set local role authenticated;
select is((select count(*) from public.governed_retrieve(public.test_vector(),20) where source_name='manager-only'),1::bigint,'role change visible on next statement');
reset role;
update rag.users set status='disabled' where auth_user_id='30000000-0000-0000-0000-000000000001';
set local role authenticated;
select throws_ok('select * from public.governed_retrieve(public.test_vector(),20)', '42501', null, 'disabled subject denied');
reset role;
select * from finish();
rollback;
