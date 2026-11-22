-- SPDX-License-Identifier: Apache-2.0
begin;
create extension if not exists pgtap with schema extensions;
set local search_path = extensions, public;
\ir support/fixtures.inc
select plan(3);
set local role authenticated;
reset role;
select ok(not has_table_privilege('authenticated','rag.retrieval_logs','UPDATE'),'application cannot update audit rows');
set local role authenticated;
reset role;
select ok(not has_table_privilege('authenticated','rag.retrieval_logs','DELETE'),'application cannot delete audit rows');
set local role authenticated;
reset role;
select ok(not has_table_privilege('authenticated','rag.retrieval_logs','INSERT'),'application cannot forge audit rows directly');
set local role authenticated;
reset role;
select * from finish();
rollback;
