--
-- PostgreSQL database dump
--

\restrict mTKVSHiaCzlBNPw4nbAiHHI1apkRNsypovrVJ347LetWoj2QzQs1chj6yUg6dy7

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.9 (Homebrew)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: auth; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA auth;


ALTER SCHEMA auth OWNER TO supabase_admin;

--
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA extensions;


ALTER SCHEMA extensions OWNER TO postgres;

--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql;


ALTER SCHEMA graphql OWNER TO supabase_admin;

--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql_public;


ALTER SCHEMA graphql_public OWNER TO supabase_admin;

--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: pgbouncer
--

CREATE SCHEMA pgbouncer;


ALTER SCHEMA pgbouncer OWNER TO pgbouncer;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: postgres
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO postgres;

--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: postgres
--

COMMENT ON SCHEMA public IS '';


--
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA realtime;


ALTER SCHEMA realtime OWNER TO supabase_admin;

--
-- Name: storage; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA storage;


ALTER SCHEMA storage OWNER TO supabase_admin;

--
-- Name: vault; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA vault;


ALTER SCHEMA vault OWNER TO supabase_admin;

--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: postgis; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;


--
-- Name: EXTENSION postgis; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION postgis IS 'PostGIS geometry and geography spatial types and functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


ALTER TYPE auth.aal_level OWNER TO supabase_auth_admin;

--
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


ALTER TYPE auth.code_challenge_method OWNER TO supabase_auth_admin;

--
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


ALTER TYPE auth.factor_status OWNER TO supabase_auth_admin;

--
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone'
);


ALTER TYPE auth.factor_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_authorization_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_authorization_status AS ENUM (
    'pending',
    'approved',
    'denied',
    'expired'
);


ALTER TYPE auth.oauth_authorization_status OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_client_type AS ENUM (
    'public',
    'confidential'
);


ALTER TYPE auth.oauth_client_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


ALTER TYPE auth.oauth_registration_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_response_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_response_type AS ENUM (
    'code'
);


ALTER TYPE auth.oauth_response_type OWNER TO supabase_auth_admin;

--
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


ALTER TYPE auth.one_time_token_type OWNER TO supabase_auth_admin;

--
-- Name: AttendanceStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."AttendanceStatus" AS ENUM (
    'PENDING',
    'APPROVED',
    'REJECTED',
    'CORRECTED'
);


ALTER TYPE public."AttendanceStatus" OWNER TO postgres;

--
-- Name: AttendanceType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."AttendanceType" AS ENUM (
    'CLOCK_IN',
    'CLOCK_OUT'
);


ALTER TYPE public."AttendanceType" OWNER TO postgres;

--
-- Name: EmployeeRole; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."EmployeeRole" AS ENUM (
    'STAFF',
    'MANAGER',
    'ADMIN'
);


ALTER TYPE public."EmployeeRole" OWNER TO postgres;

--
-- Name: VoucherType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."VoucherType" AS ENUM (
    'PERCENTAGE',
    'FIXED_AMOUNT',
    'FREE_ITEM',
    'BUY_X_GET_Y'
);


ALTER TYPE public."VoucherType" OWNER TO postgres;

--
-- Name: action; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


ALTER TYPE realtime.action OWNER TO supabase_admin;

--
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.equality_op AS ENUM (
    'eq',
    'neq',
    'lt',
    'lte',
    'gt',
    'gte',
    'in'
);


ALTER TYPE realtime.equality_op OWNER TO supabase_admin;

--
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text
);


ALTER TYPE realtime.user_defined_filter OWNER TO supabase_admin;

--
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


ALTER TYPE realtime.wal_column OWNER TO supabase_admin;

--
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


ALTER TYPE realtime.wal_rls OWNER TO supabase_admin;

--
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS',
    'VECTOR'
);


ALTER TYPE storage.buckettype OWNER TO supabase_storage_admin;

--
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.email() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.email', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email')
  )::text
$$;


ALTER FUNCTION auth.email() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.jwt() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select 
    coalesce(
        nullif(current_setting('request.jwt.claim', true), ''),
        nullif(current_setting('request.jwt.claims', true), '')
    )::jsonb
$$;


ALTER FUNCTION auth.jwt() OWNER TO supabase_auth_admin;

--
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.role() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.role', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'role')
  )::text
$$;


ALTER FUNCTION auth.role() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.uid() RETURNS uuid
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.sub', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
  )::uuid
$$;


ALTER FUNCTION auth.uid() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_cron_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_cron'
  )
  THEN
    grant usage on schema cron to postgres with grant option;

    alter default privileges in schema cron grant all on tables to postgres with grant option;
    alter default privileges in schema cron grant all on functions to postgres with grant option;
    alter default privileges in schema cron grant all on sequences to postgres with grant option;

    alter default privileges for user supabase_admin in schema cron grant all
        on sequences to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on tables to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on functions to postgres with grant option;

    grant all privileges on all tables in schema cron to postgres with grant option;
    revoke all on table cron.job from postgres;
    grant select on table cron.job to postgres with grant option;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_cron_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_graphql_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
DECLARE
    func_is_graphql_resolve bool;
BEGIN
    func_is_graphql_resolve = (
        SELECT n.proname = 'resolve'
        FROM pg_event_trigger_ddl_commands() AS ev
        LEFT JOIN pg_catalog.pg_proc AS n
        ON ev.objid = n.oid
    );

    IF func_is_graphql_resolve
    THEN
        -- Update public wrapper to pass all arguments through to the pg_graphql resolve func
        DROP FUNCTION IF EXISTS graphql_public.graphql;
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language sql
        as $$
            select graphql.resolve(
                query := query,
                variables := coalesce(variables, '{}'),
                "operationName" := "operationName",
                extensions := extensions
            );
        $$;

        -- This hook executes when `graphql.resolve` is created. That is not necessarily the last
        -- function in the extension so we need to grant permissions on existing entities AND
        -- update default permissions to any others that are created after `graphql.resolve`
        grant usage on schema graphql to postgres, anon, authenticated, service_role;
        grant select on all tables in schema graphql to postgres, anon, authenticated, service_role;
        grant execute on all functions in schema graphql to postgres, anon, authenticated, service_role;
        grant all on all sequences in schema graphql to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on tables to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on functions to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on sequences to postgres, anon, authenticated, service_role;

        -- Allow postgres role to allow granting usage on graphql and graphql_public schemas to custom roles
        grant usage on schema graphql_public to postgres with grant option;
        grant usage on schema graphql to postgres with grant option;
    END IF;

END;
$_$;


ALTER FUNCTION extensions.grant_pg_graphql_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_net_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_net'
  )
  THEN
    IF NOT EXISTS (
      SELECT 1
      FROM pg_roles
      WHERE rolname = 'supabase_functions_admin'
    )
    THEN
      CREATE USER supabase_functions_admin NOINHERIT CREATEROLE LOGIN NOREPLICATION;
    END IF;

    GRANT USAGE ON SCHEMA net TO supabase_functions_admin, postgres, anon, authenticated, service_role;

    IF EXISTS (
      SELECT FROM pg_extension
      WHERE extname = 'pg_net'
      -- all versions in use on existing projects as of 2025-02-20
      -- version 0.12.0 onwards don't need these applied
      AND extversion IN ('0.2', '0.6', '0.7', '0.7.1', '0.8', '0.10.0', '0.11.0')
    ) THEN
      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;

      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;

      REVOKE ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
      REVOKE ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;

      GRANT EXECUTE ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
      GRANT EXECUTE ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
    END IF;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_net_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_ddl_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
  LOOP
    IF cmd.command_tag IN (
      'CREATE SCHEMA', 'ALTER SCHEMA'
    , 'CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO', 'ALTER TABLE'
    , 'CREATE FOREIGN TABLE', 'ALTER FOREIGN TABLE'
    , 'CREATE VIEW', 'ALTER VIEW'
    , 'CREATE MATERIALIZED VIEW', 'ALTER MATERIALIZED VIEW'
    , 'CREATE FUNCTION', 'ALTER FUNCTION'
    , 'CREATE TRIGGER'
    , 'CREATE TYPE', 'ALTER TYPE'
    , 'CREATE RULE'
    , 'COMMENT'
    )
    -- don't notify in case of CREATE TEMP table or other objects created on pg_temp
    AND cmd.schema_name is distinct from 'pg_temp'
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_ddl_watch() OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_drop_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  obj record;
BEGIN
  FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
  LOOP
    IF obj.object_type IN (
      'schema'
    , 'table'
    , 'foreign table'
    , 'view'
    , 'materialized view'
    , 'function'
    , 'trigger'
    , 'type'
    , 'rule'
    )
    AND obj.is_temporary IS false -- no pg_temp objects
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_drop_watch() OWNER TO supabase_admin;

--
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.set_graphql_placeholder() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
    DECLARE
    graphql_is_dropped bool;
    BEGIN
    graphql_is_dropped = (
        SELECT ev.schema_name = 'graphql_public'
        FROM pg_event_trigger_dropped_objects() AS ev
        WHERE ev.schema_name = 'graphql_public'
    );

    IF graphql_is_dropped
    THEN
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language plpgsql
        as $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;
    END IF;

    END;
$_$;


ALTER FUNCTION extensions.set_graphql_placeholder() OWNER TO supabase_admin;

--
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- Name: graphql(text, text, jsonb, jsonb); Type: FUNCTION; Schema: graphql_public; Owner: supabase_admin
--

CREATE FUNCTION graphql_public.graphql("operationName" text DEFAULT NULL::text, query text DEFAULT NULL::text, variables jsonb DEFAULT NULL::jsonb, extensions jsonb DEFAULT NULL::jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;


ALTER FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) OWNER TO supabase_admin;

--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: supabase_admin
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
  BEGIN
      RAISE DEBUG 'PgBouncer auth request: %', p_usename;

      RETURN QUERY
      SELECT
          rolname::text,
          CASE WHEN rolvaliduntil < now()
              THEN null
              ELSE rolpassword::text
          END
      FROM pg_authid
      WHERE rolname=$1 and rolcanlogin;
  END;
  $_$;


ALTER FUNCTION pgbouncer.get_auth(p_usename text) OWNER TO supabase_admin;

--
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer DEFAULT (1024 * 1024)) RETURNS SETOF realtime.wal_rls
    LANGUAGE plpgsql
    AS $$
declare
-- Regclass of the table e.g. public.notes
entity_ regclass = (quote_ident(wal ->> 'schema') || '.' || quote_ident(wal ->> 'table'))::regclass;

-- I, U, D, T: insert, update ...
action realtime.action = (
    case wal ->> 'action'
        when 'I' then 'INSERT'
        when 'U' then 'UPDATE'
        when 'D' then 'DELETE'
        else 'ERROR'
    end
);

-- Is row level security enabled for the table
is_rls_enabled bool = relrowsecurity from pg_class where oid = entity_;

subscriptions realtime.subscription[] = array_agg(subs)
    from
        realtime.subscription subs
    where
        subs.entity = entity_
        -- Filter by action early - only get subscriptions interested in this action
        -- action_filter column can be: '*' (all), 'INSERT', 'UPDATE', or 'DELETE'
        and (subs.action_filter = '*' or subs.action_filter = action::text);

-- Subscription vars
roles regrole[] = array_agg(distinct us.claims_role::text)
    from
        unnest(subscriptions) us;

working_role regrole;
claimed_role regrole;
claims jsonb;

subscription_id uuid;
subscription_has_access bool;
visible_to_subscription_ids uuid[] = '{}';

-- structured info for wal's columns
columns realtime.wal_column[];
-- previous identity values for update/delete
old_columns realtime.wal_column[];

error_record_exceeds_max_size boolean = octet_length(wal::text) > max_record_bytes;

-- Primary jsonb output for record
output jsonb;

begin
perform set_config('role', null, true);

columns =
    array_agg(
        (
            x->>'name',
            x->>'type',
            x->>'typeoid',
            realtime.cast(
                (x->'value') #>> '{}',
                coalesce(
                    (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                    (x->>'type')::regtype
                )
            ),
            (pks ->> 'name') is not null,
            true
        )::realtime.wal_column
    )
    from
        jsonb_array_elements(wal -> 'columns') x
        left join jsonb_array_elements(wal -> 'pk') pks
            on (x ->> 'name') = (pks ->> 'name');

old_columns =
    array_agg(
        (
            x->>'name',
            x->>'type',
            x->>'typeoid',
            realtime.cast(
                (x->'value') #>> '{}',
                coalesce(
                    (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                    (x->>'type')::regtype
                )
            ),
            (pks ->> 'name') is not null,
            true
        )::realtime.wal_column
    )
    from
        jsonb_array_elements(wal -> 'identity') x
        left join jsonb_array_elements(wal -> 'pk') pks
            on (x ->> 'name') = (pks ->> 'name');

for working_role in select * from unnest(roles) loop

    -- Update `is_selectable` for columns and old_columns
    columns =
        array_agg(
            (
                c.name,
                c.type_name,
                c.type_oid,
                c.value,
                c.is_pkey,
                pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
            )::realtime.wal_column
        )
        from
            unnest(columns) c;

    old_columns =
            array_agg(
                (
                    c.name,
                    c.type_name,
                    c.type_oid,
                    c.value,
                    c.is_pkey,
                    pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                )::realtime.wal_column
            )
            from
                unnest(old_columns) c;

    if action <> 'DELETE' and count(1) = 0 from unnest(columns) c where c.is_pkey then
        return next (
            jsonb_build_object(
                'schema', wal ->> 'schema',
                'table', wal ->> 'table',
                'type', action
            ),
            is_rls_enabled,
            -- subscriptions is already filtered by entity
            (select array_agg(s.subscription_id) from unnest(subscriptions) as s where claims_role = working_role),
            array['Error 400: Bad Request, no primary key']
        )::realtime.wal_rls;

    -- The claims role does not have SELECT permission to the primary key of entity
    elsif action <> 'DELETE' and sum(c.is_selectable::int) <> count(1) from unnest(columns) c where c.is_pkey then
        return next (
            jsonb_build_object(
                'schema', wal ->> 'schema',
                'table', wal ->> 'table',
                'type', action
            ),
            is_rls_enabled,
            (select array_agg(s.subscription_id) from unnest(subscriptions) as s where claims_role = working_role),
            array['Error 401: Unauthorized']
        )::realtime.wal_rls;

    else
        output = jsonb_build_object(
            'schema', wal ->> 'schema',
            'table', wal ->> 'table',
            'type', action,
            'commit_timestamp', to_char(
                ((wal ->> 'timestamp')::timestamptz at time zone 'utc'),
                'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'
            ),
            'columns', (
                select
                    jsonb_agg(
                        jsonb_build_object(
                            'name', pa.attname,
                            'type', pt.typname
                        )
                        order by pa.attnum asc
                    )
                from
                    pg_attribute pa
                    join pg_type pt
                        on pa.atttypid = pt.oid
                where
                    attrelid = entity_
                    and attnum > 0
                    and pg_catalog.has_column_privilege(working_role, entity_, pa.attname, 'SELECT')
            )
        )
        -- Add "record" key for insert and update
        || case
            when action in ('INSERT', 'UPDATE') then
                jsonb_build_object(
                    'record',
                    (
                        select
                            jsonb_object_agg(
                                -- if unchanged toast, get column name and value from old record
                                coalesce((c).name, (oc).name),
                                case
                                    when (c).name is null then (oc).value
                                    else (c).value
                                end
                            )
                        from
                            unnest(columns) c
                            full outer join unnest(old_columns) oc
                                on (c).name = (oc).name
                        where
                            coalesce((c).is_selectable, (oc).is_selectable)
                            and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                    )
                )
            else '{}'::jsonb
        end
        -- Add "old_record" key for update and delete
        || case
            when action = 'UPDATE' then
                jsonb_build_object(
                        'old_record',
                        (
                            select jsonb_object_agg((c).name, (c).value)
                            from unnest(old_columns) c
                            where
                                (c).is_selectable
                                and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                        )
                    )
            when action = 'DELETE' then
                jsonb_build_object(
                    'old_record',
                    (
                        select jsonb_object_agg((c).name, (c).value)
                        from unnest(old_columns) c
                        where
                            (c).is_selectable
                            and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                            and ( not is_rls_enabled or (c).is_pkey ) -- if RLS enabled, we can't secure deletes so filter to pkey
                    )
                )
            else '{}'::jsonb
        end;

        -- Create the prepared statement
        if is_rls_enabled and action <> 'DELETE' then
            if (select 1 from pg_prepared_statements where name = 'walrus_rls_stmt' limit 1) > 0 then
                deallocate walrus_rls_stmt;
            end if;
            execute realtime.build_prepared_statement_sql('walrus_rls_stmt', entity_, columns);
        end if;

        visible_to_subscription_ids = '{}';

        for subscription_id, claims in (
                select
                    subs.subscription_id,
                    subs.claims
                from
                    unnest(subscriptions) subs
                where
                    subs.entity = entity_
                    and subs.claims_role = working_role
                    and (
                        realtime.is_visible_through_filters(columns, subs.filters)
                        or (
                          action = 'DELETE'
                          and realtime.is_visible_through_filters(old_columns, subs.filters)
                        )
                    )
        ) loop

            if not is_rls_enabled or action = 'DELETE' then
                visible_to_subscription_ids = visible_to_subscription_ids || subscription_id;
            else
                -- Check if RLS allows the role to see the record
                perform
                    -- Trim leading and trailing quotes from working_role because set_config
                    -- doesn't recognize the role as valid if they are included
                    set_config('role', trim(both '"' from working_role::text), true),
                    set_config('request.jwt.claims', claims::text, true);

                execute 'execute walrus_rls_stmt' into subscription_has_access;

                if subscription_has_access then
                    visible_to_subscription_ids = visible_to_subscription_ids || subscription_id;
                end if;
            end if;
        end loop;

        perform set_config('role', null, true);

        return next (
            output,
            is_rls_enabled,
            visible_to_subscription_ids,
            case
                when error_record_exceeds_max_size then array['Error 413: Payload Too Large']
                else '{}'
            end
        )::realtime.wal_rls;

    end if;
end loop;

perform set_config('role', null, true);
end;
$$;


ALTER FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) OWNER TO supabase_admin;

--
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text DEFAULT 'ROW'::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Declare a variable to hold the JSONB representation of the row
    row_data jsonb := '{}'::jsonb;
BEGIN
    IF level = 'STATEMENT' THEN
        RAISE EXCEPTION 'function can only be triggered for each row, not for each statement';
    END IF;
    -- Check the operation type and handle accordingly
    IF operation = 'INSERT' OR operation = 'UPDATE' OR operation = 'DELETE' THEN
        row_data := jsonb_build_object('old_record', OLD, 'record', NEW, 'operation', operation, 'table', table_name, 'schema', table_schema);
        PERFORM realtime.send (row_data, event_name, topic_name);
    ELSE
        RAISE EXCEPTION 'Unexpected operation type: %', operation;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Failed to process the row: %', SQLERRM;
END;

$$;


ALTER FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) OWNER TO supabase_admin;

--
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) RETURNS text
    LANGUAGE sql
    AS $$
      /*
      Builds a sql string that, if executed, creates a prepared statement to
      tests retrive a row from *entity* by its primary key columns.
      Example
          select realtime.build_prepared_statement_sql('public.notes', '{"id"}'::text[], '{"bigint"}'::text[])
      */
          select
      'prepare ' || prepared_statement_name || ' as
          select
              exists(
                  select
                      1
                  from
                      ' || entity || '
                  where
                      ' || string_agg(quote_ident(pkc.name) || '=' || quote_nullable(pkc.value #>> '{}') , ' and ') || '
              )'
          from
              unnest(columns) pkc
          where
              pkc.is_pkey
          group by
              entity
      $$;


ALTER FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) OWNER TO supabase_admin;

--
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime."cast"(val text, type_ regtype) RETURNS jsonb
    LANGUAGE plpgsql IMMUTABLE
    AS $$
declare
  res jsonb;
begin
  if type_::text = 'bytea' then
    return to_jsonb(val);
  end if;
  execute format('select to_jsonb(%L::'|| type_::text || ')', val) into res;
  return res;
end
$$;


ALTER FUNCTION realtime."cast"(val text, type_ regtype) OWNER TO supabase_admin;

--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) RETURNS boolean
    LANGUAGE plpgsql IMMUTABLE
    AS $$
      /*
      Casts *val_1* and *val_2* as type *type_* and check the *op* condition for truthiness
      */
      declare
          op_symbol text = (
              case
                  when op = 'eq' then '='
                  when op = 'neq' then '!='
                  when op = 'lt' then '<'
                  when op = 'lte' then '<='
                  when op = 'gt' then '>'
                  when op = 'gte' then '>='
                  when op = 'in' then '= any'
                  else 'UNKNOWN OP'
              end
          );
          res boolean;
      begin
          execute format(
              'select %L::'|| type_::text || ' ' || op_symbol
              || ' ( %L::'
              || (
                  case
                      when op = 'in' then type_::text || '[]'
                      else type_::text end
              )
              || ')', val_1, val_2) into res;
          return res;
      end;
      $$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) OWNER TO supabase_admin;

--
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) RETURNS boolean
    LANGUAGE sql IMMUTABLE
    AS $_$
    /*
    Should the record be visible (true) or filtered out (false) after *filters* are applied
    */
        select
            -- Default to allowed when no filters present
            $2 is null -- no filters. this should not happen because subscriptions has a default
            or array_length($2, 1) is null -- array length of an empty array is null
            or bool_and(
                coalesce(
                    realtime.check_equality_op(
                        op:=f.op,
                        type_:=coalesce(
                            col.type_oid::regtype, -- null when wal2json version <= 2.4
                            col.type_name::regtype
                        ),
                        -- cast jsonb to text
                        val_1:=col.value #>> '{}',
                        val_2:=f.value
                    ),
                    false -- if null, filter does not match
                )
            )
        from
            unnest(filters) f
            join unnest(columns) col
                on f.column_name = col.name;
    $_$;


ALTER FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) OWNER TO supabase_admin;

--
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS TABLE(wal jsonb, is_rls_enabled boolean, subscription_ids uuid[], errors text[], slot_changes_count bigint)
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
  WITH pub AS (
    SELECT
      concat_ws(
        ',',
        CASE WHEN bool_or(pubinsert) THEN 'insert' ELSE NULL END,
        CASE WHEN bool_or(pubupdate) THEN 'update' ELSE NULL END,
        CASE WHEN bool_or(pubdelete) THEN 'delete' ELSE NULL END
      ) AS w2j_actions,
      coalesce(
        string_agg(
          realtime.quote_wal2json(format('%I.%I', schemaname, tablename)::regclass),
          ','
        ) filter (WHERE ppt.tablename IS NOT NULL AND ppt.tablename NOT LIKE '% %'),
        ''
      ) AS w2j_add_tables
    FROM pg_publication pp
    LEFT JOIN pg_publication_tables ppt ON pp.pubname = ppt.pubname
    WHERE pp.pubname = publication
    GROUP BY pp.pubname
    LIMIT 1
  ),
  -- MATERIALIZED ensures pg_logical_slot_get_changes is called exactly once
  w2j AS MATERIALIZED (
    SELECT x.*, pub.w2j_add_tables
    FROM pub,
         pg_logical_slot_get_changes(
           slot_name, null, max_changes,
           'include-pk', 'true',
           'include-transaction', 'false',
           'include-timestamp', 'true',
           'include-type-oids', 'true',
           'format-version', '2',
           'actions', pub.w2j_actions,
           'add-tables', pub.w2j_add_tables
         ) x
  ),
  -- Count raw slot entries before apply_rls/subscription filter
  slot_count AS (
    SELECT count(*)::bigint AS cnt
    FROM w2j
    WHERE w2j.w2j_add_tables <> ''
  ),
  -- Apply RLS and filter as before
  rls_filtered AS (
    SELECT xyz.wal, xyz.is_rls_enabled, xyz.subscription_ids, xyz.errors
    FROM w2j,
         realtime.apply_rls(
           wal := w2j.data::jsonb,
           max_record_bytes := max_record_bytes
         ) xyz(wal, is_rls_enabled, subscription_ids, errors)
    WHERE w2j.w2j_add_tables <> ''
      AND xyz.subscription_ids[1] IS NOT NULL
  )
  -- Real rows with slot count attached
  SELECT rf.wal, rf.is_rls_enabled, rf.subscription_ids, rf.errors, sc.cnt
  FROM rls_filtered rf, slot_count sc

  UNION ALL

  -- Sentinel row: always returned when no real rows exist so Elixir can
  -- always read slot_changes_count. Identified by wal IS NULL.
  SELECT null, null, null, null, sc.cnt
  FROM slot_count sc
  WHERE NOT EXISTS (SELECT 1 FROM rls_filtered)
$$;


ALTER FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) OWNER TO supabase_admin;

--
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.quote_wal2json(entity regclass) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
      select
        (
          select string_agg('' || ch,'')
          from unnest(string_to_array(nsp.nspname::text, null)) with ordinality x(ch, idx)
          where
            not (x.idx = 1 and x.ch = '"')
            and not (
              x.idx = array_length(string_to_array(nsp.nspname::text, null), 1)
              and x.ch = '"'
            )
        )
        || '.'
        || (
          select string_agg('' || ch,'')
          from unnest(string_to_array(pc.relname::text, null)) with ordinality x(ch, idx)
          where
            not (x.idx = 1 and x.ch = '"')
            and not (
              x.idx = array_length(string_to_array(nsp.nspname::text, null), 1)
              and x.ch = '"'
            )
          )
      from
        pg_class pc
        join pg_namespace nsp
          on pc.relnamespace = nsp.oid
      where
        pc.oid = entity
    $$;


ALTER FUNCTION realtime.quote_wal2json(entity regclass) OWNER TO supabase_admin;

--
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
  final_payload jsonb;
BEGIN
  BEGIN
    -- Generate a new UUID for the id
    generated_id := gen_random_uuid();

    -- Check if payload has an 'id' key, if not, add the generated UUID
    IF payload ? 'id' THEN
      final_payload := payload;
    ELSE
      final_payload := jsonb_set(payload, '{id}', to_jsonb(generated_id));
    END IF;

    -- Set the topic configuration
    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    -- Attempt to insert the message
    INSERT INTO realtime.messages (id, payload, event, topic, private, extension)
    VALUES (generated_id, final_payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      -- Capture and notify the error
      RAISE WARNING 'ErrorSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) OWNER TO supabase_admin;

--
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.subscription_check_filters() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
    /*
    Validates that the user defined filters for a subscription:
    - refer to valid columns that the claimed role may access
    - values are coercable to the correct column type
    */
    declare
        col_names text[] = coalesce(
                array_agg(c.column_name order by c.ordinal_position),
                '{}'::text[]
            )
            from
                information_schema.columns c
            where
                format('%I.%I', c.table_schema, c.table_name)::regclass = new.entity
                and pg_catalog.has_column_privilege(
                    (new.claims ->> 'role'),
                    format('%I.%I', c.table_schema, c.table_name)::regclass,
                    c.column_name,
                    'SELECT'
                );
        filter realtime.user_defined_filter;
        col_type regtype;

        in_val jsonb;
    begin
        for filter in select * from unnest(new.filters) loop
            -- Filtered column is valid
            if not filter.column_name = any(col_names) then
                raise exception 'invalid column for filter %', filter.column_name;
            end if;

            -- Type is sanitized and safe for string interpolation
            col_type = (
                select atttypid::regtype
                from pg_catalog.pg_attribute
                where attrelid = new.entity
                      and attname = filter.column_name
            );
            if col_type is null then
                raise exception 'failed to lookup type for column %', filter.column_name;
            end if;

            -- Set maximum number of entries for in filter
            if filter.op = 'in'::realtime.equality_op then
                in_val = realtime.cast(filter.value, (col_type::text || '[]')::regtype);
                if coalesce(jsonb_array_length(in_val), 0) > 100 then
                    raise exception 'too many values for `in` filter. Maximum 100';
                end if;
            else
                -- raises an exception if value is not coercable to type
                perform realtime.cast(filter.value, col_type);
            end if;

        end loop;

        -- Apply consistent order to filters so the unique constraint on
        -- (subscription_id, entity, filters) can't be tricked by a different filter order
        new.filters = coalesce(
            array_agg(f order by f.column_name, f.op, f.value),
            '{}'
        ) from unnest(new.filters) f;

        return new;
    end;
    $$;


ALTER FUNCTION realtime.subscription_check_filters() OWNER TO supabase_admin;

--
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


ALTER FUNCTION realtime.to_regrole(role_name text) OWNER TO supabase_admin;

--
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


ALTER FUNCTION realtime.topic() OWNER TO supabase_realtime_admin;

--
-- Name: allow_any_operation(text[]); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_any_operation(expected_operations text[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT CASE
      WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
      ELSE raw_operation
    END AS current_operation
    FROM current_operation
  )
  SELECT EXISTS (
    SELECT 1
    FROM normalized n
    CROSS JOIN LATERAL unnest(expected_operations) AS expected_operation
    WHERE expected_operation IS NOT NULL
      AND expected_operation <> ''
      AND n.current_operation = CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END
  );
$$;


ALTER FUNCTION storage.allow_any_operation(expected_operations text[]) OWNER TO supabase_storage_admin;

--
-- Name: allow_only_operation(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_only_operation(expected_operation text) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT
      CASE
        WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
        ELSE raw_operation
      END AS current_operation,
      CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END AS requested_operation
    FROM current_operation
  )
  SELECT CASE
    WHEN requested_operation IS NULL OR requested_operation = '' THEN FALSE
    ELSE COALESCE(current_operation = requested_operation, FALSE)
  END
  FROM normalized;
$$;


ALTER FUNCTION storage.allow_only_operation(expected_operation text) OWNER TO supabase_storage_admin;

--
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO "storage"."objects" ("bucket_id", "name", "owner", "metadata") VALUES (bucketid, name, owner, metadata);
  -- hack to rollback the successful insert
  RAISE sqlstate 'PT200' using
  message = 'ROLLBACK',
  detail = 'rollback successful insert';
END
$$;


ALTER FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) OWNER TO supabase_storage_admin;

--
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.enforce_bucket_name_length() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
    if length(new.name) > 100 then
        raise exception 'bucket name "%" is too long (% characters). Max is 100.', new.name, length(new.name);
    end if;
    return new;
end;
$$;


ALTER FUNCTION storage.enforce_bucket_name_length() OWNER TO supabase_storage_admin;

--
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.extension(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
    _filename text;
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Get the last path segment (the actual filename)
    SELECT _parts[array_length(_parts, 1)] INTO _filename;
    -- Extract extension: reverse, split on '.', then reverse again
    RETURN reverse(split_part(reverse(_filename), '.', 1));
END
$$;


ALTER FUNCTION storage.extension(name text) OWNER TO supabase_storage_admin;

--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE plpgsql
    AS $$
DECLARE
_parts text[];
BEGIN
	select string_to_array(name, '/') into _parts;
	return _parts[array_length(_parts,1)];
END
$$;


ALTER FUNCTION storage.filename(name text) OWNER TO supabase_storage_admin;

--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Return everything except the last segment
    RETURN _parts[1 : array_length(_parts,1) - 1];
END
$$;


ALTER FUNCTION storage.foldername(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_common_prefix(text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
SELECT CASE
    WHEN position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)) > 0
    THEN left(p_key, length(p_prefix) + position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)))
    ELSE NULL
END;
$$;


ALTER FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) OWNER TO supabase_storage_admin;

--
-- Name: get_size_by_bucket(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_size_by_bucket() RETURNS TABLE(size bigint, bucket_id text)
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    return query
        select sum((metadata->>'size')::bigint)::bigint as size, obj.bucket_id
        from "storage".objects as obj
        group by obj.bucket_id;
END
$$;


ALTER FUNCTION storage.get_size_by_bucket() OWNER TO supabase_storage_admin;

--
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, next_key_token text DEFAULT ''::text, next_upload_token text DEFAULT ''::text) RETURNS TABLE(key text, id text, created_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $_$
BEGIN
    RETURN QUERY EXECUTE
        'SELECT DISTINCT ON(key COLLATE "C") * from (
            SELECT
                CASE
                    WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                        substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1)))
                    ELSE
                        key
                END AS key, id, created_at
            FROM
                storage.s3_multipart_uploads
            WHERE
                bucket_id = $5 AND
                key ILIKE $1 || ''%'' AND
                CASE
                    WHEN $4 != '''' AND $6 = '''' THEN
                        CASE
                            WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                                substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1))) COLLATE "C" > $4
                            ELSE
                                key COLLATE "C" > $4
                            END
                    ELSE
                        true
                END AND
                CASE
                    WHEN $6 != '''' THEN
                        id COLLATE "C" > $6
                    ELSE
                        true
                    END
            ORDER BY
                key COLLATE "C" ASC, created_at ASC) as e order by key COLLATE "C" LIMIT $3'
        USING prefix_param, delimiter_param, max_keys, next_key_token, bucket_id, next_upload_token;
END;
$_$;


ALTER FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, next_key_token text, next_upload_token text) OWNER TO supabase_storage_admin;

--
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, start_after text DEFAULT ''::text, next_token text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, metadata jsonb, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;

    -- Configuration
    v_is_asc BOOLEAN;
    v_prefix TEXT;
    v_start TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_is_asc := lower(coalesce(sort_order, 'asc')) = 'asc';
    v_prefix := coalesce(prefix_param, '');
    v_start := CASE WHEN coalesce(next_token, '') <> '' THEN next_token ELSE coalesce(start_after, '') END;
    v_file_batch_size := LEAST(GREATEST(max_keys * 2, 100), 1000);

    -- Calculate upper bound for prefix filtering (bytewise, using COLLATE "C")
    IF v_prefix = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix, 1) = delimiter_param THEN
        v_upper_bound := left(v_prefix, -1) || chr(ascii(delimiter_param) + 1);
    ELSE
        v_upper_bound := left(v_prefix, -1) || chr(ascii(right(v_prefix, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'AND o.name COLLATE "C" < $3 ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'AND o.name COLLATE "C" >= $3 ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- ========================================================================
    -- SEEK INITIALIZATION: Determine starting position
    -- ========================================================================
    IF v_start = '' THEN
        IF v_is_asc THEN
            v_next_seek := v_prefix;
        ELSE
            -- DESC without cursor: find the last item in range
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;

            IF v_next_seek IS NOT NULL THEN
                v_next_seek := v_next_seek || delimiter_param;
            ELSE
                RETURN;
            END IF;
        END IF;
    ELSE
        -- Cursor provided: determine if it refers to a folder or leaf
        IF EXISTS (
            SELECT 1 FROM storage.objects o
            WHERE o.bucket_id = _bucket_id
              AND o.name COLLATE "C" LIKE v_start || delimiter_param || '%'
            LIMIT 1
        ) THEN
            -- Cursor refers to a folder
            IF v_is_asc THEN
                v_next_seek := v_start || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_start || delimiter_param;
            END IF;
        ELSE
            -- Cursor refers to a leaf object
            IF v_is_asc THEN
                v_next_seek := v_start || delimiter_param;
            ELSE
                v_next_seek := v_start;
            END IF;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= max_keys;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(v_peek_name, v_prefix, delimiter_param);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Emit and skip to next folder (no heap access needed)
            name := rtrim(v_common_prefix, delimiter_param);
            id := NULL;
            updated_at := NULL;
            created_at := NULL;
            last_accessed_at := NULL;
            metadata := NULL;
            RETURN NEXT;
            v_count := v_count + 1;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := left(v_common_prefix, -1) || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_common_prefix;
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query USING _bucket_id, v_next_seek,
                CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix) ELSE v_prefix END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(v_current.name, v_prefix, delimiter_param);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := v_current.name;
                    EXIT;
                END IF;

                -- Emit file
                name := v_current.name;
                id := v_current.id;
                updated_at := v_current.updated_at;
                created_at := v_current.created_at;
                last_accessed_at := v_current.last_accessed_at;
                metadata := v_current.metadata;
                RETURN NEXT;
                v_count := v_count + 1;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := v_current.name || delimiter_param;
                ELSE
                    v_next_seek := v_current.name;
                END IF;

                EXIT WHEN v_count >= max_keys;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer, start_after text, next_token text, sort_order text) OWNER TO supabase_storage_admin;

--
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


ALTER FUNCTION storage.operation() OWNER TO supabase_storage_admin;

--
-- Name: protect_delete(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.protect_delete() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Check if storage.allow_delete_query is set to 'true'
    IF COALESCE(current_setting('storage.allow_delete_query', true), 'false') != 'true' THEN
        RAISE EXCEPTION 'Direct deletion from storage tables is not allowed. Use the Storage API instead.'
            USING HINT = 'This prevents accidental data loss from orphaned objects.',
                  ERRCODE = '42501';
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION storage.protect_delete() OWNER TO supabase_storage_admin;

--
-- Name: search(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;
    v_delimiter CONSTANT TEXT := '/';

    -- Configuration
    v_limit INT;
    v_prefix TEXT;
    v_prefix_lower TEXT;
    v_is_asc BOOLEAN;
    v_order_by TEXT;
    v_sort_order TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;
    v_skipped INT := 0;
BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_limit := LEAST(coalesce(limits, 100), 1500);
    v_prefix := coalesce(prefix, '') || coalesce(search, '');
    v_prefix_lower := lower(v_prefix);
    v_is_asc := lower(coalesce(sortorder, 'asc')) = 'asc';
    v_file_batch_size := LEAST(GREATEST(v_limit * 2, 100), 1000);

    -- Validate sort column
    CASE lower(coalesce(sortcolumn, 'name'))
        WHEN 'name' THEN v_order_by := 'name';
        WHEN 'updated_at' THEN v_order_by := 'updated_at';
        WHEN 'created_at' THEN v_order_by := 'created_at';
        WHEN 'last_accessed_at' THEN v_order_by := 'last_accessed_at';
        ELSE v_order_by := 'name';
    END CASE;

    v_sort_order := CASE WHEN v_is_asc THEN 'asc' ELSE 'desc' END;

    -- ========================================================================
    -- NON-NAME SORTING: Use path_tokens approach (unchanged)
    -- ========================================================================
    IF v_order_by != 'name' THEN
        RETURN QUERY EXECUTE format(
            $sql$
            WITH folders AS (
                SELECT path_tokens[$1] AS folder
                FROM storage.objects
                WHERE objects.name ILIKE $2 || '%%'
                  AND bucket_id = $3
                  AND array_length(objects.path_tokens, 1) <> $1
                GROUP BY folder
                ORDER BY folder %s
            )
            (SELECT folder AS "name",
                   NULL::uuid AS id,
                   NULL::timestamptz AS updated_at,
                   NULL::timestamptz AS created_at,
                   NULL::timestamptz AS last_accessed_at,
                   NULL::jsonb AS metadata FROM folders)
            UNION ALL
            (SELECT path_tokens[$1] AS "name",
                   id, updated_at, created_at, last_accessed_at, metadata
             FROM storage.objects
             WHERE objects.name ILIKE $2 || '%%'
               AND bucket_id = $3
               AND array_length(objects.path_tokens, 1) = $1
             ORDER BY %I %s)
            LIMIT $4 OFFSET $5
            $sql$, v_sort_order, v_order_by, v_sort_order
        ) USING levels, v_prefix, bucketname, v_limit, offsets;
        RETURN;
    END IF;

    -- ========================================================================
    -- NAME SORTING: Hybrid skip-scan with batch optimization
    -- ========================================================================

    -- Calculate upper bound for prefix filtering
    IF v_prefix_lower = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix_lower, 1) = v_delimiter THEN
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(v_delimiter) + 1);
    ELSE
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(right(v_prefix_lower, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'AND lower(o.name) COLLATE "C" < $3 ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'AND lower(o.name) COLLATE "C" >= $3 ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- Initialize seek position
    IF v_is_asc THEN
        v_next_seek := v_prefix_lower;
    ELSE
        -- DESC: find the last item in range first (static SQL)
        IF v_upper_bound IS NOT NULL THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower AND lower(o.name) COLLATE "C" < v_upper_bound
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSIF v_prefix_lower <> '' THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSE
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        END IF;

        IF v_peek_name IS NOT NULL THEN
            v_next_seek := lower(v_peek_name) || v_delimiter;
        ELSE
            RETURN;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= v_limit;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix_lower <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(lower(v_peek_name), v_prefix_lower, v_delimiter);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Handle offset, emit if needed, skip to next folder
            IF v_skipped < offsets THEN
                v_skipped := v_skipped + 1;
            ELSE
                name := split_part(rtrim(storage.get_common_prefix(v_peek_name, v_prefix, v_delimiter), v_delimiter), v_delimiter, levels);
                id := NULL;
                updated_at := NULL;
                created_at := NULL;
                last_accessed_at := NULL;
                metadata := NULL;
                RETURN NEXT;
                v_count := v_count + 1;
            END IF;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := lower(left(v_common_prefix, -1)) || chr(ascii(v_delimiter) + 1);
            ELSE
                v_next_seek := lower(v_common_prefix);
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix_lower is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query
                USING bucketname, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix_lower) ELSE v_prefix_lower END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(lower(v_current.name), v_prefix_lower, v_delimiter);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := lower(v_current.name);
                    EXIT;
                END IF;

                -- Handle offset skipping
                IF v_skipped < offsets THEN
                    v_skipped := v_skipped + 1;
                ELSE
                    -- Emit file
                    name := split_part(v_current.name, v_delimiter, levels);
                    id := v_current.id;
                    updated_at := v_current.updated_at;
                    created_at := v_current.created_at;
                    last_accessed_at := v_current.last_accessed_at;
                    metadata := v_current.metadata;
                    RETURN NEXT;
                    v_count := v_count + 1;
                END IF;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := lower(v_current.name) || v_delimiter;
                ELSE
                    v_next_seek := lower(v_current.name);
                END IF;

                EXIT WHEN v_count >= v_limit;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.search(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_by_timestamp(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_cursor_op text;
    v_query text;
    v_prefix text;
BEGIN
    v_prefix := coalesce(p_prefix, '');

    IF p_sort_order = 'asc' THEN
        v_cursor_op := '>';
    ELSE
        v_cursor_op := '<';
    END IF;

    v_query := format($sql$
        WITH raw_objects AS (
            SELECT
                o.name AS obj_name,
                o.id AS obj_id,
                o.updated_at AS obj_updated_at,
                o.created_at AS obj_created_at,
                o.last_accessed_at AS obj_last_accessed_at,
                o.metadata AS obj_metadata,
                storage.get_common_prefix(o.name, $1, '/') AS common_prefix
            FROM storage.objects o
            WHERE o.bucket_id = $2
              AND o.name COLLATE "C" LIKE $1 || '%%'
        ),
        -- Aggregate common prefixes (folders)
        -- Both created_at and updated_at use MIN(obj_created_at) to match the old prefixes table behavior
        aggregated_prefixes AS (
            SELECT
                rtrim(common_prefix, '/') AS name,
                NULL::uuid AS id,
                MIN(obj_created_at) AS updated_at,
                MIN(obj_created_at) AS created_at,
                NULL::timestamptz AS last_accessed_at,
                NULL::jsonb AS metadata,
                TRUE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NOT NULL
            GROUP BY common_prefix
        ),
        leaf_objects AS (
            SELECT
                obj_name AS name,
                obj_id AS id,
                obj_updated_at AS updated_at,
                obj_created_at AS created_at,
                obj_last_accessed_at AS last_accessed_at,
                obj_metadata AS metadata,
                FALSE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NULL
        ),
        combined AS (
            SELECT * FROM aggregated_prefixes
            UNION ALL
            SELECT * FROM leaf_objects
        ),
        filtered AS (
            SELECT *
            FROM combined
            WHERE (
                $5 = ''
                OR ROW(
                    date_trunc('milliseconds', %I),
                    name COLLATE "C"
                ) %s ROW(
                    COALESCE(NULLIF($6, '')::timestamptz, 'epoch'::timestamptz),
                    $5
                )
            )
        )
        SELECT
            split_part(name, '/', $3) AS key,
            name,
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata
        FROM filtered
        ORDER BY
            COALESCE(date_trunc('milliseconds', %I), 'epoch'::timestamptz) %s,
            name COLLATE "C" %s
        LIMIT $4
    $sql$,
        p_sort_column,
        v_cursor_op,
        p_sort_column,
        p_sort_order,
        p_sort_order
    );

    RETURN QUERY EXECUTE v_query
    USING v_prefix, p_bucket_id, p_level, p_limit, p_start_after, p_sort_column_after;
END;
$_$;


ALTER FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: search_v2(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer DEFAULT 100, levels integer DEFAULT 1, start_after text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, sort_column text DEFAULT 'name'::text, sort_column_after text DEFAULT ''::text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $$
DECLARE
    v_sort_col text;
    v_sort_ord text;
    v_limit int;
BEGIN
    -- Cap limit to maximum of 1500 records
    v_limit := LEAST(coalesce(limits, 100), 1500);

    -- Validate and normalize sort_order
    v_sort_ord := lower(coalesce(sort_order, 'asc'));
    IF v_sort_ord NOT IN ('asc', 'desc') THEN
        v_sort_ord := 'asc';
    END IF;

    -- Validate and normalize sort_column
    v_sort_col := lower(coalesce(sort_column, 'name'));
    IF v_sort_col NOT IN ('name', 'updated_at', 'created_at') THEN
        v_sort_col := 'name';
    END IF;

    -- Route to appropriate implementation
    IF v_sort_col = 'name' THEN
        -- Use list_objects_with_delimiter for name sorting (most efficient: O(k * log n))
        RETURN QUERY
        SELECT
            split_part(l.name, '/', levels) AS key,
            l.name AS name,
            l.id,
            l.updated_at,
            l.created_at,
            l.last_accessed_at,
            l.metadata
        FROM storage.list_objects_with_delimiter(
            bucket_name,
            coalesce(prefix, ''),
            '/',
            v_limit,
            start_after,
            '',
            v_sort_ord
        ) l;
    ELSE
        -- Use aggregation approach for timestamp sorting
        -- Not efficient for large datasets but supports correct pagination
        RETURN QUERY SELECT * FROM storage.search_by_timestamp(
            prefix, bucket_name, v_limit, levels, start_after,
            v_sort_ord, v_sort_col, sort_column_after
        );
    END IF;
END;
$$;


ALTER FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer, levels integer, start_after text, sort_order text, sort_column text, sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW; 
END;
$$;


ALTER FUNCTION storage.update_updated_at_column() OWNER TO supabase_storage_admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE auth.audit_log_entries OWNER TO supabase_auth_admin;

--
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- Name: custom_oauth_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.custom_oauth_providers (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    provider_type text NOT NULL,
    identifier text NOT NULL,
    name text NOT NULL,
    client_id text NOT NULL,
    client_secret text NOT NULL,
    acceptable_client_ids text[] DEFAULT '{}'::text[] NOT NULL,
    scopes text[] DEFAULT '{}'::text[] NOT NULL,
    pkce_enabled boolean DEFAULT true NOT NULL,
    attribute_mapping jsonb DEFAULT '{}'::jsonb NOT NULL,
    authorization_params jsonb DEFAULT '{}'::jsonb NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    email_optional boolean DEFAULT false NOT NULL,
    issuer text,
    discovery_url text,
    skip_nonce_check boolean DEFAULT false NOT NULL,
    cached_discovery jsonb,
    discovery_cached_at timestamp with time zone,
    authorization_url text,
    token_url text,
    userinfo_url text,
    jwks_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT custom_oauth_providers_authorization_url_https CHECK (((authorization_url IS NULL) OR (authorization_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_authorization_url_length CHECK (((authorization_url IS NULL) OR (char_length(authorization_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_client_id_length CHECK (((char_length(client_id) >= 1) AND (char_length(client_id) <= 512))),
    CONSTRAINT custom_oauth_providers_discovery_url_length CHECK (((discovery_url IS NULL) OR (char_length(discovery_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_identifier_format CHECK ((identifier ~ '^[a-z0-9][a-z0-9:-]{0,48}[a-z0-9]$'::text)),
    CONSTRAINT custom_oauth_providers_issuer_length CHECK (((issuer IS NULL) OR ((char_length(issuer) >= 1) AND (char_length(issuer) <= 2048)))),
    CONSTRAINT custom_oauth_providers_jwks_uri_https CHECK (((jwks_uri IS NULL) OR (jwks_uri ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_jwks_uri_length CHECK (((jwks_uri IS NULL) OR (char_length(jwks_uri) <= 2048))),
    CONSTRAINT custom_oauth_providers_name_length CHECK (((char_length(name) >= 1) AND (char_length(name) <= 100))),
    CONSTRAINT custom_oauth_providers_oauth2_requires_endpoints CHECK (((provider_type <> 'oauth2'::text) OR ((authorization_url IS NOT NULL) AND (token_url IS NOT NULL) AND (userinfo_url IS NOT NULL)))),
    CONSTRAINT custom_oauth_providers_oidc_discovery_url_https CHECK (((provider_type <> 'oidc'::text) OR (discovery_url IS NULL) OR (discovery_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_issuer_https CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NULL) OR (issuer ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_requires_issuer CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NOT NULL))),
    CONSTRAINT custom_oauth_providers_provider_type_check CHECK ((provider_type = ANY (ARRAY['oauth2'::text, 'oidc'::text]))),
    CONSTRAINT custom_oauth_providers_token_url_https CHECK (((token_url IS NULL) OR (token_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_token_url_length CHECK (((token_url IS NULL) OR (char_length(token_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_userinfo_url_https CHECK (((userinfo_url IS NULL) OR (userinfo_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_userinfo_url_length CHECK (((userinfo_url IS NULL) OR (char_length(userinfo_url) <= 2048)))
);


ALTER TABLE auth.custom_oauth_providers OWNER TO supabase_auth_admin;

--
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.flow_state (
    id uuid NOT NULL,
    user_id uuid,
    auth_code text,
    code_challenge_method auth.code_challenge_method,
    code_challenge text,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone,
    invite_token text,
    referrer text,
    oauth_client_state_id uuid,
    linking_target_id uuid,
    email_optional boolean DEFAULT false NOT NULL
);


ALTER TABLE auth.flow_state OWNER TO supabase_auth_admin;

--
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.flow_state IS 'Stores metadata for all OAuth/SSO login flows';


--
-- Name: identities; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    email text GENERATED ALWAYS AS (lower((identity_data ->> 'email'::text))) STORED,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE auth.identities OWNER TO supabase_auth_admin;

--
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- Name: instances; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


ALTER TABLE auth.instances OWNER TO supabase_auth_admin;

--
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


ALTER TABLE auth.mfa_amr_claims OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_challenges (
    id uuid NOT NULL,
    factor_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    verified_at timestamp with time zone,
    ip_address inet NOT NULL,
    otp_code text,
    web_authn_session_data jsonb
);


ALTER TABLE auth.mfa_challenges OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_factors (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    friendly_name text,
    factor_type auth.factor_type NOT NULL,
    status auth.factor_status NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid,
    last_webauthn_challenge_data jsonb
);


ALTER TABLE auth.mfa_factors OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- Name: COLUMN mfa_factors.last_webauthn_challenge_data; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.mfa_factors.last_webauthn_challenge_data IS 'Stores the latest WebAuthn challenge data including attestation/assertion for customer verification';


--
-- Name: oauth_authorizations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_authorizations (
    id uuid NOT NULL,
    authorization_id text NOT NULL,
    client_id uuid NOT NULL,
    user_id uuid,
    redirect_uri text NOT NULL,
    scope text NOT NULL,
    state text,
    resource text,
    code_challenge text,
    code_challenge_method auth.code_challenge_method,
    response_type auth.oauth_response_type DEFAULT 'code'::auth.oauth_response_type NOT NULL,
    status auth.oauth_authorization_status DEFAULT 'pending'::auth.oauth_authorization_status NOT NULL,
    authorization_code text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone DEFAULT (now() + '00:03:00'::interval) NOT NULL,
    approved_at timestamp with time zone,
    nonce text,
    CONSTRAINT oauth_authorizations_authorization_code_length CHECK ((char_length(authorization_code) <= 255)),
    CONSTRAINT oauth_authorizations_code_challenge_length CHECK ((char_length(code_challenge) <= 128)),
    CONSTRAINT oauth_authorizations_expires_at_future CHECK ((expires_at > created_at)),
    CONSTRAINT oauth_authorizations_nonce_length CHECK ((char_length(nonce) <= 255)),
    CONSTRAINT oauth_authorizations_redirect_uri_length CHECK ((char_length(redirect_uri) <= 2048)),
    CONSTRAINT oauth_authorizations_resource_length CHECK ((char_length(resource) <= 2048)),
    CONSTRAINT oauth_authorizations_scope_length CHECK ((char_length(scope) <= 4096)),
    CONSTRAINT oauth_authorizations_state_length CHECK ((char_length(state) <= 4096))
);


ALTER TABLE auth.oauth_authorizations OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_client_states (
    id uuid NOT NULL,
    provider_type text NOT NULL,
    code_verifier text,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE auth.oauth_client_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE oauth_client_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.oauth_client_states IS 'Stores OAuth states for third-party provider authentication flows where Supabase acts as the OAuth client.';


--
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_clients (
    id uuid NOT NULL,
    client_secret_hash text,
    registration_type auth.oauth_registration_type NOT NULL,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    client_name text,
    client_uri text,
    logo_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    client_type auth.oauth_client_type DEFAULT 'confidential'::auth.oauth_client_type NOT NULL,
    token_endpoint_auth_method text NOT NULL,
    CONSTRAINT oauth_clients_client_name_length CHECK ((char_length(client_name) <= 1024)),
    CONSTRAINT oauth_clients_client_uri_length CHECK ((char_length(client_uri) <= 2048)),
    CONSTRAINT oauth_clients_logo_uri_length CHECK ((char_length(logo_uri) <= 2048)),
    CONSTRAINT oauth_clients_token_endpoint_auth_method_check CHECK ((token_endpoint_auth_method = ANY (ARRAY['client_secret_basic'::text, 'client_secret_post'::text, 'none'::text])))
);


ALTER TABLE auth.oauth_clients OWNER TO supabase_auth_admin;

--
-- Name: oauth_consents; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_consents (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    client_id uuid NOT NULL,
    scopes text NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT oauth_consents_revoked_after_granted CHECK (((revoked_at IS NULL) OR (revoked_at >= granted_at))),
    CONSTRAINT oauth_consents_scopes_length CHECK ((char_length(scopes) <= 2048)),
    CONSTRAINT oauth_consents_scopes_not_empty CHECK ((char_length(TRIM(BOTH FROM scopes)) > 0))
);


ALTER TABLE auth.oauth_consents OWNER TO supabase_auth_admin;

--
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.one_time_tokens (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    token_type auth.one_time_token_type NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    CONSTRAINT one_time_tokens_token_hash_check CHECK ((char_length(token_hash) > 0))
);


ALTER TABLE auth.one_time_tokens OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.refresh_tokens (
    instance_id uuid,
    id bigint NOT NULL,
    token character varying(255),
    user_id character varying(255),
    revoked boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    parent character varying(255),
    session_id uuid
);


ALTER TABLE auth.refresh_tokens OWNER TO supabase_auth_admin;

--
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: supabase_auth_admin
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE auth.refresh_tokens_id_seq OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: supabase_auth_admin
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_providers (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    name_id_format text,
    CONSTRAINT "entity_id not empty" CHECK ((char_length(entity_id) > 0)),
    CONSTRAINT "metadata_url not empty" CHECK (((metadata_url = NULL::text) OR (char_length(metadata_url) > 0))),
    CONSTRAINT "metadata_xml not empty" CHECK ((char_length(metadata_xml) > 0))
);


ALTER TABLE auth.saml_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_relay_states (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    flow_state_id uuid,
    CONSTRAINT "request_id not empty" CHECK ((char_length(request_id) > 0))
);


ALTER TABLE auth.saml_relay_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


ALTER TABLE auth.schema_migrations OWNER TO supabase_auth_admin;

--
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- Name: sessions; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    factor_id uuid,
    aal auth.aal_level,
    not_after timestamp with time zone,
    refreshed_at timestamp without time zone,
    user_agent text,
    ip inet,
    tag text,
    oauth_client_id uuid,
    refresh_token_hmac_key text,
    refresh_token_counter bigint,
    scopes text,
    CONSTRAINT sessions_scopes_length CHECK ((char_length(scopes) <= 4096))
);


ALTER TABLE auth.sessions OWNER TO supabase_auth_admin;

--
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- Name: COLUMN sessions.refresh_token_hmac_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_hmac_key IS 'Holds a HMAC-SHA256 key used to sign refresh tokens for this session.';


--
-- Name: COLUMN sessions.refresh_token_counter; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_counter IS 'Holds the ID (counter) of the last issued refresh token.';


--
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


ALTER TABLE auth.sso_domains OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


ALTER TABLE auth.sso_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- Name: users; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.users (
    instance_id uuid,
    id uuid NOT NULL,
    aud character varying(255),
    role character varying(255),
    email character varying(255),
    encrypted_password character varying(255),
    email_confirmed_at timestamp with time zone,
    invited_at timestamp with time zone,
    confirmation_token character varying(255),
    confirmation_sent_at timestamp with time zone,
    recovery_token character varying(255),
    recovery_sent_at timestamp with time zone,
    email_change_token_new character varying(255),
    email_change character varying(255),
    email_change_sent_at timestamp with time zone,
    last_sign_in_at timestamp with time zone,
    raw_app_meta_data jsonb,
    raw_user_meta_data jsonb,
    is_super_admin boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    phone text DEFAULT NULL::character varying,
    phone_confirmed_at timestamp with time zone,
    phone_change text DEFAULT ''::character varying,
    phone_change_token character varying(255) DEFAULT ''::character varying,
    phone_change_sent_at timestamp with time zone,
    confirmed_at timestamp with time zone GENERATED ALWAYS AS (LEAST(email_confirmed_at, phone_confirmed_at)) STORED,
    email_change_token_current character varying(255) DEFAULT ''::character varying,
    email_change_confirm_status smallint DEFAULT 0,
    banned_until timestamp with time zone,
    reauthentication_token character varying(255) DEFAULT ''::character varying,
    reauthentication_sent_at timestamp with time zone,
    is_sso_user boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    is_anonymous boolean DEFAULT false NOT NULL,
    CONSTRAINT users_email_change_confirm_status_check CHECK (((email_change_confirm_status >= 0) AND (email_change_confirm_status <= 2)))
);


ALTER TABLE auth.users OWNER TO supabase_auth_admin;

--
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- Name: webauthn_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_challenges (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    challenge_type text NOT NULL,
    session_data jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    CONSTRAINT webauthn_challenges_challenge_type_check CHECK ((challenge_type = ANY (ARRAY['signup'::text, 'registration'::text, 'authentication'::text])))
);


ALTER TABLE auth.webauthn_challenges OWNER TO supabase_auth_admin;

--
-- Name: webauthn_credentials; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_credentials (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    credential_id bytea NOT NULL,
    public_key bytea NOT NULL,
    attestation_type text DEFAULT ''::text NOT NULL,
    aaguid uuid,
    sign_count bigint DEFAULT 0 NOT NULL,
    transports jsonb DEFAULT '[]'::jsonb NOT NULL,
    backup_eligible boolean DEFAULT false NOT NULL,
    backed_up boolean DEFAULT false NOT NULL,
    friendly_name text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    last_used_at timestamp with time zone
);


ALTER TABLE auth.webauthn_credentials OWNER TO supabase_auth_admin;

--
-- Name: Attendance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Attendance" (
    id text NOT NULL,
    "branchId" text NOT NULL,
    "employeeId" text NOT NULL,
    type public."AttendanceType" NOT NULL,
    "timestamp" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "photoUrl" text,
    latitude double precision,
    longitude double precision,
    "deviceId" text,
    status public."AttendanceStatus" DEFAULT 'PENDING'::public."AttendanceStatus" NOT NULL,
    notes text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Attendance" OWNER TO postgres;

--
-- Name: Branch; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Branch" (
    id text NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    address text,
    phone text,
    latitude double precision DEFAULT 0 NOT NULL,
    longitude double precision DEFAULT 0 NOT NULL,
    "maxRadius" double precision DEFAULT 100 NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "openingHours" jsonb,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Branch" OWNER TO postgres;

--
-- Name: Employee; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Employee" (
    id text NOT NULL,
    "branchId" text NOT NULL,
    name text NOT NULL,
    whatsapp text NOT NULL,
    pin text,
    role public."EmployeeRole" DEFAULT 'STAFF'::public."EmployeeRole" NOT NULL,
    "deviceId" text,
    "isActive" boolean DEFAULT true NOT NULL,
    "isGlobalAccess" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Employee" OWNER TO postgres;

--
-- Name: EmployeeAccess; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."EmployeeAccess" (
    id text NOT NULL,
    "employeeId" text NOT NULL,
    "branchId" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."EmployeeAccess" OWNER TO postgres;

--
-- Name: Order; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Order" (
    id text NOT NULL,
    "customerName" text NOT NULL,
    whatsapp text NOT NULL,
    "totalAmount" integer NOT NULL,
    items jsonb NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    "snapToken" text,
    "orderSource" text DEFAULT 'WEB_CUSTOMER'::text NOT NULL,
    "paymentType" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "discountAmount" integer DEFAULT 0 NOT NULL,
    subtotal integer,
    "voucherId" text,
    "orderType" text DEFAULT 'DINE_IN'::text NOT NULL,
    "branchId" text NOT NULL
);


ALTER TABLE public."Order" OWNER TO postgres;

--
-- Name: Product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Product" (
    id text NOT NULL,
    name text NOT NULL,
    description text,
    price integer NOT NULL,
    image text,
    category text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "customizationOptions" jsonb,
    "hasCustomization" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."Product" OWNER TO postgres;

--
-- Name: ProductBranch; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."ProductBranch" (
    id text NOT NULL,
    "productId" text NOT NULL,
    "branchId" text NOT NULL,
    "isAvailable" boolean DEFAULT true NOT NULL,
    "branchPrice" integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."ProductBranch" OWNER TO postgres;

--
-- Name: Settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Settings" (
    id text NOT NULL,
    "adminName" text DEFAULT 'Super Admin'::text NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Settings" OWNER TO postgres;

--
-- Name: Shift; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Shift" (
    id text NOT NULL,
    "cashierName" text NOT NULL,
    "startTime" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "endTime" timestamp(3) without time zone,
    "startCash" integer DEFAULT 0 NOT NULL,
    "expectedCash" integer,
    "actualCash" integer,
    difference integer,
    status text DEFAULT 'OPEN'::text NOT NULL,
    "branchId" text NOT NULL
);


ALTER TABLE public."Shift" OWNER TO postgres;

--
-- Name: Voucher; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Voucher" (
    id text NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    description text,
    type public."VoucherType" NOT NULL,
    value double precision NOT NULL,
    "minPurchase" double precision DEFAULT 0 NOT NULL,
    "maxDiscount" double precision,
    "usageLimit" integer,
    "usageCount" integer DEFAULT 0 NOT NULL,
    "perUserLimit" integer,
    "validFrom" timestamp(3) without time zone NOT NULL,
    "validUntil" timestamp(3) without time zone NOT NULL,
    active boolean DEFAULT true NOT NULL,
    "applicableItems" jsonb,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "applicableCategories" jsonb,
    "happyHourEnd" text,
    "happyHourStart" text,
    "applicableBranches" jsonb
);


ALTER TABLE public."Voucher" OWNER TO postgres;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO postgres;

--
-- Name: messages; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL
)
PARTITION BY RANGE (inserted_at);


ALTER TABLE realtime.messages OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_05_09; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.messages_2026_05_09 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE realtime.messages_2026_05_09 OWNER TO supabase_admin;

--
-- Name: messages_2026_05_10; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.messages_2026_05_10 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE realtime.messages_2026_05_10 OWNER TO supabase_admin;

--
-- Name: messages_2026_05_11; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.messages_2026_05_11 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE realtime.messages_2026_05_11 OWNER TO supabase_admin;

--
-- Name: messages_2026_05_12; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.messages_2026_05_12 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE realtime.messages_2026_05_12 OWNER TO supabase_admin;

--
-- Name: messages_2026_05_13; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.messages_2026_05_13 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE realtime.messages_2026_05_13 OWNER TO supabase_admin;

--
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone
);


ALTER TABLE realtime.schema_migrations OWNER TO supabase_admin;

--
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.subscription (
    id bigint NOT NULL,
    subscription_id uuid NOT NULL,
    entity regclass NOT NULL,
    filters realtime.user_defined_filter[] DEFAULT '{}'::realtime.user_defined_filter[] NOT NULL,
    claims jsonb NOT NULL,
    claims_role regrole GENERATED ALWAYS AS (realtime.to_regrole((claims ->> 'role'::text))) STORED NOT NULL,
    created_at timestamp without time zone DEFAULT timezone('utc'::text, now()) NOT NULL,
    action_filter text DEFAULT '*'::text,
    CONSTRAINT subscription_action_filter_check CHECK ((action_filter = ANY (ARRAY['*'::text, 'INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE realtime.subscription OWNER TO supabase_admin;

--
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE realtime.subscription ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME realtime.subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: buckets; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets (
    id text NOT NULL,
    name text NOT NULL,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    public boolean DEFAULT false,
    avif_autodetection boolean DEFAULT false,
    file_size_limit bigint,
    allowed_mime_types text[],
    owner_id text,
    type storage.buckettype DEFAULT 'STANDARD'::storage.buckettype NOT NULL
);


ALTER TABLE storage.buckets OWNER TO supabase_storage_admin;

--
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_analytics (
    name text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE storage.buckets_analytics OWNER TO supabase_storage_admin;

--
-- Name: buckets_vectors; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_vectors (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'VECTOR'::storage.buckettype NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.buckets_vectors OWNER TO supabase_storage_admin;

--
-- Name: migrations; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE storage.migrations OWNER TO supabase_storage_admin;

--
-- Name: objects; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.objects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_id text,
    name text,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_accessed_at timestamp with time zone DEFAULT now(),
    metadata jsonb,
    path_tokens text[] GENERATED ALWAYS AS (string_to_array(name, '/'::text)) STORED,
    version text,
    owner_id text,
    user_metadata jsonb
);


ALTER TABLE storage.objects OWNER TO supabase_storage_admin;

--
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads (
    id text NOT NULL,
    in_progress_size bigint DEFAULT 0 NOT NULL,
    upload_signature text NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    version text NOT NULL,
    owner_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_metadata jsonb,
    metadata jsonb
);


ALTER TABLE storage.s3_multipart_uploads OWNER TO supabase_storage_admin;

--
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads_parts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    upload_id text NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    part_number integer NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    etag text NOT NULL,
    owner_id text,
    version text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.s3_multipart_uploads_parts OWNER TO supabase_storage_admin;

--
-- Name: vector_indexes; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.vector_indexes (
    id text DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    bucket_id text NOT NULL,
    data_type text NOT NULL,
    dimension integer NOT NULL,
    distance_metric text NOT NULL,
    metadata_configuration jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.vector_indexes OWNER TO supabase_storage_admin;

--
-- Name: messages_2026_05_09; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_05_09 FOR VALUES FROM ('2026-05-09 00:00:00') TO ('2026-05-10 00:00:00');


--
-- Name: messages_2026_05_10; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_05_10 FOR VALUES FROM ('2026-05-10 00:00:00') TO ('2026-05-11 00:00:00');


--
-- Name: messages_2026_05_11; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_05_11 FOR VALUES FROM ('2026-05-11 00:00:00') TO ('2026-05-12 00:00:00');


--
-- Name: messages_2026_05_12; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_05_12 FOR VALUES FROM ('2026-05-12 00:00:00') TO ('2026-05-13 00:00:00');


--
-- Name: messages_2026_05_13; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_05_13 FOR VALUES FROM ('2026-05-13 00:00:00') TO ('2026-05-14 00:00:00');


--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.audit_log_entries (instance_id, id, payload, created_at, ip_address) FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.custom_oauth_providers (id, provider_type, identifier, name, client_id, client_secret, acceptable_client_ids, scopes, pkce_enabled, attribute_mapping, authorization_params, enabled, email_optional, issuer, discovery_url, skip_nonce_check, cached_discovery, discovery_cached_at, authorization_url, token_url, userinfo_url, jwks_uri, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.flow_state (id, user_id, auth_code, code_challenge_method, code_challenge, provider_type, provider_access_token, provider_refresh_token, created_at, updated_at, authentication_method, auth_code_issued_at, invite_token, referrer, oauth_client_state_id, linking_target_id, email_optional) FROM stdin;
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.identities (provider_id, user_id, identity_data, provider, last_sign_in_at, created_at, updated_at, id) FROM stdin;
bda4b89f-1ab4-4477-8da1-abe9f4467c08	bda4b89f-1ab4-4477-8da1-abe9f4467c08	{"sub": "bda4b89f-1ab4-4477-8da1-abe9f4467c08", "email": "kasir@tiknol.com", "email_verified": false, "phone_verified": false}	email	2026-01-22 22:35:08.155202+07	2026-01-22 22:35:08.155261+07	2026-01-22 22:35:08.155261+07	8bc44d1a-1ec1-4516-aa46-c351b2822d29
439b0d6f-3bec-49cf-b5f0-d171f978674c	439b0d6f-3bec-49cf-b5f0-d171f978674c	{"sub": "439b0d6f-3bec-49cf-b5f0-d171f978674c", "email": "admin@tiknol.com", "email_verified": false, "phone_verified": false}	email	2026-01-22 23:41:39.876889+07	2026-01-22 23:41:39.876956+07	2026-01-22 23:41:39.876956+07	1bdb8dfa-06a4-40c6-93c1-c30900c2bd3e
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.instances (id, uuid, raw_base_config, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_amr_claims (session_id, created_at, updated_at, authentication_method, id) FROM stdin;
d4e7e54e-cb33-480b-9058-19f491ce33ab	2026-01-22 22:35:46.871326+07	2026-01-22 22:35:46.871326+07	password	a0a92400-3dd7-43b4-a632-1037ec8f74e4
a5be2855-4102-4c72-9acc-7917870af375	2026-01-22 23:33:18.507772+07	2026-01-22 23:33:18.507772+07	password	0a5d52ce-5cf3-467d-89a5-50aac8eece23
7fcb18f1-4a75-47fe-8158-3621ec29978b	2026-01-22 23:42:07.394491+07	2026-01-22 23:42:07.394491+07	password	eec06db6-ef3f-43ad-a030-2e10a7ed09da
dbe0897c-4388-42d7-9f60-c8ebd417e5fb	2026-01-23 04:56:28.684522+07	2026-01-23 04:56:28.684522+07	password	efc9a85e-3c94-436e-90d0-f66e21ed68e9
2cadb0e1-fddb-40f1-9e79-79c1039c436b	2026-01-23 06:36:42.167084+07	2026-01-23 06:36:42.167084+07	password	ced2abd2-228e-48d6-87ac-a405b4d3337c
eae30d5d-b90d-4ad1-946b-a5792e4b6ee2	2026-01-23 08:24:26.200036+07	2026-01-23 08:24:26.200036+07	password	b020755e-4e97-49ab-bfc7-c406bba04b0b
a1f65378-8295-4f75-b701-1cd9f7edf7a9	2026-01-23 08:29:16.891098+07	2026-01-23 08:29:16.891098+07	password	b2ab9276-b067-413e-b5e7-d54e5e387167
7484a544-c738-4f61-a7f6-55c8dc574f06	2026-02-06 18:09:50.218556+07	2026-02-06 18:09:50.218556+07	password	9bad369e-3eee-41f0-968d-832c0dbe9230
c162a18f-b012-47da-8ad9-0b5ee1f13d90	2026-02-06 21:48:48.655722+07	2026-02-06 21:48:48.655722+07	password	f713492a-7a5f-4cdd-ab38-5b8f522be7cf
68a5f40e-f782-4919-bd5c-7a9132288af7	2026-02-06 21:57:00.376575+07	2026-02-06 21:57:00.376575+07	password	edd1e596-eeb1-493e-8a01-3b8f735f759b
ef9efcfe-c624-4189-929d-cfaf80821f93	2026-02-06 23:07:34.871012+07	2026-02-06 23:07:34.871012+07	password	bed56005-762f-472d-aa6f-fa9c58d2d2b4
2f901ab8-4959-4b53-a062-0b665dec9b57	2026-02-06 23:59:53.560577+07	2026-02-06 23:59:53.560577+07	password	02421dcb-cd70-4f51-b4ea-b9adf3765408
f3fc00f5-6643-4f5d-8652-ce4d0c19b86d	2026-02-07 02:05:24.440405+07	2026-02-07 02:05:24.440405+07	password	1f0790b2-2671-423c-90c9-5ad86dc0f29d
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_challenges (id, factor_id, created_at, verified_at, ip_address, otp_code, web_authn_session_data) FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_factors (id, user_id, friendly_name, factor_type, status, created_at, updated_at, secret, phone, last_challenged_at, web_authn_credential, web_authn_aaguid, last_webauthn_challenge_data) FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_authorizations (id, authorization_id, client_id, user_id, redirect_uri, scope, state, resource, code_challenge, code_challenge_method, response_type, status, authorization_code, created_at, expires_at, approved_at, nonce) FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_client_states (id, provider_type, code_verifier, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_clients (id, client_secret_hash, registration_type, redirect_uris, grant_types, client_name, client_uri, logo_uri, created_at, updated_at, deleted_at, client_type, token_endpoint_auth_method) FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_consents (id, user_id, client_id, scopes, granted_at, revoked_at) FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.one_time_tokens (id, user_id, token_type, token_hash, relates_to, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.refresh_tokens (instance_id, id, token, user_id, revoked, created_at, updated_at, parent, session_id) FROM stdin;
00000000-0000-0000-0000-000000000000	2	rp3ybouck5i3	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-01-22 23:33:18.485836+07	2026-01-22 23:33:18.485836+07	\N	a5be2855-4102-4c72-9acc-7917870af375
00000000-0000-0000-0000-000000000000	1	dt6jyd2zke2w	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-22 22:35:46.8601+07	2026-01-22 23:33:54.158357+07	\N	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	4	wwhlk4lxzmv6	439b0d6f-3bec-49cf-b5f0-d171f978674c	f	2026-01-22 23:42:07.383154+07	2026-01-22 23:42:07.383154+07	\N	7fcb18f1-4a75-47fe-8158-3621ec29978b
00000000-0000-0000-0000-000000000000	3	reuystmxecmg	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-22 23:33:54.159987+07	2026-01-23 00:35:59.385692+07	dt6jyd2zke2w	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	5	j2jzaszdmsjj	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 00:35:59.410179+07	2026-01-23 01:34:07.191027+07	reuystmxecmg	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	6	v4c76zp244pn	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 01:34:07.20548+07	2026-01-23 04:52:06.910314+07	j2jzaszdmsjj	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	7	hstjawe7g4tc	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 04:52:06.933289+07	2026-01-23 07:17:09.651981+07	v4c76zp244pn	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	9	4ihlrbiqz2gv	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 06:36:42.139261+07	2026-01-23 07:52:44.33072+07	\N	2cadb0e1-fddb-40f1-9e79-79c1039c436b
00000000-0000-0000-0000-000000000000	11	p6vwqlbpfqjh	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-01-23 07:52:44.356142+07	2026-01-23 07:52:44.356142+07	4ihlrbiqz2gv	2cadb0e1-fddb-40f1-9e79-79c1039c436b
00000000-0000-0000-0000-000000000000	10	wru2y2qhtvph	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 07:17:09.669468+07	2026-01-23 08:15:28.814369+07	hstjawe7g4tc	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	8	iqwvwcysfkl5	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 04:56:28.676121+07	2026-01-23 08:28:13.648994+07	\N	dbe0897c-4388-42d7-9f60-c8ebd417e5fb
00000000-0000-0000-0000-000000000000	14	sy4aqprp22ck	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-01-23 08:28:13.650433+07	2026-01-23 08:28:13.650433+07	iqwvwcysfkl5	dbe0897c-4388-42d7-9f60-c8ebd417e5fb
00000000-0000-0000-0000-000000000000	12	ec7tzv2sgngo	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 08:15:28.826113+07	2026-01-23 09:17:17.853768+07	wru2y2qhtvph	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	15	hnfshr74qgii	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 08:29:16.889046+07	2026-01-23 09:28:15.049112+07	\N	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	13	itpl5vafln32	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 08:24:26.188443+07	2026-01-23 09:41:05.84847+07	\N	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	18	gkmv633yoqjb	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 09:41:05.850578+07	2026-01-23 10:45:28.844245+07	itpl5vafln32	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	19	jlu565brub2a	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 10:45:28.873519+07	2026-01-23 14:15:03.033749+07	gkmv633yoqjb	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	17	rsxmurxdovmt	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 09:28:15.059609+07	2026-01-23 15:42:41.28763+07	hnfshr74qgii	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	21	wh3df2zeiexk	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 15:42:41.314652+07	2026-01-23 16:41:17.87955+07	rsxmurxdovmt	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	22	4jky2pdwe7kj	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 16:41:17.88486+07	2026-01-23 17:40:28.616086+07	wh3df2zeiexk	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	16	tpo665wndzu4	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 09:17:17.858398+07	2026-01-23 17:41:11.350391+07	ec7tzv2sgngo	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	24	jykvumaje67p	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 17:41:11.367869+07	2026-01-23 18:39:39.446804+07	tpo665wndzu4	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	23	b54x3s4udxgr	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 17:40:28.628571+07	2026-01-23 18:39:43.036051+07	4jky2pdwe7kj	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	20	ezzhl4pfb6hj	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 14:15:03.053233+07	2026-01-23 19:08:02.595311+07	jlu565brub2a	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	27	wdriaqsdog6o	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 19:08:02.600038+07	2026-01-23 20:09:39.334871+07	ezzhl4pfb6hj	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	25	vtqukocjfwt6	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 18:39:39.456244+07	2026-01-23 20:44:46.505147+07	jykvumaje67p	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	26	rzxcfpowzy7i	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 18:39:43.036414+07	2026-01-23 20:53:08.604218+07	b54x3s4udxgr	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	28	tokivoezervu	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 20:09:39.350061+07	2026-01-23 21:12:26.3434+07	wdriaqsdog6o	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	31	vvqe2c4437kt	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 21:12:26.350698+07	2026-01-24 02:14:04.069318+07	tokivoezervu	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	30	vfdemi62qxbb	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 20:53:08.620215+07	2026-01-24 02:21:00.894712+07	rzxcfpowzy7i	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	33	nw2gtbgcg6fm	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-24 02:21:00.909101+07	2026-01-24 17:06:13.674125+07	vfdemi62qxbb	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	34	kzcxmlxungwe	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-24 17:06:13.703183+07	2026-01-24 19:38:19.534116+07	nw2gtbgcg6fm	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	35	yly6gvzhca2q	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-24 19:38:19.559941+07	2026-01-24 21:03:10.159598+07	kzcxmlxungwe	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	32	pbcbtktanvky	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-24 02:14:04.09891+07	2026-01-25 09:48:14.889445+07	vvqe2c4437kt	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	37	dj4lr2a2nfnk	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-25 09:48:14.911014+07	2026-01-25 11:13:58.514552+07	pbcbtktanvky	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	38	frjo3mgccgqa	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-25 11:13:58.523361+07	2026-01-25 12:47:00.475727+07	dj4lr2a2nfnk	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	36	nc477wkllwbl	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-24 21:03:10.182655+07	2026-01-25 18:17:39.051549+07	yly6gvzhca2q	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	40	vdy5iv5hujjh	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-25 18:17:39.078538+07	2026-01-25 19:56:28.816851+07	nc477wkllwbl	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	41	3d3s45dmp3bg	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-25 19:56:28.835322+07	2026-01-25 21:08:16.59086+07	vdy5iv5hujjh	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	42	c2tdqcjcvgy3	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-25 21:08:16.611643+07	2026-01-25 22:41:15.680086+07	3d3s45dmp3bg	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	39	tpjfcs7mhqni	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-25 12:47:00.496321+07	2026-01-25 23:00:26.925799+07	frjo3mgccgqa	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	44	25wuep26x3b7	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-25 23:00:26.934356+07	2026-01-26 00:36:59.575003+07	tpjfcs7mhqni	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	45	ltkdz4qwinhs	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-26 00:36:59.601579+07	2026-01-26 14:36:41.681786+07	25wuep26x3b7	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	46	bzqtknmufgw3	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-26 14:36:41.710521+07	2026-01-26 16:10:26.977768+07	ltkdz4qwinhs	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	43	dmtjszt46xe2	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-25 22:41:15.708736+07	2026-01-26 19:23:15.571418+07	c2tdqcjcvgy3	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	48	ctj3rpscl2rm	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-26 19:23:15.591575+07	2026-01-26 20:25:42.136475+07	dmtjszt46xe2	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	49	4wkxjv4djbtp	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-01-26 20:25:42.161261+07	2026-01-26 20:25:42.161261+07	ctj3rpscl2rm	a1f65378-8295-4f75-b701-1cd9f7edf7a9
00000000-0000-0000-0000-000000000000	47	awgkmzkbo7yk	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-26 16:10:26.992592+07	2026-01-27 19:33:28.967388+07	bzqtknmufgw3	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	50	5j2wtmghikvi	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-27 19:33:28.981636+07	2026-01-27 20:47:18.594889+07	awgkmzkbo7yk	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	29	thlpkp7rz56w	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-23 20:44:46.527087+07	2026-02-01 07:32:40.050261+07	vtqukocjfwt6	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	75	b3vdlopr67or	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-08 09:26:37.0425+07	2026-02-10 12:44:43.942777+07	nn2rjwfdsluu	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	51	zt4e5g6pwigh	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-27 20:47:18.613415+07	2026-01-27 22:04:11.667483+07	5j2wtmghikvi	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	76	mayqvzjgvhsg	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-10 12:44:43.961053+07	2026-02-10 14:03:07.998438+07	b3vdlopr67or	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	52	skeka5zqihgq	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-27 22:04:11.682719+07	2026-01-29 18:44:25.943642+07	zt4e5g6pwigh	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	53	p6q7vf7ufeu6	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-29 18:44:25.968343+07	2026-01-29 20:39:46.429973+07	skeka5zqihgq	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	77	o6w6wq2ailgv	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-10 14:03:08.019761+07	2026-02-10 18:27:38.123247+07	mayqvzjgvhsg	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	54	tpdediz727b2	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-29 20:39:46.452153+07	2026-01-29 23:44:04.8363+07	p6q7vf7ufeu6	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	55	pac665dnlpfq	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-01-29 23:44:04.850098+07	2026-01-30 01:02:46.708244+07	tpdediz727b2	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	56	tc3cosk3t6ue	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-01-30 01:02:46.720461+07	2026-01-30 01:02:46.720461+07	pac665dnlpfq	eae30d5d-b90d-4ad1-946b-a5792e4b6ee2
00000000-0000-0000-0000-000000000000	78	ots6nzrkeiru	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-10 18:27:38.147447+07	2026-02-10 20:58:44.232046+07	o6w6wq2ailgv	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	57	4echje63vttc	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-01 07:32:40.071935+07	2026-02-01 16:30:49.695358+07	thlpkp7rz56w	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	58	36bt5lwy6lil	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-01 16:30:49.717554+07	2026-02-06 18:09:05.992991+07	4echje63vttc	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	59	bojvnfmd7tgz	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-02-06 18:09:06.021116+07	2026-02-06 18:09:06.021116+07	36bt5lwy6lil	d4e7e54e-cb33-480b-9058-19f491ce33ab
00000000-0000-0000-0000-000000000000	79	mrar6vhpyqev	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-10 20:58:44.245464+07	2026-02-11 04:29:40.904201+07	ots6nzrkeiru	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	60	n5rp4eulbs3p	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-06 18:09:50.217143+07	2026-02-06 21:48:37.761982+07	\N	7484a544-c738-4f61-a7f6-55c8dc574f06
00000000-0000-0000-0000-000000000000	61	ya74jo2w4xs5	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-02-06 21:48:37.791804+07	2026-02-06 21:48:37.791804+07	n5rp4eulbs3p	7484a544-c738-4f61-a7f6-55c8dc574f06
00000000-0000-0000-0000-000000000000	80	nepxqqpfcue5	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-11 04:29:40.930721+07	2026-02-11 09:55:53.477565+07	mrar6vhpyqev	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	62	5rntspav3ypu	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-06 21:48:48.654412+07	2026-02-06 23:17:05.091852+07	\N	c162a18f-b012-47da-8ad9-0b5ee1f13d90
00000000-0000-0000-0000-000000000000	65	nhbcn5gh2zrl	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-02-06 23:17:05.099086+07	2026-02-06 23:17:05.099086+07	5rntspav3ypu	c162a18f-b012-47da-8ad9-0b5ee1f13d90
00000000-0000-0000-0000-000000000000	63	smaxdw7ga3m5	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-06 21:57:00.361617+07	2026-02-06 23:46:14.453805+07	\N	68a5f40e-f782-4919-bd5c-7a9132288af7
00000000-0000-0000-0000-000000000000	81	hn73pistvlvc	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-02-11 09:55:53.489037+07	2026-02-11 09:55:53.489037+07	nepxqqpfcue5	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	67	zx6dj3chixmq	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-06 23:59:53.546788+07	2026-02-07 02:05:04.089507+07	\N	2f901ab8-4959-4b53-a062-0b665dec9b57
00000000-0000-0000-0000-000000000000	68	3cxupp5nocr4	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-02-07 02:05:04.106002+07	2026-02-07 02:05:04.106002+07	zx6dj3chixmq	2f901ab8-4959-4b53-a062-0b665dec9b57
00000000-0000-0000-0000-000000000000	66	fsoj32s6bqva	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-06 23:46:14.468753+07	2026-02-11 11:11:57.81312+07	smaxdw7ga3m5	68a5f40e-f782-4919-bd5c-7a9132288af7
00000000-0000-0000-0000-000000000000	69	edjhfcy2k7f4	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-07 02:05:24.438736+07	2026-02-07 03:03:38.940581+07	\N	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	70	6rukrmqz3qp3	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-07 03:03:38.965676+07	2026-02-07 04:02:09.184857+07	edjhfcy2k7f4	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	64	5bvi2voelfef	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-06 23:07:34.851335+07	2026-02-11 21:00:30.963169+07	\N	ef9efcfe-c624-4189-929d-cfaf80821f93
00000000-0000-0000-0000-000000000000	71	5pofc7nlebtl	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-07 04:02:09.208884+07	2026-02-07 05:00:39.342566+07	6rukrmqz3qp3	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	72	f3jasypdxgft	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-07 05:00:39.369064+07	2026-02-08 02:02:19.462217+07	5pofc7nlebtl	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	82	rookgm6jwyrn	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-11 11:11:57.837749+07	2026-02-12 00:27:42.66407+07	fsoj32s6bqva	68a5f40e-f782-4919-bd5c-7a9132288af7
00000000-0000-0000-0000-000000000000	73	2lu7erajrzfb	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-08 02:02:19.475312+07	2026-02-08 03:11:26.424407+07	f3jasypdxgft	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	84	w5nb5xoc4k4f	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-02-12 00:27:42.696833+07	2026-02-12 00:27:42.696833+07	rookgm6jwyrn	68a5f40e-f782-4919-bd5c-7a9132288af7
00000000-0000-0000-0000-000000000000	74	nn2rjwfdsluu	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-08 03:11:26.444486+07	2026-02-08 09:26:37.015403+07	2lu7erajrzfb	f3fc00f5-6643-4f5d-8652-ce4d0c19b86d
00000000-0000-0000-0000-000000000000	83	a4en2hwzfknt	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-02-11 21:00:30.986513+07	2026-03-19 00:28:12.931491+07	5bvi2voelfef	ef9efcfe-c624-4189-929d-cfaf80821f93
00000000-0000-0000-0000-000000000000	85	cgycsmcehh5g	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-03-19 00:28:12.946501+07	2026-03-19 03:12:36.917196+07	a4en2hwzfknt	ef9efcfe-c624-4189-929d-cfaf80821f93
00000000-0000-0000-0000-000000000000	86	3ogbhvruyznp	bda4b89f-1ab4-4477-8da1-abe9f4467c08	t	2026-03-19 03:12:36.942545+07	2026-03-19 13:52:14.507125+07	cgycsmcehh5g	ef9efcfe-c624-4189-929d-cfaf80821f93
00000000-0000-0000-0000-000000000000	87	liplwg4cjsfl	bda4b89f-1ab4-4477-8da1-abe9f4467c08	f	2026-03-19 13:52:14.530008+07	2026-03-19 13:52:14.530008+07	3ogbhvruyznp	ef9efcfe-c624-4189-929d-cfaf80821f93
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_providers (id, sso_provider_id, entity_id, metadata_xml, metadata_url, attribute_mapping, created_at, updated_at, name_id_format) FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_relay_states (id, sso_provider_id, request_id, for_email, redirect_to, created_at, updated_at, flow_state_id) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.schema_migrations (version) FROM stdin;
20171026211738
20171026211808
20171026211834
20180103212743
20180108183307
20180119214651
20180125194653
00
20210710035447
20210722035447
20210730183235
20210909172000
20210927181326
20211122151130
20211124214934
20211202183645
20220114185221
20220114185340
20220224000811
20220323170000
20220429102000
20220531120530
20220614074223
20220811173540
20221003041349
20221003041400
20221011041400
20221020193600
20221021073300
20221021082433
20221027105023
20221114143122
20221114143410
20221125140132
20221208132122
20221215195500
20221215195800
20221215195900
20230116124310
20230116124412
20230131181311
20230322519590
20230402418590
20230411005111
20230508135423
20230523124323
20230818113222
20230914180801
20231027141322
20231114161723
20231117164230
20240115144230
20240214120130
20240306115329
20240314092811
20240427152123
20240612123726
20240729123726
20240802193726
20240806073726
20241009103726
20250717082212
20250731150234
20250804100000
20250901200500
20250903112500
20250904133000
20250925093508
20251007112900
20251104100000
20251111201300
20251201000000
20260115000000
20260121000000
20260219120000
20260302000000
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sessions (id, user_id, created_at, updated_at, factor_id, aal, not_after, refreshed_at, user_agent, ip, tag, oauth_client_id, refresh_token_hmac_key, refresh_token_counter, scopes) FROM stdin;
a5be2855-4102-4c72-9acc-7917870af375	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-01-22 23:33:18.452499+07	2026-01-22 23:33:18.452499+07	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0	182.253.50.131	\N	\N	\N	\N	\N
eae30d5d-b90d-4ad1-946b-a5792e4b6ee2	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-01-23 08:24:26.166662+07	2026-01-30 01:02:46.74199+07	\N	aal1	\N	2026-01-29 18:02:46.741219	Mozilla/5.0 (iPhone; CPU iPhone OS 18_0_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0.1 Mobile/15E148 Safari/604.1	182.4.135.182	\N	\N	\N	\N	\N
7fcb18f1-4a75-47fe-8158-3621ec29978b	439b0d6f-3bec-49cf-b5f0-d171f978674c	2026-01-22 23:42:07.364313+07	2026-01-22 23:42:07.364313+07	\N	aal1	\N	\N	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0	182.253.50.131	\N	\N	\N	\N	\N
f3fc00f5-6643-4f5d-8652-ce4d0c19b86d	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-02-07 02:05:24.432556+07	2026-02-11 09:55:53.504738+07	\N	aal1	\N	2026-02-11 02:55:53.504633	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0	180.248.22.78	\N	\N	\N	\N	\N
d4e7e54e-cb33-480b-9058-19f491ce33ab	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-01-22 22:35:46.848263+07	2026-02-06 18:09:06.052968+07	\N	aal1	\N	2026-02-06 11:09:06.052853	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0	104.28.215.133	\N	\N	\N	\N	\N
2cadb0e1-fddb-40f1-9e79-79c1039c436b	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-01-23 06:36:42.094749+07	2026-01-23 07:52:44.37883+07	\N	aal1	\N	2026-01-23 00:52:44.378132	Mozilla/5.0 (iPhone; CPU iPhone OS 18_0_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0.1 Mobile/15E148 Safari/604.1	182.4.132.168	\N	\N	\N	\N	\N
7484a544-c738-4f61-a7f6-55c8dc574f06	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-02-06 18:09:50.206094+07	2026-02-06 21:48:37.817366+07	\N	aal1	\N	2026-02-06 14:48:37.817255	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0	182.253.50.137	\N	\N	\N	\N	\N
dbe0897c-4388-42d7-9f60-c8ebd417e5fb	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-01-23 04:56:28.656804+07	2026-01-23 08:28:13.653722+07	\N	aal1	\N	2026-01-23 01:28:13.653624	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0	104.28.215.129	\N	\N	\N	\N	\N
c162a18f-b012-47da-8ad9-0b5ee1f13d90	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-02-06 21:48:48.644751+07	2026-02-06 23:17:05.112641+07	\N	aal1	\N	2026-02-06 16:17:05.112547	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0	182.253.50.137	\N	\N	\N	\N	\N
2f901ab8-4959-4b53-a062-0b665dec9b57	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-02-06 23:59:53.517075+07	2026-02-07 02:05:04.124387+07	\N	aal1	\N	2026-02-06 19:05:04.123676	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0	125.166.1.107	\N	\N	\N	\N	\N
68a5f40e-f782-4919-bd5c-7a9132288af7	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-02-06 21:57:00.339131+07	2026-02-12 00:27:42.723985+07	\N	aal1	\N	2026-02-11 17:27:42.723856	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0	182.4.133.222	\N	\N	\N	\N	\N
a1f65378-8295-4f75-b701-1cd9f7edf7a9	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-01-23 08:29:16.88668+07	2026-01-26 20:25:42.177147+07	\N	aal1	\N	2026-01-26 13:25:42.177041	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0	36.71.36.119	\N	\N	\N	\N	\N
ef9efcfe-c624-4189-929d-cfaf80821f93	bda4b89f-1ab4-4477-8da1-abe9f4467c08	2026-02-06 23:07:34.824338+07	2026-03-19 13:52:14.554693+07	\N	aal1	\N	2026-03-19 06:52:14.55458	Mozilla/5.0 (iPhone; CPU iPhone OS 18_0_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0.1 Mobile/15E148 Safari/604.1	182.1.137.61	\N	\N	\N	\N	\N
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_domains (id, sso_provider_id, domain, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_providers (id, resource_id, created_at, updated_at, disabled) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, invited_at, confirmation_token, confirmation_sent_at, recovery_token, recovery_sent_at, email_change_token_new, email_change, email_change_sent_at, last_sign_in_at, raw_app_meta_data, raw_user_meta_data, is_super_admin, created_at, updated_at, phone, phone_confirmed_at, phone_change, phone_change_token, phone_change_sent_at, email_change_token_current, email_change_confirm_status, banned_until, reauthentication_token, reauthentication_sent_at, is_sso_user, deleted_at, is_anonymous) FROM stdin;
00000000-0000-0000-0000-000000000000	bda4b89f-1ab4-4477-8da1-abe9f4467c08	authenticated	authenticated	kasir@tiknol.com	$2a$10$EcMShpFu0TLsqHOn5E8gp.DQ0sN7qlWvMCB0JaEIVDfoi2oikRTHG	2026-01-22 22:35:08.172339+07	\N		\N		\N			\N	2026-02-07 02:05:24.432089+07	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-01-22 22:35:08.111992+07	2026-03-19 13:52:14.542987+07	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	439b0d6f-3bec-49cf-b5f0-d171f978674c	authenticated	authenticated	admin@tiknol.com	$2a$10$NBvv8aikzkiYBWspnrMXkuba4r0OiHpVoo3/.p21XuyDT1O8wKMDC	2026-01-22 23:41:39.882686+07	\N		\N		\N			\N	2026-01-22 23:42:07.362926+07	{"provider": "email", "providers": ["email"]}	{"email_verified": true}	\N	2026-01-22 23:41:39.871945+07	2026-01-22 23:42:07.392422+07	\N	\N			\N		0	\N		\N	f	\N	f
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.webauthn_challenges (id, user_id, challenge_type, session_data, created_at, expires_at) FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.webauthn_credentials (id, user_id, credential_id, public_key, attestation_type, aaguid, sign_count, transports, backup_eligible, backed_up, friendly_name, created_at, updated_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: Attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Attendance" (id, "branchId", "employeeId", type, "timestamp", "photoUrl", latitude, longitude, "deviceId", status, notes, "createdAt") FROM stdin;
\.


--
-- Data for Name: Branch; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Branch" (id, code, name, address, phone, latitude, longitude, "maxRadius", "isActive", "openingHours", "createdAt", "updatedAt") FROM stdin;
branch_head_office	HQ	Main HQ	Jl. Pemuda No. 1		0	0	100	t	\N	2026-02-10 06:22:11.484	2026-02-10 21:35:31.372
cmlgiiwfm0000wcrdam1b05zu	MLG	Titik Nol Malang	Jl. Joyo Tambaksari, Merjosari, Kec. Lowokwaru, Kota Malang, Jawa Timur 65144		-7.943988	112.606133	20	t	null	2026-02-10 11:23:30.941	2026-03-07 07:06:44.464
cmlh4clc60000bdh34gnyvpj6	BCN	Titik Nol Bacan	Tomori, Kec. Bacan, Kabupaten Halmahera Selatan, Maluku Utara		-0.650211	127.478279	20	t	null	2026-02-10 21:34:30.056	2026-03-07 07:08:24.742
cmlg72x9p0000aw9xqls3ro1j	TTE	Titik Nol Ternate	Lrg. Melati, Tanah Tinggi, Kec. Ternate Sel., Kota Ternate, Maluku Utara 15119		0.781132	127.37826	20	t	null	2026-02-10 06:03:11.519	2026-03-07 07:09:45.263
\.


--
-- Data for Name: Employee; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Employee" (id, "branchId", name, whatsapp, pin, role, "deviceId", "isActive", "isGlobalAccess", "createdAt", "updatedAt") FROM stdin;
EMP-001	cmlgiiwfm0000wcrdam1b05zu	Alan	080880808		STAFF	\N	t	f	2026-02-10 11:34:11.149	2026-02-10 11:34:11.149
DEV0ALE	branch_head_office	ALE	081240293038		STAFF	d862563ea9e99deb57c47bf406607b78	t	t	2026-02-10 06:28:16.192	2026-02-10 14:25:34.494
EMP-002	cmlh4clc60000bdh34gnyvpj6	Cepro	08152537474773		STAFF	\N	t	f	2026-02-11 13:59:05.277	2026-02-11 13:59:05.277
EMP-003	cmlg72x9p0000aw9xqls3ro1j	Agus	080808080808		STAFF	\N	t	f	2026-02-13 09:34:16.556	2026-02-13 09:34:16.556
\.


--
-- Data for Name: EmployeeAccess; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."EmployeeAccess" (id, "employeeId", "branchId", "createdAt") FROM stdin;
cmlgiwkyt0002wcrdlax3w34w	EMP-001	cmlgiiwfm0000wcrdam1b05zu	2026-02-10 11:34:11.149
\.


--
-- Data for Name: Order; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Order" (id, "customerName", whatsapp, "totalAmount", items, status, "snapToken", "orderSource", "paymentType", "createdAt", "updatedAt", "discountAmount", subtotal, "voucherId", "orderType", "branchId") FROM stdin;
CCUZKJJTHHOAIAA	LT_Dewi_E16U	081270156358	84000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:40.462	2026-02-10 22:21:40.462	0	84000	\N	DINE_IN	branch_head_office
LCQ9JDJZD2Q0WEH	LT_Budi_WAIZ	081244094973	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	cfdc4bff-d654-4d58-81b7-ab915129566c	WEB_CUSTOMER	QRIS	2026-02-10 22:13:34.814	2026-02-10 22:13:39.473	0	52000	\N	TAKEAWAY	branch_head_office
D53YGFR9C3DVZHR	Customer POS	N/A	77000	"[{\\"id\\":\\"kopi_007\\",\\"name\\":\\"Caramel Macchiato (ICE/L)\\",\\"price\\":20000,\\"qty\\":1},{\\"id\\":\\"food_012\\",\\"name\\":\\"Cheese Roll\\",\\"price\\":13000,\\"qty\\":3},{\\"id\\":\\"food_013\\",\\"name\\":\\"Donat Kentang 2 Mix\\",\\"price\\":18000,\\"qty\\":1}]"	COMPLETED	\N	CASHIER_POS	CASH	2026-02-10 11:36:17.161	2026-02-10 14:21:54.811	0	77000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
FT2K44BFXMRY497	LT_Feri_GPK3	081272017279	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	e7fb2d8b-ec56-4bec-9dea-2e83b058547e	WEB_CUSTOMER	QRIS	2026-02-10 22:13:36.022	2026-02-10 22:13:40.711	0	52000	\N	TAKEAWAY	branch_head_office
DDDG2H2Y64IT2KE	LT_Wati_HK9D	081264869983	148000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	4fa2cc4f-630f-4e0b-853b-9a248144bc5d	WEB_CUSTOMER	QRIS	2026-02-10 22:13:17.315	2026-02-10 22:13:23.277	0	148000	\N	DINE_IN	branch_head_office
0MMF7YXSZ0A4L47	LT_Nina_8099	081217838306	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	4cd7a037-ca5c-4bff-8e68-b4b0e1fdc074	WEB_CUSTOMER	QRIS	2026-02-10 22:13:24.813	2026-02-10 22:13:30.606	0	24000	\N	TAKEAWAY	branch_head_office
DHKWISN3Z877FK3	LT_Doni_C29Q	081261319317	94000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	193780ce-5790-4a9b-a6f4-502f7bdc424d	WEB_CUSTOMER	QRIS	2026-02-10 22:13:26.863	2026-02-10 22:13:32.717	0	94000	\N	DINE_IN	branch_head_office
2URZX145A9ZOUQD	LT_Riko_1QQE	081282662202	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	377fcfd6-2b0c-45d8-bc58-073924cb5244	WEB_CUSTOMER	QRIS	2026-02-10 22:15:08.174	2026-02-10 22:15:12.513	0	60000	\N	TAKEAWAY	branch_head_office
04V9AIBDO6FLQTZ	LT_Sari_410D	081215472109	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	f2b8530f-93f6-49b0-a75c-e8f79a6cd608	WEB_CUSTOMER	QRIS	2026-02-10 22:15:18.423	2026-02-10 22:15:23.812	0	26000	\N	TAKEAWAY	branch_head_office
N1BMC53BJ960QS8	LT_Riko_CHKJ	081227763626	78000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	faeecbc8-defb-4f16-a81a-0f8ef5ad7f8b	WEB_CUSTOMER	QRIS	2026-02-10 22:13:43.498	2026-02-10 22:13:48.693	0	78000	\N	DINE_IN	branch_head_office
NAEVR6F3VGCS1N4	LT_Andi_BDJT	081275620818	100000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	80a76e38-388c-4629-a86b-f9503ecc9ca0	WEB_CUSTOMER	QRIS	2026-02-10 22:14:58.177	2026-02-10 22:15:02.518	0	100000	\N	DINE_IN	branch_head_office
M7FSPVAL42PZUBZ	LT_Doni_5CS9	081285058094	90000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	0939a134-3b06-433c-9b4a-ed2467eac1de	WEB_CUSTOMER	QRIS	2026-02-10 22:15:25.245	2026-02-10 22:15:30.316	0	90000	\N	TAKEAWAY	branch_head_office
LZ1NQR6965YIEYS	LT_Sari_531N	081260901103	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	ebb0331a-d0c5-41bb-a3d2-44fa2ecac4d0	WEB_CUSTOMER	QRIS	2026-02-10 22:15:05.103	2026-02-10 22:15:10.161	0	30000	\N	TAKEAWAY	branch_head_office
XS988GWXF00MRSK	LT_Nina_EJGG	081273739112	54000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	76859233-377d-47e7-9c06-c9c9a7ca9569	WEB_CUSTOMER	QRIS	2026-02-10 22:15:12.414	2026-02-10 22:15:16.804	0	54000	\N	TAKEAWAY	branch_head_office
V4B1OM33CU21VL3	LT_Budi_2MXX	081221555783	22000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	80868e32-a797-4e8d-aac2-307608e4ae39	WEB_CUSTOMER	QRIS	2026-02-10 22:15:15.414	2026-02-10 22:15:21.064	0	22000	\N	DINE_IN	branch_head_office
XXIEUUHM4ALVWWC	LT_Wati_1NVG	081275705133	156000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	5827c28f-df56-416e-980e-e2aa27b275fb	WEB_CUSTOMER	QRIS	2026-02-10 22:15:33.138	2026-02-10 22:15:38.41	0	156000	\N	TAKEAWAY	branch_head_office
9MSSBSPGG0ZMXS2	LT_Feri_DIDF	081242602899	84000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	b82bfa92-47f0-4c94-a371-916cb03fbf2c	WEB_CUSTOMER	QRIS	2026-02-10 22:15:22.752	2026-02-10 22:15:28.186	0	84000	\N	DINE_IN	branch_head_office
FDE431P2H6H8IJQ	LT_Andi_7BXA	081267824275	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	81d564f5-5e5d-4973-926c-449830e8c7ba	WEB_CUSTOMER	QRIS	2026-02-10 22:16:11.793	2026-02-10 22:16:16.99	0	56000	\N	DINE_IN	branch_head_office
5F3NZDI659BSR86	LT_Feri_KICN	081288006440	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	b2fe5af3-5efd-4243-9f52-9ec363f44aa8	WEB_CUSTOMER	QRIS	2026-02-10 22:16:19.533	2026-02-10 22:16:23.862	0	60000	\N	DINE_IN	branch_head_office
AZ1EUOPCHZ2BLZX	LT_Doni_0NNW	081231881933	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	815f11cf-9845-4e17-b2a2-2f90776a2927	WEB_CUSTOMER	QRIS	2026-02-10 22:20:39.335	2026-02-10 22:20:43.895	0	26000	\N	TAKEAWAY	branch_head_office
5THDJBL2DWAW5AF	LT_Wati_LN9O	081266800251	116000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:02.801	2026-02-10 22:23:02.801	0	116000	\N	DINE_IN	branch_head_office
YYE4E11T2IJW9MF	LT_Feri_RQ48	081223133543	114000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	2fa92cf9-d503-483f-82aa-b409ad0e5532	WEB_CUSTOMER	QRIS	2026-02-10 22:16:21.792	2026-02-10 22:16:25.841	0	114000	\N	DINE_IN	branch_head_office
0XOORDGJDK2CRNA	LT_Wati_JDYI	081298591458	50000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	b320523b-0a3b-4b8d-8150-a7a5f67f1cc5	WEB_CUSTOMER	QRIS	2026-02-10 22:20:36.003	2026-02-10 22:20:40.683	0	50000	\N	TAKEAWAY	branch_head_office
X04T6KKRQT5YGET	LT_Lina_17NV	081267827542	22000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	13a9438f-2a08-4cf0-987a-5e3447f2018d	WEB_CUSTOMER	QRIS	2026-02-10 22:16:26.742	2026-02-10 22:16:32.02	0	22000	\N	DINE_IN	branch_head_office
NUIQPRYT10C4C3A	LT_Nina_Y00V	081212984418	84000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	adc6015d-41b8-4ac5-968a-d00084d90491	WEB_CUSTOMER	QRIS	2026-02-10 22:16:28.728	2026-02-10 22:16:32.872	0	84000	\N	TAKEAWAY	branch_head_office
22SRW37BQFNGPYE	LT_Feri_QUZU	081212663517	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:16:34.304	2026-02-10 22:16:34.304	0	52000	\N	DINE_IN	branch_head_office
PP2IZZ284M63APQ	LT_Feri_U8C7	081287928607	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	8617ab67-663c-4d2b-8aae-401a565ddd42	WEB_CUSTOMER	QRIS	2026-02-10 22:20:19.336	2026-02-10 22:20:25.09	0	60000	\N	TAKEAWAY	branch_head_office
B73A5419U4WKM6Z	LT_Wati_WV52	081254263307	12000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	9b4b91ff-eefb-48b6-97be-ea63aaa79de4	WEB_CUSTOMER	QRIS	2026-02-10 22:20:26.01	2026-02-10 22:20:31.99	0	12000	\N	TAKEAWAY	branch_head_office
5VJRRCY2IARHFQP	LT_Riko_CAAY	081246064807	104000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	62437d28-ab08-44a2-a074-1d23cdbcd4d7	WEB_CUSTOMER	QRIS	2026-02-10 22:16:34.318	2026-02-10 22:16:39.902	0	104000	\N	DINE_IN	branch_head_office
W287O1C437J0ID2	LT_Sari_OI0O	081242993411	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	251fe5a0-36a3-4e85-9ed4-e517085ab154	WEB_CUSTOMER	QRIS	2026-02-10 22:16:36.519	2026-02-10 22:16:41.425	0	52000	\N	DINE_IN	branch_head_office
8QHBRNWVDIJAPNK	LT_Andi_OH3I	081273760838	28000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	f556d393-ea36-4a2a-ae41-9a045fb1cdec	WEB_CUSTOMER	QRIS	2026-02-10 22:16:41.407	2026-02-10 22:16:47.312	0	28000	\N	DINE_IN	branch_head_office
25XVACV0ZX7XW46	LT_Wati_XVEH	081248204041	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	348bb63e-f225-4685-ab8d-dd2982e8140f	WEB_CUSTOMER	QRIS	2026-02-10 22:16:44.312	2026-02-10 22:16:49.699	0	30000	\N	TAKEAWAY	branch_head_office
S4AF75KL76ZS7MO	LT_Sari_Y5P4	081285458278	58000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	360967cb-d19c-475d-a294-2be69219055b	WEB_CUSTOMER	QRIS	2026-02-10 22:20:22.669	2026-02-10 22:20:29.076	0	58000	\N	DINE_IN	branch_head_office
V768U7VG0KF2BOF	LT_Riko_A5KV	081273077377	50000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	44eb23e1-cc34-4f92-ad4f-3d64765ff99f	WEB_CUSTOMER	QRIS	2026-02-10 22:20:37.771	2026-02-10 22:20:43.588	0	50000	\N	DINE_IN	branch_head_office
ASWPTKU71568ZIP	LT_Andi_WAQA	081240773510	60000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	e3f692d7-18c1-4a0e-a068-de2436f00cd3	WEB_CUSTOMER	QRIS	2026-02-10 22:20:30.681	2026-02-10 22:20:34.985	0	60000	\N	TAKEAWAY	branch_head_office
SVG73W7IYKFUX4N	LT_Wati_N33X	081258450142	116000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	63a78382-0339-4fc8-8852-9788eae30a1b	WEB_CUSTOMER	QRIS	2026-02-10 22:20:29.336	2026-02-10 22:20:33.123	0	116000	\N	DINE_IN	branch_head_office
1PKOLJW6CAKSOI2	LT_Sari_Q3DV	081262008994	64000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	79f876f4-68cd-4121-8a63-a1f7d6602757	WEB_CUSTOMER	QRIS	2026-02-10 22:20:28.154	2026-02-10 22:20:33.236	0	64000	\N	DINE_IN	branch_head_office
5HP6FG3JZUH32M5	LT_Andi_Q5GY	081240789679	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:36.262	2026-02-10 22:20:36.262	0	12000	\N	DINE_IN	branch_head_office
8AM6VNLABS1U3BQ	LT_Nina_2779	081231770387	12000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	e91ef31e-5c94-4df0-a3cc-11378a8a907c	WEB_CUSTOMER	QRIS	2026-02-10 22:20:33.833	2026-02-10 22:20:38.209	0	12000	\N	TAKEAWAY	branch_head_office
8TJ6LG8CBZQAIZO	LT_Andi_Z6UF	081218091322	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	8003f354-5e84-4c53-9eed-ed69693253dc	WEB_CUSTOMER	QRIS	2026-02-10 22:20:32.668	2026-02-10 22:20:39.149	0	26000	\N	DINE_IN	branch_head_office
2980BF7U84V36DE	LT_Dewi_JD8C	081257518586	138000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:39.18	2026-02-10 22:20:39.18	0	138000	\N	DINE_IN	branch_head_office
CAWYT39JK88436H	LT_Sari_Z43Q	081219977932	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:54.598	2026-02-10 22:20:54.598	0	52000	\N	DINE_IN	branch_head_office
KYKJ773HNFL4TSO	LT_Andi_XMI3	081293546308	72000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	ebc6e4aa-9971-4285-b799-ed995dd781c2	WEB_CUSTOMER	QRIS	2026-02-10 22:20:34.726	2026-02-10 22:20:40.134	0	72000	\N	TAKEAWAY	branch_head_office
IJA662EL4G7FGC4	LT_Riko_INKO	081215252705	30000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:41.052	2026-02-10 22:20:41.052	0	30000	\N	DINE_IN	branch_head_office
KKCRLDT1XTCWFMV	LT_Riko_5KAG	081247440707	24000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:41.381	2026-02-10 22:20:41.381	0	24000	\N	DINE_IN	branch_head_office
C8Z8DHHJRL43NZT	LT_Andi_WKJ1	081211771567	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:41.951	2026-02-10 22:21:41.951	0	52000	\N	DINE_IN	branch_head_office
2XVPGAKSX084YGH	LT_Budi_9PFS	081255162370	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:49.335	2026-02-10 22:20:49.335	0	56000	\N	DINE_IN	branch_head_office
RLAKBDID9MDTK90	LT_Budi_XXNC	081233279521	52000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	b02fe459-ca6b-4a36-afbf-d2aa976f3830	WEB_CUSTOMER	QRIS	2026-02-10 22:20:44.265	2026-02-10 22:20:49.571	0	52000	\N	TAKEAWAY	branch_head_office
7LG137KS0ERDZRS	LT_Feri_Q9ET	081280957044	116000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	868ae2d0-452b-4e45-afcf-6402bbc1428c	WEB_CUSTOMER	QRIS	2026-02-10 22:20:46.004	2026-02-10 22:20:50.398	0	116000	\N	TAKEAWAY	branch_head_office
V8MD5OTKNQ1PS26	LT_Nina_34D6	081289946532	112000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	d649c016-8066-4faa-b852-216fe2d359cc	WEB_CUSTOMER	QRIS	2026-02-10 22:20:51.085	2026-02-10 22:20:55.448	0	112000	\N	TAKEAWAY	branch_head_office
907AQYUG7YNT0EU	LT_Dewi_LFBQ	081286285412	80000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	2a4c947e-adb0-417d-9916-750afd60af00	WEB_CUSTOMER	QRIS	2026-02-10 22:20:41.068	2026-02-10 22:20:46.15	0	80000	\N	DINE_IN	branch_head_office
6V6YVMN89RWFLFB	LT_Budi_N2QH	081222401166	26000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:46.688	2026-02-10 22:20:46.688	0	26000	\N	DINE_IN	branch_head_office
7B124LFP0C11HLX	LT_Wati_IHH5	081244451912	28000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	beee25fa-6d34-4a92-aa73-da90597b4ed0	WEB_CUSTOMER	QRIS	2026-02-10 22:20:42.317	2026-02-10 22:20:47.56	0	28000	\N	DINE_IN	branch_head_office
TP28Q0LZS2D6CY2	LT_Riko_FPH8	081240227141	168000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	3af054b6-6953-4d35-98e4-116314f7bc20	WEB_CUSTOMER	QRIS	2026-02-10 22:20:42.668	2026-02-10 22:20:47.634	0	168000	\N	DINE_IN	branch_head_office
8U485TVH4I25TFH	LT_Doni_TE74	081252030093	112000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:47.761	2026-02-10 22:20:47.761	0	112000	\N	DINE_IN	branch_head_office
0N11SZEOH51R8M6	LT_Wati_PF3F	081294692886	108000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	8b6baf2d-bd61-4d4e-a225-8d3eb2d3f83f	WEB_CUSTOMER	QRIS	2026-02-10 22:20:43.077	2026-02-10 22:20:48.195	0	108000	\N	TAKEAWAY	branch_head_office
AXQUVLXZED3D50T	LT_Doni_RY3N	081242042772	106000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	7f8bfa61-277b-4962-a83d-2ea19584ad25	WEB_CUSTOMER	QRIS	2026-02-10 22:20:43.189	2026-02-10 22:20:49.095	0	106000	\N	TAKEAWAY	branch_head_office
2NBMVB366QJ1WQ9	LT_Doni_F7NZ	081244188078	120000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	21aa64d4-9a38-46d5-8e40-bb22c8a28c82	WEB_CUSTOMER	QRIS	2026-02-10 22:20:45.424	2026-02-10 22:20:50.049	0	120000	\N	DINE_IN	branch_head_office
UV4VKUSYHKGDAH4	LT_Wati_KB2T	081216749592	80000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:50.272	2026-02-10 22:20:50.272	0	80000	\N	DINE_IN	branch_head_office
7OCW16VMYHJVLYC	LT_Dewi_P2S8	081221982898	122000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	f499ea66-f4ce-4b65-acae-775e34b5f396	WEB_CUSTOMER	QRIS	2026-02-10 22:20:50.283	2026-02-10 22:20:55.919	0	122000	\N	DINE_IN	branch_head_office
KWGU6UX93VCF1J6	LT_Nina_EDLJ	081220259157	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	382457c9-cb29-4f49-a033-e9ce42ed17fc	WEB_CUSTOMER	QRIS	2026-02-10 22:20:48.442	2026-02-10 22:20:52.894	0	30000	\N	DINE_IN	branch_head_office
JEMZSAO08KVSQ2V	LT_Andi_H9C7	081241572798	84000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:52.587	2026-02-10 22:20:52.587	0	84000	\N	DINE_IN	branch_head_office
F5DMX33YRVR1ML0	LT_Doni_D72B	081295761632	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	7ddfd736-cad8-49a2-9c14-1a6be7225190	WEB_CUSTOMER	QRIS	2026-02-10 22:20:49.62	2026-02-10 22:20:54.891	0	60000	\N	TAKEAWAY	branch_head_office
DKLA9WU4QKTE0PO	LT_Lina_Z0CC	081237371780	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	e5687574-12df-42dc-8103-5d72d87dc040	WEB_CUSTOMER	QRIS	2026-02-10 22:20:57.401	2026-02-10 22:21:01.662	0	24000	\N	DINE_IN	branch_head_office
MF4L5QVPWUEODMH	LT_Budi_F5BZ	081250236735	54000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:40.874	2026-02-10 22:21:40.874	0	54000	\N	DINE_IN	branch_head_office
Q3VLQLOIFTL5CFQ	LT_Nina_YJNV	081220749592	34000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	7272f36e-6e94-471e-978e-dd66aa6ff773	WEB_CUSTOMER	QRIS	2026-02-10 22:20:59.357	2026-02-10 22:21:04.012	0	34000	\N	DINE_IN	branch_head_office
GHZS90IT1SNIARU	LT_Dewi_1MPH	081223171464	104000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	2f5bcd32-0e44-4211-a54f-e7d002afdbd9	WEB_CUSTOMER	QRIS	2026-02-10 22:20:51.352	2026-02-10 22:20:55.109	0	104000	\N	TAKEAWAY	branch_head_office
TYU5JKSOKEIZ8GN	LT_Wati_XITM	081267889393	80000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	44b4a3c5-86d8-487a-8c78-604366934386	WEB_CUSTOMER	QRIS	2026-02-10 22:21:00.68	2026-02-10 22:21:05.846	0	80000	\N	TAKEAWAY	branch_head_office
O6MYS4TU08EWI9Z	LT_Budi_8JC8	081239203639	104000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	e1bd07ec-6b0f-4147-bff5-2ce47b514e5b	WEB_CUSTOMER	QRIS	2026-02-10 22:20:52.192	2026-02-10 22:20:57.713	0	104000	\N	DINE_IN	branch_head_office
77YW0PSAGSK99ZF	LT_Sari_CQF4	081238585106	106000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	562457f5-2987-4ff7-929e-8a52e69a9f6e	WEB_CUSTOMER	QRIS	2026-02-10 22:21:01.335	2026-02-10 22:21:06.474	0	106000	\N	DINE_IN	branch_head_office
8QE46U6IS6QKCFS	LT_Nina_DFW7	081237653040	90000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	c98d3e51-8c29-4010-a05a-8a19e126e922	WEB_CUSTOMER	QRIS	2026-02-10 22:21:07.334	2026-02-10 22:21:11.931	0	90000	\N	TAKEAWAY	branch_head_office
9N70RHN7HJ7E1TT	LT_Riko_IBLK	081255139959	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	4fa63f17-4295-4de1-8b68-1e4ee8ceee2d	WEB_CUSTOMER	QRIS	2026-02-10 22:20:56.489	2026-02-10 22:21:00.673	0	52000	\N	DINE_IN	branch_head_office
2P9YFR3WJOHX225	LT_Nina_C6TL	081259062091	22000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	f199b9f6-3daa-46bb-9064-b1ab144e4bf4	WEB_CUSTOMER	QRIS	2026-02-10 22:20:57.209	2026-02-10 22:21:02.228	0	22000	\N	TAKEAWAY	branch_head_office
B60HA9CUPKPDTTU	LT_Budi_ZFZY	081220555326	86000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	5a162a6e-2115-4cc4-a594-5a2edf0e29cb	WEB_CUSTOMER	QRIS	2026-02-10 22:21:12.547	2026-02-10 22:21:18.207	0	86000	\N	DINE_IN	branch_head_office
J0KKNL2GE1ZXC8L	LT_Dewi_Z5A8	081236464823	86000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	17ed3755-c061-4491-bfc0-aa7bdd8692bc	WEB_CUSTOMER	QRIS	2026-02-10 22:20:58.249	2026-02-10 22:21:03.534	0	86000	\N	DINE_IN	branch_head_office
8RX0NNL4K8WF1O3	LT_Dewi_F68Y	081219116428	70000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	2134df04-0994-4830-a6bb-75c12d09e1d3	WEB_CUSTOMER	QRIS	2026-02-10 22:21:14.179	2026-02-10 22:21:19.76	0	70000	\N	TAKEAWAY	branch_head_office
BDTQEKOP8QFMKB0	LT_Feri_AKUW	081228564935	148000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	56228088-52da-4164-bd1b-e4907f583eaa	WEB_CUSTOMER	QRIS	2026-02-10 22:21:08.262	2026-02-10 22:21:13.249	0	148000	\N	TAKEAWAY	branch_head_office
R5EJ4N9E2F671BO	LT_Lina_X5WO	081240370215	88000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:14.556	2026-02-10 22:21:14.556	0	88000	\N	DINE_IN	branch_head_office
WYPF9VM72XQLAKX	LT_Dewi_HVOV	081227861818	112000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	a8ff7ef7-4465-4e5c-bcd3-5a7a79779517	WEB_CUSTOMER	QRIS	2026-02-10 22:21:10.702	2026-02-10 22:21:15.896	0	112000	\N	TAKEAWAY	branch_head_office
YVJ0XNJ2VHKCLN8	LT_Wati_V9RK	081232471311	108000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	9d368a77-1e93-4279-867d-4f8acc2ebb3e	WEB_CUSTOMER	QRIS	2026-02-10 22:21:11.755	2026-02-10 22:21:16.102	0	108000	\N	TAKEAWAY	branch_head_office
7G3CJLMU4H478AK	LT_Budi_Q0V6	081265326121	142000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:17.888	2026-02-10 22:21:17.888	0	142000	\N	DINE_IN	branch_head_office
SUWKCLP1JKKKM0H	LT_Sari_NUAQ	081262623512	104000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	5f3b3e67-e7c8-4422-aafc-765d307f95b6	WEB_CUSTOMER	QRIS	2026-02-10 22:21:19.311	2026-02-10 22:21:23.848	0	104000	\N	DINE_IN	branch_head_office
9Q6DAC2465K3IRR	LT_Wati_WN9O	081285352402	42000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:25.738	2026-02-10 22:21:25.738	0	42000	\N	DINE_IN	branch_head_office
MMG67OQNGMTT2OK	LT_Feri_66T2	081277561593	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	78ef3aa7-8f1c-4407-80d0-461c09a2a5d8	WEB_CUSTOMER	QRIS	2026-02-10 22:21:29.049	2026-02-10 22:21:33.951	0	56000	\N	TAKEAWAY	branch_head_office
5F6RU8OQBLTI9AC	LT_Lina_ZSCN	081250755766	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:41.032	2026-02-10 22:21:41.032	0	12000	\N	DINE_IN	branch_head_office
E50KSEFDH041EU3	LT_Riko_K7N1	081250671790	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	e7d57ca7-3994-4b18-8426-3af1a25e9522	WEB_CUSTOMER	QRIS	2026-02-10 22:21:38.219	2026-02-10 22:21:42.405	0	24000	\N	TAKEAWAY	branch_head_office
SG3T01V1BXJG1BZ	LT_Dewi_BVK6	081242980277	114000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	90594010-1a5d-4cfd-9c37-a91116a19aaf	WEB_CUSTOMER	QRIS	2026-02-10 22:20:52.385	2026-02-10 22:20:57.537	0	114000	\N	TAKEAWAY	branch_head_office
F79K3NBODNS640D	LT_Dewi_KWVN	081244068241	108000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	1032cc6d-4531-4f36-b8ff-f2bc4923c69a	WEB_CUSTOMER	QRIS	2026-02-10 22:21:25.269	2026-02-10 22:21:30.105	0	108000	\N	TAKEAWAY	branch_head_office
IJ29T4VE5QXUI0I	LT_Andi_N42R	081225939541	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	9ebfd05b-daa6-43a7-8033-9ce498811335	WEB_CUSTOMER	QRIS	2026-02-10 22:21:43.346	2026-02-10 22:21:48.37	0	56000	\N	DINE_IN	branch_head_office
ZV30SHPW0OLLX2N	LT_Feri_VHU7	081283108624	66000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	2d92b3ac-a596-4bd8-9c7a-1ae1713a5a02	WEB_CUSTOMER	QRIS	2026-02-10 22:20:56.63	2026-02-10 22:21:00.554	0	66000	\N	DINE_IN	branch_head_office
WGQ6D71E6O77CME	LT_Budi_AQLV	081212594616	56000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	69821587-22ab-411b-9b10-278bb802727f	WEB_CUSTOMER	QRIS	2026-02-10 22:20:59.486	2026-02-10 22:21:05.313	0	56000	\N	DINE_IN	branch_head_office
5C6E3VDFP8EKD9G	LT_Lina_P9K7	081242961270	28000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	87826ea1-5ad5-449c-aea4-135c6d3fc0d6	WEB_CUSTOMER	QRIS	2026-02-10 22:21:45.402	2026-02-10 22:21:49.568	0	28000	\N	TAKEAWAY	branch_head_office
5WYKW0VCATCH59B	LT_Dewi_3G6V	081243292139	86000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	7f4fcc5f-3be3-45aa-ba3b-940c7fc9d2e6	WEB_CUSTOMER	QRIS	2026-02-10 22:21:31.839	2026-02-10 22:21:36.734	0	86000	\N	TAKEAWAY	branch_head_office
8DSA5T2CVZELR6V	LT_Wati_Z1EM	081270672262	96000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	5d247d52-1f11-4ce4-b02d-3a13c4ee2a3d	WEB_CUSTOMER	QRIS	2026-02-10 22:21:06.867	2026-02-10 22:21:10.667	0	96000	\N	TAKEAWAY	branch_head_office
I440VPY9HYNN4CD	LT_Lina_J1S5	081250447316	98000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	c14efaf7-4e77-427f-8632-5feaca3c1177	WEB_CUSTOMER	QRIS	2026-02-10 22:21:12.187	2026-02-10 22:21:16.482	0	98000	\N	DINE_IN	branch_head_office
7U2ZZL1V0XB6PRQ	LT_Doni_VJ2B	081248087695	12000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	c3261a6b-d9cf-4fad-b291-8fb2d1cf2d6f	WEB_CUSTOMER	QRIS	2026-02-10 22:21:40.576	2026-02-10 22:21:46.459	0	12000	\N	DINE_IN	branch_head_office
4R1THM9M058FRCP	LT_Riko_RXRQ	081265471557	84000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	fb622e42-5e1a-4940-8b07-8156d3b7b524	WEB_CUSTOMER	QRIS	2026-02-10 22:21:22.462	2026-02-10 22:21:27.123	0	84000	\N	TAKEAWAY	branch_head_office
AFX0VGB8ZS8EZSB	LT_Dewi_RTCQ	081213369509	28000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	621e26b6-0c39-4824-98ae-0d0a0dad2129	WEB_CUSTOMER	QRIS	2026-02-10 22:21:41.773	2026-02-10 22:21:47.42	0	28000	\N	TAKEAWAY	branch_head_office
S834Q5E26S4BMFK	LT_Doni_KLIE	081282553940	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	0f394c56-2ff6-49cc-8951-00ec5249f6b0	WEB_CUSTOMER	QRIS	2026-02-10 22:21:18.03	2026-02-10 22:21:22.627	0	56000	\N	DINE_IN	branch_head_office
1XC2V9YL277GGTJ	LT_Wati_YW0J	081227474016	64000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:37.335	2026-02-10 22:21:37.335	0	64000	\N	DINE_IN	branch_head_office
TWH1IQ0BVX15GNR	LT_Andi_1PK9	081233190881	96000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	16c238a8-df23-44e3-b68b-cdce4f5de433	WEB_CUSTOMER	QRIS	2026-02-10 22:21:23.293	2026-02-10 22:21:28.367	0	96000	\N	TAKEAWAY	branch_head_office
S0MZNN3B6AF8X3X	LT_Feri_Z6FC	081232277370	76000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:30.323	2026-02-10 22:21:30.323	0	76000	\N	DINE_IN	branch_head_office
QLFUKTE5QLV4PC2	LT_Lina_UVI0	081228887292	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	df64836d-4eec-42db-b621-f153d87269e1	WEB_CUSTOMER	QRIS	2026-02-10 22:21:26.841	2026-02-10 22:21:31.729	0	24000	\N	DINE_IN	branch_head_office
FZK56TO43920D5E	LT_Wati_6XK9	081263390647	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	c27b5073-7862-4f60-9bf1-049da6a26db4	WEB_CUSTOMER	QRIS	2026-02-10 22:21:27.686	2026-02-10 22:21:31.835	0	52000	\N	TAKEAWAY	branch_head_office
LMVB2YTX3NE0SNE	LT_Lina_27IO	081268136495	102000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	637e7d54-8f32-4166-9482-ae1b4f902625	WEB_CUSTOMER	QRIS	2026-02-10 22:21:28.466	2026-02-10 22:21:32.571	0	102000	\N	TAKEAWAY	branch_head_office
7TBU7Q5WLGQ22HO	LT_Andi_R9OB	081269143098	44000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:32.903	2026-02-10 22:21:32.903	0	44000	\N	DINE_IN	branch_head_office
L95ZKXQXIYFTYH7	LT_Andi_TEHM	081229507874	104000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:55.335	2026-02-10 22:20:55.335	0	104000	\N	DINE_IN	branch_head_office
1DY2TPAXQ0U5KF0	LT_Nina_0XJA	081211567319	76000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:20:56.532	2026-02-10 22:20:56.532	0	76000	\N	DINE_IN	branch_head_office
YGI0DNSKH5NUXNQ	LT_Riko_KWN8	081274678333	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:41.793	2026-02-10 22:21:41.793	0	56000	\N	DINE_IN	branch_head_office
92CC373N9SLG72X	LT_Sari_10J5	081256496056	34000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	ee46c329-f866-420e-9da3-62e142f0a7bb	WEB_CUSTOMER	QRIS	2026-02-10 22:21:03.369	2026-02-10 22:21:08.338	0	34000	\N	DINE_IN	branch_head_office
PZR6SYIA15OWBYF	LT_Andi_RO4L	081262943401	50000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	b637751c-b700-4f7b-9c66-b0b1898668f0	WEB_CUSTOMER	QRIS	2026-02-10 22:21:34.498	2026-02-10 22:21:38.933	0	50000	\N	TAKEAWAY	branch_head_office
H0O6ULK9DE2RGA4	LT_Dewi_IIRN	081285764987	78000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	9c6a8e70-7cb7-4b05-8f78-53da880de0f8	WEB_CUSTOMER	QRIS	2026-02-10 22:21:10.153	2026-02-10 22:21:14.267	0	78000	\N	TAKEAWAY	branch_head_office
LLINM72ZNPYJVYF	LT_Wati_QOAP	081214172082	42000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:19.327	2026-02-10 22:21:19.327	0	42000	\N	DINE_IN	branch_head_office
2NZMDK7NLU9Z5NP	LT_Nina_HRXN	081219122559	92000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:21.473	2026-02-10 22:21:21.473	0	92000	\N	DINE_IN	branch_head_office
2LY86FL32NSVLD9	LT_Andi_84C0	081223585581	22000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:53.428	2026-02-10 22:21:53.428	0	22000	\N	DINE_IN	branch_head_office
LMGAZQYE9UWWQ19	LT_Lina_XS2V	081269101860	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	3607b2f3-7a32-4cd0-9c0f-0ace0a2f1e68	WEB_CUSTOMER	QRIS	2026-02-10 22:21:20.593	2026-02-10 22:21:25.37	0	24000	\N	DINE_IN	branch_head_office
JXRLU3Q6JHWGQ4H	LT_Lina_3Q78	081282999821	100000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	614c69c0-468b-4fa2-9b87-9183a039f032	WEB_CUSTOMER	QRIS	2026-02-10 22:21:38.6	2026-02-10 22:21:43.783	0	100000	\N	DINE_IN	branch_head_office
ESVY9G4BK7D62R4	LT_Nina_LLN5	081279429274	96000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	8d3f06a2-e6a3-488b-aaa1-093cc64d2ca5	WEB_CUSTOMER	QRIS	2026-02-10 22:21:42.765	2026-02-10 22:21:47.238	0	96000	\N	TAKEAWAY	branch_head_office
DACGLNTN45KZY3O	LT_Feri_GCDH	081267522046	52000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:48.26	2026-02-10 22:21:48.26	0	52000	\N	DINE_IN	branch_head_office
H6R3BG523CMFFW9	LT_Nina_NVNV	081224777367	68000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	d326302c-1c9c-4b5c-bc44-e83a010c0e20	WEB_CUSTOMER	QRIS	2026-02-10 22:21:28.821	2026-02-10 22:21:33.542	0	68000	\N	DINE_IN	branch_head_office
C4TX831FK9HKGP3	LT_Nina_TVXE	081272625368	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	14c1d04a-b92e-4030-b997-a963ef357ee0	WEB_CUSTOMER	QRIS	2026-02-10 22:21:51.629	2026-02-10 22:21:56.744	0	44000	\N	DINE_IN	branch_head_office
OC3RER1KCRKKT28	LT_Feri_FAOA	081266086691	108000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	61f5c176-fb95-4ddc-86c6-b84de4ef2d3f	WEB_CUSTOMER	QRIS	2026-02-10 22:21:32.811	2026-02-10 22:21:37.357	0	108000	\N	TAKEAWAY	branch_head_office
E6CEALK1I7ZZKR2	LT_Lina_PL1V	081298159618	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	44378613-7b42-48dd-80bd-370675b9c287	WEB_CUSTOMER	QRIS	2026-02-10 22:21:48.764	2026-02-10 22:21:54.853	0	24000	\N	DINE_IN	branch_head_office
CMVMYP35AH17GBJ	LT_Budi_5IKJ	081283030832	80000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	a5581298-add4-4ff4-83e7-259aca4efd1b	WEB_CUSTOMER	QRIS	2026-02-10 22:21:57.642	2026-02-10 22:22:02.011	0	80000	\N	TAKEAWAY	branch_head_office
1RXB9H95EAMH5LW	LT_Andi_O96D	081246940377	68000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	c647f831-b75b-4bd2-a3bf-a762eba8b5cc	WEB_CUSTOMER	QRIS	2026-02-10 22:21:50.402	2026-02-10 22:21:55.464	0	68000	\N	TAKEAWAY	branch_head_office
0TB35N1S2MRCAPR	LT_Budi_3RBD	081259108069	82000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:55.501	2026-02-10 22:21:55.501	0	82000	\N	DINE_IN	branch_head_office
ED3Q17W5DKSZIWZ	LT_Sari_531U	081217831463	96000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	6eca31de-d511-4df3-ac25-c604e5c3be6d	WEB_CUSTOMER	QRIS	2026-02-10 22:21:53.959	2026-02-10 22:21:59.631	0	96000	\N	TAKEAWAY	branch_head_office
GCDNLFLTUZQYS9J	LT_Dewi_LTCU	081284640258	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	0403e7c9-c78c-4d98-b88a-aa084e3bc53e	WEB_CUSTOMER	QRIS	2026-02-10 22:20:52.463	2026-02-10 22:20:56.325	0	30000	\N	DINE_IN	branch_head_office
IVH2RBO15SY1KXR	LT_Andi_QTW1	081261882827	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	2810b6ec-b073-4f1f-8071-3492e7406de7	WEB_CUSTOMER	QRIS	2026-02-10 22:20:52.428	2026-02-10 22:20:57.809	0	52000	\N	DINE_IN	branch_head_office
9ZN6XZUO52QBIIJ	LT_Budi_GJPL	081245849721	134000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	59108f4b-f69c-4416-8024-a7ac61a80ea3	WEB_CUSTOMER	QRIS	2026-02-10 22:21:05.147	2026-02-10 22:21:09.11	0	134000	\N	TAKEAWAY	branch_head_office
I7C2OVC9E8WSMVG	LT_Nina_ZZZI	081218938201	12000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	88ed046f-e551-44ac-9766-d4ec67fb3209	WEB_CUSTOMER	QRIS	2026-02-10 22:21:04.614	2026-02-10 22:21:09.409	0	12000	\N	DINE_IN	branch_head_office
IYDLFU1DIBEW0LO	LT_Dewi_5QVR	081266925119	24000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	4629bdf9-62bc-48e3-91ca-bffec0f48e9b	WEB_CUSTOMER	QRIS	2026-02-10 22:21:06.079	2026-02-10 22:21:10.773	0	24000	\N	TAKEAWAY	branch_head_office
QMIDH0YTKM4W4W4	LT_Budi_D46E	081297452824	50000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	867a85ed-8711-4e4f-8a49-e05a6c8c44b5	WEB_CUSTOMER	QRIS	2026-02-10 22:20:58.66	2026-02-10 22:21:03.196	0	50000	\N	TAKEAWAY	branch_head_office
9K5LI2PHJL4T1Z5	LT_Sari_AEPU	081212296296	28000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	f394bc38-66d4-4f40-b1d0-ad93a53d75ae	WEB_CUSTOMER	QRIS	2026-02-10 22:20:59.462	2026-02-10 22:21:04.386	0	28000	\N	DINE_IN	branch_head_office
LJ9E95G3I2P9769	LT_Sari_B4OT	081288861162	78000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	e93d41ee-0280-4556-86ec-9593b2c75d51	WEB_CUSTOMER	QRIS	2026-02-10 22:21:32.994	2026-02-10 22:21:38.678	0	78000	\N	DINE_IN	branch_head_office
VWTK24KPX7Q14Q2	LT_Riko_SDTX	081212642965	100000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:21.176	2026-02-10 22:21:21.176	0	100000	\N	DINE_IN	branch_head_office
L8BVF5RPPBWIT5Y	LT_Feri_6TMD	081230217446	88000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	68480a31-afce-4e2f-abdf-168a91c8bb96	WEB_CUSTOMER	QRIS	2026-02-10 22:21:00.949	2026-02-10 22:21:06.125	0	88000	\N	DINE_IN	branch_head_office
H2XU5HU5JSYG8GK	LT_Andi_TG54	081225632812	54000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:23.959	2026-02-10 22:21:23.959	0	54000	\N	DINE_IN	branch_head_office
Q7UVM49DFWRF0MM	LT_Dewi_BSVY	081236126545	114000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	1fdd9bcf-fa0a-41f6-8168-366616161a29	WEB_CUSTOMER	QRIS	2026-02-10 22:21:19.23	2026-02-10 22:21:24.687	0	114000	\N	DINE_IN	branch_head_office
DMILPOE7RUZ1M4B	LT_Sari_UI2O	081221300472	126000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:08.405	2026-02-10 22:21:08.405	0	126000	\N	DINE_IN	branch_head_office
X5VT2V4WB7QX3X0	LT_Riko_AF60	081247647963	54000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:08.6	2026-02-10 22:21:08.6	0	54000	\N	DINE_IN	branch_head_office
QLMD0DBWR31BZ4A	LT_Lina_2ISY	081256495814	156000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:12.304	2026-02-10 22:21:12.304	0	156000	\N	DINE_IN	branch_head_office
2E1IRATO3K3GIYV	LT_Riko_QYH7	081296442918	128000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	e5ab0c31-0235-49e5-9bb9-c52c7baabdd9	WEB_CUSTOMER	QRIS	2026-02-10 22:21:07.146	2026-02-10 22:21:12.343	0	128000	\N	DINE_IN	branch_head_office
YP7F3AR1WGS1S2D	LT_Riko_MZUV	081287423502	66000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:26.923	2026-02-10 22:21:26.923	0	66000	\N	DINE_IN	branch_head_office
N0XYMC0Z85HGQQ8	LT_Nina_ANRA	081263175441	80000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	569ff631-345c-42bf-813d-a9b4572b8d01	WEB_CUSTOMER	QRIS	2026-02-10 22:21:13.336	2026-02-10 22:21:17.288	0	80000	\N	TAKEAWAY	branch_head_office
FG6OFD5Y2L1D177	LT_Doni_1LN1	081256055913	84000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	6686488a-d32f-42ae-b4f8-cdebf01c30d0	WEB_CUSTOMER	QRIS	2026-02-10 22:21:34.778	2026-02-10 22:21:39.866	0	84000	\N	DINE_IN	branch_head_office
TG87JXK99LYH5HC	LT_Andi_4GM4	081294292241	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	7b58bcaa-f1d5-4b24-bbc3-c05ea3425c16	WEB_CUSTOMER	QRIS	2026-02-10 22:21:31.945	2026-02-10 22:21:36.493	0	44000	\N	DINE_IN	branch_head_office
S9LZI4FCOHHKQMQ	LT_Feri_UTT4	081287211500	64000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	29304f44-e56d-482d-9efc-f515e27a2d9e	WEB_CUSTOMER	QRIS	2026-02-10 22:21:46.78	2026-02-10 22:21:51.764	0	64000	\N	TAKEAWAY	branch_head_office
Z06HPR52FFADNGW	LT_Nina_HU5D	081256845233	78000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:35.22	2026-02-10 22:21:35.22	0	78000	\N	DINE_IN	branch_head_office
S735HDXA6UXJ0DF	LT_Doni_SDQX	081211498500	74000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	56dd0480-97cb-44e8-8413-acbbda258bb9	WEB_CUSTOMER	QRIS	2026-02-10 22:21:03.266	2026-02-10 22:21:07.356	0	74000	\N	DINE_IN	branch_head_office
J3JBWQN5OH3PCSD	LT_Doni_47MY	081261752732	74000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	cc424743-d1df-404f-a87d-bbb4c63f7000	WEB_CUSTOMER	QRIS	2026-02-10 22:21:04.665	2026-02-10 22:21:09.004	0	74000	\N	DINE_IN	branch_head_office
1QEGZ8CO0HHEX4T	LT_Nina_UK9W	081256485545	46000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	1bf25f02-3cbf-4f39-8672-23dc27991e30	WEB_CUSTOMER	QRIS	2026-02-10 22:21:37.69	2026-02-10 22:21:43.017	0	46000	\N	DINE_IN	branch_head_office
HSOY2IMVVAH7JYA	LT_Lina_HD6F	081273663261	116000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	88890708-91e1-47c1-9eb0-6ac3f0cc6b44	WEB_CUSTOMER	QRIS	2026-02-10 22:21:31.949	2026-02-10 22:21:36.647	0	116000	\N	TAKEAWAY	branch_head_office
DKTM52EK57GME2E	LT_Feri_O483	081210538775	130000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	8a35326e-f6b2-461c-abeb-7be1dbca31b8	WEB_CUSTOMER	QRIS	2026-02-10 22:21:49.339	2026-02-10 22:21:55.004	0	130000	\N	DINE_IN	branch_head_office
PRPWEL0SHN4D2XS	LT_Feri_RY7Z	081233093904	80000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:36.887	2026-02-10 22:21:36.887	0	80000	\N	DINE_IN	branch_head_office
S038YV2NYM922VT	LT_Wati_N12S	081295906532	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	5c0788cf-740d-42d5-8b63-b32487bd9bf1	WEB_CUSTOMER	QRIS	2026-02-10 22:23:09.468	2026-02-10 22:23:13.595	0	60000	\N	TAKEAWAY	branch_head_office
594GV07DURS6NCG	LT_Doni_23Q4	081264861496	90000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:19.212	2026-02-10 22:21:19.212	0	90000	\N	DINE_IN	branch_head_office
J22HPLQ2C0CZ4OY	LT_Andi_2IU0	081210419591	86000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	616e01d3-a548-476b-b46a-f0607e71cd31	WEB_CUSTOMER	QRIS	2026-02-10 22:21:13.973	2026-02-10 22:21:19.38	0	86000	\N	DINE_IN	branch_head_office
XX4P1RPK9VRKRTC	LT_Wati_Z1P7	081239451023	40000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	0ffde1aa-acff-4193-a747-21293b5d2a91	WEB_CUSTOMER	QRIS	2026-02-10 22:21:15.597	2026-02-10 22:21:19.597	0	40000	\N	DINE_IN	branch_head_office
ME4DM98KW1SHY5X	LT_Lina_TA1O	081258756582	104000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	dc0adfde-d718-49d2-b254-81e6189970c7	WEB_CUSTOMER	QRIS	2026-02-10 22:21:16.487	2026-02-10 22:21:22.221	0	104000	\N	DINE_IN	branch_head_office
GVVBP19BI8BJG6U	LT_Nina_S8BR	081253739358	100000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	c989b032-8173-4e8c-b66a-5a3b68622dce	WEB_CUSTOMER	QRIS	2026-02-10 22:21:45.896	2026-02-10 22:21:50.603	0	100000	\N	DINE_IN	branch_head_office
PUT8G8R546Y3YYQ	LT_Lina_Q9KK	081232820647	82000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	55850b3d-1a26-4f99-a43f-588cb4304dc1	WEB_CUSTOMER	QRIS	2026-02-10 22:21:22.963	2026-02-10 22:21:28.712	0	82000	\N	DINE_IN	branch_head_office
LFJILGUN3CAXCQE	LT_Wati_UPMJ	081217896612	60000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:30.487	2026-02-10 22:21:30.487	0	60000	\N	DINE_IN	branch_head_office
B9QKFY6UST016G9	LT_Budi_L591	081267670165	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:31.338	2026-02-10 22:21:31.338	0	56000	\N	DINE_IN	branch_head_office
NLCJZ48BWSYLY72	LT_Lina_SB0E	081287457239	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	7e7f0c3e-b3dd-43a6-857d-008e4aa77853	WEB_CUSTOMER	QRIS	2026-02-10 22:21:40.196	2026-02-10 22:21:44.599	0	26000	\N	TAKEAWAY	branch_head_office
YXOEP1NDWLUWIRS	LT_Dewi_SBQ3	081227693980	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	54921953-8c57-4e6e-97a3-88be10439ad8	WEB_CUSTOMER	QRIS	2026-02-10 22:21:40.687	2026-02-10 22:21:45.362	0	56000	\N	TAKEAWAY	branch_head_office
F90Q1V06A2WDAPQ	LT_Nina_UEVF	081242052734	142000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	3e9e4303-52e1-4edd-be14-c23dc493bedb	WEB_CUSTOMER	QRIS	2026-02-10 22:21:42.569	2026-02-10 22:21:47.195	0	142000	\N	TAKEAWAY	branch_head_office
XNIKDEVDOUO6QG4	LT_Nina_9H0A	081265255592	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:02.626	2026-02-10 22:22:02.626	0	56000	\N	DINE_IN	branch_head_office
HMQSLWN4OIU7U6T	LT_Budi_QJ99	081268696394	78000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	1e50ca66-bcb5-4bb8-a35b-2baf08ba7b06	WEB_CUSTOMER	QRIS	2026-02-10 22:21:36.709	2026-02-10 22:21:40.989	0	78000	\N	DINE_IN	branch_head_office
GEG4G5F65WQLCUW	LT_Dewi_LKQZ	081268328481	138000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	e4304521-fca9-410f-adab-10619b2a5e8f	WEB_CUSTOMER	QRIS	2026-02-10 22:21:19.368	2026-02-10 22:21:23.593	0	138000	\N	DINE_IN	branch_head_office
G6VQKXMC0XDJ7DV	LT_Budi_J8TF	081229109895	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	b2568985-d3a6-4cc5-a435-8c5800ec43d2	WEB_CUSTOMER	QRIS	2026-02-10 22:23:05.956	2026-02-10 22:23:10.439	0	26000	\N	DINE_IN	branch_head_office
82CFDBIA9EKLX40	LT_Budi_R59K	081216615798	66000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	3511afe1-05e2-4cd5-9164-ef0671d077f2	WEB_CUSTOMER	QRIS	2026-02-10 22:21:05.718	2026-02-10 22:21:10.463	0	66000	\N	DINE_IN	branch_head_office
EN37G09LUU3P5JL	LT_Budi_Y3K5	081263731705	66000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:28.466	2026-02-10 22:24:28.466	0	66000	\N	DINE_IN	branch_head_office
EBBORJPKNHR6THG	LT_Budi_Q7WY	081272974879	112000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	bbc2d37a-34f6-4d22-bf41-b8f088268a41	WEB_CUSTOMER	QRIS	2026-02-10 22:21:42.63	2026-02-10 22:21:49.121	0	112000	\N	DINE_IN	branch_head_office
H1GC9PA5352222Q	LT_Sari_XBWP	081225011199	44000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	c7f60638-eb2f-48ed-aaa4-6f25148e4942	WEB_CUSTOMER	QRIS	2026-02-10 22:21:19.339	2026-02-10 22:21:24.634	0	44000	\N	TAKEAWAY	branch_head_office
D55ZXEKGQYTI9F5	LT_Lina_47VZ	081219364606	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:13.894	2026-02-10 22:21:13.894	0	52000	\N	DINE_IN	branch_head_office
SV8LCY1H3QHA64P	LT_Dewi_KMOE	081224977146	12000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	862156d0-f78a-41b9-8acf-0195edc20213	WEB_CUSTOMER	QRIS	2026-02-10 22:21:10.062	2026-02-10 22:21:15.283	0	12000	\N	TAKEAWAY	branch_head_office
X6P2X6ULM4DSLZO	LT_Dewi_5RQ7	081236701815	78000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	36524e36-31b0-4eeb-9383-095c4fe4335e	WEB_CUSTOMER	QRIS	2026-02-10 22:21:11.078	2026-02-10 22:21:15.675	0	78000	\N	DINE_IN	branch_head_office
KWZJXJ7TA8C5WP8	LT_Doni_1Z1I	081261691225	94000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	10650bd3-cb63-4b28-9a07-3aca24d8a170	WEB_CUSTOMER	QRIS	2026-02-10 22:21:11.945	2026-02-10 22:21:16.954	0	94000	\N	TAKEAWAY	branch_head_office
VEKJXNYB9Z6GNYI	LT_Sari_V0TK	081219809902	132000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:17.396	2026-02-10 22:21:17.396	0	132000	\N	DINE_IN	branch_head_office
4DC2IVWO6TTDWFL	LT_Wati_RH0K	081234995685	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:18.423	2026-02-10 22:21:18.423	0	56000	\N	DINE_IN	branch_head_office
FVWI3HPQWJYM2PA	LT_Feri_NDRU	081273793181	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	d06b38ac-64c0-4aaf-9c9b-5781308b6282	WEB_CUSTOMER	QRIS	2026-02-10 22:21:28.389	2026-02-10 22:21:32.677	0	56000	\N	DINE_IN	branch_head_office
7NHOTEE6YRD6CKU	LT_Doni_CU8C	081268244088	84000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	2f2cb5da-7151-471b-a20b-a9815f78622b	WEB_CUSTOMER	QRIS	2026-02-10 22:21:24.477	2026-02-10 22:21:28.858	0	84000	\N	DINE_IN	branch_head_office
GNEK03JJ56V0I9G	LT_Sari_UIDM	081246943631	30000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:25.334	2026-02-10 22:21:25.334	0	30000	\N	DINE_IN	branch_head_office
TX28JJEHNQZP20U	LT_Dewi_L603	081228291274	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:26.275	2026-02-10 22:21:26.275	0	52000	\N	DINE_IN	branch_head_office
00GLG2YBMDA6JBF	LT_Doni_PBIG	081222093072	108000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	5e87ef5e-a849-4ffc-b03b-5659faeb0c51	WEB_CUSTOMER	QRIS	2026-02-10 22:21:21.305	2026-02-10 22:21:26.493	0	108000	\N	DINE_IN	branch_head_office
FQLNLBFCFVNAQ8V	LT_Budi_1BWD	081231506980	40000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:26.752	2026-02-10 22:21:26.752	0	40000	\N	DINE_IN	branch_head_office
P0196W2XJEC6W0U	LT_Sari_ZLS6	081290167893	98000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	0fb6f18d-7dd3-4e4e-9ac5-f5b2cddbb112	WEB_CUSTOMER	QRIS	2026-02-10 22:21:24.42	2026-02-10 22:21:28.286	0	98000	\N	TAKEAWAY	branch_head_office
W1E1IVYTRZVASQJ	LT_Riko_H6Y9	081231806333	84000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	2fbfff28-5621-4c0f-ac8d-9d71a990dc76	WEB_CUSTOMER	QRIS	2026-02-10 22:21:25.426	2026-02-10 22:21:29.649	0	84000	\N	TAKEAWAY	branch_head_office
464NIDN6I273PPC	LT_Feri_V812	081245252671	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:37.697	2026-02-10 22:21:37.697	0	12000	\N	DINE_IN	branch_head_office
AQO9TI8CZ0YC439	LT_Budi_OFEG	081231372618	86000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:38.232	2026-02-10 22:21:38.232	0	86000	\N	DINE_IN	branch_head_office
ACQU2K6BA8ROPUJ	LT_Riko_9S8Q	081242625052	112000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:42.987	2026-02-10 22:21:42.987	0	112000	\N	DINE_IN	branch_head_office
1XUB9I7Y4XWXOR6	LT_Dewi_K1U5	081227695011	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	a5aa0400-788e-44c0-a3ee-761443d57bbc	WEB_CUSTOMER	QRIS	2026-02-10 22:21:39.452	2026-02-10 22:21:43.667	0	24000	\N	DINE_IN	branch_head_office
VZ8MJAAO1JJXZ3K	LT_Andi_CEXZ	081248630376	78000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	098817ca-b000-465c-a865-fa08db75a34b	WEB_CUSTOMER	QRIS	2026-02-10 22:21:19.239	2026-02-10 22:21:23.274	0	78000	\N	TAKEAWAY	branch_head_office
GELGJ7XCNQQLAM8	LT_Doni_5PWW	081239929775	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	e475f6e9-7130-4693-8831-6d5ab3bc14ee	WEB_CUSTOMER	QRIS	2026-02-10 22:21:18.962	2026-02-10 22:21:23.362	0	24000	\N	DINE_IN	branch_head_office
LKYZF34VJL8T2A4	LT_Budi_NL1L	081253114522	108000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	18461612-06c1-4de9-adbc-6b48838ca693	WEB_CUSTOMER	QRIS	2026-02-10 22:23:06.134	2026-02-10 22:23:11.402	0	108000	\N	TAKEAWAY	branch_head_office
CSJA74L5CROLKAK	LT_Wati_WCRW	081274364750	138000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	d61ffede-2e0e-4524-a69c-477cac0899ae	WEB_CUSTOMER	QRIS	2026-02-10 22:21:47.875	2026-02-10 22:21:52.144	0	138000	\N	TAKEAWAY	branch_head_office
9GBR9BO17EKLFCZ	LT_Sari_UTUY	081283023594	100000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:29.663	2026-02-10 22:21:29.663	0	100000	\N	DINE_IN	branch_head_office
59GJ0YS0MM3UMM9	LT_Feri_WPX1	081215115441	102000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	7273eec1-d343-4491-9166-a5a2094e0151	WEB_CUSTOMER	QRIS	2026-02-10 22:21:26.247	2026-02-10 22:21:31.377	0	102000	\N	TAKEAWAY	branch_head_office
GSTHLTC9BZCJT42	LT_Dewi_3PU9	081228685972	116000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	cf1c5649-738a-4430-9f5a-2e510baaab18	WEB_CUSTOMER	QRIS	2026-02-10 22:21:53.496	2026-02-10 22:21:58.617	0	116000	\N	TAKEAWAY	branch_head_office
4QMHDTV2023YNYR	LT_Sari_79CV	081277799207	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	95e2cdd7-28f2-473e-a947-fabb4f0b9631	WEB_CUSTOMER	QRIS	2026-02-10 22:21:44.112	2026-02-10 22:21:49.16	0	52000	\N	DINE_IN	branch_head_office
CY06U6NMG4WJYB4	LT_Riko_7PR9	081254599531	50000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	ad696367-a9be-431f-83e7-3893d1a264cc	WEB_CUSTOMER	QRIS	2026-02-10 22:21:30.352	2026-02-10 22:21:35.008	0	50000	\N	DINE_IN	branch_head_office
Y9W0NXNSQMWXE3W	LT_Feri_RB4Z	081289635625	108000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	b6d16182-df7d-40b9-ada3-267a0c7721a3	WEB_CUSTOMER	QRIS	2026-02-10 22:21:32.702	2026-02-10 22:21:37.264	0	108000	\N	DINE_IN	branch_head_office
D3DRVAXD6KUH1BW	LT_Sari_XR2S	081238343755	74000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:38.714	2026-02-10 22:21:38.714	0	74000	\N	DINE_IN	branch_head_office
FRF45HJMDI10BLZ	LT_Andi_6J6T	081213132995	52000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:40.164	2026-02-10 22:21:40.164	0	52000	\N	DINE_IN	branch_head_office
I9E2SQSISQIV48U	LT_Andi_JHON	081217013415	38000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:50.139	2026-02-10 22:21:50.139	0	38000	\N	DINE_IN	branch_head_office
EW5QTXJ2IPTCU0N	LT_Andi_WOF5	081243895770	26000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:50.262	2026-02-10 22:21:50.262	0	26000	\N	DINE_IN	branch_head_office
5BV07UVZU1LH88N	LT_Nina_NCW8	081239190550	138000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	c35d1cb2-db3f-479b-a6db-699176aff579	WEB_CUSTOMER	QRIS	2026-02-10 22:21:52.157	2026-02-10 22:21:56.583	0	138000	\N	DINE_IN	branch_head_office
A3X5FSGHQJ47JJQ	LT_Dewi_4RMU	081245726726	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:51.806	2026-02-10 22:21:51.806	0	12000	\N	DINE_IN	branch_head_office
CAJKKWYB5W9WXHR	LT_Riko_C3JJ	081218273210	130000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	f1c4c235-119a-46cd-85d9-f653ffe52085	WEB_CUSTOMER	QRIS	2026-02-10 22:21:49.181	2026-02-10 22:21:54.712	0	130000	\N	DINE_IN	branch_head_office
VO8Z7U6E5Z8NRK7	LT_Andi_OKA9	081220285273	64000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	d940fc02-065c-49ce-9cd6-193216ad90a5	WEB_CUSTOMER	QRIS	2026-02-10 22:21:51.344	2026-02-10 22:21:56.874	0	64000	\N	TAKEAWAY	branch_head_office
FEYWHP18P8P3ETN	LT_Sari_NLMQ	081228466803	146000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	16a38499-99f8-4486-9e8d-513566aa6ee3	WEB_CUSTOMER	QRIS	2026-02-10 22:21:49.163	2026-02-10 22:21:53.998	0	146000	\N	TAKEAWAY	branch_head_office
H4NOKCS7U8TOZ0R	LT_Sari_9JSV	081299705257	66000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	53163e06-ab8e-432b-9ea7-04c7aa4c8cdc	WEB_CUSTOMER	QRIS	2026-02-10 22:21:52.175	2026-02-10 22:21:56.723	0	66000	\N	DINE_IN	branch_head_office
TX7WPFIMRPL98C1	LT_Feri_I1AB	081276988020	100000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	bca959b6-f617-4d84-8f3a-46e0627d15b3	WEB_CUSTOMER	QRIS	2026-02-10 22:21:39.953	2026-02-10 22:21:45.411	0	100000	\N	DINE_IN	branch_head_office
XEHG7V6534IJ1EG	LT_Feri_QK47	081240058946	138000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	a063771e-e271-4935-9eec-7514968e52b2	WEB_CUSTOMER	QRIS	2026-02-10 22:21:25.504	2026-02-10 22:21:31.167	0	138000	\N	TAKEAWAY	branch_head_office
KW3FJ3XIOXFA311	LT_Sari_1E9X	081257544083	86000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:34.54	2026-02-10 22:21:34.54	0	86000	\N	DINE_IN	branch_head_office
WZGDG7ZS31H9ZJ4	LT_Lina_EEDV	081221607731	72000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	dd8dba0d-e51e-4149-8dd5-acb70c26ed70	WEB_CUSTOMER	QRIS	2026-02-10 22:21:30.282	2026-02-10 22:21:35.886	0	72000	\N	DINE_IN	branch_head_office
4J10YAHIF7THJ26	LT_Nina_NHGZ	081238005887	68000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:57.312	2026-02-10 22:21:57.312	0	68000	\N	DINE_IN	branch_head_office
6DCAT6Q20SXFS7I	LT_Sari_7D88	081255273379	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	f455f75a-a5b2-4d80-8e9a-2b18943838d3	WEB_CUSTOMER	QRIS	2026-02-10 22:21:43.507	2026-02-10 22:21:48.061	0	44000	\N	TAKEAWAY	branch_head_office
5WSASTPBF3P8QPZ	LT_Budi_UAKA	081293876874	114000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	8f8ef7b9-268d-4738-8675-0245a612e77c	WEB_CUSTOMER	QRIS	2026-02-10 22:22:05.018	2026-02-10 22:22:10.028	0	114000	\N	DINE_IN	branch_head_office
O2OE1J7XC1VMPON	LT_Dewi_LSLX	081212896728	78000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:52.435	2026-02-10 22:21:52.435	0	78000	\N	DINE_IN	branch_head_office
RGR572J5U5PS1HN	LT_Nina_AZFL	081289571868	42000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	c6c3b565-a497-4f4f-9317-ecc35c7a43ed	WEB_CUSTOMER	QRIS	2026-02-10 22:21:46.805	2026-02-10 22:21:52.594	0	42000	\N	DINE_IN	branch_head_office
4UJ2GB91AYSX03R	LT_Sari_8EFI	081263335661	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	13d9e850-35c2-4a9e-8ac0-9e7245f03d60	WEB_CUSTOMER	QRIS	2026-02-10 22:21:59.516	2026-02-10 22:22:04.165	0	30000	\N	DINE_IN	branch_head_office
TFTOJ9TVHNKOURP	LT_Doni_EQH4	081231337675	116000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	7bb726d1-bcf9-41cb-a6cf-15c5bea72c68	WEB_CUSTOMER	QRIS	2026-02-10 22:21:49.148	2026-02-10 22:21:53.489	0	116000	\N	TAKEAWAY	branch_head_office
XL0B81LGN7BNRJJ	LT_Nina_X9CC	081296470751	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:58.101	2026-02-10 22:21:58.101	0	52000	\N	DINE_IN	branch_head_office
8HZ5HZ625XXVYCN	LT_Andi_8W2O	081283161109	124000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:00.62	2026-02-10 22:22:00.62	0	124000	\N	DINE_IN	branch_head_office
820A9EALRUJC41W	LT_Riko_M0XK	081281801378	50000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	ba7b852e-9aa4-4a2b-8c4a-c73c83c00dd5	WEB_CUSTOMER	QRIS	2026-02-10 22:22:05.791	2026-02-10 22:22:10.378	0	50000	\N	DINE_IN	branch_head_office
K4FSDXHBBFSIXOP	LT_Nina_3L3I	081264465080	118000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:02.514	2026-02-10 22:22:02.514	0	118000	\N	DINE_IN	branch_head_office
P4PNVJQ8LXZJ63U	LT_Sari_0CYK	081250110497	84000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	7b48d8b8-8fa7-4e59-84cc-8463968fe1a7	WEB_CUSTOMER	QRIS	2026-02-10 22:22:01.145	2026-02-10 22:22:05.881	0	84000	\N	DINE_IN	branch_head_office
V5JWC77HM8DGSP8	LT_Sari_O632	081285908940	172000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	baee43dc-55d0-42b0-9ff8-69dab3ef2f99	WEB_CUSTOMER	QRIS	2026-02-10 22:22:01.822	2026-02-10 22:22:08.296	0	172000	\N	DINE_IN	branch_head_office
WW8BS13NFQEJZ80	LT_Lina_JUPX	081277949133	86000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:05.017	2026-02-10 22:22:05.017	0	86000	\N	DINE_IN	branch_head_office
56AQDNCCC7XL489	LT_Doni_13I4	081269769412	28000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	fc1db782-a78e-4198-b05d-85c73b671c65	WEB_CUSTOMER	QRIS	2026-02-10 22:21:40.067	2026-02-10 22:21:45	0	28000	\N	DINE_IN	branch_head_office
5V8SKAQQ4SXENZC	LT_Nina_5WWD	081250380208	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	27d14564-b0f8-42cc-9e54-fdbfa6dcfbea	WEB_CUSTOMER	QRIS	2026-02-10 22:21:43.386	2026-02-10 22:21:48.704	0	24000	\N	TAKEAWAY	branch_head_office
7CWGQLE2L5HDMO1	LT_Riko_7B51	081248323917	56000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	feb2c418-6059-486c-9ffc-efd99b91470e	WEB_CUSTOMER	QRIS	2026-02-10 22:21:32.57	2026-02-10 22:21:36.716	0	56000	\N	TAKEAWAY	branch_head_office
RG2VBHYZ6SVHWN6	LT_Doni_6HEJ	081222604085	50000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	06be1f5a-3e75-4323-b593-06e0cad14fd4	WEB_CUSTOMER	QRIS	2026-02-10 22:21:34.621	2026-02-10 22:21:39.066	0	50000	\N	TAKEAWAY	branch_head_office
PDUR5W1ERADV8ZT	LT_Wati_N5VB	081226408315	60000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:39.3	2026-02-10 22:21:39.3	0	60000	\N	DINE_IN	branch_head_office
K0VSPBG5CXBW28L	LT_Doni_VGFW	081238361415	50000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	3a626861-896d-4883-abea-eee7ed464af9	WEB_CUSTOMER	QRIS	2026-02-10 22:21:43.333	2026-02-10 22:21:49.644	0	50000	\N	DINE_IN	branch_head_office
NTN0GGCOSYD736W	LT_Lina_XIY5	081273434614	108000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:53.216	2026-02-10 22:21:53.216	0	108000	\N	DINE_IN	branch_head_office
ZGHJBH6SZ7XCDFG	LT_Doni_0BR5	081255304869	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:54.574	2026-02-10 22:21:54.574	0	12000	\N	DINE_IN	branch_head_office
GBCE4TRP347BRLK	LT_Wati_F7L7	081227925573	60000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:57.019	2026-02-10 22:21:57.019	0	60000	\N	DINE_IN	branch_head_office
P0Q7AT3AHBMKBSQ	LT_Budi_FAJX	081269652203	90000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	25c357aa-9ea3-4c1d-8e1b-409e97ade3d1	WEB_CUSTOMER	QRIS	2026-02-10 22:21:52.207	2026-02-10 22:21:57.417	0	90000	\N	TAKEAWAY	branch_head_office
LLR5BMUXDT5J11F	LT_Feri_I8N9	081285793951	22000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:58.605	2026-02-10 22:21:58.605	0	22000	\N	DINE_IN	branch_head_office
XLD3W45LIU9AU8P	LT_Dewi_0YZI	081241100989	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	fda995f2-9563-4b23-a447-94bf206bcbfc	WEB_CUSTOMER	QRIS	2026-02-10 22:21:57.896	2026-02-10 22:22:03.549	0	44000	\N	TAKEAWAY	branch_head_office
7MVYGNZRXPGGSYW	LT_Lina_CHDH	081281858142	112000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	39a230ba-fc80-486b-a292-ab1af0aed935	WEB_CUSTOMER	QRIS	2026-02-10 22:22:02.871	2026-02-10 22:22:08	0	112000	\N	TAKEAWAY	branch_head_office
KO0AGPBM950YTNF	LT_Feri_J6G2	081296843096	104000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	2cd36e4e-7fa1-4ec6-8d8c-647f44fabd7b	WEB_CUSTOMER	QRIS	2026-02-10 22:21:58.492	2026-02-10 22:22:02.394	0	104000	\N	DINE_IN	branch_head_office
5RKJYXKWLDYWH53	LT_Andi_XEBM	081261613047	34000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	c9265d56-0aae-4618-bc48-af76acd12c05	WEB_CUSTOMER	QRIS	2026-02-10 22:21:57.629	2026-02-10 22:22:03.294	0	34000	\N	TAKEAWAY	branch_head_office
SIGSAKTKVCDMEDD	LT_Dewi_R1QA	081262103061	72000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	5e4c5e8f-d964-45b8-859f-29a0269ec665	WEB_CUSTOMER	QRIS	2026-02-10 22:21:58.891	2026-02-10 22:22:03.301	0	72000	\N	TAKEAWAY	branch_head_office
O9OYGNGXEPXPGOS	LT_Dewi_DPDK	081243169892	66000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:03.85	2026-02-10 22:22:03.85	0	66000	\N	DINE_IN	branch_head_office
Z47PN1XPU9UI9JI	LT_Budi_T06N	081244706332	72000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	f3344555-b6dc-44af-be16-a41bf95da332	WEB_CUSTOMER	QRIS	2026-02-10 22:21:59.126	2026-02-10 22:22:04.497	0	72000	\N	TAKEAWAY	branch_head_office
LF3EAXAUB1XB7FL	LT_Sari_3KJR	081266672018	84000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	b61e34a4-ed3a-43f3-aa5d-70a98b1d3116	WEB_CUSTOMER	QRIS	2026-02-10 22:22:06.856	2026-02-10 22:22:12.611	0	84000	\N	TAKEAWAY	branch_head_office
KIA12MDQKJFDX8Y	LT_Lina_0KHT	081269410396	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	fc27fd18-3e9c-41fc-a947-f3fd27efb61e	WEB_CUSTOMER	QRIS	2026-02-10 22:22:00.592	2026-02-10 22:22:05.835	0	60000	\N	DINE_IN	branch_head_office
RJ7VK2IDEYPJI5I	LT_Riko_44AM	081253149200	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	e11b648c-d5d8-47c8-9d36-c2045624135e	WEB_CUSTOMER	QRIS	2026-02-10 22:22:04.239	2026-02-10 22:22:09.455	0	56000	\N	DINE_IN	branch_head_office
F3SU6YIBA9SKQOX	LT_Wati_79I7	081231022577	22000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:14.358	2026-02-10 22:23:14.358	0	22000	\N	DINE_IN	branch_head_office
6QP39L2JTCAY84S	LT_Wati_LYE1	081235125991	84000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	b9f080ed-b3da-4084-9c94-afabe2df81fd	WEB_CUSTOMER	QRIS	2026-02-10 22:21:51.799	2026-02-10 22:21:57.923	0	84000	\N	DINE_IN	branch_head_office
43CPK7WTGCPA9VI	LT_Budi_ZYOP	081245721709	96000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:38.238	2026-02-10 22:21:38.238	0	96000	\N	DINE_IN	branch_head_office
80LZGP068OZ0W8P	LT_Dewi_WYDP	081292580694	112000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	2dcee07c-5b8f-462a-a8e7-ea961739d60a	WEB_CUSTOMER	QRIS	2026-02-10 22:21:35.96	2026-02-10 22:21:42.16	0	112000	\N	DINE_IN	branch_head_office
G8ONWBAPQOW70FO	LT_Budi_EKCC	081266555410	108000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:42.45	2026-02-10 22:24:42.45	0	108000	\N	DINE_IN	branch_head_office
MTU7QABZFGPU6MB	LT_Wati_3FNT	081260450341	72000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	8a39a9e2-ce0b-466f-91c4-fec0f33da3e3	WEB_CUSTOMER	QRIS	2026-02-10 22:22:02.551	2026-02-10 22:22:08.467	0	72000	\N	DINE_IN	branch_head_office
P62OYS7KMX1XIQH	LT_Dewi_J0CQ	081231263540	172000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:47.222	2026-02-10 22:21:47.222	0	172000	\N	DINE_IN	branch_head_office
O2RA17Y5Z8U1SZE	LT_Sari_V73O	081268316082	114000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:47.934	2026-02-10 22:21:47.934	0	114000	\N	DINE_IN	branch_head_office
YHCXCZYCPWK5NLH	LT_Dewi_ZMIY	081280392815	50000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:50.143	2026-02-10 22:21:50.143	0	50000	\N	DINE_IN	branch_head_office
F370DTWKLAQ4FDR	LT_Nina_G95L	081235958409	48000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	e915b859-67f3-45fc-af67-28714fd7177d	WEB_CUSTOMER	QRIS	2026-02-10 22:21:45.267	2026-02-10 22:21:50.896	0	48000	\N	TAKEAWAY	branch_head_office
BPYJC7A76SV0D98	LT_Dewi_YDDK	081283668055	80000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	0179d75f-41dd-452f-bfaf-6026a82b02df	WEB_CUSTOMER	QRIS	2026-02-10 22:21:55.068	2026-02-10 22:22:00.485	0	80000	\N	DINE_IN	branch_head_office
VX5M47O5E29U35B	LT_Feri_BG6K	081286110863	76000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:55.345	2026-02-10 22:21:55.345	0	76000	\N	DINE_IN	branch_head_office
R2VFMIFU3AW7IFI	LT_Sari_I3NG	081211185049	84000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	787ba189-8cea-4aa9-bbec-e2a70fe38c03	WEB_CUSTOMER	QRIS	2026-02-10 22:21:57.322	2026-02-10 22:22:01.531	0	84000	\N	DINE_IN	branch_head_office
O666JAMKRDJEKJY	LT_Andi_XGYY	081241225521	72000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:55.964	2026-02-10 22:21:55.964	0	72000	\N	DINE_IN	branch_head_office
N58PNECRGYLQPH1	LT_Feri_ZL5L	081280512155	82000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:56.728	2026-02-10 22:21:56.728	0	82000	\N	DINE_IN	branch_head_office
NH3A68UT1I6AEQT	LT_Riko_88RW	081276330428	50000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:59.211	2026-02-10 22:21:59.211	0	50000	\N	DINE_IN	branch_head_office
DRYDKXZ55KUNP21	LT_Riko_FAT1	081262682409	104000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:59.459	2026-02-10 22:21:59.459	0	104000	\N	DINE_IN	branch_head_office
SPO9FU9Y5N4MUWQ	LT_Doni_W66Q	081242203399	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:21:59.854	2026-02-10 22:21:59.854	0	12000	\N	DINE_IN	branch_head_office
NQG72AHYTSM16UH	LT_Wati_S30O	081211203548	126000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	77fa54d7-9314-4798-8b5c-db6d41037c23	WEB_CUSTOMER	QRIS	2026-02-10 22:21:54.026	2026-02-10 22:22:00.311	0	126000	\N	DINE_IN	branch_head_office
PZXBW3TIVQQR7XA	LT_Dewi_LA14	081271117234	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:05.672	2026-02-10 22:22:05.672	0	12000	\N	DINE_IN	branch_head_office
VSAKLH86IKSU02Y	LT_Lina_AHWN	081249777247	150000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	886971b1-968b-43e9-ab94-787e61932fd4	WEB_CUSTOMER	QRIS	2026-02-10 22:22:01.189	2026-02-10 22:22:06.267	0	150000	\N	DINE_IN	branch_head_office
QQFP732Y6CGHHFP	LT_Andi_2TMT	081295735647	130000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	e766ee43-e92c-4ee2-b285-4114b560582e	WEB_CUSTOMER	QRIS	2026-02-10 22:22:10.773	2026-02-10 22:22:16.315	0	130000	\N	TAKEAWAY	branch_head_office
XTNRKRD2D51SS4T	LT_Andi_4DFZ	081293970390	74000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	74daab61-f056-402f-b66c-fc0a99d1bd70	WEB_CUSTOMER	QRIS	2026-02-10 22:21:59.831	2026-02-10 22:22:05.386	0	74000	\N	DINE_IN	branch_head_office
MZ11MSG3Z7M2RWV	LT_Doni_6KNW	081234036544	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:10.036	2026-02-10 22:22:10.036	0	56000	\N	DINE_IN	branch_head_office
6YUNV13WFMSE9OG	LT_Doni_Y9WN	081292732765	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	20fa152f-c8b9-4b4e-9fc9-c543012cf358	WEB_CUSTOMER	QRIS	2026-02-10 22:22:13.756	2026-02-10 22:22:18.661	0	26000	\N	DINE_IN	branch_head_office
707CUF9IPDHFPP8	LT_Budi_UUKI	081295898427	82000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:19.386	2026-02-10 22:22:19.386	0	82000	\N	DINE_IN	branch_head_office
P3CC58W6WYKF37I	LT_Andi_BLXV	081221423470	64000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	32f7124b-1bbd-4fa8-aa8a-3a9533109d9e	WEB_CUSTOMER	QRIS	2026-02-10 22:23:21.837	2026-02-10 22:23:27.729	0	64000	\N	TAKEAWAY	branch_head_office
4FBM26OKSCOA2D6	LT_Nina_4XID	081219231839	138000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:29.159	2026-02-10 22:23:29.159	0	138000	\N	DINE_IN	branch_head_office
KAWJ48LZFW2KDIP	LT_Feri_3W80	081255948466	86000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	352a3270-8a83-441e-a789-1f00c4536eac	WEB_CUSTOMER	QRIS	2026-02-10 22:23:16.135	2026-02-10 22:23:20.269	0	86000	\N	DINE_IN	branch_head_office
U8SDF43KKMJ99P6	LT_Wati_K5OM	081257427685	56000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	6ae1e1d2-962e-4dd3-b5d8-40ea551e4f54	WEB_CUSTOMER	QRIS	2026-02-10 22:23:16.864	2026-02-10 22:23:21.234	0	56000	\N	TAKEAWAY	branch_head_office
FXRBWXJTRGLES3O	LT_Doni_PW5F	081252508889	120000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	f6abf688-505d-45c1-91e4-98d175320a04	WEB_CUSTOMER	QRIS	2026-02-10 22:22:20.317	2026-02-10 22:22:26.295	0	120000	\N	DINE_IN	branch_head_office
DVK5XVDCFMJN6LE	LT_Lina_X064	081231350371	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	461953e0-96b0-4b39-a3bb-1403c3a9d15b	WEB_CUSTOMER	QRIS	2026-02-10 22:22:20.846	2026-02-10 22:22:26.427	0	26000	\N	TAKEAWAY	branch_head_office
Q029FLL3KJ3ZSOD	LT_Nina_2RQ0	081257803945	84000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	66d7dec7-f6c0-4a74-af04-c2330d45a7b6	WEB_CUSTOMER	QRIS	2026-02-10 22:22:22.021	2026-02-10 22:22:27.108	0	84000	\N	DINE_IN	branch_head_office
SC9IYNRYHPE30MQ	LT_Wati_0QJ3	081275851001	22000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	100afc25-3eb7-4083-bd7e-dd2be3413880	WEB_CUSTOMER	QRIS	2026-02-10 22:23:54.26	2026-02-10 22:23:59.233	0	22000	\N	TAKEAWAY	branch_head_office
7N07AMW80VF8LHD	LT_Riko_Y2PE	081242195400	76000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	22db5e36-0925-46b9-ae2e-7a3cd9e53c07	WEB_CUSTOMER	QRIS	2026-02-10 22:23:22.802	2026-02-10 22:23:26.903	0	76000	\N	TAKEAWAY	branch_head_office
7JFK9PX4DBWNQ3O	Customer POS	POS-ONLINE	20000	[{"id": "non_010", "qty": 1, "name": "Coklat Hazelnut (M)", "price": 20000}]	PENDING	a18759ee-5f1b-4c22-981e-c30e8d90f40b	WEB_CUSTOMER	QRIS	2026-02-11 14:27:22.687	2026-02-11 14:27:24.75	0	20000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
2CRTM9N5PN454IA	LT_Doni_NXHN	081258857146	108000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	31f7dc46-39f9-4f00-8e65-72e87611f0a2	WEB_CUSTOMER	QRIS	2026-02-10 22:22:27.868	2026-02-10 22:22:33.091	0	108000	\N	DINE_IN	branch_head_office
UGJUJ2ZCKC84LSB	LT_Budi_JZ7X	081235090318	84000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	f7ab3f1e-6e5c-419d-9c38-389e27b89793	WEB_CUSTOMER	QRIS	2026-02-10 22:22:29.427	2026-02-10 22:22:33.281	0	84000	\N	DINE_IN	branch_head_office
PLO5F45MVLVM99C	LT_Lina_8FM5	081294348523	94000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	14e17038-d73a-4119-97f9-99dde3900e83	WEB_CUSTOMER	QRIS	2026-02-10 22:23:43.68	2026-02-10 22:23:49.655	0	94000	\N	DINE_IN	branch_head_office
FPGF6GG5RHS05FI	LT_Doni_PL1M	081268874285	78000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	97cff495-aa07-4abc-96af-523231df088d	WEB_CUSTOMER	QRIS	2026-02-10 22:23:41.023	2026-02-10 22:23:45.639	0	78000	\N	TAKEAWAY	branch_head_office
MM9MFV4GQESQKRM	LT_Dewi_4TE6	081217030430	100000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	59c3d72f-976f-4bda-b08c-68213d984ba7	WEB_CUSTOMER	QRIS	2026-02-10 22:23:41.817	2026-02-10 22:23:45.777	0	100000	\N	DINE_IN	branch_head_office
A6Y6OND6HWRBHUA	LT_Wati_59RJ	081211303055	64000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:52.187	2026-02-10 22:23:52.187	0	64000	\N	DINE_IN	branch_head_office
PDQNM6U50RM4TEA	LT_Nina_KGGM	081265643886	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	d3f793a5-fc19-43ba-8123-0cd963d071ef	WEB_CUSTOMER	QRIS	2026-02-10 22:23:49.001	2026-02-10 22:23:54.791	0	24000	\N	DINE_IN	branch_head_office
P7D5QNKCO7IDPR8	LT_Budi_CDMX	081255223296	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	bc97f1ea-fdf3-462f-b733-0aeddd2ca263	WEB_CUSTOMER	QRIS	2026-02-10 22:23:12.8	2026-02-10 22:23:17.855	0	26000	\N	DINE_IN	branch_head_office
LMX1Z8CTPO6FW5G	LT_Wati_0RDO	081240151808	134000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	b516ae79-2e94-44cc-8425-d63cf1943599	WEB_CUSTOMER	QRIS	2026-02-10 22:22:02.194	2026-02-10 22:22:06.29	0	134000	\N	DINE_IN	branch_head_office
ZKRMY57YWR37HU6	LT_Sari_P7AZ	081221134801	106000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	a4904542-044f-4df6-b8e8-a1ae12aa7fd3	WEB_CUSTOMER	QRIS	2026-02-10 22:22:04.414	2026-02-10 22:22:08.887	0	106000	\N	DINE_IN	branch_head_office
20EDAO133CT71Z5	LT_Feri_K4SL	081288815806	80000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:20.181	2026-02-10 22:23:20.181	0	80000	\N	DINE_IN	branch_head_office
EUHVKW8QIPEJVB3	LT_Nina_6ANE	081285290352	28000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:14.57	2026-02-10 22:22:14.57	0	28000	\N	DINE_IN	branch_head_office
8ZXQYVUN7A3VW9T	LT_Lina_EVML	081230297935	176000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	435138b7-7792-4d9b-8992-602484de9ed1	WEB_CUSTOMER	QRIS	2026-02-10 22:23:41.039	2026-02-10 22:23:46.613	0	176000	\N	DINE_IN	branch_head_office
HIHU099LZSMGNAB	LT_Lina_3PA2	081295752318	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	5b93a1ed-8924-46d2-b4a3-2da9ac228cec	WEB_CUSTOMER	QRIS	2026-02-10 22:23:19.47	2026-02-10 22:23:25.076	0	24000	\N	DINE_IN	branch_head_office
K0PDXZ4XABYAJIB	LT_Nina_RUNZ	081245651239	38000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	3caa2152-d26b-47bd-a647-3897fb80ad6e	WEB_CUSTOMER	QRIS	2026-02-10 22:22:11.03	2026-02-10 22:22:16.918	0	38000	\N	TAKEAWAY	branch_head_office
L6R23UGGQ6XWRTF	LT_Dewi_E7D5	081266057261	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	44c98c4d-4bda-4bf7-acab-8f1693b7893b	WEB_CUSTOMER	QRIS	2026-02-10 22:22:15.405	2026-02-10 22:22:21.417	0	56000	\N	TAKEAWAY	branch_head_office
CA5U09MEIXCKACV	LT_Wati_E0SC	081291443131	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:47.208	2026-02-10 22:23:47.208	0	12000	\N	DINE_IN	branch_head_office
QHZJSLZGEYGNGDK	LT_Sari_2BA1	081231697977	146000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	e874560a-fb3a-4372-9b9a-bf1633222cc5	WEB_CUSTOMER	QRIS	2026-02-10 22:23:27.128	2026-02-10 22:23:32.667	0	146000	\N	DINE_IN	branch_head_office
TXNYDI928KR9R1A	LT_Feri_F23I	081248775456	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:38.799	2026-02-10 22:23:38.799	0	56000	\N	DINE_IN	branch_head_office
G4O66AXRVGFXNQ5	LT_Nina_ZG0O	081270147916	56000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	69381ea2-4dee-4138-9a99-ab182f6777c4	WEB_CUSTOMER	QRIS	2026-02-10 22:22:20.591	2026-02-10 22:22:25.548	0	56000	\N	TAKEAWAY	branch_head_office
AWO797BZGUJOLOT	LT_Andi_TVAU	081259393923	94000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	1516abe4-690f-43ba-87e3-8cbce2ddd963	WEB_CUSTOMER	QRIS	2026-02-10 22:22:22.907	2026-02-10 22:22:28.19	0	94000	\N	TAKEAWAY	branch_head_office
PC57AQY74WRN2Y7	LT_Doni_M518	081210545728	70000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	6d994fe2-0bec-4fbf-b92d-5c70c728d349	WEB_CUSTOMER	QRIS	2026-02-10 22:23:57.12	2026-02-10 22:24:01.724	0	70000	\N	DINE_IN	branch_head_office
LUMMITHAVQUNNI6	LT_Riko_9GUD	081245492663	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	da4a6df5-c03a-4494-8483-301bafe9ad19	WEB_CUSTOMER	QRIS	2026-02-10 22:23:45.635	2026-02-10 22:23:51.207	0	56000	\N	DINE_IN	branch_head_office
0NWFIR0PJ0NRE2B	LT_Andi_Z70A	081277539274	148000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	3c9185b9-006e-43a0-877d-de8bafe67532	WEB_CUSTOMER	QRIS	2026-02-10 22:24:14.42	2026-02-10 22:24:19.159	0	148000	\N	DINE_IN	branch_head_office
IKPFEA34W9V6EVP	LT_Sari_2D4E	081280970194	110000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	9f562d02-0fa5-4750-85f6-ce7659f3bf1f	WEB_CUSTOMER	QRIS	2026-02-10 22:24:08.533	2026-02-10 22:24:14.483	0	110000	\N	TAKEAWAY	branch_head_office
R2O2F59ZX6PS970	LT_Andi_B100	081278220166	108000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	bbd7993f-cfe0-4c5e-b151-b8ff73545b5b	WEB_CUSTOMER	QRIS	2026-02-10 22:24:16.368	2026-02-10 22:24:21.389	0	108000	\N	DINE_IN	branch_head_office
2U1QYHYNRYABJF0	LT_Doni_5GX8	081295763726	30000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:24.06	2026-02-10 22:24:24.06	0	30000	\N	DINE_IN	branch_head_office
XF4RZOIEFJTSQ9F	LT_Lina_O7WS	081217541486	82000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	e6f919d5-f1d5-4706-bccc-f256e88b0ae1	WEB_CUSTOMER	QRIS	2026-02-10 22:23:13.134	2026-02-10 22:23:18.808	0	82000	\N	DINE_IN	branch_head_office
AE5QIAD8723K43J	LT_Andi_CVYL	081248511347	140000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	e6bd5a93-ff66-4338-ab42-fad2b659faf6	WEB_CUSTOMER	QRIS	2026-02-10 22:22:27.208	2026-02-10 22:22:31.844	0	140000	\N	DINE_IN	branch_head_office
TFZC81XMXVQDXBN	LT_Andi_PZ88	081249360818	44000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	51045a56-0bbe-44d3-9f50-9d0e1091bb48	WEB_CUSTOMER	QRIS	2026-02-10 22:22:29.827	2026-02-10 22:22:34.992	0	44000	\N	DINE_IN	branch_head_office
9V6AYMQ598LTC27	LT_Feri_JCNT	081285886382	58000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	9784672d-7892-4ec2-b92d-06354793a2ea	WEB_CUSTOMER	QRIS	2026-02-10 22:22:05.524	2026-02-10 22:22:10.546	0	58000	\N	DINE_IN	branch_head_office
CZH17QZ39MRHF4L	LT_Budi_0K6A	081279142192	52000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	267672a3-2584-4a0a-a3b4-bf25fa3b9458	WEB_CUSTOMER	QRIS	2026-02-10 22:24:40.324	2026-02-10 22:24:46.601	0	52000	\N	TAKEAWAY	branch_head_office
JL1J6IFQGNC8M1S	LT_Budi_07C4	081215292336	82000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	3830fb5d-ecbb-4784-97f8-80bc942b31dd	WEB_CUSTOMER	QRIS	2026-02-10 22:23:22.898	2026-02-10 22:23:28.23	0	82000	\N	TAKEAWAY	branch_head_office
VXDYOKMUJF4BO9J	LT_Doni_Q683	081213197697	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	eae98335-bc18-4107-a74f-237f0973c087	WEB_CUSTOMER	QRIS	2026-02-10 22:22:07.428	2026-02-10 22:22:13.056	0	26000	\N	DINE_IN	branch_head_office
IIY8WCXHZDMWUHC	LT_Wati_4PBS	081245076155	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:13.661	2026-02-10 22:22:13.661	0	56000	\N	DINE_IN	branch_head_office
0BA012MAN06NIH8	LT_Andi_CI8B	081296888809	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	45fd4730-ac2f-4c07-9680-60f487feb67a	WEB_CUSTOMER	QRIS	2026-02-10 22:22:11.457	2026-02-10 22:22:17.574	0	60000	\N	DINE_IN	branch_head_office
CAJ8L43PI90MLWM	LT_Riko_V57Y	081244538458	94000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	029baaa0-0f78-426d-8d0a-1239ff69175f	WEB_CUSTOMER	QRIS	2026-02-10 22:23:41.779	2026-02-10 22:23:46.388	0	94000	\N	DINE_IN	branch_head_office
KDG4IY4TOVFEUCY	LT_Riko_EVPW	081257288400	82000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:48.751	2026-02-10 22:23:48.751	0	82000	\N	DINE_IN	branch_head_office
G997Z8Q21PDK2BX	LT_Nina_XGOE	081260058810	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:22.673	2026-02-10 22:22:22.673	0	56000	\N	DINE_IN	branch_head_office
WJXDIX32LABFO49	LT_Lina_ZIZX	081212456244	112000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	ff448ada-3e1a-4a91-9bae-cbbe5755512f	WEB_CUSTOMER	QRIS	2026-02-10 22:22:18.642	2026-02-10 22:22:23.762	0	112000	\N	DINE_IN	branch_head_office
CMKQQREBVVYGN6I	LT_Nina_PS9U	081266980801	72000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	02227d9b-c06f-41d0-867a-79bcfe18bd19	WEB_CUSTOMER	QRIS	2026-02-10 22:22:20.625	2026-02-10 22:22:26.184	0	72000	\N	TAKEAWAY	branch_head_office
DQERN70VYZJSQRN	LT_Riko_8JIQ	081278441207	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	c58aa20e-cd7c-4852-b545-ffd10c8ae9e0	WEB_CUSTOMER	QRIS	2026-02-10 22:23:34.559	2026-02-10 22:23:39.241	0	60000	\N	TAKEAWAY	branch_head_office
TBMJFXZ8E0N2MX0	LT_Doni_NONI	081229115352	118000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	ff2ca5a7-e713-40af-99fb-57006ae7dfbe	WEB_CUSTOMER	QRIS	2026-02-10 22:23:34	2026-02-10 22:23:39.427	0	118000	\N	TAKEAWAY	branch_head_office
2OL80FZ7UQMV6ZA	LT_Budi_5QTK	081269209879	78000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:50.103	2026-02-10 22:23:50.103	0	78000	\N	DINE_IN	branch_head_office
SAA87L3X5BS5YF0	LT_Sari_Y4OV	081272932476	52000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	864c6b89-b495-405c-8473-126237d737db	WEB_CUSTOMER	QRIS	2026-02-10 22:23:54.241	2026-02-10 22:23:59.574	0	52000	\N	DINE_IN	branch_head_office
N8FAITJVRWQ8XHW	LT_Lina_HEQE	081274794559	24000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	978640de-a736-4263-a4b7-cbfacab4bfd1	WEB_CUSTOMER	QRIS	2026-02-10 22:23:51.812	2026-02-10 22:23:58.305	0	24000	\N	DINE_IN	branch_head_office
J3O1FOEOJ22IAU2	LT_Lina_WNP8	081260852545	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:59.737	2026-02-10 22:23:59.737	0	52000	\N	DINE_IN	branch_head_office
NSFZUHBU6OOOTPS	LT_Budi_LR54	081297374822	58000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:02.504	2026-02-10 22:24:02.504	0	58000	\N	DINE_IN	branch_head_office
1ZXRROBDWEMQEZG	LT_Sari_7P2Q	081244868052	82000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	19decb89-d428-4e10-81e4-c529f538db0b	WEB_CUSTOMER	QRIS	2026-02-10 22:23:16.092	2026-02-10 22:23:20.737	0	82000	\N	DINE_IN	branch_head_office
52928UW89ZWL9Z3	LT_Wati_PSBO	081220843158	44000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:08.172	2026-02-10 22:22:08.172	0	44000	\N	DINE_IN	branch_head_office
0EJU49F4H5ACR69	LT_Lina_183E	081285080713	86000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	a6b7c222-0d5f-4636-bf3b-2bfb5b6d4033	WEB_CUSTOMER	QRIS	2026-02-10 22:22:04.534	2026-02-10 22:22:11.166	0	86000	\N	DINE_IN	branch_head_office
BW1RJW5NV8NYKO6	LT_Riko_8UOY	081243424672	100000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	2aef1e37-2c50-4594-ac47-be333643cc1a	WEB_CUSTOMER	QRIS	2026-02-10 22:23:49.728	2026-02-10 22:23:54.593	0	100000	\N	DINE_IN	branch_head_office
H74SDHDLACCA1I6	LT_Budi_3MYP	081294612839	78000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:24.558	2026-02-10 22:23:24.558	0	78000	\N	DINE_IN	branch_head_office
KO5CMK0AX6A8HRP	LT_Nina_CQ8F	081258727793	68000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	0aa897c8-4326-4a09-b588-f485a2165029	WEB_CUSTOMER	QRIS	2026-02-10 22:22:09.613	2026-02-10 22:22:14.884	0	68000	\N	TAKEAWAY	branch_head_office
CTJASDZI08KHPHD	LT_Budi_ZDGW	081294110600	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	b3bc183b-5d95-4ddd-8a36-194fa2c2d3d2	WEB_CUSTOMER	QRIS	2026-02-10 22:23:31.293	2026-02-10 22:23:36.153	0	24000	\N	DINE_IN	branch_head_office
JWHORQOCFB8U36C	LT_Dewi_257Q	081244593842	78000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	a8a6732d-8908-49c4-b71e-c8b99ee93bf4	WEB_CUSTOMER	QRIS	2026-02-10 22:23:22.682	2026-02-10 22:23:27.085	0	78000	\N	DINE_IN	branch_head_office
68Z9HD5D7SSJ02I	LT_Doni_71SA	081216535759	90000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	dcceaef8-92e3-44d4-968a-c5490de498ca	WEB_CUSTOMER	QRIS	2026-02-10 22:22:13.211	2026-02-10 22:22:17.927	0	90000	\N	DINE_IN	branch_head_office
JE094QUUYFKWDEU	LT_Nina_9K7Y	081252701195	140000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:28.475	2026-02-10 22:23:28.475	0	140000	\N	DINE_IN	branch_head_office
0MWXDM7DH77AWNA	LT_Feri_AWLM	081218897606	112000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	19d3d9be-f4f8-4472-8c87-5483b6ac751a	WEB_CUSTOMER	QRIS	2026-02-10 22:23:23.821	2026-02-10 22:23:29.058	0	112000	\N	TAKEAWAY	branch_head_office
CGCQUO8W88ZYE75	LT_Doni_VDTH	081210317769	12000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	9db402b5-1fa6-4922-aae7-b9893dbeec70	WEB_CUSTOMER	QRIS	2026-02-10 22:24:43.134	2026-02-10 22:24:48.987	0	12000	\N	DINE_IN	branch_head_office
T223BBU2WSBYLNH	LT_Nina_2YWY	081256681968	84000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	4e34179f-cd24-49f7-a893-ddf13e296168	WEB_CUSTOMER	QRIS	2026-02-10 22:22:16.869	2026-02-10 22:22:21.097	0	84000	\N	DINE_IN	branch_head_office
MK3NM11B5UXDV0A	LT_Feri_LUNI	081297593499	106000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	1e4b3d74-82ef-43af-b2a6-1b23d751fdbc	WEB_CUSTOMER	QRIS	2026-02-10 22:23:42.401	2026-02-10 22:23:47.911	0	106000	\N	TAKEAWAY	branch_head_office
613Z0BV5UFR6F47	LT_Budi_68A3	081267335320	54000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:23.379	2026-02-10 22:22:23.379	0	54000	\N	DINE_IN	branch_head_office
1O8GZD0932G665T	LT_Sari_P5VL	081265000110	126000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	691356d1-86f9-496a-b0e1-c147ad2eb13c	WEB_CUSTOMER	QRIS	2026-02-10 22:22:19.059	2026-02-10 22:22:23.509	0	126000	\N	TAKEAWAY	branch_head_office
51JMEIT9CYS8K76	LT_Sari_MNCH	081291667921	52000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	099a35b7-b361-4ab6-9df9-30943f8d4b2b	WEB_CUSTOMER	QRIS	2026-02-10 22:22:20.601	2026-02-10 22:22:26.03	0	52000	\N	TAKEAWAY	branch_head_office
YGOZ3ZPQ3L1F0T4	LT_Sari_N62V	081230592595	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	d8f3e1a2-9a05-4b1b-ac1e-6acdf242c9df	WEB_CUSTOMER	QRIS	2026-02-10 22:23:34.353	2026-02-10 22:23:38.462	0	26000	\N	TAKEAWAY	branch_head_office
ESGH6R3GCFHJSHR	LT_Wati_2AG5	081218829940	120000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:48.761	2026-02-10 22:23:48.761	0	120000	\N	DINE_IN	branch_head_office
ZM2VMOIMB56Y3WL	LT_Nina_JR2R	081282204154	58000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	15fe7eb4-fbeb-45e1-bc31-98b313f58a95	WEB_CUSTOMER	QRIS	2026-02-10 22:23:46.403	2026-02-10 22:23:52.711	0	58000	\N	TAKEAWAY	branch_head_office
6E5YARKE00Y22QW	LT_Riko_Q96H	081237635544	114000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	fe5bc059-fb9e-41f2-99f4-af619d79eb3e	WEB_CUSTOMER	QRIS	2026-02-10 22:21:59.825	2026-02-10 22:22:05.832	0	114000	\N	TAKEAWAY	branch_head_office
RAON5L0ULXE0Y59	LT_Feri_D9M3	081282039443	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:09.61	2026-02-10 22:22:09.61	0	52000	\N	DINE_IN	branch_head_office
VNWUX1GNGXDJ2ZJ	LT_Dewi_J9UI	081291050625	108000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	93f6d0be-9d89-4c67-84d3-d63afbb00dde	WEB_CUSTOMER	QRIS	2026-02-10 22:23:28.539	2026-02-10 22:23:33.88	0	108000	\N	TAKEAWAY	branch_head_office
5XPG08VLJKP0AY2	LT_Lina_ZR0T	081234757728	12000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	1d0f77bb-8af2-4600-88c4-a3f159557c48	WEB_CUSTOMER	QRIS	2026-02-10 22:22:08.901	2026-02-10 22:22:14.513	0	12000	\N	TAKEAWAY	branch_head_office
EAFD1X1XNIE7GJ9	LT_Wati_PV18	081210577730	102000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	517b5039-a247-437e-84e5-1a20ba652e64	WEB_CUSTOMER	QRIS	2026-02-10 22:23:37.825	2026-02-10 22:23:43.447	0	102000	\N	TAKEAWAY	branch_head_office
1VQLTB4JZII23R9	LT_Lina_WVNS	081246410252	86000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:43.696	2026-02-10 22:23:43.696	0	86000	\N	DINE_IN	branch_head_office
3N79K7E9RM3CH61	LT_Andi_NMMZ	081219323944	96000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	07bf4112-7a90-49e9-9e89-8ab6f263bd51	WEB_CUSTOMER	QRIS	2026-02-10 22:22:12.836	2026-02-10 22:22:17.456	0	96000	\N	DINE_IN	branch_head_office
BFD590FPMYP2B2T	LT_Budi_AVAG	081268244694	54000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:17.587	2026-02-10 22:22:17.587	0	54000	\N	DINE_IN	branch_head_office
GT1PT869X2EGWHK	LT_Sari_9U4C	081220436535	78000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	f44cd025-7073-4a22-a941-25556e06ec2f	WEB_CUSTOMER	QRIS	2026-02-10 22:22:15.58	2026-02-10 22:22:19.752	0	78000	\N	TAKEAWAY	branch_head_office
WMKF1O60ZN8C2WK	LT_Budi_NYRQ	081217172530	98000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	0ab464b5-1dd9-41bb-b3e4-afbf2d82a527	WEB_CUSTOMER	QRIS	2026-02-10 22:23:26.133	2026-02-10 22:23:31.994	0	98000	\N	DINE_IN	branch_head_office
7QVAUNJQ7YWC3YY	LT_Budi_YGCK	081272089434	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	61dd1804-a034-4523-b9b7-3797fe229be2	WEB_CUSTOMER	QRIS	2026-02-10 22:22:19.142	2026-02-10 22:22:23.42	0	52000	\N	TAKEAWAY	branch_head_office
1GR0V3EXPRKZA54	LT_Riko_T04G	081220254195	164000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	fcaad1e5-d70a-4653-83cb-78518c21266b	WEB_CUSTOMER	QRIS	2026-02-10 22:22:18.314	2026-02-10 22:22:24.374	0	164000	\N	DINE_IN	branch_head_office
TLJ8TZTBE4I2ZBI	LT_Sari_SEZQ	081286341960	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	cfee85c3-f41a-4661-91aa-17b28b01aa33	WEB_CUSTOMER	QRIS	2026-02-10 22:23:29.469	2026-02-10 22:23:34.915	0	56000	\N	TAKEAWAY	branch_head_office
KN1YPAZSLPOW5UN	LT_Wati_0HJJ	081225919548	56000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	f659b726-ef6b-48d9-b977-633bc35cb9b6	WEB_CUSTOMER	QRIS	2026-02-10 22:23:30.505	2026-02-10 22:23:35.836	0	56000	\N	DINE_IN	branch_head_office
YCV89HH5WS2BT2N	LT_Doni_WAOT	081272234530	52000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	f1d539bf-9ba2-4612-b47c-54b7a5bba0b0	WEB_CUSTOMER	QRIS	2026-02-10 22:23:31.28	2026-02-10 22:23:36.978	0	52000	\N	TAKEAWAY	branch_head_office
O5FCXAU3GX2ILW8	LT_Nina_47F4	081240998048	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	2450e8b5-fe13-4e96-9f61-ef17e2cf1672	WEB_CUSTOMER	QRIS	2026-02-10 22:23:52.181	2026-02-10 22:23:58.837	0	56000	\N	TAKEAWAY	branch_head_office
BEF0MW83SB2J3YG	LT_Wati_EJ3D	081289141010	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:40.245	2026-02-10 22:23:40.245	0	12000	\N	DINE_IN	branch_head_office
VUPPAILI6ZP1VXE	LT_Doni_NTZN	081219190890	126000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	ffb86185-ffa9-46b1-b3fe-2d6cc9413c8c	WEB_CUSTOMER	QRIS	2026-02-10 22:23:47.192	2026-02-10 22:23:52.14	0	126000	\N	DINE_IN	branch_head_office
905EAA3E6PLPOCA	LT_Budi_1EMA	081276221466	104000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	03e5f0ca-d90e-4f47-9a0a-0072e6719b9c	WEB_CUSTOMER	QRIS	2026-02-10 22:23:48.358	2026-02-10 22:23:53.634	0	104000	\N	DINE_IN	branch_head_office
4UY2KAOLSTFGTH3	LT_Lina_1TM8	081224274445	28000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	a919de3e-a3fd-4e55-8e90-0886c2c48541	WEB_CUSTOMER	QRIS	2026-02-10 22:24:01.578	2026-02-10 22:24:06.016	0	28000	\N	TAKEAWAY	branch_head_office
8W00K790HRDOMOE	LT_Lina_E6F8	081267404048	104000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:36.583	2026-02-10 22:24:36.583	0	104000	\N	DINE_IN	branch_head_office
2P7PM2T1K2YRU3Z	LT_Doni_XDX7	081211813236	52000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	69ce99fa-d65d-48fe-a3c7-2a5cdac6c87c	WEB_CUSTOMER	QRIS	2026-02-10 22:22:05.367	2026-02-10 22:22:10.231	0	52000	\N	TAKEAWAY	branch_head_office
UGK59TAM6B0O1RK	LT_Budi_YSO0	081289349970	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	37f345a2-c69f-4aa5-9c83-db004812bec8	WEB_CUSTOMER	QRIS	2026-02-10 22:24:08.8	2026-02-10 22:24:14.41	0	26000	\N	TAKEAWAY	branch_head_office
3PRG65E001RAU7O	LT_Riko_9CJ2	081248926134	48000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	9ca6a648-d82a-4016-9021-11cbf3674897	WEB_CUSTOMER	QRIS	2026-02-10 22:23:31.288	2026-02-10 22:23:35.726	0	48000	\N	DINE_IN	branch_head_office
55CR0FADMNY94OK	LT_Riko_XOI7	081294042311	22000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:37.786	2026-02-10 22:23:37.786	0	22000	\N	DINE_IN	branch_head_office
0R228TG5EKKKHAO	LT_Andi_F8OA	081230513073	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	f664bb17-dd15-4abc-b2f1-6aa1d204322d	WEB_CUSTOMER	QRIS	2026-02-10 22:23:34.396	2026-02-10 22:23:38.549	0	44000	\N	TAKEAWAY	branch_head_office
LLRDORE6BLY86UR	LT_Sari_OZUX	081243468326	68000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	1b15982b-0567-4693-9c01-e28c07670cd9	WEB_CUSTOMER	QRIS	2026-02-10 22:22:09.554	2026-02-10 22:22:15.799	0	68000	\N	DINE_IN	branch_head_office
RA8M2P4YI7GSCQA	LT_Wati_X96N	081239013133	78000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	ef3d8515-1dcd-49f6-beb3-e90941c97c66	WEB_CUSTOMER	QRIS	2026-02-10 22:22:11.437	2026-02-10 22:22:16.053	0	78000	\N	DINE_IN	branch_head_office
WHT9N57BTO81WOY	LT_Budi_HMWZ	081255933920	22000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	12ec370c-4d35-45a1-b3f9-a05e3062f199	WEB_CUSTOMER	QRIS	2026-02-10 22:22:13.016	2026-02-10 22:22:17.177	0	22000	\N	TAKEAWAY	branch_head_office
VT5LDOY1ZPOW3Z7	LT_Budi_JYRY	081295342974	60000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:17.604	2026-02-10 22:22:17.604	0	60000	\N	DINE_IN	branch_head_office
K13RCFJMD8A4LV4	LT_Wati_1U99	081254591498	80000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:24.884	2026-02-10 22:22:24.884	0	80000	\N	DINE_IN	branch_head_office
9P2UW2GCLK6ZOUN	LT_Feri_EHM5	081263195800	24000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:39.402	2026-02-10 22:23:39.402	0	24000	\N	DINE_IN	branch_head_office
NGPDQ2DRUI5L8XG	LT_Lina_RTP1	081274597501	100000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	ff0e78c6-f6cc-485b-8675-0fe7cace740e	WEB_CUSTOMER	QRIS	2026-02-10 22:22:28.265	2026-02-10 22:22:32.315	0	100000	\N	DINE_IN	branch_head_office
LNZ68KCU7N185OE	LT_Andi_060L	081237811161	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	ad0da4ae-f21a-4545-99a3-71538b214f28	WEB_CUSTOMER	QRIS	2026-02-10 22:24:03.095	2026-02-10 22:24:09.042	0	52000	\N	DINE_IN	branch_head_office
9G9ORLLSHR4W3GU	LT_Andi_PULE	081231177687	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	66581ec2-4da6-4959-994f-b351c41c3f8c	WEB_CUSTOMER	QRIS	2026-02-10 22:23:40.286	2026-02-10 22:23:44.252	0	60000	\N	TAKEAWAY	branch_head_office
7TOX4GIPHEQUIPI	LT_Lina_BTJW	081288449607	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:49.267	2026-02-10 22:23:49.267	0	52000	\N	DINE_IN	branch_head_office
MI2ZFRB3GFN6OCK	LT_Wati_LHND	081293733062	74000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	5da79a5a-d7f7-4e52-b931-530fac9be03f	WEB_CUSTOMER	QRIS	2026-02-10 22:24:13.266	2026-02-10 22:24:17.994	0	74000	\N	TAKEAWAY	branch_head_office
ZOZ2AZ3XVXL7G7P	LT_Nina_1NRB	081295976044	160000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	8293597f-856d-4a4b-9474-3326381f4431	WEB_CUSTOMER	QRIS	2026-02-10 22:24:14.417	2026-02-10 22:24:18.569	0	160000	\N	TAKEAWAY	branch_head_office
ZNV2BBW6HI4EFMA	LT_Sari_F2T3	081254935261	28000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	e5e6f223-5a36-4645-96f2-48d3abcebd1f	WEB_CUSTOMER	QRIS	2026-02-10 22:24:02.351	2026-02-10 22:24:07.028	0	28000	\N	DINE_IN	branch_head_office
H4DHUZDZC6XRQTD	LT_Nina_5CEE	081215289318	26000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:12.473	2026-02-10 22:24:12.473	0	26000	\N	DINE_IN	branch_head_office
0AIVFIVVURL9U8T	LT_Doni_0BLW	081294430680	118000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	78a8ed3d-159a-4b27-bce6-41fd8c390aec	WEB_CUSTOMER	QRIS	2026-02-10 22:24:08.063	2026-02-10 22:24:12.77	0	118000	\N	DINE_IN	branch_head_office
XVXB50TDCYQRCCK	LT_Feri_V2E2	081217061963	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	1e51ec93-7205-4d25-89ea-261f6a256faf	WEB_CUSTOMER	QRIS	2026-02-10 22:24:21.111	2026-02-10 22:24:25.776	0	44000	\N	TAKEAWAY	branch_head_office
08HI6ZUJ1C7WUXL	LT_Wati_591T	081247830715	104000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:15.552	2026-02-10 22:24:15.552	0	104000	\N	DINE_IN	branch_head_office
DUX2XR76IPLY5O6	LT_Wati_4SZU	081288293166	112000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	44233b52-2d32-4045-b520-5ccd79e86dd2	WEB_CUSTOMER	QRIS	2026-02-10 22:24:27.189	2026-02-10 22:24:31.864	0	112000	\N	TAKEAWAY	branch_head_office
2NDG37BJBF79HOZ	LT_Budi_GWRN	081234915816	112000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:06.463	2026-02-10 22:22:06.463	0	112000	\N	DINE_IN	branch_head_office
2T834WX4MX3EHEZ	LT_Wati_XAUX	081229275848	66000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:31.824	2026-02-10 22:23:31.824	0	66000	\N	DINE_IN	branch_head_office
ZHEA59PA5QVDS4O	LT_Doni_782M	081225217925	98000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:32.8	2026-02-10 22:23:32.8	0	98000	\N	DINE_IN	branch_head_office
C2WBFS1U8N59993	LT_Andi_P81L	081233003676	68000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:09.58	2026-02-10 22:22:09.58	0	68000	\N	DINE_IN	branch_head_office
TBN7PS8E0TSA9XI	LT_Dewi_LDH5	081251128389	80000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:05.817	2026-02-10 22:24:05.817	0	80000	\N	DINE_IN	branch_head_office
PW5NIR2PBV7G1AB	LT_Andi_M5TI	081268004905	58000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:37.76	2026-02-10 22:23:37.76	0	58000	\N	DINE_IN	branch_head_office
JRFL86YIYGE5UKI	LT_Dewi_367J	081264988251	108000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	d774a843-f1ab-468e-b05a-8b97d481c458	WEB_CUSTOMER	QRIS	2026-02-10 22:22:08.179	2026-02-10 22:22:14.1	0	108000	\N	TAKEAWAY	branch_head_office
I7RW8XW1HWJUNFI	LT_Andi_E45E	081279381998	80000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	0e9f3318-d30a-4d44-8ebc-782f6bcf263b	WEB_CUSTOMER	QRIS	2026-02-10 22:23:35.98	2026-02-10 22:23:41.143	0	80000	\N	TAKEAWAY	branch_head_office
060DGBVPOV9V1QE	LT_Budi_Q5K7	081251534227	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	055490f9-96eb-4ded-981f-1de4a51a72fc	WEB_CUSTOMER	QRIS	2026-02-10 22:22:11.021	2026-02-10 22:22:16.774	0	52000	\N	TAKEAWAY	branch_head_office
ACEN42T3ZFT203I	LT_Feri_DO01	081239869206	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	a577a068-8f15-4eb1-9ac0-e5406d587942	WEB_CUSTOMER	QRIS	2026-02-10 22:22:13.651	2026-02-10 22:22:19.571	0	24000	\N	TAKEAWAY	branch_head_office
L0C5A9OEBZ5UY45	LT_Nina_98LT	081242754261	64000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	4d8b1f4b-a7e5-46ae-b26a-b47a1b0993a6	WEB_CUSTOMER	QRIS	2026-02-10 22:24:01.964	2026-02-10 22:24:06.569	0	64000	\N	DINE_IN	branch_head_office
8VVNMH81Y5TMMHF	LT_Feri_8S7Y	081228499143	50000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	54e07164-0488-445c-8474-6ec5259a3081	WEB_CUSTOMER	QRIS	2026-02-10 22:23:50.8	2026-02-10 22:23:57.135	0	50000	\N	TAKEAWAY	branch_head_office
KUWNBIRYI3Y4C8R	LT_Riko_WYYI	081250741376	114000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:59.766	2026-02-10 22:23:59.766	0	114000	\N	DINE_IN	branch_head_office
I4NMJYNGQFEM1N2	LT_Riko_RRAC	081250121035	62000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	8b58340f-d341-40bc-a631-44c43768b110	WEB_CUSTOMER	QRIS	2026-02-10 22:22:20.931	2026-02-10 22:22:25.32	0	62000	\N	TAKEAWAY	branch_head_office
O2A3P5YEUL4R209	LT_Dewi_OGKJ	081257236956	82000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	2956027f-49d0-46dc-a8fd-58e60b3cdd21	WEB_CUSTOMER	QRIS	2026-02-10 22:22:22.016	2026-02-10 22:22:27.749	0	82000	\N	DINE_IN	branch_head_office
8CV12PA8R4RVNEV	LT_Feri_1J6G	081283815154	176000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	bcee10ab-898a-4222-b7d9-dbcfaf0aa62c	WEB_CUSTOMER	QRIS	2026-02-10 22:24:44.492	2026-02-10 22:24:51.482	0	176000	\N	DINE_IN	branch_head_office
5AJMQ8JYI1NBVMF	LT_Nina_IYCO	081217797298	120000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:02.801	2026-02-10 22:24:02.801	0	120000	\N	DINE_IN	branch_head_office
T5OVNNUCPLXO5IB	LT_Sari_HUV3	081233067094	112000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:05.187	2026-02-10 22:24:05.187	0	112000	\N	DINE_IN	branch_head_office
GPWDFX3IR9SAESY	LT_Wati_KU8W	081266696889	40000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	ef7ae231-f163-483b-ba23-135f72ba83d1	WEB_CUSTOMER	QRIS	2026-02-10 22:24:07.746	2026-02-10 22:24:12.794	0	40000	\N	DINE_IN	branch_head_office
M60X5PGYIFENFD4	LT_Feri_2CVK	081223308290	104000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:14.802	2026-02-10 22:24:14.802	0	104000	\N	DINE_IN	branch_head_office
JKRZNTAM2T65KWB	LT_Doni_PMIQ	081249933988	72000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:37.372	2026-02-10 22:24:37.372	0	72000	\N	DINE_IN	branch_head_office
8QW7ELEU250E74W	LT_Lina_GBDK	081249048481	84000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:39.494	2026-02-10 22:23:39.494	0	84000	\N	DINE_IN	branch_head_office
7RHOMJZXQUCPGPY	LT_Andi_MPWB	081233951291	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	2256b2fa-dd64-460a-8cbe-7735d55bdce3	WEB_CUSTOMER	QRIS	2026-02-10 22:22:24.501	2026-02-10 22:22:29.251	0	60000	\N	DINE_IN	branch_head_office
XQXYJWIO9UA8MAP	LT_Budi_R18S	081210890093	150000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:52.06	2026-02-10 22:23:52.06	0	150000	\N	DINE_IN	branch_head_office
GORUMMPPB4P6ZVC	LT_Dewi_1B6Z	081298084947	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	7bcc456e-f211-4e2b-8e80-4e89250ac693	WEB_CUSTOMER	QRIS	2026-02-10 22:22:25.201	2026-02-10 22:22:29.471	0	44000	\N	TAKEAWAY	branch_head_office
MKF562TD4SU3YT8	LT_Sari_SEBA	081292740289	40000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	16dbec19-0fa0-4be0-a525-a6fc6925f40b	WEB_CUSTOMER	QRIS	2026-02-10 22:22:09.547	2026-02-10 22:22:15.445	0	40000	\N	DINE_IN	branch_head_office
3TGKS8BR46HEBP9	LT_Doni_UGE4	081244089550	46000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:17.04	2026-02-10 22:22:17.04	0	46000	\N	DINE_IN	branch_head_office
VINQ3KHFD76FA20	LT_Riko_V8KQ	081239712804	92000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	0b193508-47d2-404a-8cb8-2c88a98572af	WEB_CUSTOMER	QRIS	2026-02-10 22:22:26.248	2026-02-10 22:22:31.069	0	92000	\N	TAKEAWAY	branch_head_office
8XO7PYGYLWYLK11	LT_Nina_LA11	081231872176	122000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	a48bb789-ee35-4a28-a54a-5e421353b1f6	WEB_CUSTOMER	QRIS	2026-02-10 22:22:12.806	2026-02-10 22:22:18.902	0	122000	\N	TAKEAWAY	branch_head_office
92PHPGAVOHPS7F4	LT_Dewi_RO3G	081229703417	22000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	7de02a34-d741-45a6-9f81-1bd9fe57fb75	WEB_CUSTOMER	QRIS	2026-02-10 22:24:01.297	2026-02-10 22:24:06.519	0	22000	\N	DINE_IN	branch_head_office
9TWBCEKHRYDFFNX	LT_Feri_FLPY	081235606947	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	34de0677-5642-403a-bb30-567990438713	WEB_CUSTOMER	QRIS	2026-02-10 22:22:17.701	2026-02-10 22:22:22.506	0	44000	\N	TAKEAWAY	branch_head_office
3OX2A2RJN9VVQSW	LT_Feri_E9LQ	081289824195	44000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:08.041	2026-02-10 22:24:08.041	0	44000	\N	DINE_IN	branch_head_office
F6RYXUQT1K5UTLO	LT_Feri_9421	081230661133	28000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:59.845	2026-02-10 22:23:59.845	0	28000	\N	DINE_IN	branch_head_office
FZ5WIO3YPK8TI24	LT_Lina_REVT	081216677569	36000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	be0bf0c5-2d50-4e14-b626-e96e24198154	WEB_CUSTOMER	QRIS	2026-02-10 22:23:55.072	2026-02-10 22:24:00.406	0	36000	\N	DINE_IN	branch_head_office
U5ZQR7YX3M44EUK	LT_Feri_OQFO	081230246209	48000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	32a404ac-29ad-49db-bc89-086b2aea9fcf	WEB_CUSTOMER	QRIS	2026-02-10 22:22:19.3	2026-02-10 22:22:24.631	0	48000	\N	DINE_IN	branch_head_office
Z07B2M9RIUZTNPE	LT_Dewi_I6LN	081259997039	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	40ab191b-dd8b-4e34-9077-c9c2288ffef3	WEB_CUSTOMER	QRIS	2026-02-10 22:23:56.8	2026-02-10 22:24:02.305	0	30000	\N	TAKEAWAY	branch_head_office
YPJCFEE5XNLBLI7	LT_Lina_U4OD	081217930370	82000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	a2e9b23e-d0b2-4e2b-9565-528cd1171aac	WEB_CUSTOMER	QRIS	2026-02-10 22:24:08.74	2026-02-10 22:24:13.361	0	82000	\N	TAKEAWAY	branch_head_office
107FE6O22V6WI0L	LT_Doni_4QVB	081254259825	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	9b3f57ee-91bd-4ab3-a687-ab07c18d0932	WEB_CUSTOMER	QRIS	2026-02-10 22:22:22.89	2026-02-10 22:22:27.183	0	30000	\N	DINE_IN	branch_head_office
DYE6BWQTWZASB25	LT_Sari_Z6BX	081221692264	82000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	ba2c4a54-39e1-4ba4-9245-1be4ff3ba3fd	WEB_CUSTOMER	QRIS	2026-02-10 22:24:05.454	2026-02-10 22:24:10.437	0	82000	\N	DINE_IN	branch_head_office
2DG6FDJHCYUTARY	LT_Lina_XGJE	081292537710	24000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:15.767	2026-02-10 22:24:15.767	0	24000	\N	DINE_IN	branch_head_office
BI5ZGLXETA8SJGN	LT_Wati_1XVT	081252619278	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	c56cf5a7-622e-43cd-97ad-a75ef36d0630	WEB_CUSTOMER	QRIS	2026-02-10 22:24:17.579	2026-02-10 22:24:21.572	0	56000	\N	TAKEAWAY	branch_head_office
Q06GJYK8DL0J04A	LT_Feri_76SU	081292334036	128000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	bca791ce-9a0e-4683-b895-6cbccc43e885	WEB_CUSTOMER	QRIS	2026-02-10 22:24:14.267	2026-02-10 22:24:19.574	0	128000	\N	DINE_IN	branch_head_office
Q2ETTI08STP1JID	LT_Riko_Y8XV	081239134930	54000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	55df83a1-adc4-4f2c-ba40-dd9830883975	WEB_CUSTOMER	QRIS	2026-02-10 22:24:15.732	2026-02-10 22:24:20.537	0	54000	\N	TAKEAWAY	branch_head_office
THG90EUZC4DP68N	LT_Budi_88J0	081292702593	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:40.426	2026-02-10 22:23:40.426	0	52000	\N	DINE_IN	branch_head_office
ITDOHOZ9YWGH5JV	LT_Budi_T5X9	081242117792	88000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	061de169-bc8c-463f-98f1-66648df45dea	WEB_CUSTOMER	QRIS	2026-02-10 22:22:12.846	2026-02-10 22:22:19.362	0	88000	\N	TAKEAWAY	branch_head_office
EQ3143QM2788SEV	LT_Budi_TGXG	081241177870	28000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:22:19.69	2026-02-10 22:22:19.69	0	28000	\N	DINE_IN	branch_head_office
EO8ODRZPU9H1ZJS	LT_Wati_Z0LO	081218247928	80000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	e7fdbb87-f32c-49b1-adf5-414988ec7673	WEB_CUSTOMER	QRIS	2026-02-10 22:23:58.458	2026-02-10 22:24:03.318	0	80000	\N	TAKEAWAY	branch_head_office
ARMMYLM3JPMGEZL	LT_Riko_46LN	081296361466	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	06de0436-b3b6-45ac-999a-88377956bd3f	WEB_CUSTOMER	QRIS	2026-02-10 22:22:25.341	2026-02-10 22:22:29.63	0	24000	\N	DINE_IN	branch_head_office
0NGRTGGN4QRRTPY	LT_Andi_Q27A	081279689640	118000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	abcf8fe8-3236-4cb8-82f1-01eca663eb14	WEB_CUSTOMER	QRIS	2026-02-10 22:23:50.505	2026-02-10 22:23:55.346	0	118000	\N	TAKEAWAY	branch_head_office
S3G94GVW7VCZZAV	LT_Feri_5KC8	081263869310	84000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	d2bd60df-98b0-45fa-864a-d9dd44c18bcf	WEB_CUSTOMER	QRIS	2026-02-10 22:22:30.809	2026-02-10 22:22:36.366	0	84000	\N	TAKEAWAY	branch_head_office
8TK86ACQ4S8ULII	LT_Wati_7ECS	081291622710	140000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:57.21	2026-02-10 22:23:57.21	0	140000	\N	DINE_IN	branch_head_office
4467JTW3X78I7C9	LT_Andi_4LDS	081255609660	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:23:57.423	2026-02-10 22:23:57.423	0	56000	\N	DINE_IN	branch_head_office
82STP66BWZTSVEE	LT_Dewi_ZI5B	081240895604	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	2c81ba29-52f8-4017-b775-361615f418b3	WEB_CUSTOMER	QRIS	2026-02-10 22:24:05.562	2026-02-10 22:24:11.123	0	24000	\N	TAKEAWAY	branch_head_office
9ZS6ST5ETINGVRA	LT_Nina_0Z7Z	081231187976	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	f93eea3d-fef0-498d-9290-4523fccc1a60	WEB_CUSTOMER	QRIS	2026-02-10 22:24:17.37	2026-02-10 22:24:22.449	0	30000	\N	TAKEAWAY	branch_head_office
146UA08RQ9AFCEX	LT_Wati_ESMG	081285653736	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	25e57b9c-18a1-421e-b8ce-d43b10a69f81	WEB_CUSTOMER	QRIS	2026-02-10 22:23:55.198	2026-02-10 22:24:00.599	0	44000	\N	DINE_IN	branch_head_office
XT7FL1OY1WIJHYM	LT_Andi_RGA5	081251482700	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	480a5c44-a993-4d05-a459-01c5b739f86f	WEB_CUSTOMER	QRIS	2026-02-10 22:23:56.34	2026-02-10 22:24:00.596	0	56000	\N	TAKEAWAY	branch_head_office
DBPTV1ZT3UY1Q0B	LT_Budi_IR9Q	081258941051	128000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	cf34c4a5-f7ac-4429-8cd1-5c419c918ecf	WEB_CUSTOMER	QRIS	2026-02-10 22:23:58.736	2026-02-10 22:24:02.948	0	128000	\N	TAKEAWAY	branch_head_office
C0DDSMN59Q4RKTW	LT_Wati_LY62	081265888329	108000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:26.804	2026-02-10 22:24:26.804	0	108000	\N	DINE_IN	branch_head_office
1A4NV8TABAMD0QS	LT_Andi_DZON	081296012271	52000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:13.292	2026-02-10 22:24:13.292	0	52000	\N	DINE_IN	branch_head_office
JTNY3ZLS2YRBA7Y	LT_Dewi_6I2D	081295694315	78000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	3fed9b3d-895c-4b84-bda4-4ab2080048e2	WEB_CUSTOMER	QRIS	2026-02-10 22:24:03.789	2026-02-10 22:24:08.346	0	78000	\N	DINE_IN	branch_head_office
NEIXQL9DXUMQW38	LT_Wati_CCJF	081286474868	94000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:11.681	2026-02-10 22:24:11.681	0	94000	\N	DINE_IN	branch_head_office
MCK5XSM0SQP1ECP	LT_Riko_3R7G	081256233219	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	dde32427-eec0-48c3-8034-1d73f094855b	WEB_CUSTOMER	QRIS	2026-02-10 22:24:05.723	2026-02-10 22:24:11.737	0	24000	\N	TAKEAWAY	branch_head_office
HMRWSUYLKBGQVOQ	LT_Nina_FR99	081281919049	112000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	6871878c-8b54-44dc-b830-1bc63c1770e1	WEB_CUSTOMER	QRIS	2026-02-10 22:24:10.416	2026-02-10 22:24:15.364	0	112000	\N	DINE_IN	branch_head_office
UGIU09JTLFEC05X	LT_Andi_GXZM	081285250232	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	24d8581d-7d89-4184-a86c-a8bac9dfd819	WEB_CUSTOMER	QRIS	2026-02-10 22:24:12.015	2026-02-10 22:24:17.31	0	30000	\N	TAKEAWAY	branch_head_office
CJ1MK6T2TBEXDDU	LT_Doni_BYE6	081248856407	88000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	d8af1e26-a1c8-411b-9f09-df5a55fe9cb5	WEB_CUSTOMER	QRIS	2026-02-10 22:24:14.456	2026-02-10 22:24:18.85	0	88000	\N	DINE_IN	branch_head_office
SO0VU5MTLG0GBT5	LT_Budi_JWZJ	081211667588	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:23.857	2026-02-10 22:24:23.857	0	12000	\N	DINE_IN	branch_head_office
AG72CRVE8MWO9WJ	LT_Nina_V6T8	081231422146	64000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:45.027	2026-02-10 22:24:45.027	0	64000	\N	DINE_IN	branch_head_office
UJVUL1ACUQBTJOR	LT_Feri_XGZA	081224384054	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:48.228	2026-02-10 22:24:48.228	0	12000	\N	DINE_IN	branch_head_office
YHFDYOBST0BVVD8	LT_Budi_UFJO	081223522546	34000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	51935f81-4475-4317-a25c-6246764bd8f2	WEB_CUSTOMER	QRIS	2026-02-10 22:22:27.382	2026-02-10 22:22:32.083	0	34000	\N	TAKEAWAY	branch_head_office
Y0EKZ3J4CACBNXX	LT_Andi_BRWX	081257535022	22000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	5f55762a-88a9-4ad1-9f95-b6fa4117ff95	WEB_CUSTOMER	QRIS	2026-02-10 22:23:40.597	2026-02-10 22:23:44.761	0	22000	\N	TAKEAWAY	branch_head_office
9AGERGKS3S2BIQ3	LT_Sari_7YN8	081214657648	22000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	6112dc49-bce0-43a0-ac48-0843cd1918dd	WEB_CUSTOMER	QRIS	2026-02-10 22:23:40.585	2026-02-10 22:23:45.368	0	22000	\N	TAKEAWAY	branch_head_office
XWEK1627FCAYTDP	LT_Lina_QEIJ	081236643308	134000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	5df6aee5-9a23-4082-841d-8696308277d4	WEB_CUSTOMER	QRIS	2026-02-10 22:24:03.722	2026-02-10 22:24:09.434	0	134000	\N	TAKEAWAY	branch_head_office
VU7M88XW5WN3OFR	LT_Wati_KLSV	081271893668	104000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	93a5f215-414c-4e58-be74-551bad3683f6	WEB_CUSTOMER	QRIS	2026-02-10 22:23:44.8	2026-02-10 22:23:50.02	0	104000	\N	DINE_IN	branch_head_office
3D58NYBYX52I91U	LT_Sari_ILYD	081220279593	34000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	a5ebd377-642c-446a-99af-52bbcb4f9cf1	WEB_CUSTOMER	QRIS	2026-02-10 22:23:50.686	2026-02-10 22:23:56.24	0	34000	\N	DINE_IN	branch_head_office
7N8BKTKQ65UX4EM	LT_Feri_RF7N	081225862001	86000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:09.82	2026-02-10 22:24:09.82	0	86000	\N	DINE_IN	branch_head_office
691P63A3R9IIP8R	LT_Feri_6F2Z	081233087256	26000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:02.927	2026-02-10 22:24:02.927	0	26000	\N	DINE_IN	branch_head_office
5DOZZ5K4NBZ4C9A	LT_Wati_5HXA	081244418929	116000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:03.736	2026-02-10 22:24:03.736	0	116000	\N	DINE_IN	branch_head_office
Y4OSW4UTAZG37QO	LT_Wati_XJWV	081255466615	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	8ee95796-ad89-4844-b4c5-096bea8e3247	WEB_CUSTOMER	QRIS	2026-02-10 22:24:00.486	2026-02-10 22:24:05.297	0	60000	\N	DINE_IN	branch_head_office
512FER0IHNUMPF0	LT_Andi_TW9J	081234488086	58000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	ac31a2d0-2b44-4d73-b26d-0a8d04544a94	WEB_CUSTOMER	QRIS	2026-02-10 22:24:16.033	2026-02-10 22:24:20.728	0	58000	\N	TAKEAWAY	branch_head_office
PSG6LDYZIXB0QWF	LT_Riko_9Q50	081227528361	46000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	4f232e24-f12c-4d00-bde6-2894596c124f	WEB_CUSTOMER	QRIS	2026-02-10 22:24:11.587	2026-02-10 22:24:16.423	0	46000	\N	DINE_IN	branch_head_office
N0ZUOOPVP0M8X3S	LT_Dewi_YHXM	081261815829	138000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	252f871e-77f5-4e9f-a66d-9bf790dc79d0	WEB_CUSTOMER	QRIS	2026-02-10 22:24:05.425	2026-02-10 22:24:11.123	0	138000	\N	TAKEAWAY	branch_head_office
9V428UIDWFIB7NA	LT_Lina_B6E4	081277834380	116000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	2ef3162e-e6fb-484e-a92e-c3ad91cb6f8e	WEB_CUSTOMER	QRIS	2026-02-10 22:24:06.633	2026-02-10 22:24:11.898	0	116000	\N	DINE_IN	branch_head_office
KLSPBE6FGELGIYV	LT_Feri_N6BQ	081299758448	40000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	106fe993-2821-4ece-a0f6-aa412a09caba	WEB_CUSTOMER	QRIS	2026-02-10 22:24:08.922	2026-02-10 22:24:12.92	0	40000	\N	DINE_IN	branch_head_office
ZH2W0HEZLQ7GETI	LT_Andi_UGDR	081270768091	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	adeca430-a86d-4586-b5b6-b52ca0374ac2	WEB_CUSTOMER	QRIS	2026-02-10 22:24:15.433	2026-02-10 22:24:21.212	0	24000	\N	DINE_IN	branch_head_office
VS5S4S2P9Y267MS	LT_Sari_6WH9	081259367447	44000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	46996294-7bca-420d-8776-e239e3c0bb1d	WEB_CUSTOMER	QRIS	2026-02-10 22:24:19.827	2026-02-10 22:24:26.002	0	44000	\N	DINE_IN	branch_head_office
JT8NTXES73WW86S	LT_Lina_YYR8	081247612995	50000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	00198eb9-ed22-4ac2-bdf8-5f707fa2e94b	WEB_CUSTOMER	QRIS	2026-02-10 22:24:14.851	2026-02-10 22:24:20.323	0	50000	\N	DINE_IN	branch_head_office
XX6M3GGAC5MOPJN	LT_Dewi_VE1B	081280599218	84000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:20.628	2026-02-10 22:24:20.628	0	84000	\N	DINE_IN	branch_head_office
N8VK7XSX5PSN2G1	LT_Riko_BFQV	081232854728	94000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	5eeb0fc9-6ebe-49c6-8df7-8fb31f424dd5	WEB_CUSTOMER	QRIS	2026-02-10 22:24:18.312	2026-02-10 22:24:23.319	0	94000	\N	DINE_IN	branch_head_office
O1W3V5A2D5D04LR	LT_Nina_UNKS	081252951174	44000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	e262ba43-8918-47a4-8260-c5662c0e1b1f	WEB_CUSTOMER	QRIS	2026-02-10 22:24:15.972	2026-02-10 22:24:20.708	0	44000	\N	TAKEAWAY	branch_head_office
X6DPS6Z8FQVGJKQ	LT_Feri_W9Z3	081220109399	72000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	53ddb20c-f0af-43a8-9e90-33b8763680be	WEB_CUSTOMER	QRIS	2026-02-10 22:24:37.823	2026-02-10 22:24:43.862	0	72000	\N	TAKEAWAY	branch_head_office
ZLDMA4BRKFETUJS	LT_Sari_EDET	081299799457	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	cec79dc5-556f-40de-9486-0a304a200851	WEB_CUSTOMER	QRIS	2026-02-10 22:24:21.863	2026-02-10 22:24:27.394	0	56000	\N	DINE_IN	branch_head_office
X2LEYJSMWP22WD2	LT_Wati_ZAJ8	081213394538	84000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:29.791	2026-02-10 22:24:29.791	0	84000	\N	DINE_IN	branch_head_office
NN548V1LQITIQHR	LT_Wati_ZL17	081232593021	78000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	c320bbb5-ecd5-415a-ab22-403ba0aafcf5	WEB_CUSTOMER	QRIS	2026-02-10 22:24:57.69	2026-02-10 22:25:03.613	0	78000	\N	DINE_IN	branch_head_office
UYCO232IJ3LHLXW	LT_Sari_V162	081215150451	68000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:32.207	2026-02-10 22:24:32.207	0	68000	\N	DINE_IN	branch_head_office
GLAU0HLIL8MLQP8	LT_Nina_FPBD	081215096887	78000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	b2006973-7921-4d89-8f10-4bce59ca397b	WEB_CUSTOMER	QRIS	2026-02-10 22:24:30.538	2026-02-10 22:24:35.071	0	78000	\N	TAKEAWAY	branch_head_office
9U65S6REFBRN09V	LT_Dewi_2YOU	081215575518	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:51.854	2026-02-10 22:24:51.854	0	56000	\N	DINE_IN	branch_head_office
3W9FJ1MLK1PEQS5	LT_Lina_LL9Q	081220968255	38000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	273809fa-43ac-45d9-a8d4-128ef6660c88	WEB_CUSTOMER	QRIS	2026-02-10 22:24:46.431	2026-02-10 22:24:52.606	0	38000	\N	TAKEAWAY	branch_head_office
GVT7R6XV04U2W8S	LT_Budi_QBTW	081267262285	62000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	cd8b0361-88ca-4022-bab2-dfa50b326739	WEB_CUSTOMER	QRIS	2026-02-10 22:24:34.76	2026-02-10 22:24:39.633	0	62000	\N	DINE_IN	branch_head_office
KDNE5JQ0C7FHU7X	LT_Dewi_H2JV	081292656410	104000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	3fc941b6-d791-4653-b6d1-3cf8d01375c3	WEB_CUSTOMER	QRIS	2026-02-10 22:24:42.713	2026-02-10 22:24:47.29	0	104000	\N	DINE_IN	branch_head_office
Z0FS90HZ3AVZJZQ	LT_Budi_0ER9	081279731893	96000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:04.045	2026-02-10 22:25:04.045	0	96000	\N	DINE_IN	branch_head_office
RWJ337VAQU1TVU0	LT_Doni_4STX	081212562994	116000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:48.182	2026-02-10 22:24:48.182	0	116000	\N	DINE_IN	branch_head_office
WLNC9YTIQET9ZJP	LT_Nina_0Q49	081268418763	78000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:04.28	2026-02-10 22:25:04.28	0	78000	\N	DINE_IN	branch_head_office
DOEDD4BJLY8Q1QQ	LT_Feri_W193	081275488102	150000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	e56f4f4c-300b-4a27-8a7d-865d139e4a69	WEB_CUSTOMER	QRIS	2026-02-10 22:24:45.57	2026-02-10 22:24:51.689	0	150000	\N	DINE_IN	branch_head_office
ZNV0D4ABJWUL71K	LT_Budi_91ZV	081242983169	136000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	fef6e8d3-6e7b-4aa6-9e05-a0d6752e7756	WEB_CUSTOMER	QRIS	2026-02-10 22:24:49.427	2026-02-10 22:24:53.795	0	136000	\N	TAKEAWAY	branch_head_office
8H4LSBST0S9DX9O	Customer POS	POS-WALK-IN	46000	"[{\\"id\\":\\"food_001\\",\\"name\\":\\"Nasi Chicken Teriyaki\\",\\"price\\":23000,\\"qty\\":1},{\\"id\\":\\"food_005\\",\\"name\\":\\"Sate Taichan\\",\\"price\\":23000,\\"qty\\":1}]"	COMPLETED	\N	CASHIER_POS	CASH	2026-02-11 14:23:47.917	2026-02-11 14:24:43.91	0	46000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
KFZSNQB3P28619P	LT_Feri_AFPS	081255086516	26000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:01.135	2026-02-10 22:25:01.135	0	26000	\N	DINE_IN	branch_head_office
P9YU7P0ARDG2XE2	LT_Sari_6WYS	081226363168	56000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:07.029	2026-02-10 22:25:07.029	0	56000	\N	DINE_IN	branch_head_office
LFL1SS3PPVFU3X7	LT_Lina_W88Z	081255012796	108000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	5226a6aa-2d5f-4641-88c9-e3f0202c4690	WEB_CUSTOMER	QRIS	2026-02-10 22:25:06.082	2026-02-10 22:25:11.272	0	108000	\N	DINE_IN	branch_head_office
2PY91BCNQFIBRWJ	LT_Lina_JAFZ	081222647079	56000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:11.506	2026-02-10 22:25:11.506	0	56000	\N	DINE_IN	branch_head_office
X2VGXDA2XLSAWJH	LT_Riko_RH4P	081255206384	132000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:20.799	2026-02-10 22:24:20.799	0	132000	\N	DINE_IN	branch_head_office
C6DDR9PV0KA95BN	LT_Feri_34AX	081264757667	58000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	7d69b99b-9b2a-4707-b4e6-44279bc0205e	WEB_CUSTOMER	QRIS	2026-02-10 22:24:35.443	2026-02-10 22:24:41.372	0	58000	\N	TAKEAWAY	branch_head_office
T695SW4DD5DACM5	LT_Budi_YU13	081231351481	116000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	46cb0500-1109-4c6e-8146-56bd65c02b52	WEB_CUSTOMER	QRIS	2026-02-10 22:24:37.021	2026-02-10 22:24:43.023	0	116000	\N	DINE_IN	branch_head_office
3CSWDQ4ZQ9XKDIX	LT_Sari_0OTV	081228043287	78000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	4dd241af-fdd6-40e3-8b53-64c2a2317685	WEB_CUSTOMER	QRIS	2026-02-10 22:24:25.404	2026-02-10 22:24:31.084	0	78000	\N	TAKEAWAY	branch_head_office
3024REGV2005HTT	LT_Andi_NS6M	081247377103	80000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	cea3f634-030a-4340-ad8a-0c9afa246d39	WEB_CUSTOMER	QRIS	2026-02-10 22:24:27.507	2026-02-10 22:24:31.697	0	80000	\N	DINE_IN	branch_head_office
B2VD2TRD08MHNBV	LT_Nina_C4Q4	081281815066	72000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	352e680b-3005-4e38-b134-6cc7226e60aa	WEB_CUSTOMER	QRIS	2026-02-10 22:24:38.21	2026-02-10 22:24:44.089	0	72000	\N	TAKEAWAY	branch_head_office
1W52V13E8WUEW8L	LT_Dewi_WHMJ	081256475808	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	e31a1239-9dd8-4e52-a042-4850e859913a	WEB_CUSTOMER	QRIS	2026-02-10 22:24:44.366	2026-02-10 22:24:49.943	0	26000	\N	TAKEAWAY	branch_head_office
HBG4QLWGC3A75AI	LT_Nina_2S06	081292990618	76000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	de1359a6-15b1-4471-94eb-b7bd6c418cf8	WEB_CUSTOMER	QRIS	2026-02-10 22:24:21.711	2026-02-10 22:24:25.937	0	76000	\N	DINE_IN	branch_head_office
ARKAA0JIB8JCTBV	LT_Andi_DZKW	081265093665	22000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:45.975	2026-02-10 22:24:45.975	0	22000	\N	DINE_IN	branch_head_office
GJ13T4ZKSUY50KK	LT_Andi_92EB	081291853370	50000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	8a831e13-a790-4278-aed6-ab637ff2b0f8	WEB_CUSTOMER	QRIS	2026-02-10 22:24:43.672	2026-02-10 22:24:48.821	0	50000	\N	TAKEAWAY	branch_head_office
81P0H0EGP35N3WT	LT_Feri_IABE	081296428367	104000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	12938858-451a-4289-9451-f13b56040a9f	WEB_CUSTOMER	QRIS	2026-02-10 22:24:22.564	2026-02-10 22:24:27.839	0	104000	\N	DINE_IN	branch_head_office
E16L1SQQEG4XEQH	LT_Sari_RMYG	081237512058	112000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	d9b17bc2-e8e1-4b33-82dd-7b12d373dcde	WEB_CUSTOMER	QRIS	2026-02-10 22:24:54.692	2026-02-10 22:25:00.516	0	112000	\N	DINE_IN	branch_head_office
L71C5VF8OE6YO9L	LT_Lina_GH6F	081227894574	172000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	b758dae7-650b-48e0-95ff-49e41cf42795	WEB_CUSTOMER	QRIS	2026-02-10 22:24:24.56	2026-02-10 22:24:29.952	0	172000	\N	DINE_IN	branch_head_office
Z32CLJLB9JBRK3W	LT_Nina_SPBI	081214690811	26000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:54.133	2026-02-10 22:24:54.133	0	26000	\N	DINE_IN	branch_head_office
VHTK6OKL2NUH8GK	LT_Budi_81W0	081240381421	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	72623053-3d04-42a7-b3f8-b72358ffb402	WEB_CUSTOMER	QRIS	2026-02-10 22:24:28.2	2026-02-10 22:24:33.431	0	24000	\N	TAKEAWAY	branch_head_office
H6YVWTZ97UZVD41	LT_Lina_CYS1	081287228237	116000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	bb2d8d81-f6e7-4eae-89a2-1d7ea3bed006	WEB_CUSTOMER	QRIS	2026-02-10 22:24:29.326	2026-02-10 22:24:34.196	0	116000	\N	TAKEAWAY	branch_head_office
4K843ZSTS4CQ9RX	LT_Lina_W6F9	081294933773	90000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:34.844	2026-02-10 22:24:34.844	0	90000	\N	DINE_IN	branch_head_office
MZRFD0NXLLBFJHN	LT_Feri_KV91	081273160046	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	fe413d5b-8d07-4b1b-a6cf-d1b9c5489caa	WEB_CUSTOMER	QRIS	2026-02-10 22:24:30.325	2026-02-10 22:24:35.397	0	24000	\N	DINE_IN	branch_head_office
M0SIWE04T19ES9C	LT_Andi_B5B5	081294358052	150000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	6877b06b-70f4-49d8-aab4-83d52e1e8e27	WEB_CUSTOMER	QRIS	2026-02-10 22:24:49.455	2026-02-10 22:24:55.177	0	150000	\N	TAKEAWAY	branch_head_office
NARP8HKQ22WWLED	LT_Nina_HDBW	081213709824	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	377fea4a-58e6-44ad-aa62-dc1bda22c44c	WEB_CUSTOMER	QRIS	2026-02-10 22:24:52.088	2026-02-10 22:24:58.616	0	24000	\N	DINE_IN	branch_head_office
7OS8GIM4UG5Q4E7	LT_Andi_2R3R	081253829180	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	b9a215a3-db6e-40e3-b617-aa7f08abcae5	WEB_CUSTOMER	QRIS	2026-02-10 22:24:33.923	2026-02-10 22:24:40.413	0	44000	\N	TAKEAWAY	branch_head_office
17T312ZAPB0YYTC	LT_Wati_J4VF	081212076689	22000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	f2f91bc8-134d-4078-be2b-10633d05ba54	WEB_CUSTOMER	QRIS	2026-02-10 22:24:50.011	2026-02-10 22:24:54.315	0	22000	\N	DINE_IN	branch_head_office
W1AW58RMUYJZUTG	LT_Budi_HXB4	081297762149	52000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	74c43e8a-91ed-4979-be60-2b269a5f1195	WEB_CUSTOMER	QRIS	2026-02-10 22:24:20.493	2026-02-10 22:24:25.081	0	52000	\N	DINE_IN	branch_head_office
FY9P50WT1HJER31	LT_Riko_C03N	081293823223	70000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:26.513	2026-02-10 22:24:26.513	0	70000	\N	DINE_IN	branch_head_office
AHG6QNEN2PS2QZ1	LT_Nina_63LT	081251941586	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	8d2a27c8-0447-4553-a98e-24fa3fdc47c1	WEB_CUSTOMER	QRIS	2026-02-10 22:24:44.363	2026-02-10 22:24:49.399	0	24000	\N	DINE_IN	branch_head_office
LIBBZ6E2TGQGO4D	LT_Doni_Z5QE	081267598661	112000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	827a16f5-65bd-4453-b951-c1ea71af1b93	WEB_CUSTOMER	QRIS	2026-02-10 22:24:22.544	2026-02-10 22:24:27.549	0	112000	\N	TAKEAWAY	branch_head_office
203BQ1M92PF7KLC	LT_Doni_3IM0	081247292201	44000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	23ce1f45-605b-4181-af9e-5ed390a30e5b	WEB_CUSTOMER	QRIS	2026-02-10 22:24:23.136	2026-02-10 22:24:28.003	0	44000	\N	DINE_IN	branch_head_office
VBAPYRF8943IBKI	LT_Dewi_Y6DK	081294005793	40000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	3fb6172e-e4d4-440e-a85e-73e210b9188c	WEB_CUSTOMER	QRIS	2026-02-10 22:25:01.294	2026-02-10 22:25:07.053	0	40000	\N	DINE_IN	branch_head_office
4B3CHSDO1OED4P2	LT_Nina_8B8A	081275680390	176000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	a60f7293-9fe5-4cd8-b4b8-68cd291e6100	WEB_CUSTOMER	QRIS	2026-02-10 22:24:32.347	2026-02-10 22:24:37.514	0	176000	\N	TAKEAWAY	branch_head_office
NFG2BEPOGVBV7GX	LT_Nina_R5US	081253908961	104000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:37.864	2026-02-10 22:24:37.864	0	104000	\N	DINE_IN	branch_head_office
63CQKMT91157GTE	LT_Doni_PJWV	081250457277	24000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:30.236	2026-02-10 22:24:30.236	0	24000	\N	DINE_IN	branch_head_office
FDISKDAXQ1RAJ93	LT_Feri_2D35	081244458062	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	f989dd0a-4c13-45fc-9f6f-fe8c2ef6a5f0	WEB_CUSTOMER	QRIS	2026-02-10 22:24:26.278	2026-02-10 22:24:31.008	0	30000	\N	DINE_IN	branch_head_office
1N0M0S43IMXX16L	LT_Sari_T8LX	081279072083	84000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	1c7fae9f-849f-47c7-a6c8-b32f63ca85cd	WEB_CUSTOMER	QRIS	2026-02-10 22:24:46.529	2026-02-10 22:24:51.497	0	84000	\N	TAKEAWAY	branch_head_office
9L8UJ34T2D6UYQE	LT_Nina_818K	081273794621	34000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	64a3b2fd-c8cb-4f7d-ad8f-c6f5d668eca1	WEB_CUSTOMER	QRIS	2026-02-10 22:24:28.808	2026-02-10 22:24:32.898	0	34000	\N	DINE_IN	branch_head_office
NWIM89TCMR8B5RX	LT_Sari_2MOE	081223772590	108000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	f4783d4c-6495-4b06-b58b-818f5fd56394	WEB_CUSTOMER	QRIS	2026-02-10 22:24:28.112	2026-02-10 22:24:33.143	0	108000	\N	TAKEAWAY	branch_head_office
GF800TT4848UHLA	LT_Budi_SSMX	081260698578	104000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:33.328	2026-02-10 22:24:33.328	0	104000	\N	DINE_IN	branch_head_office
IAV7J7FTDWOEYX3	LT_Dewi_LJEN	081216588953	106000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:53.067	2026-02-10 22:24:53.067	0	106000	\N	DINE_IN	branch_head_office
NDS906UFHDXVQSV	LT_Sari_8ERO	081264906182	138000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:55.713	2026-02-10 22:24:55.713	0	138000	\N	DINE_IN	branch_head_office
EQ1ZWRDNJ4QFRRV	LT_Andi_HJDL	081220124535	12000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	f972c970-cd5b-406d-8d28-835912267a9a	WEB_CUSTOMER	QRIS	2026-02-10 22:24:51.68	2026-02-10 22:24:56.046	0	12000	\N	DINE_IN	branch_head_office
FLBAB6PT0TYSACY	LT_Doni_BLYQ	081259694163	134000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	1486eab4-8af9-4f9e-b1a7-056738753a26	WEB_CUSTOMER	QRIS	2026-02-10 22:24:58.12	2026-02-10 22:25:02.891	0	134000	\N	DINE_IN	branch_head_office
W2LWFYN8VI5CYPB	LT_Doni_ZEBO	081215227293	30000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:04.777	2026-02-10 22:25:04.777	0	30000	\N	DINE_IN	branch_head_office
YZXSWFR7X0DGFEE	LT_Feri_WDLE	081210538405	126000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	e8786ac5-1491-4af2-9366-f34e10372418	WEB_CUSTOMER	QRIS	2026-02-10 22:24:33.536	2026-02-10 22:24:40.009	0	126000	\N	DINE_IN	branch_head_office
W3HSMDV688OXXW6	LT_Dewi_5P9Z	081266328808	54000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:22.992	2026-02-10 22:24:22.992	0	54000	\N	DINE_IN	branch_head_office
UUBFVICFQI26Y8E	LT_Lina_RRXL	081218927414	140000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	309cd375-6ad0-4022-9d1f-0436ba3652b2	WEB_CUSTOMER	QRIS	2026-02-10 22:24:40.097	2026-02-10 22:24:45.756	0	140000	\N	TAKEAWAY	branch_head_office
P57Y93CZY5A6R8L	LT_Lina_Z3O1	081221609275	60000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:24.693	2026-02-10 22:24:24.693	0	60000	\N	DINE_IN	branch_head_office
UD9D307AQ2OQZ59	LT_Sari_6Y56	081298290004	100000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	9106550d-3698-4e90-a82d-da6eded47b7b	WEB_CUSTOMER	QRIS	2026-02-10 22:24:22.225	2026-02-10 22:24:26.104	0	100000	\N	TAKEAWAY	branch_head_office
EMI216TOK7XIZMN	LT_Andi_DEEK	081236166564	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	e9886afe-8b55-4bfa-8989-563c1e4cc850	WEB_CUSTOMER	QRIS	2026-02-10 22:24:23.744	2026-02-10 22:24:29.26	0	56000	\N	DINE_IN	branch_head_office
K98D39NKXLIGMBL	LT_Feri_PQAF	081239171662	134000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:51.805	2026-02-10 22:24:51.805	0	134000	\N	DINE_IN	branch_head_office
EBWV8XFGO5ZD50B	LT_Sari_FOI3	081213021499	58000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:31.271	2026-02-10 22:24:31.271	0	58000	\N	DINE_IN	branch_head_office
R5TRIQQOW927W6T	LT_Budi_3G4R	081268023983	92000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	1e96878b-99a5-4cb9-8a40-df097665139e	WEB_CUSTOMER	QRIS	2026-02-10 22:24:28.156	2026-02-10 22:24:32.571	0	92000	\N	DINE_IN	branch_head_office
4MVU48H7NSXTG69	LT_Nina_RV1J	081238277555	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	a874e615-4d76-4e89-bbff-6d04d4283ce2	WEB_CUSTOMER	QRIS	2026-02-10 22:25:02.898	2026-02-10 22:25:08.362	0	26000	\N	TAKEAWAY	branch_head_office
B1BOFQQGG6H67AK	LT_Lina_Z056	081235651238	50000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	85f174b0-8e16-49d1-8772-621fb090a11b	WEB_CUSTOMER	QRIS	2026-02-10 22:24:48.141	2026-02-10 22:24:53.914	0	50000	\N	DINE_IN	branch_head_office
0VQE1LGRGAYMAQT	LT_Wati_4I58	081256186881	168000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:33.912	2026-02-10 22:24:33.912	0	168000	\N	DINE_IN	branch_head_office
7IEAAJS8XK47YFK	LT_Lina_JKUC	081228905036	68000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	1b6b3593-471d-4b52-99e8-c1f659fa2cee	WEB_CUSTOMER	QRIS	2026-02-10 22:24:51.152	2026-02-10 22:24:57.749	0	68000	\N	TAKEAWAY	branch_head_office
07ZYNK7MO9H9MF0	LT_Doni_WOL2	081230050245	90000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	3a9f5d08-fa7d-41ba-80fc-e4e05fabdbad	WEB_CUSTOMER	QRIS	2026-02-10 22:24:32.648	2026-02-10 22:24:37.072	0	90000	\N	DINE_IN	branch_head_office
PABKO74XK0EB8QF	LT_Budi_NA00	081233627743	98000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:54.562	2026-02-10 22:24:54.562	0	98000	\N	DINE_IN	branch_head_office
D1R1ZR475XSIXBZ	LT_Budi_28GL	081281761771	28000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:57.877	2026-02-10 22:24:57.877	0	28000	\N	DINE_IN	branch_head_office
45N42GTW6RXYRB4	LT_Lina_NET2	081243743128	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	1044af77-b1d7-44d7-9b76-671e8efcce03	WEB_CUSTOMER	QRIS	2026-02-10 22:24:56.079	2026-02-10 22:25:01.167	0	30000	\N	DINE_IN	branch_head_office
YNENJ1L42EB4WGA	LT_Nina_8CBK	081266247355	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	47bc58ce-d65c-4abc-a710-75ff0ecb58b2	WEB_CUSTOMER	QRIS	2026-02-10 22:24:57.219	2026-02-10 22:25:03.592	0	52000	\N	TAKEAWAY	branch_head_office
37L47S5A3SHZNGM	LT_Dewi_PG4X	081236122336	28000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:03.894	2026-02-10 22:25:03.894	0	28000	\N	DINE_IN	branch_head_office
PN9ZPF3IJV5TQA7	LT_Feri_IIYV	081223677760	72000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:04.789	2026-02-10 22:25:04.789	0	72000	\N	DINE_IN	branch_head_office
S84VOZLEQSW0FZC	LT_Sari_F8RS	081248956718	112000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	857386dc-a054-4f6e-8dc0-429d8a8b5de6	WEB_CUSTOMER	QRIS	2026-02-10 22:24:59.992	2026-02-10 22:25:05.349	0	112000	\N	TAKEAWAY	branch_head_office
9Z33XPG9MCX4G59	LT_Sari_ZNWW	081278142560	26000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	5e9eaa04-b6c7-43f2-9a11-e84aa3bd9ade	WEB_CUSTOMER	QRIS	2026-02-10 22:24:54.573	2026-02-10 22:25:00.34	0	26000	\N	TAKEAWAY	branch_head_office
E9Z9B57FJE7WB2P	LT_Lina_SP2U	081284408377	56000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	3af42ff4-9637-4581-881f-c1a14e054f7a	WEB_CUSTOMER	QRIS	2026-02-10 22:24:35.543	2026-02-10 22:24:42.109	0	56000	\N	DINE_IN	branch_head_office
1SMPP3K1G212J27	LT_Andi_0E9G	081266813320	108000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	1b695cd3-878e-4ae7-a70d-84e2d4c3bb65	WEB_CUSTOMER	QRIS	2026-02-10 22:24:22.422	2026-02-10 22:24:27.658	0	108000	\N	DINE_IN	branch_head_office
5YN96UNE5NSMCTQ	LT_Lina_4JXY	081248325042	108000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:32.809	2026-02-10 22:24:32.809	0	108000	\N	DINE_IN	branch_head_office
VTRJZNZNOR68TU3	LT_Dewi_SQFT	081256027498	68000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	7f40a501-3c1f-46f4-af17-b7c7ee4c16b1	WEB_CUSTOMER	QRIS	2026-02-10 22:24:38.344	2026-02-10 22:24:44.433	0	68000	\N	DINE_IN	branch_head_office
UA5TAFJU6EFXXGU	LT_Wati_JZ8Y	081286276493	12000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:46.792	2026-02-10 22:24:46.792	0	12000	\N	DINE_IN	branch_head_office
9ZRDMSR1AO3C5X1	LT_Doni_9IYL	081221999859	26000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:01.164	2026-02-10 22:25:01.164	0	26000	\N	DINE_IN	branch_head_office
8YJZQ57O28NFX09	LT_Riko_OSH6	081243723732	54000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	65ca25a6-f48e-475f-8139-8bb5ca1b691d	WEB_CUSTOMER	QRIS	2026-02-10 22:24:46.497	2026-02-10 22:24:51.309	0	54000	\N	TAKEAWAY	branch_head_office
1Z70HB0YX8E4KDW	LT_Wati_NQ33	081279492776	156000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	df05f59f-34a5-4f3e-b1e0-203023c3e531	WEB_CUSTOMER	QRIS	2026-02-10 22:24:56.811	2026-02-10 22:25:01.557	0	156000	\N	TAKEAWAY	branch_head_office
G1JB860D2G153VP	LT_Andi_PDAE	081219130740	44000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:53.818	2026-02-10 22:24:53.818	0	44000	\N	DINE_IN	branch_head_office
VMCYHXCJ94DKADR	LT_Feri_1YCB	081281587404	78000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	923ce518-b405-42cf-ba11-cf64f4790ed2	WEB_CUSTOMER	QRIS	2026-02-10 22:24:51.118	2026-02-10 22:24:55.682	0	78000	\N	DINE_IN	branch_head_office
K6TWMCA4RAUJE4I	LT_Wati_YKJI	081247323436	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	4165ea92-bc48-4c68-9774-0389e5eb29ac	WEB_CUSTOMER	QRIS	2026-02-10 22:25:05.809	2026-02-10 22:25:09.777	0	56000	\N	TAKEAWAY	branch_head_office
LR54TET1FB8GE2I	LT_Nina_04M5	081231349719	54000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	057990dd-99a8-49f9-bad8-049f305b47d2	WEB_CUSTOMER	QRIS	2026-02-10 22:25:07.109	2026-02-10 22:25:11.129	0	54000	\N	TAKEAWAY	branch_head_office
OZ0XHSS51550WQB	LT_Riko_5HAH	081227971532	52000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	a9c949aa-31dc-4f48-8b73-ab94e0bc11d8	WEB_CUSTOMER	QRIS	2026-02-10 22:24:59.263	2026-02-10 22:25:04.662	0	52000	\N	DINE_IN	branch_head_office
Z6WL96VO667QB6W	LT_Wati_JWEG	081296566640	60000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	ecb06def-2c7c-43ea-a926-a6b08b39d719	WEB_CUSTOMER	QRIS	2026-02-10 22:25:01.72	2026-02-10 22:25:06.639	0	60000	\N	TAKEAWAY	branch_head_office
S38UHVWVBGD6P63	Customer POS	POS-WALK-IN	46000	"[{\\"id\\":\\"food_012\\",\\"name\\":\\"Cheese Roll\\",\\"price\\":13000,\\"qty\\":2},{\\"id\\":\\"non_010\\",\\"name\\":\\"Coklat Hazelnut (L)\\",\\"price\\":20000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-11 14:41:41.518	2026-02-11 14:41:41.518	0	46000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
Z92QM17R9A5J6I1	Customer POS	POS-WALK-IN	52000	"[{\\"id\\":\\"food_012\\",\\"name\\":\\"Cheese Roll\\",\\"price\\":13000,\\"qty\\":4}]"	PAID	\N	CASHIER_POS	CASH	2026-02-11 14:42:12.828	2026-02-11 14:42:12.828	0	52000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
SCVIHF6K7K2ZU4B	Customer POS	POS-WALK-IN	26000	"[{\\"id\\":\\"food_012\\",\\"name\\":\\"Cheese Roll\\",\\"price\\":13000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-11 14:44:52.808	2026-02-11 14:44:52.808	0	26000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
ZWR5HP5LLKQWW2I	Customer POS	POS-WALK-IN	13000	"[{\\"id\\":\\"food_012\\",\\"name\\":\\"Cheese Roll\\",\\"price\\":13000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-11 14:47:07.862	2026-02-11 14:47:07.862	0	13000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
4BVXV9AIDWIITMT	LT_Doni_OVUL	081284696787	48000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	9afc677c-1e5a-4199-966e-330ec70ccf94	WEB_CUSTOMER	QRIS	2026-02-10 22:24:18.127	2026-02-10 22:24:23.832	0	48000	\N	TAKEAWAY	branch_head_office
5BOLLHBBX336NGQ	LT_Dewi_DH9U	081235669077	36000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:26.372	2026-02-10 22:24:26.372	0	36000	\N	DINE_IN	branch_head_office
CFSULYV6EPT67VL	LT_Wati_QZS4	081229398436	12000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	837aa382-ba36-4100-9a7f-d5d80378dc60	WEB_CUSTOMER	QRIS	2026-02-10 22:25:08.742	2026-02-10 22:25:13.819	0	12000	\N	DINE_IN	branch_head_office
S4JMWDM2PQA8XSC	LT_Lina_7B5L	081265997325	30000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	7b8f9743-4064-4ea9-909d-4dcbc54fcfdc	WEB_CUSTOMER	QRIS	2026-02-10 22:24:36.151	2026-02-10 22:24:41.1	0	30000	\N	DINE_IN	branch_head_office
RL9JI9AK5N51XEW	LT_Lina_FK5M	081210819844	22000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:31.605	2026-02-10 22:24:31.605	0	22000	\N	DINE_IN	branch_head_office
S6WHPTZ0RCSTYXQ	LT_Andi_MYLK	081260318137	24000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	3f3b8764-f8ce-445a-afdf-36912911681a	WEB_CUSTOMER	QRIS	2026-02-10 22:24:30.24	2026-02-10 22:24:34.53	0	24000	\N	TAKEAWAY	branch_head_office
IZOGX64XC1T81A3	LT_Wati_U7KZ	081244112705	44000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:34.912	2026-02-10 22:24:34.912	0	44000	\N	DINE_IN	branch_head_office
N6IJNY5R9VEV75X	LT_Feri_FWMS	081236975062	104000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:37.091	2026-02-10 22:24:37.091	0	104000	\N	DINE_IN	branch_head_office
NBBGYMFNODHLY5Z	LT_Doni_FBFX	081271581272	64000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	57d6bf7f-0607-407b-832e-73b6e3917715	WEB_CUSTOMER	QRIS	2026-02-10 22:24:39.157	2026-02-10 22:24:46.451	0	64000	\N	DINE_IN	branch_head_office
CTLT5PTQET1TS6E	LT_Feri_VF62	081224119666	24000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	22cd5c74-0df7-4ab8-909b-ababa9f7cdc6	WEB_CUSTOMER	QRIS	2026-02-10 22:24:39.837	2026-02-10 22:24:47.433	0	24000	\N	DINE_IN	branch_head_office
YAMI98GH6E3EZ0P	LT_Andi_AWWX	081237380186	56000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	089f8953-cb48-4ed3-863e-a5c46e1e95f8	WEB_CUSTOMER	QRIS	2026-02-10 22:24:56.113	2026-02-10 22:25:02.099	0	56000	\N	TAKEAWAY	branch_head_office
52VXVSRR5Q1GHIZ	LT_Sari_UNT9	081213754885	86000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	15fcc5a5-a637-49fa-9af5-a306e4b158df	WEB_CUSTOMER	QRIS	2026-02-10 22:24:49.056	2026-02-10 22:24:54.314	0	86000	\N	TAKEAWAY	branch_head_office
40CNSUD4FQU5LSD	LT_Sari_Z2SU	081263116877	108000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}]	PAID	823d808d-2169-4fa8-baef-66e64c067a9c	WEB_CUSTOMER	QRIS	2026-02-10 22:24:51.751	2026-02-10 22:24:56.593	0	108000	\N	TAKEAWAY	branch_head_office
WZGEJHTHLO2TUTZ	LT_Riko_MH07	081275279009	176000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:09.468	2026-02-10 22:25:09.468	0	176000	\N	DINE_IN	branch_head_office
35B5B3RNH2846KE	LT_Feri_0BR7	081267240312	104000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	2b80867b-bb0c-448b-ac7d-6990591c6e46	WEB_CUSTOMER	QRIS	2026-02-10 22:24:56.995	2026-02-10 22:25:02.352	0	104000	\N	TAKEAWAY	branch_head_office
WV1L0KZE6PYYTW1	LT_Lina_G4DP	081224165055	28000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	f21c3f4a-ffe7-4f71-818a-66c2986977a9	WEB_CUSTOMER	QRIS	2026-02-10 22:24:59.019	2026-02-10 22:25:03.97	0	28000	\N	TAKEAWAY	branch_head_office
6TWEHJUCK6R7YYK	Test2	081238651238	72000	[{"id": "food_013", "qty": 4, "name": "Donat Kentang 2 Mix", "image": "https://images.unsplash.com/photo-1555507036-ab1f4038808a", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:16:00.776Z", "uniqueKey": "food_013-standard", "updatedAt": "2026-02-11T21:54:38.310Z", "description": "Donat kentang dengan topping mix.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	\N	WEB_CUSTOMER	QRIS	2026-02-17 15:22:56.656	2026-02-17 15:22:56.656	0	72000	\N	DINE_IN	cmlh4clc60000bdh34gnyvpj6
1M060JK1R9A5TL1	LT_Wati_MHQK	081265030904	72000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	acc66e72-dea1-403a-998c-196fa4050cfe	WEB_CUSTOMER	QRIS	2026-02-10 22:25:07.2	2026-02-10 22:25:11.515	0	72000	\N	DINE_IN	branch_head_office
MOZS0Z0X4HOU53Y	LT_Feri_8XOG	081228095170	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	751be288-017f-4a7a-8870-614e4b6d022f	WEB_CUSTOMER	QRIS	2026-02-10 22:25:06.839	2026-02-10 22:25:11.737	0	52000	\N	TAKEAWAY	branch_head_office
97E8JYQJ9VE03SB	LT_Dewi_VWGD	081214167008	48000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:13.036	2026-02-10 22:25:13.036	0	48000	\N	DINE_IN	branch_head_office
5CWADFDVQPNW5ID	LT_Nina_W3DG	081272075087	68000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	5d1ef32a-abae-41d7-9142-85aa8c3f6502	WEB_CUSTOMER	QRIS	2026-02-10 22:25:14.718	2026-02-10 22:25:19.708	0	68000	\N	DINE_IN	branch_head_office
0TF2SP3NJVUJYFG	LT_Budi_2Z0K	081291553041	48000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	aec7f23a-b9a3-4f57-865c-384fa81e75fd	WEB_CUSTOMER	QRIS	2026-02-10 22:24:55.661	2026-02-10 22:25:01.895	0	48000	\N	TAKEAWAY	branch_head_office
D54Y93I9PFTYPLF	LT_Lina_88OX	081290994576	24000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	0d7b3923-cfee-47ac-98f8-3a74e441979e	WEB_CUSTOMER	QRIS	2026-02-10 22:24:38.257	2026-02-10 22:24:44.271	0	24000	\N	DINE_IN	branch_head_office
NRVRMUTXD83X8FH	LT_Andi_PX99	081212575999	34000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	7fdfbc2c-82f7-4423-baac-132f1682cd52	WEB_CUSTOMER	QRIS	2026-02-10 22:24:39.406	2026-02-10 22:24:44.824	0	34000	\N	DINE_IN	branch_head_office
G2WX23237SQYZMV	LT_Doni_KFJ1	081227448810	88000	[{"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	ea2afd63-26a9-446d-82af-7eb5cc88a3a6	WEB_CUSTOMER	QRIS	2026-02-10 22:24:29.16	2026-02-10 22:24:34.641	0	88000	\N	DINE_IN	branch_head_office
YS95ZX3EKB355YT	LT_Riko_89PH	081287978937	128000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	6fd4f053-67c9-4c63-981c-346a8cf93063	WEB_CUSTOMER	QRIS	2026-02-10 22:24:29.973	2026-02-10 22:24:35.298	0	128000	\N	TAKEAWAY	branch_head_office
0RGNLG0Q9HBJ4SC	LT_Doni_WAGZ	081294733325	22000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:37.45	2026-02-10 22:24:37.45	0	22000	\N	DINE_IN	branch_head_office
CMB3K2FOLL60LA0	LT_Dewi_Y5G4	081262224683	52000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	f2e4c8ca-5072-4142-89cb-2c1eeb188ec3	WEB_CUSTOMER	QRIS	2026-02-10 22:24:58.165	2026-02-10 22:25:03.033	0	52000	\N	DINE_IN	branch_head_office
HV14ZWRTYD0WGIS	LT_Doni_WJ3Y	081212538332	44000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:48.483	2026-02-10 22:24:48.483	0	44000	\N	DINE_IN	branch_head_office
UVQAH74FEWZCZI8	LT_Doni_DXRU	081254511106	114000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:03.099	2026-02-10 22:25:03.099	0	114000	\N	DINE_IN	branch_head_office
G4E38LCLPC26RPJ	LT_Riko_XUVK	081295477391	82000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:49.961	2026-02-10 22:24:49.961	0	82000	\N	DINE_IN	branch_head_office
0CNUF3K7IMPO1CC	LT_Lina_OMV9	081254525222	28000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	8a9db054-e113-4aea-8032-26a41d0372d2	WEB_CUSTOMER	QRIS	2026-02-10 22:24:47.766	2026-02-10 22:24:54.247	0	28000	\N	DINE_IN	branch_head_office
M1P3WJ581FNGQXH	LT_Wati_NU7V	081282511484	72000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	8a0f71ce-834a-4c1f-b0f5-f88a64059539	WEB_CUSTOMER	QRIS	2026-02-10 22:24:54.082	2026-02-10 22:24:58.787	0	72000	\N	TAKEAWAY	branch_head_office
QHTOHYR5JX7H62R	SALMIN	1245832719	49000	[{"id": "food_012", "qty": 1, "name": "Cheese Roll", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 13000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.916Z", "uniqueKey": "food_012-standard", "updatedAt": "2026-02-11T21:54:47.589Z", "description": "Keju gulung goreng renyah.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}, {"id": "food_013", "qty": 2, "name": "Donat Kentang 2 Mix", "image": "https://images.unsplash.com/photo-1555507036-ab1f4038808a", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:16:00.776Z", "uniqueKey": "food_013-standard", "updatedAt": "2026-02-11T21:54:38.310Z", "description": "Donat kentang dengan topping mix.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	00c8c6b0-a943-4181-8dbc-e478fea78094	WEB_CUSTOMER	QRIS	2026-02-13 14:51:26.041	2026-02-13 14:51:27.386	0	49000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
TNQ7MP4SVW4QHUO	LT_Wati_FMHW	081232391830	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	db66ee83-a84d-470b-8bd3-373aa38fc2f7	WEB_CUSTOMER	QRIS	2026-02-10 22:25:04.131	2026-02-10 22:25:09.186	0	56000	\N	DINE_IN	branch_head_office
36ONPXT7WWYS76X	LT_Wati_DEES	081216974098	100000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}, {"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	ef00a628-2966-48eb-9e18-4e89eaf93bed	WEB_CUSTOMER	QRIS	2026-02-10 22:25:06.156	2026-02-10 22:25:10.749	0	100000	\N	TAKEAWAY	branch_head_office
8WUB3F1HPNNKDOJ	LT_Dewi_E4XT	081245568919	22000	"[{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:12.656	2026-02-10 22:25:12.656	0	22000	\N	DINE_IN	branch_head_office
0SGCPMIA0ZBH7DJ	LT_Wati_PPDK	081298209260	72000	"[{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:12.808	2026-02-10 22:25:12.808	0	72000	\N	DINE_IN	branch_head_office
FRM7N9PXR5CAPCK	LT_Budi_0DL1	081270534334	58000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-1\\",\\"name\\":\\"Americano\\",\\"price\\":22000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:34.71	2026-02-10 22:24:34.71	0	58000	\N	DINE_IN	branch_head_office
2AJESNBYSHL11V0	LT_Andi_2JC6	081236771397	134000	[{"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}]	PAID	508280ba-f5c5-4e8e-bb7b-6eed601635be	WEB_CUSTOMER	QRIS	2026-02-10 22:25:02.809	2026-02-10 22:25:08.706	0	134000	\N	DINE_IN	branch_head_office
3VQJ4ZH6Q4065E1	LT_Sari_P3AW	081275602519	112000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	3bd758f7-b64a-445b-99a7-92c474e4873c	WEB_CUSTOMER	QRIS	2026-02-10 22:24:34.144	2026-02-10 22:24:40.051	0	112000	\N	DINE_IN	branch_head_office
KBT0SJSE2XQORR9	LT_Dewi_FPAA	081298361717	56000	[{"id": "lt-2", "qty": 2, "name": "Caffe Latte", "price": 28000}]	PAID	2b47673d-bf60-48c2-b91c-efba06873671	WEB_CUSTOMER	QRIS	2026-02-10 22:24:36.759	2026-02-10 22:24:42.476	0	56000	\N	TAKEAWAY	branch_head_office
FAJ8O4D30XGM7WL	LT_Lina_J0T3	081210500922	74000	[{"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 1, "name": "Matcha Latte", "price": 30000}]	PAID	a859aaa4-eef8-4044-8b16-c9d2795ac621	WEB_CUSTOMER	QRIS	2026-02-10 22:24:38.239	2026-02-10 22:24:44.843	0	74000	\N	TAKEAWAY	branch_head_office
UN7VLL9SU9W0CN3	LT_Budi_5OM0	081295532531	28000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:14.362	2026-02-10 22:25:14.362	0	28000	\N	DINE_IN	branch_head_office
NHLEDBP98IIX72Z	LT_Doni_XTAJ	081212282414	52000	[{"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}, {"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}]	PAID	78b1a35b-2a21-4b17-8490-407cb0cb9759	WEB_CUSTOMER	QRIS	2026-02-10 22:25:12.845	2026-02-10 22:25:17.524	0	52000	\N	TAKEAWAY	branch_head_office
HDTIC13AGFIBP3X	LT_Doni_N2CY	081296251399	64000	[{"id": "lt-4", "qty": 2, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-2", "qty": 1, "name": "Caffe Latte", "price": 28000}]	PAID	2f896781-1a2a-4cba-9fcb-2946e2a59f8c	WEB_CUSTOMER	QRIS	2026-02-10 22:24:50.796	2026-02-10 22:24:56.374	0	64000	\N	TAKEAWAY	branch_head_office
JH82XR29WFWL82Z	LT_Lina_PVGO	081258099198	28000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:24:57.615	2026-02-10 22:24:57.615	0	28000	\N	DINE_IN	branch_head_office
33IYQIKDZ87W7XK	LT_Doni_28VS	081294413018	22000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}]	PAID	75642aa2-0fa0-4585-838d-24d39004d167	WEB_CUSTOMER	QRIS	2026-02-10 22:24:55.281	2026-02-10 22:25:00.49	0	22000	\N	DINE_IN	branch_head_office
X8I1GZM4XCWEB22	Customer POS	N/A	80000	"[{\\"id\\":\\"kopi_015\\",\\"name\\":\\"Single Origin\\",\\"price\\":20000,\\"qty\\":1},{\\"id\\":\\"non_014\\",\\"name\\":\\"Taro Panas\\",\\"price\\":20000,\\"qty\\":1},{\\"id\\":\\"non_005\\",\\"name\\":\\"Stroberi Coconut (ICE/L)\\",\\"price\\":20000,\\"qty\\":1},{\\"id\\":\\"kopi_014\\",\\"name\\":\\"Cappucino Panas\\",\\"price\\":20000,\\"qty\\":1}]"	COMPLETED	\N	CASHIER_POS	CASH	2026-02-10 11:35:54.572	2026-02-11 06:11:20.676	0	80000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
2GOAFSCY0CVVYNT	LT_Riko_DHJH	081280719878	110000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-5\\",\\"name\\":\\"Matcha Latte\\",\\"price\\":30000,\\"qty\\":2}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:06.189	2026-02-10 22:25:06.189	0	110000	\N	DINE_IN	branch_head_office
1749H5JM9HI44Z0	LT_Doni_N3RJ	081296674429	122000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	ec9bdd89-203a-495f-8a43-fac5a5999a7b	WEB_CUSTOMER	QRIS	2026-02-10 22:25:03.212	2026-02-10 22:25:08.567	0	122000	\N	DINE_IN	branch_head_office
6K0KE6WNEOBYRAX	Salmin Thahir	081240293038	67000	[{"id": "food_013", "qty": 3, "name": "Donat Kentang 2 Mix", "image": "https://images.unsplash.com/photo-1555507036-ab1f4038808a", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:16:00.776Z", "uniqueKey": "food_013-standard", "updatedAt": "2026-02-11T21:54:38.310Z", "description": "Donat kentang dengan topping mix.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}, {"id": "food_012", "qty": 1, "name": "Cheese Roll", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 13000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.916Z", "uniqueKey": "food_012-standard", "updatedAt": "2026-02-11T21:54:47.589Z", "description": "Keju gulung goreng renyah.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	3c0f1ff9-e27b-44dc-a2e9-8789a0a3246a	WEB_CUSTOMER	QRIS	2026-02-13 14:42:20.326	2026-02-13 14:42:22.395	0	67000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
DV1GYT1ZQ2GWJM2	Customer POS	N/A	52000	"[{\\"id\\":\\"food_014\\",\\"name\\":\\"Churros\\",\\"price\\":13000,\\"qty\\":4}]"	COMPLETED	\N	CASHIER_POS	CASH	2026-02-10 17:53:41.367	2026-02-11 05:32:49.847	0	52000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
8CDP5WJ45E5GAVE	test 4	129390123123	52000	[{"id": "food_006", "qty": 4, "name": "Indomie Kuah", "image": "https://images.unsplash.com/photo-1612929633738-8fe44f7ec841", "price": 13000, "category": "SNACK", "createdAt": "2026-02-10T07:15:54.328Z", "uniqueKey": "food_006-standard", "updatedAt": "2026-02-10T18:33:51.004Z", "description": "Indomie rebus lengkap dengan topping.", "isAvailable": true, "hasCustomization": false, "customizationOptions": null}]	READY	1bfc69aa-230f-4270-80a4-8240c77cdbe7	WEB_CUSTOMER	QRIS	2026-02-13 15:39:29.089	2026-02-13 15:41:00.515	0	52000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
E81X4MLXEBDP95L	Test2	3290482095823	90000	[{"id": "food_011", "qty": 5, "name": "Kentang Goreng", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.058Z", "uniqueKey": "food_011-standard", "updatedAt": "2026-02-11T21:56:08.603Z", "description": "French fries original.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	\N	WEB_CUSTOMER	QRIS	2026-02-17 15:29:41.398	2026-02-17 15:29:41.398	0	90000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
4CK7G0WUX6WKR3E	Customer POS	N/A	45000	"[{\\"id\\":\\"cmmjg9edm00008sgw8t78vu5r\\",\\"name\\":\\"Lemon Tea\\",\\"price\\":15000,\\"qty\\":3}]"	PAID	\N	CASHIER_POS	CASH	2026-03-26 12:12:09.66	2026-03-26 12:12:09.66	0	45000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
CP8IDHN99APX2MM	LT_Riko_K8P7	081289710578	94000	[{"id": "lt-1", "qty": 1, "name": "Americano", "price": 22000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}]	PAID	f108d7ee-364d-4182-bcfe-8c4d5db30e73	WEB_CUSTOMER	QRIS	2026-02-10 22:24:38.938	2026-02-10 22:24:44.871	0	94000	\N	DINE_IN	branch_head_office
F2AE2SC1XJDXNF3	Customer POS	POS-ONLINE	40000	[{"id": "kopi_007", "qty": 1, "name": "Caramel Macchiato (M)", "price": 20000}, {"id": "non_010", "qty": 1, "name": "Coklat Hazelnut (M)", "price": 20000}]	PREPARING	3ffe1b87-a187-46e7-8cc1-6307f18b9df6	WEB_CUSTOMER	QRIS	2026-02-11 09:59:52.454	2026-02-11 14:48:01.805	0	40000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
9JWU9UF7K4VM4EL	LT_Andi_PQI3	081211250323	82000	[{"id": "lt-3", "qty": 1, "name": "Cappuccino", "price": 26000}, {"id": "lt-4", "qty": 1, "name": "Es Teh Manis", "price": 12000}, {"id": "lt-1", "qty": 2, "name": "Americano", "price": 22000}]	PAID	b6b4b7df-9a24-4570-8ce9-6d394aa8f5ff	WEB_CUSTOMER	QRIS	2026-02-10 22:24:56.131	2026-02-10 22:25:02.416	0	82000	\N	DINE_IN	branch_head_office
VF3QB54XD9OUAXX	LT_Riko_RPRW	081238986202	104000	"[{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:09.849	2026-02-10 22:25:09.849	0	104000	\N	DINE_IN	branch_head_office
LMTLCLO9VUOQORI	LT_Andi_QZHK	081252212176	172000	[{"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-5", "qty": 2, "name": "Matcha Latte", "price": 30000}, {"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	76e8424f-e342-42bb-942e-3b0bb29abc3f	WEB_CUSTOMER	QRIS	2026-02-10 22:25:05.993	2026-02-10 22:25:11.695	0	172000	\N	TAKEAWAY	branch_head_office
F1IFAG1A55KGE7V	Customer POS	POS-WALK-IN	20000	"[{\\"id\\":\\"kopi_007\\",\\"name\\":\\"Caramel Macchiato (M)\\",\\"price\\":20000,\\"qty\\":1}]"	COMPLETED	\N	CASHIER_POS	CASH	2026-02-11 10:01:00.589	2026-02-11 14:48:08.114	0	20000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
OWJJ1AEXQ08UX8O	LT_Wati_5BRD	081269209119	62000	"[{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":1},{\\"id\\":\\"lt-4\\",\\"name\\":\\"Es Teh Manis\\",\\"price\\":12000,\\"qty\\":2},{\\"id\\":\\"lt-3\\",\\"name\\":\\"Cappuccino\\",\\"price\\":26000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:14.703	2026-02-10 22:25:14.703	0	62000	\N	DINE_IN	branch_head_office
LZI2161L0OHDUJ6	LT_Nina_QD9A	081223407035	52000	[{"id": "lt-3", "qty": 2, "name": "Cappuccino", "price": 26000}]	PAID	adadca6e-607e-4bc9-9ea2-ada594ba6801	WEB_CUSTOMER	QRIS	2026-02-10 22:25:11.422	2026-02-10 22:25:15.243	0	52000	\N	TAKEAWAY	branch_head_office
8HUEXS52LWFF2OQ	LT_Wati_4U0B	081231309761	28000	"[{\\"id\\":\\"lt-2\\",\\"name\\":\\"Caffe Latte\\",\\"price\\":28000,\\"qty\\":1}]"	PAID	\N	CASHIER_POS	CASH	2026-02-10 22:25:15.821	2026-02-10 22:25:15.821	0	28000	\N	DINE_IN	branch_head_office
OSRHDUVJ9AT0I87	Salmin Thahir	081240293038	67000	[{"id": "food_013", "qty": 3, "name": "Donat Kentang 2 Mix", "image": "https://images.unsplash.com/photo-1555507036-ab1f4038808a", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:16:00.776Z", "uniqueKey": "food_013-standard", "updatedAt": "2026-02-11T21:54:38.310Z", "description": "Donat kentang dengan topping mix.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}, {"id": "food_012", "qty": 1, "name": "Cheese Roll", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 13000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.916Z", "uniqueKey": "food_012-standard", "updatedAt": "2026-02-11T21:54:47.589Z", "description": "Keju gulung goreng renyah.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	dfa89844-deed-455a-b79a-8fa70778396d	WEB_CUSTOMER	QRIS	2026-02-13 14:42:32.587	2026-02-13 14:42:34.431	0	67000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
K3M3U8J1OX1T9QY	Test	nul0292233	52000	[{"id": "food_013", "qty": 1, "name": "Donat Kentang 2 Mix", "image": "https://images.unsplash.com/photo-1555507036-ab1f4038808a", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:16:00.776Z", "uniqueKey": "food_013-standard", "updatedAt": "2026-02-11T21:54:38.310Z", "description": "Donat kentang dengan topping mix.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}, {"id": "food_014", "qty": 2, "name": "Churros", "image": "https://images.unsplash.com/photo-1555507036-ab1f4038808a", "price": 17000, "category": "SNACK", "createdAt": "2026-02-10T07:16:01.657Z", "uniqueKey": "food_014-standard", "updatedAt": "2026-02-11T21:55:46.943Z", "description": "Spanish donut stick dengan saus coklat.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	cf5a8afa-0539-489f-aba3-99f9d29d75bb	WEB_CUSTOMER	QRIS	2026-02-13 14:46:36.548	2026-02-13 14:46:37.983	0	52000	\N	DINE_IN	cmlh4clc60000bdh34gnyvpj6
6ITLP9HUXMW0E0I	SALMIN	1245832719	49000	[{"id": "food_012", "qty": 1, "name": "Cheese Roll", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 13000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.916Z", "uniqueKey": "food_012-standard", "updatedAt": "2026-02-11T21:54:47.589Z", "description": "Keju gulung goreng renyah.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}, {"id": "food_013", "qty": 2, "name": "Donat Kentang 2 Mix", "image": "https://images.unsplash.com/photo-1555507036-ab1f4038808a", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:16:00.776Z", "uniqueKey": "food_013-standard", "updatedAt": "2026-02-11T21:54:38.310Z", "description": "Donat kentang dengan topping mix.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PAID	718f0dc9-a2c4-4b69-86d1-dd69946aad32	WEB_CUSTOMER	QRIS	2026-02-13 14:52:45.646	2026-02-13 14:53:22.945	0	49000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
ZN51KY0UQ5X6SJT	Test12	29292929922	90000	[{"id": "food_013", "qty": 5, "name": "Donat Kentang 2 Mix", "image": "https://images.unsplash.com/photo-1555507036-ab1f4038808a", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:16:00.776Z", "uniqueKey": "food_013-standard", "updatedAt": "2026-02-11T21:54:38.310Z", "description": "Donat kentang dengan topping mix.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PAID	1a7dc479-9fca-4bb8-9dd3-1e03ad153a83	WEB_CUSTOMER	QRIS	2026-02-13 15:13:17.594	2026-02-13 15:13:48.78	0	90000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
T5MR0KK6SHAROF7	test3	09090909009	31000	[{"id": "food_012", "qty": 1, "name": "Cheese Roll", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 13000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.916Z", "uniqueKey": "food_012-standard", "updatedAt": "2026-02-11T21:54:47.589Z", "description": "Keju gulung goreng renyah.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}, {"id": "food_011", "qty": 1, "name": "Kentang Goreng", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.058Z", "uniqueKey": "food_011-standard", "updatedAt": "2026-02-11T21:56:08.603Z", "description": "French fries original.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	READY	10e619d5-db6c-43d7-bf4c-32d2409f7ea7	WEB_CUSTOMER	QRIS	2026-02-13 15:21:48.313	2026-02-13 15:37:06.443	0	31000	\N	DINE_IN	branch_head_office
AA3PFK3N0Y9HK6M	Tiknol	214671624412	108000	[{"id": "food_011", "qty": 6, "name": "Kentang Goreng", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.058Z", "uniqueKey": "food_011-standard", "updatedAt": "2026-02-11T21:56:08.603Z", "description": "French fries original.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	\N	WEB_CUSTOMER	QRIS	2026-02-17 15:38:14.876	2026-02-17 15:38:14.876	0	108000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
E90EJK1RYI312W0	Tiknol	214671624412	108000	[{"id": "food_011", "qty": 6, "name": "Kentang Goreng", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.058Z", "uniqueKey": "food_011-standard", "updatedAt": "2026-02-11T21:56:08.603Z", "description": "French fries original.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	DS2823026F7MPJ7X6KNZO720	WEB_CUSTOMER	QRIS	2026-02-17 15:39:46.853	2026-02-17 15:39:50.237	0	108000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
6PKQZD1TYWW5DB4	ALe	12312443124	92000	[{"id": "food_010", "qty": 4, "name": "Pis-Gor Sambal Roa", "image": "https://placehold.co/600x400/png?text=Snack+Platter", "price": 23000, "category": "SNACK", "createdAt": "2026-02-10T07:15:58.191Z", "uniqueKey": "food_010-standard", "updatedAt": "2026-02-11T21:57:59.278Z", "description": "Pisang goreng dicocol sambal roa.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	DS28230263IEIYKIZBA0U0DX	WEB_CUSTOMER	QRIS	2026-02-17 15:41:48.105	2026-02-17 15:41:51.186	0	92000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
25TY022ANGT4VFV	Test2	0128381203812	90000	[{"id": "food_011", "qty": 5, "name": "Kentang Goreng", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 18000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.058Z", "uniqueKey": "food_011-standard", "updatedAt": "2026-02-11T21:56:08.603Z", "description": "French fries original.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	DS2823026YOBAFSSU6Q630I6	WEB_CUSTOMER	QRIS	2026-02-17 15:44:46.573	2026-02-17 15:44:50.271	0	90000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
U0SWC1JYVX4Y8ST	Dedi R	085349324001	20000	[{"id": "kopi_015", "qty": 1, "name": "Single Origin", "image": "https://images.unsplash.com/photo-1517701550927-30cf4ba1dba5", "price": 20000, "category": "COFFEE", "createdAt": "2026-02-10T07:15:33.094Z", "uniqueKey": "kopi_015-standard", "updatedAt": "2026-02-10T18:31:29.945Z", "description": "Kopi manual brew single origin beans.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"temps": ["HOT"]}}]	PENDING	\N	WEB_CUSTOMER	QRIS	2026-02-17 15:58:04.085	2026-02-17 15:58:04.085	0	20000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
PWRF4QUS3BV9OB5	dwjshfuhesuifh	32847802734082	39000	[{"id": "food_012", "qty": 3, "name": "Cheese Roll", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 13000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.916Z", "uniqueKey": "food_012-standard", "updatedAt": "2026-02-11T21:54:47.589Z", "description": "Keju gulung goreng renyah.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PAID	DS282312606E5FCTWCVH5ZRA	WEB_CUSTOMER	QRIS	2026-02-17 16:08:48.27	2026-02-17 16:09:17.85	0	39000	\N	DINE_IN	cmlh4clc60000bdh34gnyvpj6
3LS9W5LM5ZF5M2B	saha uhidw	3246723674	138000	[{"id": "food_010", "qty": 6, "name": "Pis-Gor Sambal Roa", "image": "https://placehold.co/600x400/png?text=Snack+Platter", "price": 23000, "category": "SNACK", "createdAt": "2026-02-10T07:15:58.191Z", "uniqueKey": "food_010-standard", "updatedAt": "2026-02-11T21:57:59.278Z", "description": "Pisang goreng dicocol sambal roa.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PAID	DS2823126D7LHDMPMQVXSKHF	WEB_CUSTOMER	QRIS	2026-02-17 16:18:54.466	2026-02-17 16:19:31.397	0	138000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
IMH65EGS6LLHMWZ	Salmin Thahir	0708404518	52000	[{"id": "food_012", "qty": 4, "name": "Cheese Roll", "image": "https://placehold.co/600x400/png?text=Fries+%26+Snacks", "price": 13000, "category": "SNACK", "createdAt": "2026-02-10T07:15:59.916Z", "uniqueKey": "food_012-standard", "updatedAt": "2026-02-11T21:54:47.589Z", "description": "Keju gulung goreng renyah.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PAID	DS2823126NF8RRYT2MUW4A3A	WEB_CUSTOMER	QRIS	2026-02-17 16:12:31.509	2026-02-17 16:13:30.963	0	52000	\N	DINE_IN	cmlh4clc60000bdh34gnyvpj6
EKZXCS7RJY802A6	Customer POS	N/A	60000	"[{\\"id\\":\\"kopi_014\\",\\"name\\":\\"Cappucino Panas\\",\\"price\\":20000,\\"qty\\":3}]"	PAID	\N	CASHIER_POS	CASH	2026-02-17 16:22:57.036	2026-02-17 16:22:57.036	0	60000	\N	DINE_IN	branch_head_office
2C80YCZ3YENR65Q	Salmin Thahir	85522121212	85000	[{"id": "food_014", "qty": 5, "name": "Churros", "image": "https://images.unsplash.com/photo-1555507036-ab1f4038808a", "price": 17000, "category": "SNACK", "createdAt": "2026-02-10T07:16:01.657Z", "uniqueKey": "food_014-standard", "updatedAt": "2026-02-11T21:55:46.943Z", "description": "Spanish donut stick dengan saus coklat.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	DS2823126GUNLHKC6KGVS3Y0	WEB_CUSTOMER	QRIS	2026-02-17 17:06:50.692	2026-02-17 17:06:55.117	0	85000	\N	DINE_IN	cmlh4clc60000bdh34gnyvpj6
DP5M8J6JJKRIQGW	Salmin Thahir	15151518515	68000	[{"id": "food_014", "qty": 4, "name": "Churros", "image": "https://images.unsplash.com/photo-1555507036-ab1f4038808a", "price": 17000, "category": "SNACK", "createdAt": "2026-02-10T07:16:01.657Z", "uniqueKey": "food_014-standard", "updatedAt": "2026-02-11T21:55:46.943Z", "description": "Spanish donut stick dengan saus coklat.", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}]	PENDING	DS2823126GEUT0LSE7IEE5M7	WEB_CUSTOMER	QRIS	2026-02-17 17:07:45.626	2026-02-17 17:07:48.736	0	68000	\N	DINE_IN	cmlh4clc60000bdh34gnyvpj6
PAVF5JLWNGGPMK5	Ale	0813282317213	46000	[{"id": "cmmj5v3gr0000pcsrgd6ok9z8", "qty": 2, "name": "Iced Tea", "image": "https://dhpeqqscxivmbpihkflt.supabase.co/storage/v1/object/public/product-images/1773059511337-Iced_tea.png", "price": 13000, "category": "NON-COFFEE", "createdAt": "2026-03-09T12:32:07.576Z", "uniqueKey": "cmmj5v3gr0000pcsrgd6ok9z8-standard", "updatedAt": "2026-03-09T12:32:07.576Z", "description": "", "isAvailable": true, "hasCustomization": false, "customizationOptions": {"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}}, {"id": "non_003", "qty": 1, "name": "Taro Milk", "image": "/uploads/1772924072728-Taro.png", "price": 20000, "custom": {"size": "M", "temp": "ICE"}, "category": "NON-COFFEE", "createdAt": "2026-02-10T07:15:37.012Z", "uniqueKey": "non_003-ICE-M", "updatedAt": "2026-03-07T22:54:34.499Z", "description": "Susu rasa taro yang unik.", "isAvailable": true, "hasCustomization": true, "customizationOptions": {"sizes": ["M", "L"]}}]	COMPLETED	DS2823126FKQFYGAVK8S4032	WEB_CUSTOMER	QRIS	2026-03-09 12:34:14.861	2026-03-09 12:36:01.746	0	46000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
GYZDYVLUZULQP7T	Customer  	0812345678999	20000	[{"id": "non_003", "qty": 1, "name": "Taro Milk", "image": "/uploads/1772924072728-Taro.png", "price": 20000, "custom": {"size": "M", "temp": "ICE"}, "category": "NON-COFFEE", "createdAt": "2026-02-10T07:15:37.012Z", "uniqueKey": "non_003-ICE-M", "updatedAt": "2026-03-07T22:54:34.499Z", "description": "Susu rasa taro yang unik.", "isAvailable": true, "hasCustomization": true, "customizationOptions": {"sizes": ["M", "L"]}}]	PAID	DS2823126274DH53T1QCPJR3	WEB_CUSTOMER	QRIS	2026-03-09 13:03:10.578	2026-03-09 13:05:10.441	0	20000	\N	DINE_IN	cmlgiiwfm0000wcrdam1b05zu
8M33URS0FD7KT6Z	test	08121212121	22000	[{"id": "kopi_004", "qty": 1, "name": "Tiknol Fruity", "image": "/uploads/1772924006614-Tiknol_Fruity.png", "price": 22000, "custom": {"size": "M", "temp": "ICE"}, "category": "COFFEE", "createdAt": "2026-02-10T07:15:23.403Z", "uniqueKey": "kopi_004-ICE-M", "updatedAt": "2026-03-09T12:24:23.853Z", "description": "Kopi dengan sensasi rasa buah yang segar.", "isAvailable": true, "hasCustomization": true, "customizationOptions": {"sizes": ["M", "L"]}}]	PENDING	DS2823126LX7PI5LYQXKWLOS	WEB_CUSTOMER	QRIS	2026-03-10 02:34:13.236	2026-03-10 02:34:16.136	0	22000	\N	DINE_IN	branch_head_office
8M9LWCE2NEA7VUH	testing	081212121212	20000	[{"id": "kopi_003", "qty": 1, "name": "Tiknol Kopi", "image": "/uploads/1772923966185-TIknol.png", "price": 20000, "custom": {"size": "M", "temp": "ICE"}, "category": "COFFEE", "createdAt": "2026-02-10T07:15:22.533Z", "uniqueKey": "kopi_003-ICE-M", "updatedAt": "2026-03-07T22:52:57.921Z", "description": "Kopi susu gula aren signature Titik Nol.", "isAvailable": true, "hasCustomization": true, "customizationOptions": {"sizes": ["M", "L"]}}]	PENDING	DS2823126OTN08Q2B6XLKNZL	WEB_CUSTOMER	QRIS	2026-03-10 03:10:25.57	2026-03-10 03:10:28.064	0	20000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
97HOW1FPZL7934D	Salmin Thahir	081240293038	20000	[{"id": "kopi_003", "qty": 1, "name": "Tiknol Kopi", "image": "/uploads/1772923966185-TIknol.png", "price": 20000, "custom": {"size": "M", "temp": "ICE"}, "category": "COFFEE", "createdAt": "2026-02-10T07:15:22.533Z", "uniqueKey": "kopi_003-ICE-M", "updatedAt": "2026-03-07T22:52:57.921Z", "description": "Kopi susu gula aren signature Titik Nol.", "isAvailable": true, "hasCustomization": true, "customizationOptions": {"sizes": ["M", "L"]}}]	COMPLETED	DS2823126JV8FFHWF7RTR200	WEB_CUSTOMER	QRIS	2026-03-18 17:26:55.996	2026-03-18 17:31:16.369	0	20000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
KKXFW9BWJRLLC29	test	081212121212	20000	[{"id": "kopi_003", "qty": 1, "name": "Tiknol Kopi", "image": "/uploads/1772923966185-TIknol.png", "price": 20000, "custom": {"size": "M", "temp": "ICE"}, "category": "COFFEE", "createdAt": "2026-02-10T07:15:22.533Z", "uniqueKey": "kopi_003-ICE-M", "updatedAt": "2026-03-07T22:52:57.921Z", "description": "Kopi susu gula aren signature Titik Nol.", "isAvailable": true, "hasCustomization": true, "customizationOptions": {"sizes": ["M", "L"]}}]	PENDING	DS28231265QVNI6W8P3ES2AN	WEB_CUSTOMER	QRIS	2026-04-24 06:15:53.505	2026-04-24 06:15:56.775	0	20000	\N	DINE_IN	branch_head_office
U0XN4WKYETLEMDA	Salmin Thahir	081240293038	40000	[{"id": "non_003", "qty": 1, "name": "Taro Milk", "image": "/uploads/1772924072728-Taro.png", "price": 20000, "custom": {"size": "M", "temp": "ICE"}, "category": "NON-COFFEE", "createdAt": "2026-02-10T07:15:37.012Z", "uniqueKey": "non_003-ICE-M", "updatedAt": "2026-03-07T22:54:34.499Z", "description": "Susu rasa taro yang unik.", "isAvailable": true, "hasCustomization": true, "customizationOptions": {"sizes": ["M", "L"]}}, {"id": "non_001", "qty": 1, "name": "Matcha", "image": "/uploads/1772924038074-Matcha.png", "price": 20000, "custom": {"size": "M", "temp": "ICE"}, "category": "NON-COFFEE", "createdAt": "2026-02-10T07:15:34.957Z", "uniqueKey": "non_001-ICE-M", "updatedAt": "2026-03-09T06:01:37.047Z", "description": "Greentea matcha latte.", "isAvailable": true, "hasCustomization": true, "customizationOptions": {"sizes": ["M", "L"]}}]	COMPLETED	DS2823126Y7GZOOG350TZK7E	WEB_CUSTOMER	QRIS	2026-03-26 12:14:50.446	2026-03-26 12:21:26.387	0	40000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
DAU7Y4YL25XHFSM	Ided	085349324001	20000	[{"id": "kopi_003", "qty": 1, "name": "Tiknol Kopi", "image": "/uploads/1772923966185-TIknol.png", "price": 20000, "custom": {"size": "M", "temp": "ICE"}, "category": "COFFEE", "createdAt": "2026-02-10T07:15:22.533Z", "uniqueKey": "kopi_003-ICE-M", "updatedAt": "2026-03-07T22:52:57.921Z", "description": "Kopi susu gula aren signature Titik Nol.", "isAvailable": true, "hasCustomization": true, "customizationOptions": {"sizes": ["M", "L"]}}]	PENDING	DS2823126JLLNQETGOYRQAHJ	WEB_CUSTOMER	QRIS	2026-05-10 19:19:02.778	2026-05-10 19:19:05.752	0	20000	\N	DINE_IN	cmlh4clc60000bdh34gnyvpj6
1FLRZAX14S41XBW	sifa	085342763300	20000	[{"id": "kopi_003", "qty": 1, "name": "Tiknol Kopi", "image": "/uploads/1772923966185-TIknol.png", "price": 20000, "custom": {"size": "M", "temp": "ICE"}, "category": "COFFEE", "createdAt": "2026-02-10T07:15:22.533Z", "uniqueKey": "kopi_003-ICE-M", "updatedAt": "2026-03-07T22:52:57.921Z", "description": "Kopi susu gula aren signature Titik Nol.", "isAvailable": true, "hasCustomization": true, "customizationOptions": {"sizes": ["M", "L"]}}]	PENDING	DS2823126XW72FSMYDUAP3O7	WEB_CUSTOMER	QRIS	2026-05-11 03:18:07.019	2026-05-11 03:18:09.79	0	20000	\N	DINE_IN	cmlg72x9p0000aw9xqls3ro1j
\.


--
-- Data for Name: Product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Product" (id, name, description, price, image, category, "createdAt", "updatedAt", "customizationOptions", "hasCustomization") FROM stdin;
cmmj5v3gr0000pcsrgd6ok9z8	Iced Tea		13000	https://dhpeqqscxivmbpihkflt.supabase.co/storage/v1/object/public/product-images/1773059511337-Iced_tea.png	NON-COFFEE	2026-03-09 12:32:07.576	2026-03-09 12:32:07.576	{"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}	f
kopi_004	Tiknol Fruity	Kopi dengan sensasi rasa buah yang segar.	22000	/uploads/1772924006614-Tiknol_Fruity.png	COFFEE	2026-02-10 07:15:23.403	2026-03-09 12:24:23.853	{"sizes": ["M", "L"]}	t
cmmjg9edm00008sgw8t78vu5r	Lemon Tea		15000	https://dhpeqqscxivmbpihkflt.supabase.co/storage/v1/object/public/product-images/1773076977237-Lemon_Tea.png	NON-COFFEE	2026-03-09 17:23:11.017	2026-03-09 17:23:11.017	{"sizes": ["REGULAR"], "temps": ["ICE", "HOT"]}	f
kopi_003	Tiknol Kopi	Kopi susu gula aren signature Titik Nol.	20000	/uploads/1772923966185-TIknol.png	COFFEE	2026-02-10 07:15:22.533	2026-03-07 22:52:57.921	{"sizes": ["M", "L"]}	t
non_001	Matcha	Greentea matcha latte.	20000	/uploads/1772924038074-Matcha.png	NON-COFFEE	2026-02-10 07:15:34.957	2026-03-09 06:01:37.047	{"sizes": ["M", "L"]}	t
non_003	Taro Milk	Susu rasa taro yang unik.	20000	/uploads/1772924072728-Taro.png	NON-COFFEE	2026-02-10 07:15:37.012	2026-03-07 22:54:34.499	{"sizes": ["M", "L"]}	t
\.


--
-- Data for Name: ProductBranch; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."ProductBranch" (id, "productId", "branchId", "isAvailable", "branchPrice", "createdAt", "updatedAt") FROM stdin;
cmmirwxsp0000zzi5qk6whwne	non_001	branch_head_office	t	20000	2026-03-09 06:01:38.912	2026-03-09 06:01:40.373
cmmirwxsq0001zzi554kpy73d	non_001	cmlh4clc60000bdh34gnyvpj6	f	20000	2026-03-09 06:01:38.912	2026-03-09 06:01:43.022
cmmirwxsq0002zzi5i2svy9zt	non_001	cmlgiiwfm0000wcrdam1b05zu	t	20000	2026-03-09 06:01:38.912	2026-03-09 06:01:45.584
cmmirwxsq0003zzi59sqbv30y	non_001	cmlg72x9p0000aw9xqls3ro1j	t	20000	2026-03-09 06:01:38.912	2026-03-09 06:01:48.195
cmmj5v4yo0001pcsre0ogi79j	cmmj5v3gr0000pcsrgd6ok9z8	branch_head_office	f	13000	2026-03-09 12:32:09.696	2026-03-09 12:32:09.696
cmmj5v4yo0002pcsrsy4vh0ob	cmmj5v3gr0000pcsrgd6ok9z8	cmlgiiwfm0000wcrdam1b05zu	t	13000	2026-03-09 12:32:09.696	2026-03-09 12:32:09.696
cmmj5v4yo0003pcsr285n5sbx	cmmj5v3gr0000pcsrgd6ok9z8	cmlh4clc60000bdh34gnyvpj6	f	13000	2026-03-09 12:32:09.696	2026-03-09 12:32:09.696
cmmj5v4yo0004pcsrsx8fnhco	cmmj5v3gr0000pcsrgd6ok9z8	cmlg72x9p0000aw9xqls3ro1j	f	13000	2026-03-09 12:32:09.696	2026-03-09 12:32:09.696
cmmgx5u70000cm0zqujz3pzmq	kopi_003	branch_head_office	t	20000	2026-03-07 22:53:00.061	2026-03-07 22:53:01.109
cmmgx5u71000dm0zq8aff7rpm	kopi_003	cmlh4clc60000bdh34gnyvpj6	t	20000	2026-03-07 22:53:00.061	2026-03-07 22:53:03.511
cmmgx5u71000em0zq80nd7zdk	kopi_003	cmlgiiwfm0000wcrdam1b05zu	t	20000	2026-03-07 22:53:00.061	2026-03-07 22:53:05.975
cmmgx5u71000fm0zqlqbnxg4n	kopi_003	cmlg72x9p0000aw9xqls3ro1j	t	20000	2026-03-07 22:53:00.061	2026-03-07 22:53:08.309
cmmgx7wq2001cm0zqpipmh46b	non_003	branch_head_office	t	20000	2026-03-07 22:54:36.651	2026-03-07 22:54:37.626
cmmgx7wq2001dm0zqa4qs7rwa	non_003	cmlh4clc60000bdh34gnyvpj6	t	20000	2026-03-07 22:54:36.651	2026-03-07 22:54:40.042
cmmgx7wq2001em0zqq190efbu	non_003	cmlgiiwfm0000wcrdam1b05zu	t	20000	2026-03-07 22:54:36.651	2026-03-07 22:54:42.452
cmmgx7wq2001fm0zqbkktlujd	non_003	cmlg72x9p0000aw9xqls3ro1j	t	20000	2026-03-07 22:54:36.651	2026-03-07 22:54:44.757
cmmj52tle000cslrc55ebdmjb	kopi_004	branch_head_office	t	22000	2026-03-09 12:10:08.594	2026-03-09 12:10:09.522
cmmj52tle000dslrct7io54fb	kopi_004	cmlh4clc60000bdh34gnyvpj6	t	22000	2026-03-09 12:10:08.594	2026-03-09 12:10:11.776
cmmj52tle000fslrcwd4th0ak	kopi_004	cmlg72x9p0000aw9xqls3ro1j	t	22000	2026-03-09 12:10:08.594	2026-03-09 12:10:16.377
cmmj52tle000eslrcvqhgn4u4	kopi_004	cmlgiiwfm0000wcrdam1b05zu	t	18000	2026-03-09 12:10:08.594	2026-03-09 12:24:24.818
\.


--
-- Data for Name: Settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Settings" (id, "adminName", "updatedAt") FROM stdin;
\.


--
-- Data for Name: Shift; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Shift" (id, "cashierName", "startTime", "endTime", "startCash", "expectedCash", "actualCash", difference, status, "branchId") FROM stdin;
\.


--
-- Data for Name: Voucher; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Voucher" (id, code, name, description, type, value, "minPurchase", "maxDiscount", "usageLimit", "usageCount", "perUserLimit", "validFrom", "validUntil", active, "applicableItems", "createdAt", "updatedAt", "applicableCategories", "happyHourEnd", "happyHourStart", "applicableBranches") FROM stdin;
\.


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
b05fc815-69fa-48e5-8ff8-f29713350e9a	4d2618544f2340e318c1741aa3922facf143604926db42f6f3e5ac89e087a85c	2026-02-10 12:56:21.298243+07	20260123111120_	\N	\N	2026-02-10 12:56:20.84294+07	1
99db9dca-fa4c-452d-8115-dc1b080e4be1	370b05e92b12338bba9685f355c24b5f5a4b4c835106e0f91c36b21dd34e0f31	2026-02-10 12:56:21.922207+07	20260127225207_add_shift_table	\N	\N	2026-02-10 12:56:21.471318+07	1
3011a925-5b4b-4374-b505-eef36183cabe	48d20d69113d2d315ad79c9fe4f5947089eefddd436f89590451f5a617a25b06	2026-02-10 12:56:22.956606+07	20260128162454_add_voucher_system	\N	\N	2026-02-10 12:56:22.105819+07	1
30cf505b-b66e-4d32-9150-03fb1d6dbab0	37cb516bd6d385d013ab20e79c07bbc27470ba17bcf84541315cfc2cf215013b	2026-02-10 12:56:23.609852+07	20260128193501_add_order_type_field	\N	\N	2026-02-10 12:56:23.141225+07	1
261fa13f-8cea-4663-8007-5c9351e68108	ec46e48202f3e0a764157f203b321bd57914fbebadaf1c3e0ca5a4be12f51868	2026-02-10 12:56:24.256404+07	20260129121846_add_advanced_voucher_rules	\N	\N	2026-02-10 12:56:23.794357+07	1
091e5f9d-88a0-4dbf-ac52-0d927cc097e3	0dd5ddd506edf4340865543ebd403a803a18f2fddaab28d27e61711c9110f019	2026-02-10 12:56:24.895144+07	20260129165359_add_product_customization	\N	\N	2026-02-10 12:56:24.436144+07	1
2b8a2cb6-1d19-4713-b593-9ff564dca11f	b3b03fbdffe759e62babeaeb42d1fc1fdac17e346fe925cf8248383594c215ba	2026-02-10 12:56:43.604429+07	20260210055642_add_employee_access_control	\N	\N	2026-02-10 12:56:43.007592+07	1
\.


--
-- Data for Name: spatial_ref_sys; Type: TABLE DATA; Schema: public; Owner: supabase_admin
--

COPY public.spatial_ref_sys (srid, auth_name, auth_srid, srtext, proj4text) FROM stdin;
\.


--
-- Data for Name: messages_2026_05_09; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.messages_2026_05_09 (topic, extension, payload, event, private, updated_at, inserted_at, id) FROM stdin;
\.


--
-- Data for Name: messages_2026_05_10; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.messages_2026_05_10 (topic, extension, payload, event, private, updated_at, inserted_at, id) FROM stdin;
\.


--
-- Data for Name: messages_2026_05_11; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.messages_2026_05_11 (topic, extension, payload, event, private, updated_at, inserted_at, id) FROM stdin;
\.


--
-- Data for Name: messages_2026_05_12; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.messages_2026_05_12 (topic, extension, payload, event, private, updated_at, inserted_at, id) FROM stdin;
\.


--
-- Data for Name: messages_2026_05_13; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.messages_2026_05_13 (topic, extension, payload, event, private, updated_at, inserted_at, id) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.schema_migrations (version, inserted_at) FROM stdin;
20211116024918	2025-12-09 13:12:29
20211116045059	2025-12-09 13:12:30
20211116050929	2025-12-09 13:12:31
20211116051442	2025-12-09 13:12:31
20211116212300	2025-12-09 13:12:32
20211116213355	2025-12-09 13:12:33
20211116213934	2025-12-09 13:12:33
20211116214523	2025-12-09 13:12:34
20211122062447	2025-12-09 13:12:35
20211124070109	2025-12-09 13:12:35
20211202204204	2025-12-09 13:12:36
20211202204605	2025-12-09 13:12:37
20211210212804	2025-12-09 13:12:39
20211228014915	2025-12-09 13:12:39
20220107221237	2025-12-09 13:12:40
20220228202821	2025-12-09 13:12:41
20220312004840	2025-12-09 13:12:41
20220603231003	2025-12-09 13:12:42
20220603232444	2025-12-09 13:12:43
20220615214548	2025-12-09 13:12:44
20220712093339	2025-12-09 13:12:44
20220908172859	2025-12-09 13:12:45
20220916233421	2025-12-09 13:12:46
20230119133233	2025-12-09 13:12:46
20230128025114	2025-12-09 13:12:47
20230128025212	2025-12-09 13:12:48
20230227211149	2025-12-09 13:12:48
20230228184745	2025-12-09 13:12:49
20230308225145	2025-12-09 13:12:49
20230328144023	2025-12-09 13:12:50
20231018144023	2025-12-09 13:12:51
20231204144023	2025-12-09 13:12:52
20231204144024	2025-12-09 13:12:53
20231204144025	2025-12-09 13:12:53
20240108234812	2025-12-09 13:12:54
20240109165339	2025-12-09 13:12:54
20240227174441	2025-12-09 13:12:56
20240311171622	2025-12-09 13:12:56
20240321100241	2025-12-09 13:12:58
20240401105812	2025-12-09 13:13:00
20240418121054	2025-12-09 13:13:00
20240523004032	2025-12-09 13:13:03
20240618124746	2025-12-09 13:13:03
20240801235015	2025-12-09 13:13:04
20240805133720	2025-12-09 13:13:05
20240827160934	2025-12-09 13:13:05
20240919163303	2025-12-09 13:13:06
20240919163305	2025-12-09 13:13:07
20241019105805	2025-12-09 13:13:07
20241030150047	2025-12-09 13:13:10
20241108114728	2025-12-09 13:13:11
20241121104152	2025-12-09 13:13:11
20241130184212	2025-12-09 13:13:12
20241220035512	2025-12-09 13:13:13
20241220123912	2025-12-09 13:13:13
20241224161212	2025-12-09 13:13:14
20250107150512	2025-12-09 13:13:14
20250110162412	2025-12-09 13:13:15
20250123174212	2025-12-09 13:13:16
20250128220012	2025-12-09 13:13:16
20250506224012	2025-12-09 13:13:17
20250523164012	2025-12-09 13:13:17
20250714121412	2025-12-09 13:13:18
20250905041441	2025-12-09 13:13:19
20251103001201	2025-12-09 13:13:19
20251120212548	2026-02-05 12:04:58
20251120215549	2026-02-05 12:04:59
20260218120000	2026-03-09 05:16:15
20260326120000	2026-05-10 19:21:51
\.


--
-- Data for Name: subscription; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.subscription (id, subscription_id, entity, filters, claims, created_at, action_filter) FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type) FROM stdin;
brangkas-ujian	brangkas-ujian	\N	2025-12-09 20:21:08.802689+07	2025-12-09 20:21:08.802689+07	f	f	\N	\N	\N	STANDARD
product-images	product-images	\N	2026-03-09 19:28:32.94571+07	2026-03-09 19:28:32.94571+07	t	f	5242880	\N	\N	STANDARD
attendance-photos	attendance-photos	\N	2026-03-09 19:28:33.224998+07	2026-03-09 19:28:33.224998+07	t	f	5242880	\N	\N	STANDARD
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_analytics (name, type, format, created_at, updated_at, id, deleted_at) FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_vectors (id, type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.migrations (id, name, hash, executed_at) FROM stdin;
0	create-migrations-table	e18db593bcde2aca2a408c4d1100f6abba2195df	2025-12-09 13:12:27.402077
1	initialmigration	6ab16121fbaa08bbd11b712d05f358f9b555d777	2025-12-09 13:12:27.409365
3	pathtoken-column	2cb1b0004b817b29d5b0a971af16bafeede4b70d	2025-12-09 13:12:27.4497
4	add-migrations-rls	427c5b63fe1c5937495d9c635c263ee7a5905058	2025-12-09 13:12:27.496791
5	add-size-functions	79e081a1455b63666c1294a440f8ad4b1e6a7f84	2025-12-09 13:12:27.499353
7	add-rls-to-buckets	e7e7f86adbc51049f341dfe8d30256c1abca17aa	2025-12-09 13:12:27.506411
8	add-public-to-buckets	fd670db39ed65f9d08b01db09d6202503ca2bab3	2025-12-09 13:12:27.50934
11	add-trigger-to-auto-update-updated_at-column	7425bdb14366d1739fa8a18c83100636d74dcaa2	2025-12-09 13:12:27.52028
12	add-automatic-avif-detection-flag	8e92e1266eb29518b6a4c5313ab8f29dd0d08df9	2025-12-09 13:12:27.525988
13	add-bucket-custom-limits	cce962054138135cd9a8c4bcd531598684b25e7d	2025-12-09 13:12:27.529032
14	use-bytes-for-max-size	941c41b346f9802b411f06f30e972ad4744dad27	2025-12-09 13:12:27.531848
15	add-can-insert-object-function	934146bc38ead475f4ef4b555c524ee5d66799e5	2025-12-09 13:12:27.552525
16	add-version	76debf38d3fd07dcfc747ca49096457d95b1221b	2025-12-09 13:12:27.556219
17	drop-owner-foreign-key	f1cbb288f1b7a4c1eb8c38504b80ae2a0153d101	2025-12-09 13:12:27.559109
18	add_owner_id_column_deprecate_owner	e7a511b379110b08e2f214be852c35414749fe66	2025-12-09 13:12:27.563407
19	alter-default-value-objects-id	02e5e22a78626187e00d173dc45f58fa66a4f043	2025-12-09 13:12:27.568611
20	list-objects-with-delimiter	cd694ae708e51ba82bf012bba00caf4f3b6393b7	2025-12-09 13:12:27.571336
21	s3-multipart-uploads	8c804d4a566c40cd1e4cc5b3725a664a9303657f	2025-12-09 13:12:27.576009
22	s3-multipart-uploads-big-ints	9737dc258d2397953c9953d9b86920b8be0cdb73	2025-12-09 13:12:27.588461
23	optimize-search-function	9d7e604cddc4b56a5422dc68c9313f4a1b6f132c	2025-12-09 13:12:27.596745
24	operation-function	8312e37c2bf9e76bbe841aa5fda889206d2bf8aa	2025-12-09 13:12:27.599357
25	custom-metadata	d974c6057c3db1c1f847afa0e291e6165693b990	2025-12-09 13:12:27.601769
37	add-bucket-name-length-trigger	3944135b4e3e8b22d6d4cbb568fe3b0b51df15c1	2025-12-09 13:12:28.387454
44	vector-bucket-type	99c20c0ffd52bb1ff1f32fb992f3b351e3ef8fb3	2025-12-09 13:12:28.420842
45	vector-buckets	049e27196d77a7cb76497a85afae669d8b230953	2025-12-09 13:12:28.423677
46	buckets-objects-grants	fedeb96d60fefd8e02ab3ded9fbde05632f84aed	2025-12-09 13:12:28.439669
47	iceberg-table-metadata	649df56855c24d8b36dd4cc1aeb8251aa9ad42c2	2025-12-09 13:12:28.44341
49	buckets-objects-grants-postgres	072b1195d0d5a2f888af6b2302a1938dd94b8b3d	2026-01-21 19:27:07.276205
2	storage-schema	f6a1fa2c93cbcd16d4e487b362e45fca157a8dbd	2025-12-09 13:12:27.417665
6	change-column-name-in-get-size	ded78e2f1b5d7e616117897e6443a925965b30d2	2025-12-09 13:12:27.503293
9	fix-search-function	af597a1b590c70519b464a4ab3be54490712796b	2025-12-09 13:12:27.513222
10	search-files-search-function	b595f05e92f7e91211af1bbfe9c6a13bb3391e16	2025-12-09 13:12:27.516915
26	objects-prefixes	215cabcb7f78121892a5a2037a09fedf9a1ae322	2025-12-09 13:12:27.604439
27	search-v2	859ba38092ac96eb3964d83bf53ccc0b141663a6	2025-12-09 13:12:27.615159
28	object-bucket-name-sorting	c73a2b5b5d4041e39705814fd3a1b95502d38ce4	2025-12-09 13:12:28.128805
29	create-prefixes	ad2c1207f76703d11a9f9007f821620017a66c21	2025-12-09 13:12:28.138559
30	update-object-levels	2be814ff05c8252fdfdc7cfb4b7f5c7e17f0bed6	2025-12-09 13:12:28.144766
31	objects-level-index	b40367c14c3440ec75f19bbce2d71e914ddd3da0	2025-12-09 13:12:28.187567
32	backward-compatible-index-on-objects	e0c37182b0f7aee3efd823298fb3c76f1042c0f7	2025-12-09 13:12:28.20293
33	backward-compatible-index-on-prefixes	b480e99ed951e0900f033ec4eb34b5bdcb4e3d49	2025-12-09 13:12:28.229689
34	optimize-search-function-v1	ca80a3dc7bfef894df17108785ce29a7fc8ee456	2025-12-09 13:12:28.231189
35	add-insert-trigger-prefixes	458fe0ffd07ec53f5e3ce9df51bfdf4861929ccc	2025-12-09 13:12:28.300432
36	optimise-existing-functions	6ae5fca6af5c55abe95369cd4f93985d1814ca8f	2025-12-09 13:12:28.329964
38	iceberg-catalog-flag-on-buckets	02716b81ceec9705aed84aa1501657095b32e5c5	2025-12-09 13:12:28.390828
39	add-search-v2-sort-support	6706c5f2928846abee18461279799ad12b279b78	2025-12-09 13:12:28.399726
40	fix-prefix-race-conditions-optimized	7ad69982ae2d372b21f48fc4829ae9752c518f6b	2025-12-09 13:12:28.4032
41	add-object-level-update-trigger	07fcf1a22165849b7a029deed059ffcde08d1ae0	2025-12-09 13:12:28.410816
42	rollback-prefix-triggers	771479077764adc09e2ea2043eb627503c034cd4	2025-12-09 13:12:28.41411
43	fix-object-level	84b35d6caca9d937478ad8a797491f38b8c2979f	2025-12-09 13:12:28.418135
48	iceberg-catalog-ids	e0e8b460c609b9999ccd0df9ad14294613eed939	2025-12-09 13:12:28.445641
50	search-v2-optimised	6323ac4f850aa14e7387eb32102869578b5bd478	2026-02-21 16:23:25.261276
51	index-backward-compatible-search	2ee395d433f76e38bcd3856debaf6e0e5b674011	2026-02-21 16:23:25.355569
52	drop-not-used-indexes-and-functions	5cc44c8696749ac11dd0dc37f2a3802075f3a171	2026-02-21 16:23:25.358401
53	drop-index-lower-name	d0cb18777d9e2a98ebe0bc5cc7a42e57ebe41854	2026-02-21 16:23:25.484274
54	drop-index-object-level	6289e048b1472da17c31a7eba1ded625a6457e67	2026-02-21 16:23:25.48842
55	prevent-direct-deletes	262a4798d5e0f2e7c8970232e03ce8be695d5819	2026-02-21 16:23:25.490715
57	s3-multipart-uploads-metadata	f127886e00d1b374fadbc7c6b31e09336aad5287	2026-04-08 20:50:09.154572
58	operation-ergonomics	00ca5d483b3fe0d522133d9002ccc5df98365120	2026-04-08 20:50:09.196563
56	fix-optimized-search-function	b823ed1e418101032fa01374edc9a436e54e3ed4	2026-02-21 16:23:25.50043
59	drop-unused-functions	38456f13e39691c2bbb4b5151d0d1cdbabd4a8c4	2026-05-10 00:51:30.50066
60	optimize-existing-functions-again	db35e1c91a9201e59f4fef8d972c2f277d68b157	2026-05-10 00:51:30.553951
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.objects (id, bucket_id, name, owner, created_at, updated_at, last_accessed_at, metadata, version, owner_id, user_metadata) FROM stdin;
28c151d9-e987-4246-ae87-5fe93ec1ac73	brangkas-ujian	083760d2-40ed-43f4-9d1f-743ecdcf9c14.enc	\N	2025-12-09 20:34:49.420191+07	2025-12-09 20:34:49.420191+07	2025-12-09 20:34:49.420191+07	{"eTag": "\\"897de4b5819839c964fe13a9485c84d5\\"", "size": 443492, "mimetype": "application/octet-stream", "cacheControl": "no-cache", "lastModified": "2025-12-09T13:34:50.000Z", "contentLength": 443492, "httpStatusCode": 200}	453b1f18-aa05-4125-a899-f30939556c3a	\N	{}
92f551bb-9229-46c4-985b-7cb9b27c0dcf	brangkas-ujian	315b2a79-14f2-46d8-9d17-3b2a823a8391.enc	\N	2025-12-09 20:38:26.683952+07	2025-12-09 20:38:26.683952+07	2025-12-09 20:38:26.683952+07	{"eTag": "\\"95916d9ca49b2aa5fcda5fb239bec5f7\\"", "size": 2169976, "mimetype": "application/octet-stream", "cacheControl": "no-cache", "lastModified": "2025-12-09T13:38:27.000Z", "contentLength": 2169976, "httpStatusCode": 200}	23ee7c67-cc77-4d6f-a5c4-0cd9b07dd67f	\N	{}
050a5bf1-1e90-4238-b418-a01864210f5d	brangkas-ujian	91f0808a-e9a2-4ecb-8e44-6c5989c74352.enc	\N	2025-12-09 20:38:32.872854+07	2025-12-09 20:38:32.872854+07	2025-12-09 20:38:32.872854+07	{"eTag": "\\"59966bb7cbeb146edb09ba847b5dd54d\\"", "size": 2169976, "mimetype": "application/octet-stream", "cacheControl": "no-cache", "lastModified": "2025-12-09T13:38:33.000Z", "contentLength": 2169976, "httpStatusCode": 200}	c8ceda0c-6740-42a2-bb90-8072a23204c8	\N	{}
2d70753a-533a-407c-bd05-e3fc958b0ab7	brangkas-ujian	4327be67-b539-4e94-8eba-0b98398c2600.enc	\N	2025-12-09 21:01:21.772445+07	2025-12-09 21:01:21.772445+07	2025-12-09 21:01:21.772445+07	{"eTag": "\\"6d1577c2bd8ec748790ed6cce052eeae\\"", "size": 248568, "mimetype": "application/octet-stream", "cacheControl": "no-cache", "lastModified": "2025-12-09T14:01:22.000Z", "contentLength": 248568, "httpStatusCode": 200}	fc813bd8-6a3e-4479-9c47-bfb612db4da3	\N	{}
4f6aee4f-9e43-4f9d-803a-02eb3798bdf2	product-images	1773059511337-Iced_tea.png	\N	2026-03-09 19:31:52.911697+07	2026-03-09 19:31:52.911697+07	2026-03-09 19:31:52.911697+07	{"eTag": "\\"73c90ba55da192c0c2c9783be3d2a07a\\"", "size": 722191, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-03-09T12:31:53.000Z", "contentLength": 722191, "httpStatusCode": 200}	f9a97800-35b0-43e4-a67d-65ef08649ff4	\N	{}
348ffbc6-bbaa-4964-9fab-89371b09a64a	product-images	1773076977237-Lemon_Tea.png	\N	2026-03-10 00:22:58.97881+07	2026-03-10 00:22:58.97881+07	2026-03-10 00:22:58.97881+07	{"eTag": "\\"baa8f15586e6004e654fa171aeaaf1c2\\"", "size": 1026699, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-03-09T17:22:59.000Z", "contentLength": 1026699, "httpStatusCode": 200}	d93ad7a1-1347-49d8-a307-00ea56faa4a4	\N	{}
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads (id, in_progress_size, upload_signature, bucket_id, key, version, owner_id, created_at, user_metadata, metadata) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads_parts (id, upload_id, size, part_number, bucket_id, key, etag, owner_id, version, created_at) FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.vector_indexes (id, name, bucket_id, data_type, dimension, distance_metric, metadata_configuration, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: secrets; Type: TABLE DATA; Schema: vault; Owner: supabase_admin
--

COPY vault.secrets (id, name, description, secret, key_id, nonce, created_at, updated_at) FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('auth.refresh_tokens_id_seq', 87, true);


--
-- Name: subscription_id_seq; Type: SEQUENCE SET; Schema: realtime; Owner: supabase_admin
--

SELECT pg_catalog.setval('realtime.subscription_id_seq', 1694, true);


--
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- Name: custom_oauth_providers custom_oauth_providers_identifier_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_identifier_key UNIQUE (identifier);


--
-- Name: custom_oauth_providers custom_oauth_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_pkey PRIMARY KEY (id);


--
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_code_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_code_key UNIQUE (authorization_code);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_id_key UNIQUE (authorization_id);


--
-- Name: oauth_authorizations oauth_authorizations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_pkey PRIMARY KEY (id);


--
-- Name: oauth_client_states oauth_client_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_client_states
    ADD CONSTRAINT oauth_client_states_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_user_client_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_client_unique UNIQUE (user_id, client_id);


--
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: webauthn_challenges webauthn_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_pkey PRIMARY KEY (id);


--
-- Name: webauthn_credentials webauthn_credentials_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_pkey PRIMARY KEY (id);


--
-- Name: Attendance Attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Attendance"
    ADD CONSTRAINT "Attendance_pkey" PRIMARY KEY (id);


--
-- Name: Branch Branch_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Branch"
    ADD CONSTRAINT "Branch_pkey" PRIMARY KEY (id);


--
-- Name: EmployeeAccess EmployeeAccess_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EmployeeAccess"
    ADD CONSTRAINT "EmployeeAccess_pkey" PRIMARY KEY (id);


--
-- Name: Employee Employee_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Employee"
    ADD CONSTRAINT "Employee_pkey" PRIMARY KEY (id);


--
-- Name: Order Order_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_pkey" PRIMARY KEY (id);


--
-- Name: ProductBranch ProductBranch_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ProductBranch"
    ADD CONSTRAINT "ProductBranch_pkey" PRIMARY KEY (id);


--
-- Name: Product Product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Product"
    ADD CONSTRAINT "Product_pkey" PRIMARY KEY (id);


--
-- Name: Settings Settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Settings"
    ADD CONSTRAINT "Settings_pkey" PRIMARY KEY (id);


--
-- Name: Shift Shift_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Shift"
    ADD CONSTRAINT "Shift_pkey" PRIMARY KEY (id);


--
-- Name: Voucher Voucher_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Voucher"
    ADD CONSTRAINT "Voucher_pkey" PRIMARY KEY (id);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_05_09 messages_2026_05_09_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.messages_2026_05_09
    ADD CONSTRAINT messages_2026_05_09_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_05_10 messages_2026_05_10_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.messages_2026_05_10
    ADD CONSTRAINT messages_2026_05_10_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_05_11 messages_2026_05_11_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.messages_2026_05_11
    ADD CONSTRAINT messages_2026_05_11_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_05_12 messages_2026_05_12_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.messages_2026_05_12
    ADD CONSTRAINT messages_2026_05_12_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_05_13 messages_2026_05_13_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.messages_2026_05_13
    ADD CONSTRAINT messages_2026_05_13_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- Name: buckets_vectors buckets_vectors_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_vectors
    ADD CONSTRAINT buckets_vectors_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- Name: vector_indexes vector_indexes_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_pkey PRIMARY KEY (id);


--
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: custom_oauth_providers_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_created_at_idx ON auth.custom_oauth_providers USING btree (created_at);


--
-- Name: custom_oauth_providers_enabled_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_enabled_idx ON auth.custom_oauth_providers USING btree (enabled);


--
-- Name: custom_oauth_providers_identifier_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_identifier_idx ON auth.custom_oauth_providers USING btree (identifier);


--
-- Name: custom_oauth_providers_provider_type_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_provider_type_idx ON auth.custom_oauth_providers USING btree (provider_type);


--
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- Name: idx_oauth_client_states_created_at; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_oauth_client_states_created_at ON auth.oauth_client_states USING btree (created_at);


--
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- Name: oauth_auth_pending_exp_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_auth_pending_exp_idx ON auth.oauth_authorizations USING btree (expires_at) WHERE (status = 'pending'::auth.oauth_authorization_status);


--
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- Name: oauth_consents_active_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_client_idx ON auth.oauth_consents USING btree (client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_active_user_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_user_client_idx ON auth.oauth_consents USING btree (user_id, client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_user_order_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_user_order_idx ON auth.oauth_consents USING btree (user_id, granted_at DESC);


--
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- Name: sessions_oauth_client_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_oauth_client_id_idx ON auth.sessions USING btree (oauth_client_id);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- Name: webauthn_challenges_expires_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_expires_at_idx ON auth.webauthn_challenges USING btree (expires_at);


--
-- Name: webauthn_challenges_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_user_id_idx ON auth.webauthn_challenges USING btree (user_id);


--
-- Name: webauthn_credentials_credential_id_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX webauthn_credentials_credential_id_key ON auth.webauthn_credentials USING btree (credential_id);


--
-- Name: webauthn_credentials_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_credentials_user_id_idx ON auth.webauthn_credentials USING btree (user_id);


--
-- Name: Attendance_branchId_timestamp_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Attendance_branchId_timestamp_idx" ON public."Attendance" USING btree ("branchId", "timestamp");


--
-- Name: Attendance_employeeId_timestamp_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Attendance_employeeId_timestamp_idx" ON public."Attendance" USING btree ("employeeId", "timestamp");


--
-- Name: Branch_code_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Branch_code_key" ON public."Branch" USING btree (code);


--
-- Name: EmployeeAccess_branchId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "EmployeeAccess_branchId_idx" ON public."EmployeeAccess" USING btree ("branchId");


--
-- Name: EmployeeAccess_employeeId_branchId_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "EmployeeAccess_employeeId_branchId_key" ON public."EmployeeAccess" USING btree ("employeeId", "branchId");


--
-- Name: EmployeeAccess_employeeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "EmployeeAccess_employeeId_idx" ON public."EmployeeAccess" USING btree ("employeeId");


--
-- Name: Employee_branchId_role_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Employee_branchId_role_idx" ON public."Employee" USING btree ("branchId", role);


--
-- Name: Employee_whatsapp_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Employee_whatsapp_key" ON public."Employee" USING btree (whatsapp);


--
-- Name: Order_branchId_createdAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Order_branchId_createdAt_idx" ON public."Order" USING btree ("branchId", "createdAt");


--
-- Name: Order_branchId_status_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Order_branchId_status_idx" ON public."Order" USING btree ("branchId", status);


--
-- Name: ProductBranch_branchId_isAvailable_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "ProductBranch_branchId_isAvailable_idx" ON public."ProductBranch" USING btree ("branchId", "isAvailable");


--
-- Name: ProductBranch_productId_branchId_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "ProductBranch_productId_branchId_key" ON public."ProductBranch" USING btree ("productId", "branchId");


--
-- Name: Shift_branchId_status_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Shift_branchId_status_idx" ON public."Shift" USING btree ("branchId", status);


--
-- Name: Voucher_code_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Voucher_code_key" ON public."Voucher" USING btree (code);


--
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- Name: messages_inserted_at_topic_index; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_inserted_at_topic_index ON ONLY realtime.messages USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_05_09_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE INDEX messages_2026_05_09_inserted_at_topic_idx ON realtime.messages_2026_05_09 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_05_10_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE INDEX messages_2026_05_10_inserted_at_topic_idx ON realtime.messages_2026_05_10 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_05_11_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE INDEX messages_2026_05_11_inserted_at_topic_idx ON realtime.messages_2026_05_11 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_05_12_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE INDEX messages_2026_05_12_inserted_at_topic_idx ON realtime.messages_2026_05_12 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_05_13_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE INDEX messages_2026_05_13_inserted_at_topic_idx ON realtime.messages_2026_05_13 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: subscription_subscription_id_entity_filters_action_filter_key; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_action_filter_key ON realtime.subscription USING btree (subscription_id, entity, filters, action_filter);


--
-- Name: bname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- Name: bucketid_objname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bucketid_objname ON storage.objects USING btree (bucket_id, name);


--
-- Name: buckets_analytics_unique_name_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX buckets_analytics_unique_name_idx ON storage.buckets_analytics USING btree (name) WHERE (deleted_at IS NULL);


--
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- Name: idx_objects_bucket_id_name_lower; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name_lower ON storage.objects USING btree (bucket_id, lower(name) COLLATE "C");


--
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- Name: vector_indexes_name_bucket_id_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX vector_indexes_name_bucket_id_idx ON storage.vector_indexes USING btree (name, bucket_id);


--
-- Name: messages_2026_05_09_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_05_09_inserted_at_topic_idx;


--
-- Name: messages_2026_05_09_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_05_09_pkey;


--
-- Name: messages_2026_05_10_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_05_10_inserted_at_topic_idx;


--
-- Name: messages_2026_05_10_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_05_10_pkey;


--
-- Name: messages_2026_05_11_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_05_11_inserted_at_topic_idx;


--
-- Name: messages_2026_05_11_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_05_11_pkey;


--
-- Name: messages_2026_05_12_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_05_12_inserted_at_topic_idx;


--
-- Name: messages_2026_05_12_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_05_12_pkey;


--
-- Name: messages_2026_05_13_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_05_13_inserted_at_topic_idx;


--
-- Name: messages_2026_05_13_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_05_13_pkey;


--
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: supabase_admin
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- Name: buckets protect_buckets_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_buckets_delete BEFORE DELETE ON storage.buckets FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects protect_objects_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_objects_delete BEFORE DELETE ON storage.objects FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_oauth_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_oauth_client_id_fkey FOREIGN KEY (oauth_client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: webauthn_challenges webauthn_challenges_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: webauthn_credentials webauthn_credentials_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: Attendance Attendance_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Attendance"
    ADD CONSTRAINT "Attendance_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public."Branch"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Attendance Attendance_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Attendance"
    ADD CONSTRAINT "Attendance_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public."Employee"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EmployeeAccess EmployeeAccess_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EmployeeAccess"
    ADD CONSTRAINT "EmployeeAccess_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public."Branch"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EmployeeAccess EmployeeAccess_employeeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EmployeeAccess"
    ADD CONSTRAINT "EmployeeAccess_employeeId_fkey" FOREIGN KEY ("employeeId") REFERENCES public."Employee"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Employee Employee_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Employee"
    ADD CONSTRAINT "Employee_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public."Branch"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Order Order_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public."Branch"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Order Order_voucherId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order"
    ADD CONSTRAINT "Order_voucherId_fkey" FOREIGN KEY ("voucherId") REFERENCES public."Voucher"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: ProductBranch ProductBranch_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ProductBranch"
    ADD CONSTRAINT "ProductBranch_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public."Branch"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: ProductBranch ProductBranch_productId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ProductBranch"
    ADD CONSTRAINT "ProductBranch_productId_fkey" FOREIGN KEY ("productId") REFERENCES public."Product"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Shift Shift_branchId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Shift"
    ADD CONSTRAINT "Shift_branchId_fkey" FOREIGN KEY ("branchId") REFERENCES public."Branch"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- Name: vector_indexes vector_indexes_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets_vectors(id);


--
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- Name: Order Enable read access for all; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Enable read access for all" ON public."Order" FOR SELECT USING (true);


--
-- Name: Order; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public."Order" ENABLE ROW LEVEL SECURITY;

--
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_vectors; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_vectors ENABLE ROW LEVEL SECURITY;

--
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- Name: vector_indexes; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.vector_indexes ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: postgres
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime OWNER TO postgres;

--
-- Name: supabase_realtime_messages_publication; Type: PUBLICATION; Schema: -; Owner: supabase_admin
--

CREATE PUBLICATION supabase_realtime_messages_publication WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime_messages_publication OWNER TO supabase_admin;

--
-- Name: supabase_realtime Order; Type: PUBLICATION TABLE; Schema: public; Owner: postgres
--

ALTER PUBLICATION supabase_realtime ADD TABLE ONLY public."Order";


--
-- Name: supabase_realtime_messages_publication messages; Type: PUBLICATION TABLE; Schema: realtime; Owner: supabase_admin
--

ALTER PUBLICATION supabase_realtime_messages_publication ADD TABLE ONLY realtime.messages;


--
-- Name: SCHEMA auth; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA auth TO anon;
GRANT USAGE ON SCHEMA auth TO authenticated;
GRANT USAGE ON SCHEMA auth TO service_role;
GRANT ALL ON SCHEMA auth TO supabase_auth_admin;
GRANT ALL ON SCHEMA auth TO dashboard_user;
GRANT USAGE ON SCHEMA auth TO postgres;


--
-- Name: SCHEMA extensions; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA extensions TO anon;
GRANT USAGE ON SCHEMA extensions TO authenticated;
GRANT USAGE ON SCHEMA extensions TO service_role;
GRANT ALL ON SCHEMA extensions TO dashboard_user;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: postgres
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;


--
-- Name: SCHEMA realtime; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA realtime TO postgres;
GRANT USAGE ON SCHEMA realtime TO anon;
GRANT USAGE ON SCHEMA realtime TO authenticated;
GRANT USAGE ON SCHEMA realtime TO service_role;
GRANT ALL ON SCHEMA realtime TO supabase_realtime_admin;


--
-- Name: SCHEMA storage; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA storage TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA storage TO anon;
GRANT USAGE ON SCHEMA storage TO authenticated;
GRANT USAGE ON SCHEMA storage TO service_role;
GRANT ALL ON SCHEMA storage TO supabase_storage_admin;
GRANT ALL ON SCHEMA storage TO dashboard_user;


--
-- Name: SCHEMA vault; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA vault TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA vault TO service_role;


--
-- Name: FUNCTION email(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.email() TO dashboard_user;


--
-- Name: FUNCTION jwt(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.jwt() TO postgres;
GRANT ALL ON FUNCTION auth.jwt() TO dashboard_user;


--
-- Name: FUNCTION role(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.role() TO dashboard_user;


--
-- Name: FUNCTION uid(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.uid() TO dashboard_user;


--
-- Name: FUNCTION armor(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO dashboard_user;


--
-- Name: FUNCTION armor(bytea, text[], text[]); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea, text[], text[]) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO dashboard_user;


--
-- Name: FUNCTION crypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.crypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION dearmor(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.dearmor(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO dashboard_user;


--
-- Name: FUNCTION decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION decrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION gen_random_bytes(integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_bytes(integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO dashboard_user;


--
-- Name: FUNCTION gen_random_uuid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_uuid() FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text, integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text, integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO dashboard_user;


--
-- Name: FUNCTION grant_pg_cron_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_cron_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO dashboard_user;


--
-- Name: FUNCTION grant_pg_graphql_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.grant_pg_graphql_access() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION grant_pg_net_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_net_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO dashboard_user;


--
-- Name: FUNCTION hmac(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION hmac(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO dashboard_user;


--
-- Name: FUNCTION pgp_armor_headers(text, OUT key text, OUT value text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO dashboard_user;


--
-- Name: FUNCTION pgp_key_id(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_key_id(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgrst_ddl_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_ddl_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgrst_drop_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_drop_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION set_graphql_placeholder(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.set_graphql_placeholder() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v1(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v1mc(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1mc() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v3(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v4(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v4() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v5(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_nil(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_nil() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_dns(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_dns() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_oid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_oid() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_url(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_url() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_x500(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_x500() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO dashboard_user;


--
-- Name: FUNCTION graphql("operationName" text, query text, variables jsonb, extensions jsonb); Type: ACL; Schema: graphql_public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO postgres;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO anon;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO authenticated;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO service_role;


--
-- Name: FUNCTION pg_reload_conf(); Type: ACL; Schema: pg_catalog; Owner: supabase_admin
--

GRANT ALL ON FUNCTION pg_catalog.pg_reload_conf() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION get_auth(p_usename text); Type: ACL; Schema: pgbouncer; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION pgbouncer.get_auth(p_usename text) FROM PUBLIC;
GRANT ALL ON FUNCTION pgbouncer.get_auth(p_usename text) TO pgbouncer;


--
-- Name: FUNCTION apply_rls(wal jsonb, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO anon;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO authenticated;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO service_role;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO supabase_realtime_admin;


--
-- Name: FUNCTION broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO postgres;
GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO dashboard_user;


--
-- Name: FUNCTION build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO postgres;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO anon;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO service_role;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO supabase_realtime_admin;


--
-- Name: FUNCTION "cast"(val text, type_ regtype); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO postgres;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO dashboard_user;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO anon;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO authenticated;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO service_role;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO supabase_realtime_admin;


--
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO service_role;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO supabase_realtime_admin;


--
-- Name: FUNCTION is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO postgres;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO anon;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO service_role;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO supabase_realtime_admin;


--
-- Name: FUNCTION list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO dashboard_user;


--
-- Name: FUNCTION quote_wal2json(entity regclass); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO postgres;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO anon;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO authenticated;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO service_role;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO supabase_realtime_admin;


--
-- Name: FUNCTION send(payload jsonb, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION subscription_check_filters(); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO postgres;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO dashboard_user;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO anon;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO authenticated;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO service_role;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO supabase_realtime_admin;


--
-- Name: FUNCTION to_regrole(role_name text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO postgres;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO anon;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO authenticated;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO service_role;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO supabase_realtime_admin;


--
-- Name: FUNCTION topic(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.topic() TO postgres;
GRANT ALL ON FUNCTION realtime.topic() TO dashboard_user;


--
-- Name: FUNCTION _crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO service_role;


--
-- Name: FUNCTION create_secret(new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: FUNCTION update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: TABLE audit_log_entries; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.audit_log_entries TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.audit_log_entries TO postgres;
GRANT SELECT ON TABLE auth.audit_log_entries TO postgres WITH GRANT OPTION;


--
-- Name: TABLE custom_oauth_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.custom_oauth_providers TO postgres;
GRANT ALL ON TABLE auth.custom_oauth_providers TO dashboard_user;


--
-- Name: TABLE flow_state; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.flow_state TO postgres;
GRANT SELECT ON TABLE auth.flow_state TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.flow_state TO dashboard_user;


--
-- Name: TABLE identities; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.identities TO postgres;
GRANT SELECT ON TABLE auth.identities TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.identities TO dashboard_user;


--
-- Name: TABLE instances; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.instances TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.instances TO postgres;
GRANT SELECT ON TABLE auth.instances TO postgres WITH GRANT OPTION;


--
-- Name: TABLE mfa_amr_claims; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_amr_claims TO postgres;
GRANT SELECT ON TABLE auth.mfa_amr_claims TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_amr_claims TO dashboard_user;


--
-- Name: TABLE mfa_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_challenges TO postgres;
GRANT SELECT ON TABLE auth.mfa_challenges TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_challenges TO dashboard_user;


--
-- Name: TABLE mfa_factors; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_factors TO postgres;
GRANT SELECT ON TABLE auth.mfa_factors TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_factors TO dashboard_user;


--
-- Name: TABLE oauth_authorizations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_authorizations TO postgres;
GRANT ALL ON TABLE auth.oauth_authorizations TO dashboard_user;


--
-- Name: TABLE oauth_client_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_client_states TO postgres;
GRANT ALL ON TABLE auth.oauth_client_states TO dashboard_user;


--
-- Name: TABLE oauth_clients; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_clients TO postgres;
GRANT ALL ON TABLE auth.oauth_clients TO dashboard_user;


--
-- Name: TABLE oauth_consents; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_consents TO postgres;
GRANT ALL ON TABLE auth.oauth_consents TO dashboard_user;


--
-- Name: TABLE one_time_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.one_time_tokens TO postgres;
GRANT SELECT ON TABLE auth.one_time_tokens TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.one_time_tokens TO dashboard_user;


--
-- Name: TABLE refresh_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.refresh_tokens TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.refresh_tokens TO postgres;
GRANT SELECT ON TABLE auth.refresh_tokens TO postgres WITH GRANT OPTION;


--
-- Name: SEQUENCE refresh_tokens_id_seq; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO dashboard_user;
GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO postgres;


--
-- Name: TABLE saml_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_providers TO postgres;
GRANT SELECT ON TABLE auth.saml_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_providers TO dashboard_user;


--
-- Name: TABLE saml_relay_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_relay_states TO postgres;
GRANT SELECT ON TABLE auth.saml_relay_states TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_relay_states TO dashboard_user;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT SELECT ON TABLE auth.schema_migrations TO postgres WITH GRANT OPTION;


--
-- Name: TABLE sessions; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sessions TO postgres;
GRANT SELECT ON TABLE auth.sessions TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sessions TO dashboard_user;


--
-- Name: TABLE sso_domains; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_domains TO postgres;
GRANT SELECT ON TABLE auth.sso_domains TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_domains TO dashboard_user;


--
-- Name: TABLE sso_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_providers TO postgres;
GRANT SELECT ON TABLE auth.sso_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_providers TO dashboard_user;


--
-- Name: TABLE users; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.users TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.users TO postgres;
GRANT SELECT ON TABLE auth.users TO postgres WITH GRANT OPTION;


--
-- Name: TABLE webauthn_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_challenges TO postgres;
GRANT ALL ON TABLE auth.webauthn_challenges TO dashboard_user;


--
-- Name: TABLE webauthn_credentials; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_credentials TO postgres;
GRANT ALL ON TABLE auth.webauthn_credentials TO dashboard_user;


--
-- Name: TABLE pg_stat_statements; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements TO dashboard_user;


--
-- Name: TABLE pg_stat_statements_info; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements_info FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO dashboard_user;


--
-- Name: TABLE messages; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages TO postgres;
GRANT ALL ON TABLE realtime.messages TO dashboard_user;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO anon;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO authenticated;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO service_role;


--
-- Name: TABLE messages_2026_05_09; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.messages_2026_05_09 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_05_09 TO dashboard_user;


--
-- Name: TABLE messages_2026_05_10; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.messages_2026_05_10 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_05_10 TO dashboard_user;


--
-- Name: TABLE messages_2026_05_11; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.messages_2026_05_11 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_05_11 TO dashboard_user;


--
-- Name: TABLE messages_2026_05_12; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.messages_2026_05_12 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_05_12 TO dashboard_user;


--
-- Name: TABLE messages_2026_05_13; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.messages_2026_05_13 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_05_13 TO dashboard_user;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.schema_migrations TO postgres;
GRANT ALL ON TABLE realtime.schema_migrations TO dashboard_user;
GRANT SELECT ON TABLE realtime.schema_migrations TO anon;
GRANT SELECT ON TABLE realtime.schema_migrations TO authenticated;
GRANT SELECT ON TABLE realtime.schema_migrations TO service_role;
GRANT ALL ON TABLE realtime.schema_migrations TO supabase_realtime_admin;


--
-- Name: TABLE subscription; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.subscription TO postgres;
GRANT ALL ON TABLE realtime.subscription TO dashboard_user;
GRANT SELECT ON TABLE realtime.subscription TO anon;
GRANT SELECT ON TABLE realtime.subscription TO authenticated;
GRANT SELECT ON TABLE realtime.subscription TO service_role;
GRANT ALL ON TABLE realtime.subscription TO supabase_realtime_admin;


--
-- Name: SEQUENCE subscription_id_seq; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO postgres;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO dashboard_user;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO anon;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO authenticated;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO service_role;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO supabase_realtime_admin;


--
-- Name: TABLE buckets; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.buckets FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.buckets TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.buckets TO anon;
GRANT ALL ON TABLE storage.buckets TO authenticated;
GRANT ALL ON TABLE storage.buckets TO service_role;
GRANT ALL ON TABLE storage.buckets TO postgres WITH GRANT OPTION;


--
-- Name: TABLE buckets_analytics; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.buckets_analytics TO service_role;
GRANT ALL ON TABLE storage.buckets_analytics TO authenticated;
GRANT ALL ON TABLE storage.buckets_analytics TO anon;


--
-- Name: TABLE buckets_vectors; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.buckets_vectors TO service_role;
GRANT SELECT ON TABLE storage.buckets_vectors TO authenticated;
GRANT SELECT ON TABLE storage.buckets_vectors TO anon;


--
-- Name: TABLE objects; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.objects FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.objects TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.objects TO anon;
GRANT ALL ON TABLE storage.objects TO authenticated;
GRANT ALL ON TABLE storage.objects TO service_role;
GRANT ALL ON TABLE storage.objects TO postgres WITH GRANT OPTION;


--
-- Name: TABLE s3_multipart_uploads; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO anon;


--
-- Name: TABLE s3_multipart_uploads_parts; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads_parts TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO anon;


--
-- Name: TABLE vector_indexes; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.vector_indexes TO service_role;
GRANT SELECT ON TABLE storage.vector_indexes TO authenticated;
GRANT SELECT ON TABLE storage.vector_indexes TO anon;


--
-- Name: TABLE secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.secrets TO service_role;


--
-- Name: TABLE decrypted_secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.decrypted_secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.decrypted_secrets TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON SEQUENCES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON FUNCTIONS TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON TABLES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO service_role;


--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


ALTER EVENT TRIGGER issue_graphql_placeholder OWNER TO supabase_admin;

--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


ALTER EVENT TRIGGER issue_pg_cron_access OWNER TO supabase_admin;

--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE FUNCTION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


ALTER EVENT TRIGGER issue_pg_graphql_access OWNER TO supabase_admin;

--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


ALTER EVENT TRIGGER issue_pg_net_access OWNER TO supabase_admin;

--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


ALTER EVENT TRIGGER pgrst_ddl_watch OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


ALTER EVENT TRIGGER pgrst_drop_watch OWNER TO supabase_admin;

--
-- PostgreSQL database dump complete
--

\unrestrict mTKVSHiaCzlBNPw4nbAiHHI1apkRNsypovrVJ347LetWoj2QzQs1chj6yUg6dy7

