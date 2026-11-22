-- Test-only synthetic fixtures. Never use in deployed environments.
create or replace function public.test_vector() returns extensions.vector language sql stable security definer set search_path = pg_catalog
as $$ select ('[' || array_to_string(array_prepend(1, array_fill(0, array[(select embedding_dimensions-1 from rag.embedding_config where singleton)])), ',') || ']')::extensions.vector $$;
insert into rag.families(id,name,status) values
 ('00000000-0000-0000-0000-000000000001','A','active'),('00000000-0000-0000-0000-000000000002','B','active');
insert into rag.children(id,family_id,name) values
 ('10000000-0000-0000-0000-000000000001','00000000-0000-0000-0000-000000000001','A1'),
 ('10000000-0000-0000-0000-000000000002','00000000-0000-0000-0000-000000000001','A2');
insert into rag.users(id,auth_user_id,family_id,role,status) values
 ('20000000-0000-0000-0000-000000000001','30000000-0000-0000-0000-000000000001','00000000-0000-0000-0000-000000000001','staff','active'),
 ('20000000-0000-0000-0000-000000000002','30000000-0000-0000-0000-000000000002','00000000-0000-0000-0000-000000000001','manager','active'),
 ('20000000-0000-0000-0000-000000000003','30000000-0000-0000-0000-000000000003','00000000-0000-0000-0000-000000000002','manager','active');
insert into rag.user_assignments values ('00000000-0000-0000-0000-000000000001','20000000-0000-0000-0000-000000000001','10000000-0000-0000-0000-000000000001');
insert into rag.override_whitelist values
 ('00000000-0000-0000-0000-000000000001','child',true,'20000000-0000-0000-0000-000000000002',now());
insert into rag.sources(id,family_id,child_id,source_name,version_no,authority_rank,visibility,classification,status,approval_status,approved_by,approved_at,effective_from,effective_to,expires_at,legal_hold) values
 ('40000000-0000-0000-0000-000000000001','00000000-0000-0000-0000-000000000001',null,'global-high',1,90,'staff','internal','published','approved','20000000-0000-0000-0000-000000000002',now(),null,null,null,false),
 ('40000000-0000-0000-0000-000000000002','00000000-0000-0000-0000-000000000001',null,'global-low',1,50,'staff','internal','published','approved','20000000-0000-0000-0000-000000000002',now(),null,null,null,false),
 ('40000000-0000-0000-0000-000000000003','00000000-0000-0000-0000-000000000002',null,'other-family',1,90,'staff','internal','published','approved','20000000-0000-0000-0000-000000000003',now(),null,null,null,false),
 ('40000000-0000-0000-0000-000000000004','00000000-0000-0000-0000-000000000001','10000000-0000-0000-0000-000000000001','assigned-child',1,90,'staff','internal','published','approved','20000000-0000-0000-0000-000000000002',now(),null,null,null,false),
 ('40000000-0000-0000-0000-000000000005','00000000-0000-0000-0000-000000000001','10000000-0000-0000-0000-000000000002','unassigned-child',1,90,'staff','internal','published','approved','20000000-0000-0000-0000-000000000002',now(),null,null,null,false),
 ('40000000-0000-0000-0000-000000000006','00000000-0000-0000-0000-000000000001',null,'manager-only',1,90,'manager','internal','published','approved','20000000-0000-0000-0000-000000000002',now(),null,null,null,false),
 ('40000000-0000-0000-0000-000000000007','00000000-0000-0000-0000-000000000001',null,'held',1,90,'staff','internal','published','approved','20000000-0000-0000-0000-000000000002',now(),null,null,null,true),
 ('40000000-0000-0000-0000-000000000008','00000000-0000-0000-0000-000000000001',null,'expired',1,90,'staff','internal','published','approved','20000000-0000-0000-0000-000000000002',now(),null,null,now()-interval '1 day',false),
 ('40000000-0000-0000-0000-000000000009','00000000-0000-0000-0000-000000000001',null,'draft',1,90,'staff','internal','draft','pending',null,null,null,null,null,false);
insert into rag.chunks(id,source_id,topic_key,chunk_text,embedding) values
 ('50000000-0000-0000-0000-000000000001','40000000-0000-0000-0000-000000000001','policy','global-high',public.test_vector()),
 ('50000000-0000-0000-0000-000000000002','40000000-0000-0000-0000-000000000002','policy','global-low',public.test_vector()),
 ('50000000-0000-0000-0000-000000000003','40000000-0000-0000-0000-000000000003','other','other-family',public.test_vector()),
 ('50000000-0000-0000-0000-000000000004','40000000-0000-0000-0000-000000000004','child','assigned-child',public.test_vector()),
 ('50000000-0000-0000-0000-000000000005','40000000-0000-0000-0000-000000000005','child','unassigned-child',public.test_vector()),
 ('50000000-0000-0000-0000-000000000006','40000000-0000-0000-0000-000000000006','manager','manager-only',public.test_vector()),
 ('50000000-0000-0000-0000-000000000007','40000000-0000-0000-0000-000000000007','held','held',public.test_vector()),
 ('50000000-0000-0000-0000-000000000008','40000000-0000-0000-0000-000000000008','expired','expired',public.test_vector()),
 ('50000000-0000-0000-0000-000000000009','40000000-0000-0000-0000-000000000009','draft','draft',public.test_vector());
insert into rag.chunk_metadata(chunk_id,semantic_tags) values ('50000000-0000-0000-0000-000000000003',array['public','staff']);
select set_config('request.jwt.claims','{"sub":"30000000-0000-0000-0000-000000000001","role":"authenticated"}',true);
select set_config('request.jwt.claim.sub','30000000-0000-0000-0000-000000000001',true);
