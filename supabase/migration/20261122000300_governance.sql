-- SPDX-License-Identifier: Apache-2.0
create table rag.override_whitelist (
 family_id uuid not null references rag.families, topic_key text not null,
 allowed boolean not null default false, approved_by uuid, approved_at timestamptz,
 primary key (family_id,topic_key),
 foreign key (family_id,approved_by) references rag.users(family_id,id),
 check (not allowed or (approved_by is not null and approved_at is not null))
);
-- This reference assumes every child-scoped topic requires an approved whitelist.
-- This is a conservative interim rule, NOT a validated override specification.
