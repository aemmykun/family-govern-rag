# Verification status and release gate

Status: NOT EXECUTED. The code and test files were generated without access to a local Docker/Supabase/PostgreSQL runtime. Treat CI as configuration, not evidence of a passing build.

Required before public or production claims:
- Run migrations and all pgTAP tests on the intended Supabase/PostgreSQL/pgvector versions. Fix all failures; capture output and versions.
- Threat-model SECURITY DEFINER ownership, grants, RLS, raw SQL access, service role, function execution, SQL injection, transaction snapshots, and pooled connections.
- Define and verify governance lifecycle, least-privilege approval, classification clearance, retention, holds, source versions, cross-scope conflict resolution, whitelist lifecycle and provenance.
- Build trustworthy, durable, tamper-evident audit evidence including denials and excluded decision reasons outside caller rollback.
- Test actual API behavior, concurrency, revoke races, backups, authentication, adversarial metadata, index plans, and migrations at configured dimensions.
- Review IP, Apache 2.0 patent licensing, third-party rights, trademarks, disclosure and publication with qualified counsel.

Static checks performed during packaging: SQL files parsed by pglast, including PL/pgSQL blocks where supported; the retrieval function body could not be checked by pglast's PL/pgSQL parser because it cannot resolve the custom schema. YAML and TOML were parsed successfully. These checks do not resolve object names, apply migrations, run PostgreSQL or execute pgTAP.
