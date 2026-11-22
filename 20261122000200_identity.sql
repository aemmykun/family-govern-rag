-- SPDX-License-Identifier: Apache-2.0
create table rag.families (id uuid primary key, name text not null, status text not null check (status in ('active','disabled')));
create table rag.children (id uuid primary key, family_id uuid not null references rag.families, name text not null, unique (family_id,id));
create table rag.users (
 id uuid primary key, auth_user_id uuid not null unique,
 family_id uuid not null references rag.families, role text not null check (role in ('staff','supervisor','manager')),
 status text not null check (status in ('active','disabled','suspended')), unique (family_id,id)
);
create table rag.user_assignments (
 family_id uuid not null, user_id uuid not null, child_id uuid not null,
 primary key (family_id,user_id,child_id),
 foreign key (family_id,user_id) references rag.users(family_id,id),
 foreign key (family_id,child_id) references rag.children(family_id,id)
);
