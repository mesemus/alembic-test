--
-- PostgreSQL database dump
--

\restrict XXRk9erzm2ekHIqCTyVt28hwTj2HYbWoyqAIKbHmxHqORyhBjMgYRDTZWor482U

-- Dumped from database version 17.10 (Debian 17.10-1.pgdg13+1)
-- Dumped by pg_dump version 18.4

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: access_actionsroles; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.access_actionsroles (
    id integer NOT NULL,
    action character varying(80),
    exclude boolean DEFAULT false NOT NULL,
    argument character varying(255),
    role_id character varying(80) NOT NULL
);


ALTER TABLE public.access_actionsroles OWNER TO t14;

--
-- Name: access_actionsroles_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.access_actionsroles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.access_actionsroles_id_seq OWNER TO t14;

--
-- Name: access_actionsroles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.access_actionsroles_id_seq OWNED BY public.access_actionsroles.id;


--
-- Name: access_actionssystemroles; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.access_actionssystemroles (
    id integer NOT NULL,
    action character varying(80),
    exclude boolean DEFAULT false NOT NULL,
    argument character varying(255),
    role_name character varying(40) NOT NULL
);


ALTER TABLE public.access_actionssystemroles OWNER TO t14;

--
-- Name: access_actionssystemroles_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.access_actionssystemroles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.access_actionssystemroles_id_seq OWNER TO t14;

--
-- Name: access_actionssystemroles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.access_actionssystemroles_id_seq OWNED BY public.access_actionssystemroles.id;


--
-- Name: access_actionsusers; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.access_actionsusers (
    id integer NOT NULL,
    action character varying(80),
    exclude boolean DEFAULT false NOT NULL,
    argument character varying(255),
    user_id integer NOT NULL
);


ALTER TABLE public.access_actionsusers OWNER TO t14;

--
-- Name: access_actionsusers_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.access_actionsusers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.access_actionsusers_id_seq OWNER TO t14;

--
-- Name: access_actionsusers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.access_actionsusers_id_seq OWNED BY public.access_actionsusers.id;


--
-- Name: accounts_domain_category; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.accounts_domain_category (
    id integer NOT NULL,
    label character varying(255)
);


ALTER TABLE public.accounts_domain_category OWNER TO t14;

--
-- Name: accounts_domain_category_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.accounts_domain_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.accounts_domain_category_id_seq OWNER TO t14;

--
-- Name: accounts_domain_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.accounts_domain_category_id_seq OWNED BY public.accounts_domain_category.id;


--
-- Name: accounts_domain_org; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.accounts_domain_org (
    id integer NOT NULL,
    pid character varying(255),
    name character varying(255) NOT NULL,
    "json" jsonb NOT NULL,
    parent_id integer
);


ALTER TABLE public.accounts_domain_org OWNER TO t14;

--
-- Name: accounts_domain_org_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.accounts_domain_org_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.accounts_domain_org_id_seq OWNER TO t14;

--
-- Name: accounts_domain_org_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.accounts_domain_org_id_seq OWNED BY public.accounts_domain_org.id;


--
-- Name: accounts_domains; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.accounts_domains (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id integer NOT NULL,
    domain character varying(255) NOT NULL,
    tld character varying(255) NOT NULL,
    status integer NOT NULL,
    flagged boolean NOT NULL,
    flagged_source character varying(255) NOT NULL,
    org_id integer,
    category integer,
    num_users integer NOT NULL,
    num_active integer NOT NULL,
    num_inactive integer NOT NULL,
    num_confirmed integer NOT NULL,
    num_verified integer NOT NULL,
    num_blocked integer NOT NULL
);


ALTER TABLE public.accounts_domains OWNER TO t14;

--
-- Name: accounts_domains_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.accounts_domains_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.accounts_domains_id_seq OWNER TO t14;

--
-- Name: accounts_domains_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.accounts_domains_id_seq OWNED BY public.accounts_domains.id;


--
-- Name: accounts_role; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.accounts_role (
    id character varying(80) NOT NULL,
    name character varying(80),
    description character varying(255),
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    version_id integer NOT NULL,
    is_managed boolean NOT NULL
);


ALTER TABLE public.accounts_role OWNER TO t14;

--
-- Name: accounts_role_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.accounts_role_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.accounts_role_id_seq OWNER TO t14;

--
-- Name: accounts_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.accounts_role_id_seq OWNED BY public.accounts_role.id;


--
-- Name: accounts_user; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.accounts_user (
    id integer NOT NULL,
    email character varying(255),
    password character varying(255),
    active boolean,
    confirmed_at timestamp with time zone,
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    version_id integer NOT NULL,
    profile jsonb,
    preferences jsonb,
    displayname character varying(255),
    username character varying(255),
    blocked_at timestamp with time zone,
    verified_at timestamp with time zone,
    domain character varying(255)
);


ALTER TABLE public.accounts_user OWNER TO t14;

--
-- Name: accounts_user_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.accounts_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.accounts_user_id_seq OWNER TO t14;

--
-- Name: accounts_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.accounts_user_id_seq OWNED BY public.accounts_user.id;


--
-- Name: accounts_user_login_information; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.accounts_user_login_information (
    user_id integer NOT NULL,
    current_login_at timestamp with time zone,
    current_login_ip character varying(50),
    last_login_at timestamp with time zone,
    last_login_ip character varying(50),
    login_count integer
);


ALTER TABLE public.accounts_user_login_information OWNER TO t14;

--
-- Name: accounts_user_session_activity; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.accounts_user_session_activity (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    sid_s character varying(255) NOT NULL,
    user_id integer,
    browser character varying(80),
    browser_version character varying(30),
    country character varying(3),
    device character varying(80),
    ip character varying(80),
    os character varying(80)
);


ALTER TABLE public.accounts_user_session_activity OWNER TO t14;

--
-- Name: accounts_useridentity; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.accounts_useridentity (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id character varying(255) NOT NULL,
    method character varying(255) NOT NULL,
    id_user integer NOT NULL
);


ALTER TABLE public.accounts_useridentity OWNER TO t14;

--
-- Name: accounts_userrole; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.accounts_userrole (
    user_id integer,
    role_id character varying(80)
);


ALTER TABLE public.accounts_userrole OWNER TO t14;

--
-- Name: affiliation_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.affiliation_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    pid character varying(255)
);


ALTER TABLE public.affiliation_metadata OWNER TO t14;

--
-- Name: alembic_version; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.alembic_version (
    version_num character varying(32) NOT NULL
);


ALTER TABLE public.alembic_version OWNER TO t14;

--
-- Name: audit_logs_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.audit_logs_metadata (
    id uuid NOT NULL,
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    action character varying(255) NOT NULL,
    resource_type character varying(255) NOT NULL,
    user_id character varying(255) NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL
);


ALTER TABLE public.audit_logs_metadata OWNER TO t14;

--
-- Name: award_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.award_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    pid character varying(255)
);


ALTER TABLE public.award_metadata OWNER TO t14;

--
-- Name: banners; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.banners (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id integer NOT NULL,
    message text NOT NULL,
    url_path character varying(255),
    category character varying(20) NOT NULL,
    start_datetime timestamp with time zone NOT NULL,
    end_datetime timestamp with time zone,
    active boolean NOT NULL
);


ALTER TABLE public.banners OWNER TO t14;

--
-- Name: banners_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.banners_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.banners_id_seq OWNER TO t14;

--
-- Name: banners_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.banners_id_seq OWNED BY public.banners.id;


--
-- Name: checks_config; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.checks_config (
    id uuid NOT NULL,
    community_id uuid,
    check_id character varying(255) NOT NULL,
    params jsonb NOT NULL,
    severity character(1) NOT NULL,
    enabled boolean NOT NULL,
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL
);


ALTER TABLE public.checks_config OWNER TO t14;

--
-- Name: checks_run; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.checks_run (
    id uuid NOT NULL,
    config_id uuid NOT NULL,
    record_id uuid NOT NULL,
    is_draft boolean NOT NULL,
    revision_id integer NOT NULL,
    start_time timestamp with time zone,
    end_time timestamp with time zone,
    status character(1) NOT NULL,
    state jsonb NOT NULL,
    result jsonb NOT NULL,
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL
);


ALTER TABLE public.checks_run OWNER TO t14;

--
-- Name: collections_collection; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.collections_collection (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id integer NOT NULL,
    slug character varying(255) NOT NULL,
    path text NOT NULL,
    tree_id integer NOT NULL,
    title character varying(255) NOT NULL,
    query text NOT NULL,
    "order" integer,
    depth integer NOT NULL,
    num_records integer NOT NULL
);


ALTER TABLE public.collections_collection OWNER TO t14;

--
-- Name: collections_collection_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.collections_collection_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.collections_collection_id_seq OWNER TO t14;

--
-- Name: collections_collection_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.collections_collection_id_seq OWNED BY public.collections_collection.id;


--
-- Name: collections_collection_tree; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.collections_collection_tree (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id integer NOT NULL,
    namespace_id uuid,
    title character varying(255) NOT NULL,
    "order" integer,
    slug character varying(255) NOT NULL
);


ALTER TABLE public.collections_collection_tree OWNER TO t14;

--
-- Name: collections_collection_tree_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.collections_collection_tree_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.collections_collection_tree_id_seq OWNER TO t14;

--
-- Name: collections_collection_tree_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.collections_collection_tree_id_seq OWNED BY public.collections_collection_tree.id;


--
-- Name: communities_archivedinvitations; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.communities_archivedinvitations (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    id uuid NOT NULL,
    role character varying(50) NOT NULL,
    visible boolean NOT NULL,
    active boolean NOT NULL,
    community_id uuid NOT NULL,
    user_id integer,
    group_id character varying(80),
    request_id uuid,
    group_notification_enabled boolean
);


ALTER TABLE public.communities_archivedinvitations OWNER TO t14;

--
-- Name: communities_featured; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.communities_featured (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id integer NOT NULL,
    community_id uuid NOT NULL,
    start_date timestamp with time zone NOT NULL
);


ALTER TABLE public.communities_featured OWNER TO t14;

--
-- Name: communities_featured_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.communities_featured_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.communities_featured_id_seq OWNER TO t14;

--
-- Name: communities_featured_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.communities_featured_id_seq OWNED BY public.communities_featured.id;


--
-- Name: communities_files; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.communities_files (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    key text NOT NULL,
    record_id uuid NOT NULL,
    object_version_id uuid
);


ALTER TABLE public.communities_files OWNER TO t14;

--
-- Name: communities_members; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.communities_members (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    id uuid NOT NULL,
    community_id uuid NOT NULL,
    user_id integer,
    role character varying(50) NOT NULL,
    active boolean NOT NULL,
    visible boolean NOT NULL,
    group_id character varying(80),
    request_id uuid,
    group_notification_enabled boolean
);


ALTER TABLE public.communities_members OWNER TO t14;

--
-- Name: communities_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.communities_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    bucket_id uuid,
    slug character varying(255),
    deletion_status character varying(1) NOT NULL
);


ALTER TABLE public.communities_metadata OWNER TO t14;

--
-- Name: files_bucket; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.files_bucket (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    default_location integer NOT NULL,
    default_storage_class character varying(1) NOT NULL,
    size bigint NOT NULL,
    quota_size bigint,
    max_file_size bigint,
    locked boolean NOT NULL,
    deleted boolean NOT NULL
);


ALTER TABLE public.files_bucket OWNER TO t14;

--
-- Name: files_buckettags; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.files_buckettags (
    bucket_id uuid NOT NULL,
    key character varying(255) NOT NULL,
    value text NOT NULL
);


ALTER TABLE public.files_buckettags OWNER TO t14;

--
-- Name: files_files; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.files_files (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    uri text,
    storage_class character varying(1),
    size bigint,
    checksum character varying(255),
    readable boolean NOT NULL,
    writable boolean NOT NULL,
    last_check_at timestamp with time zone,
    last_check boolean
);


ALTER TABLE public.files_files OWNER TO t14;

--
-- Name: files_location; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.files_location (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id integer NOT NULL,
    name character varying(20) NOT NULL,
    uri character varying(255) NOT NULL,
    "default" boolean NOT NULL
);


ALTER TABLE public.files_location OWNER TO t14;

--
-- Name: files_location_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.files_location_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.files_location_id_seq OWNER TO t14;

--
-- Name: files_location_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.files_location_id_seq OWNED BY public.files_location.id;


--
-- Name: files_multipartobject; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.files_multipartobject (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    upload_id uuid NOT NULL,
    bucket_id uuid,
    key text,
    file_id uuid NOT NULL,
    chunk_size integer,
    size bigint,
    completed boolean NOT NULL
);


ALTER TABLE public.files_multipartobject OWNER TO t14;

--
-- Name: files_multipartobject_part; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.files_multipartobject_part (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    upload_id uuid NOT NULL,
    part_number integer NOT NULL,
    checksum character varying(255)
);


ALTER TABLE public.files_multipartobject_part OWNER TO t14;

--
-- Name: files_object; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.files_object (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    bucket_id uuid NOT NULL,
    key text NOT NULL,
    version_id uuid NOT NULL,
    file_id uuid,
    _mimetype character varying(255),
    is_head boolean NOT NULL
);


ALTER TABLE public.files_object OWNER TO t14;

--
-- Name: files_objecttags; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.files_objecttags (
    version_id uuid NOT NULL,
    key character varying(255) NOT NULL,
    value text NOT NULL
);


ALTER TABLE public.files_objecttags OWNER TO t14;

--
-- Name: funder_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.funder_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    pid character varying(255)
);


ALTER TABLE public.funder_metadata OWNER TO t14;

--
-- Name: jobs_job; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.jobs_job (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    active boolean NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    task character varying(255),
    default_queue character varying(64),
    schedule jsonb,
    run_args jsonb,
    notifications jsonb
);


ALTER TABLE public.jobs_job OWNER TO t14;

--
-- Name: jobs_run; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.jobs_run (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    job_id uuid,
    started_by_id integer,
    started_at timestamp with time zone,
    finished_at timestamp with time zone,
    task_id uuid,
    status character varying(1) NOT NULL,
    message text,
    title text,
    args jsonb,
    queue character varying(64) NOT NULL,
    parent_run_id uuid,
    total_subtasks integer DEFAULT 0 NOT NULL,
    completed_subtasks integer DEFAULT 0 NOT NULL,
    failed_subtasks integer DEFAULT 0 NOT NULL,
    errored_entries integer DEFAULT 0 NOT NULL,
    total_entries integer DEFAULT 0 NOT NULL,
    inserted_entries integer DEFAULT 0 NOT NULL,
    updated_entries integer DEFAULT 0 NOT NULL,
    subtasks_closed boolean DEFAULT false NOT NULL
);


ALTER TABLE public.jobs_run OWNER TO t14;

--
-- Name: name_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.name_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    pid character varying(255),
    internal_id character varying(255)
);


ALTER TABLE public.name_metadata OWNER TO t14;

--
-- Name: oaiserver_set; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.oaiserver_set (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id integer NOT NULL,
    spec character varying(255) NOT NULL,
    name character varying(255),
    description text,
    search_pattern text,
    system_created boolean DEFAULT false NOT NULL
);


ALTER TABLE public.oaiserver_set OWNER TO t14;

--
-- Name: oaiserver_set_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.oaiserver_set_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.oaiserver_set_id_seq OWNER TO t14;

--
-- Name: oaiserver_set_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.oaiserver_set_id_seq OWNED BY public.oaiserver_set.id;


--
-- Name: oauth2server_client; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.oauth2server_client (
    name character varying(40),
    description text,
    website text,
    user_id integer,
    client_id character varying(255) NOT NULL,
    client_secret character varying(255) NOT NULL,
    is_confidential boolean,
    is_internal boolean,
    _redirect_uris text,
    _default_scopes text
);


ALTER TABLE public.oauth2server_client OWNER TO t14;

--
-- Name: oauth2server_token; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.oauth2server_token (
    id integer NOT NULL,
    client_id character varying(255) NOT NULL,
    user_id integer,
    token_type character varying(255),
    access_token character varying,
    refresh_token character varying,
    expires timestamp with time zone,
    _scopes text,
    is_personal boolean,
    is_internal boolean
);


ALTER TABLE public.oauth2server_token OWNER TO t14;

--
-- Name: oauth2server_token_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.oauth2server_token_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.oauth2server_token_id_seq OWNER TO t14;

--
-- Name: oauth2server_token_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.oauth2server_token_id_seq OWNED BY public.oauth2server_token.id;


--
-- Name: oauthclient_remoteaccount; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.oauthclient_remoteaccount (
    id integer NOT NULL,
    user_id integer NOT NULL,
    client_id character varying(255) NOT NULL,
    extra_data jsonb NOT NULL,
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL
);


ALTER TABLE public.oauthclient_remoteaccount OWNER TO t14;

--
-- Name: oauthclient_remoteaccount_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.oauthclient_remoteaccount_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.oauthclient_remoteaccount_id_seq OWNER TO t14;

--
-- Name: oauthclient_remoteaccount_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.oauthclient_remoteaccount_id_seq OWNED BY public.oauthclient_remoteaccount.id;


--
-- Name: oauthclient_remotetoken; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.oauthclient_remotetoken (
    id_remote_account integer NOT NULL,
    token_type character varying(40) NOT NULL,
    access_token character varying NOT NULL,
    secret text NOT NULL,
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    refresh_token character varying,
    expires timestamp with time zone
);


ALTER TABLE public.oauthclient_remotetoken OWNER TO t14;

--
-- Name: pages_page; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.pages_page (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id integer NOT NULL,
    url character varying(100) NOT NULL,
    title character varying(200) NOT NULL,
    content text NOT NULL,
    description character varying(200) NOT NULL,
    template_name character varying(70) NOT NULL,
    lang character(2) DEFAULT 'en'::bpchar NOT NULL
);


ALTER TABLE public.pages_page OWNER TO t14;

--
-- Name: pages_page_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.pages_page_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pages_page_id_seq OWNER TO t14;

--
-- Name: pages_page_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.pages_page_id_seq OWNED BY public.pages_page.id;


--
-- Name: pages_page_version; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.pages_page_version (
    created timestamp with time zone,
    updated timestamp with time zone,
    id integer NOT NULL,
    url character varying(100),
    title character varying(200),
    content text,
    description character varying(200),
    template_name character varying(70),
    transaction_id bigint NOT NULL,
    end_transaction_id bigint,
    operation_type smallint NOT NULL,
    lang character(2) DEFAULT 'en'::bpchar
);


ALTER TABLE public.pages_page_version OWNER TO t14;

--
-- Name: pages_pagelist; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.pages_pagelist (
    id integer NOT NULL,
    list_id integer NOT NULL,
    page_id integer NOT NULL,
    "order" integer NOT NULL
);


ALTER TABLE public.pages_pagelist OWNER TO t14;

--
-- Name: pages_pagelist_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.pages_pagelist_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pages_pagelist_id_seq OWNER TO t14;

--
-- Name: pages_pagelist_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.pages_pagelist_id_seq OWNED BY public.pages_pagelist.id;


--
-- Name: pages_pagelist_version; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.pages_pagelist_version (
    id integer NOT NULL,
    list_id integer,
    page_id integer,
    "order" integer,
    transaction_id bigint NOT NULL,
    end_transaction_id bigint,
    operation_type smallint NOT NULL
);


ALTER TABLE public.pages_pagelist_version OWNER TO t14;

--
-- Name: pidstore_pid; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.pidstore_pid (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id integer NOT NULL,
    pid_type character varying(6) NOT NULL,
    pid_value character varying(255) NOT NULL,
    pid_provider character varying(8),
    status character(1) NOT NULL,
    object_type character varying(3),
    object_uuid uuid
);


ALTER TABLE public.pidstore_pid OWNER TO t14;

--
-- Name: pidstore_pid_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.pidstore_pid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pidstore_pid_id_seq OWNER TO t14;

--
-- Name: pidstore_pid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.pidstore_pid_id_seq OWNED BY public.pidstore_pid.id;


--
-- Name: pidstore_recid; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.pidstore_recid (
    recid bigint NOT NULL
);


ALTER TABLE public.pidstore_recid OWNER TO t14;

--
-- Name: pidstore_recid_recid_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.pidstore_recid_recid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pidstore_recid_recid_seq OWNER TO t14;

--
-- Name: pidstore_recid_recid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.pidstore_recid_recid_seq OWNED BY public.pidstore_recid.recid;


--
-- Name: pidstore_redirect; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.pidstore_redirect (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    pid_id integer NOT NULL
);


ALTER TABLE public.pidstore_redirect OWNER TO t14;

--
-- Name: rdm_drafts_files; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_drafts_files (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    key text NOT NULL,
    record_id uuid NOT NULL,
    object_version_id uuid
);


ALTER TABLE public.rdm_drafts_files OWNER TO t14;

--
-- Name: rdm_drafts_media_files; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_drafts_media_files (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    key text NOT NULL,
    record_id uuid NOT NULL,
    object_version_id uuid
);


ALTER TABLE public.rdm_drafts_media_files OWNER TO t14;

--
-- Name: rdm_drafts_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_drafts_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    fork_version_id integer,
    expires_at timestamp with time zone,
    bucket_id uuid,
    parent_id uuid,
    index integer,
    media_bucket_id uuid
);


ALTER TABLE public.rdm_drafts_metadata OWNER TO t14;

--
-- Name: rdm_parents_community; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_parents_community (
    community_id uuid NOT NULL,
    record_id uuid NOT NULL,
    request_id uuid
);


ALTER TABLE public.rdm_parents_community OWNER TO t14;

--
-- Name: rdm_parents_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_parents_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL
);


ALTER TABLE public.rdm_parents_metadata OWNER TO t14;

--
-- Name: rdm_records_access_request_tokens; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_records_access_request_tokens (
    id uuid NOT NULL,
    token character varying(512) NOT NULL,
    created timestamp with time zone NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    email character varying(255) NOT NULL,
    full_name character varying(255) NOT NULL,
    message text NOT NULL,
    record_pid character varying(255) NOT NULL,
    consent_to_share_personal_data character varying(255) NOT NULL
);


ALTER TABLE public.rdm_records_access_request_tokens OWNER TO t14;

--
-- Name: rdm_records_files; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_records_files (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    key text NOT NULL,
    record_id uuid NOT NULL,
    object_version_id uuid
);


ALTER TABLE public.rdm_records_files OWNER TO t14;

--
-- Name: rdm_records_files_version; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_records_files_version (
    created timestamp with time zone,
    updated timestamp with time zone,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer,
    key text,
    record_id uuid,
    object_version_id uuid,
    transaction_id bigint NOT NULL,
    end_transaction_id bigint,
    operation_type smallint NOT NULL
);


ALTER TABLE public.rdm_records_files_version OWNER TO t14;

--
-- Name: rdm_records_media_files; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_records_media_files (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    key text NOT NULL,
    record_id uuid NOT NULL,
    object_version_id uuid
);


ALTER TABLE public.rdm_records_media_files OWNER TO t14;

--
-- Name: rdm_records_media_files_version; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_records_media_files_version (
    created timestamp with time zone,
    updated timestamp with time zone,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer,
    key text,
    record_id uuid,
    object_version_id uuid,
    transaction_id bigint NOT NULL,
    end_transaction_id bigint,
    operation_type smallint NOT NULL
);


ALTER TABLE public.rdm_records_media_files_version OWNER TO t14;

--
-- Name: rdm_records_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_records_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    bucket_id uuid,
    parent_id uuid,
    index integer,
    media_bucket_id uuid,
    deletion_status character varying(1) NOT NULL
);


ALTER TABLE public.rdm_records_metadata OWNER TO t14;

--
-- Name: rdm_records_metadata_version; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_records_metadata_version (
    created timestamp with time zone,
    updated timestamp with time zone,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer,
    bucket_id uuid,
    transaction_id bigint NOT NULL,
    end_transaction_id bigint,
    operation_type smallint NOT NULL,
    parent_id uuid,
    index integer,
    media_bucket_id uuid,
    deletion_status character varying(1)
);


ALTER TABLE public.rdm_records_metadata_version OWNER TO t14;

--
-- Name: rdm_records_quota; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_records_quota (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    user_id integer,
    quota_size bigint NOT NULL,
    max_file_size bigint NOT NULL,
    notes text NOT NULL,
    parent_id uuid
);


ALTER TABLE public.rdm_records_quota OWNER TO t14;

--
-- Name: rdm_records_secret_links; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_records_secret_links (
    id uuid NOT NULL,
    token text NOT NULL,
    created timestamp with time zone NOT NULL,
    expires_at timestamp with time zone,
    permission_level character varying NOT NULL,
    origin character varying(255) NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.rdm_records_secret_links OWNER TO t14;

--
-- Name: rdm_users_quota; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_users_quota (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    quota_size bigint NOT NULL,
    max_file_size bigint NOT NULL,
    notes text NOT NULL,
    user_id integer
);


ALTER TABLE public.rdm_users_quota OWNER TO t14;

--
-- Name: rdm_versions_state; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.rdm_versions_state (
    latest_index integer,
    parent_id uuid NOT NULL,
    latest_id uuid,
    next_draft_id uuid
);


ALTER TABLE public.rdm_versions_state OWNER TO t14;

--
-- Name: records_buckets; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.records_buckets (
    record_id uuid NOT NULL,
    bucket_id uuid NOT NULL
);


ALTER TABLE public.records_buckets OWNER TO t14;

--
-- Name: records_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.records_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL
);


ALTER TABLE public.records_metadata OWNER TO t14;

--
-- Name: records_metadata_version; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.records_metadata_version (
    created timestamp with time zone,
    updated timestamp with time zone,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer,
    transaction_id bigint NOT NULL,
    end_transaction_id bigint,
    operation_type smallint NOT NULL
);


ALTER TABLE public.records_metadata_version OWNER TO t14;

--
-- Name: request_events; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.request_events (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    type character varying(1) NOT NULL,
    request_id uuid
);


ALTER TABLE public.request_events OWNER TO t14;

--
-- Name: request_files; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.request_files (
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    key text NOT NULL,
    record_id uuid NOT NULL,
    object_version_id uuid
);


ALTER TABLE public.request_files OWNER TO t14;

--
-- Name: request_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.request_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL,
    id uuid NOT NULL,
    number character varying(50),
    expires_at timestamp with time zone,
    bucket_id uuid
);


ALTER TABLE public.request_metadata OWNER TO t14;

--
-- Name: request_number_seq; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.request_number_seq (
    value bigint NOT NULL
);


ALTER TABLE public.request_number_seq OWNER TO t14;

--
-- Name: request_number_seq_value_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.request_number_seq_value_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.request_number_seq_value_seq OWNER TO t14;

--
-- Name: request_number_seq_value_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: t14
--

ALTER SEQUENCE public.request_number_seq_value_seq OWNED BY public.request_number_seq.value;


--
-- Name: subject_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.subject_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL
);


ALTER TABLE public.subject_metadata OWNER TO t14;

--
-- Name: transaction; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.transaction (
    id bigint NOT NULL,
    remote_addr character varying(50),
    issued_at timestamp without time zone,
    user_id integer
);


ALTER TABLE public.transaction OWNER TO t14;

--
-- Name: transaction_id_seq; Type: SEQUENCE; Schema: public; Owner: t14
--

CREATE SEQUENCE public.transaction_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.transaction_id_seq OWNER TO t14;

--
-- Name: vocabularies_metadata; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.vocabularies_metadata (
    created timestamp with time zone NOT NULL,
    updated timestamp with time zone NOT NULL,
    id uuid NOT NULL,
    "json" jsonb,
    version_id integer NOT NULL
);


ALTER TABLE public.vocabularies_metadata OWNER TO t14;

--
-- Name: vocabularies_schemes; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.vocabularies_schemes (
    id character varying(255) NOT NULL,
    parent_id character varying(255) NOT NULL,
    name character varying(255),
    uri character varying(255)
);


ALTER TABLE public.vocabularies_schemes OWNER TO t14;

--
-- Name: vocabularies_types; Type: TABLE; Schema: public; Owner: t14
--

CREATE TABLE public.vocabularies_types (
    id character varying(255) NOT NULL,
    pid_type character varying(255)
);


ALTER TABLE public.vocabularies_types OWNER TO t14;

--
-- Name: access_actionsroles id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionsroles ALTER COLUMN id SET DEFAULT nextval('public.access_actionsroles_id_seq'::regclass);


--
-- Name: access_actionssystemroles id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionssystemroles ALTER COLUMN id SET DEFAULT nextval('public.access_actionssystemroles_id_seq'::regclass);


--
-- Name: access_actionsusers id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionsusers ALTER COLUMN id SET DEFAULT nextval('public.access_actionsusers_id_seq'::regclass);


--
-- Name: accounts_domain_category id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domain_category ALTER COLUMN id SET DEFAULT nextval('public.accounts_domain_category_id_seq'::regclass);


--
-- Name: accounts_domain_org id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domain_org ALTER COLUMN id SET DEFAULT nextval('public.accounts_domain_org_id_seq'::regclass);


--
-- Name: accounts_domains id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domains ALTER COLUMN id SET DEFAULT nextval('public.accounts_domains_id_seq'::regclass);


--
-- Name: accounts_user id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_user ALTER COLUMN id SET DEFAULT nextval('public.accounts_user_id_seq'::regclass);


--
-- Name: banners id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.banners ALTER COLUMN id SET DEFAULT nextval('public.banners_id_seq'::regclass);


--
-- Name: collections_collection id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.collections_collection ALTER COLUMN id SET DEFAULT nextval('public.collections_collection_id_seq'::regclass);


--
-- Name: collections_collection_tree id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.collections_collection_tree ALTER COLUMN id SET DEFAULT nextval('public.collections_collection_tree_id_seq'::regclass);


--
-- Name: communities_featured id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_featured ALTER COLUMN id SET DEFAULT nextval('public.communities_featured_id_seq'::regclass);


--
-- Name: files_location id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_location ALTER COLUMN id SET DEFAULT nextval('public.files_location_id_seq'::regclass);


--
-- Name: oaiserver_set id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oaiserver_set ALTER COLUMN id SET DEFAULT nextval('public.oaiserver_set_id_seq'::regclass);


--
-- Name: oauth2server_token id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauth2server_token ALTER COLUMN id SET DEFAULT nextval('public.oauth2server_token_id_seq'::regclass);


--
-- Name: oauthclient_remoteaccount id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauthclient_remoteaccount ALTER COLUMN id SET DEFAULT nextval('public.oauthclient_remoteaccount_id_seq'::regclass);


--
-- Name: pages_page id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pages_page ALTER COLUMN id SET DEFAULT nextval('public.pages_page_id_seq'::regclass);


--
-- Name: pages_pagelist id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pages_pagelist ALTER COLUMN id SET DEFAULT nextval('public.pages_pagelist_id_seq'::regclass);


--
-- Name: pidstore_pid id; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pidstore_pid ALTER COLUMN id SET DEFAULT nextval('public.pidstore_pid_id_seq'::regclass);


--
-- Name: pidstore_recid recid; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pidstore_recid ALTER COLUMN recid SET DEFAULT nextval('public.pidstore_recid_recid_seq'::regclass);


--
-- Name: request_number_seq value; Type: DEFAULT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.request_number_seq ALTER COLUMN value SET DEFAULT nextval('public.request_number_seq_value_seq'::regclass);


--
-- Data for Name: access_actionsroles; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.access_actionsroles (id, action, exclude, argument, role_id) FROM stdin;
\.


--
-- Data for Name: access_actionssystemroles; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.access_actionssystemroles (id, action, exclude, argument, role_name) FROM stdin;
\.


--
-- Data for Name: access_actionsusers; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.access_actionsusers (id, action, exclude, argument, user_id) FROM stdin;
\.


--
-- Data for Name: accounts_domain_category; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.accounts_domain_category (id, label) FROM stdin;
\.


--
-- Data for Name: accounts_domain_org; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.accounts_domain_org (id, pid, name, "json", parent_id) FROM stdin;
\.


--
-- Data for Name: accounts_domains; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.accounts_domains (created, updated, id, domain, tld, status, flagged, flagged_source, org_id, category, num_users, num_active, num_inactive, num_confirmed, num_verified, num_blocked) FROM stdin;
\.


--
-- Data for Name: accounts_role; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.accounts_role (id, name, description, created, updated, version_id, is_managed) FROM stdin;
\.


--
-- Data for Name: accounts_user; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.accounts_user (id, email, password, active, confirmed_at, created, updated, version_id, profile, preferences, displayname, username, blocked_at, verified_at, domain) FROM stdin;
\.


--
-- Data for Name: accounts_user_login_information; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.accounts_user_login_information (user_id, current_login_at, current_login_ip, last_login_at, last_login_ip, login_count) FROM stdin;
\.


--
-- Data for Name: accounts_user_session_activity; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.accounts_user_session_activity (created, updated, sid_s, user_id, browser, browser_version, country, device, ip, os) FROM stdin;
\.


--
-- Data for Name: accounts_useridentity; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.accounts_useridentity (created, updated, id, method, id_user) FROM stdin;
\.


--
-- Data for Name: accounts_userrole; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.accounts_userrole (user_id, role_id) FROM stdin;
\.


--
-- Data for Name: affiliation_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.affiliation_metadata (created, updated, id, "json", version_id, pid) FROM stdin;
\.


--
-- Data for Name: alembic_version; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.alembic_version (version_num) FROM stdin;
41157f1933d6
f9843093f686
1777139066
1777225247
3bfaeb3d8eff
3d7f57a61d67
4a5d5b4d4c2f
3ca07f2ee12b
734dbec0f3f8
d00af88aac94
1777209602
23e196599f9f
f9b1e3f7d3b1
08e4a71525b6
42fa8d3bbc0c
edf0c0907f40
66db9c49c699
08a5708005b7
1780576627
1764848648
\.


--
-- Data for Name: audit_logs_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.audit_logs_metadata (id, created, updated, action, resource_type, user_id, "json", version_id) FROM stdin;
\.


--
-- Data for Name: award_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.award_metadata (created, updated, id, "json", version_id, pid) FROM stdin;
\.


--
-- Data for Name: banners; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.banners (created, updated, id, message, url_path, category, start_datetime, end_datetime, active) FROM stdin;
\.


--
-- Data for Name: checks_config; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.checks_config (id, community_id, check_id, params, severity, enabled, created, updated) FROM stdin;
\.


--
-- Data for Name: checks_run; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.checks_run (id, config_id, record_id, is_draft, revision_id, start_time, end_time, status, state, result, created, updated) FROM stdin;
\.


--
-- Data for Name: collections_collection; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.collections_collection (created, updated, id, slug, path, tree_id, title, query, "order", depth, num_records) FROM stdin;
\.


--
-- Data for Name: collections_collection_tree; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.collections_collection_tree (created, updated, id, namespace_id, title, "order", slug) FROM stdin;
\.


--
-- Data for Name: communities_archivedinvitations; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.communities_archivedinvitations (created, updated, "json", version_id, id, role, visible, active, community_id, user_id, group_id, request_id, group_notification_enabled) FROM stdin;
\.


--
-- Data for Name: communities_featured; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.communities_featured (created, updated, id, community_id, start_date) FROM stdin;
\.


--
-- Data for Name: communities_files; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.communities_files (created, updated, id, "json", version_id, key, record_id, object_version_id) FROM stdin;
\.


--
-- Data for Name: communities_members; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.communities_members (created, updated, "json", version_id, id, community_id, user_id, role, active, visible, group_id, request_id, group_notification_enabled) FROM stdin;
\.


--
-- Data for Name: communities_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.communities_metadata (created, updated, id, "json", version_id, bucket_id, slug, deletion_status) FROM stdin;
\.


--
-- Data for Name: files_bucket; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.files_bucket (created, updated, id, default_location, default_storage_class, size, quota_size, max_file_size, locked, deleted) FROM stdin;
\.


--
-- Data for Name: files_buckettags; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.files_buckettags (bucket_id, key, value) FROM stdin;
\.


--
-- Data for Name: files_files; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.files_files (created, updated, id, uri, storage_class, size, checksum, readable, writable, last_check_at, last_check) FROM stdin;
\.


--
-- Data for Name: files_location; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.files_location (created, updated, id, name, uri, "default") FROM stdin;
\.


--
-- Data for Name: files_multipartobject; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.files_multipartobject (created, updated, upload_id, bucket_id, key, file_id, chunk_size, size, completed) FROM stdin;
\.


--
-- Data for Name: files_multipartobject_part; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.files_multipartobject_part (created, updated, upload_id, part_number, checksum) FROM stdin;
\.


--
-- Data for Name: files_object; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.files_object (created, updated, bucket_id, key, version_id, file_id, _mimetype, is_head) FROM stdin;
\.


--
-- Data for Name: files_objecttags; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.files_objecttags (version_id, key, value) FROM stdin;
\.


--
-- Data for Name: funder_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.funder_metadata (created, updated, id, "json", version_id, pid) FROM stdin;
\.


--
-- Data for Name: jobs_job; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.jobs_job (created, updated, id, active, title, description, task, default_queue, schedule, run_args, notifications) FROM stdin;
\.


--
-- Data for Name: jobs_run; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.jobs_run (created, updated, id, job_id, started_by_id, started_at, finished_at, task_id, status, message, title, args, queue, parent_run_id, total_subtasks, completed_subtasks, failed_subtasks, errored_entries, total_entries, inserted_entries, updated_entries, subtasks_closed) FROM stdin;
\.


--
-- Data for Name: name_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.name_metadata (created, updated, id, "json", version_id, pid, internal_id) FROM stdin;
\.


--
-- Data for Name: oaiserver_set; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.oaiserver_set (created, updated, id, spec, name, description, search_pattern, system_created) FROM stdin;
\.


--
-- Data for Name: oauth2server_client; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.oauth2server_client (name, description, website, user_id, client_id, client_secret, is_confidential, is_internal, _redirect_uris, _default_scopes) FROM stdin;
\.


--
-- Data for Name: oauth2server_token; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.oauth2server_token (id, client_id, user_id, token_type, access_token, refresh_token, expires, _scopes, is_personal, is_internal) FROM stdin;
\.


--
-- Data for Name: oauthclient_remoteaccount; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.oauthclient_remoteaccount (id, user_id, client_id, extra_data, created, updated) FROM stdin;
\.


--
-- Data for Name: oauthclient_remotetoken; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.oauthclient_remotetoken (id_remote_account, token_type, access_token, secret, created, updated, refresh_token, expires) FROM stdin;
\.


--
-- Data for Name: pages_page; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.pages_page (created, updated, id, url, title, content, description, template_name, lang) FROM stdin;
\.


--
-- Data for Name: pages_page_version; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.pages_page_version (created, updated, id, url, title, content, description, template_name, transaction_id, end_transaction_id, operation_type, lang) FROM stdin;
\.


--
-- Data for Name: pages_pagelist; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.pages_pagelist (id, list_id, page_id, "order") FROM stdin;
\.


--
-- Data for Name: pages_pagelist_version; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.pages_pagelist_version (id, list_id, page_id, "order", transaction_id, end_transaction_id, operation_type) FROM stdin;
\.


--
-- Data for Name: pidstore_pid; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.pidstore_pid (created, updated, id, pid_type, pid_value, pid_provider, status, object_type, object_uuid) FROM stdin;
\.


--
-- Data for Name: pidstore_recid; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.pidstore_recid (recid) FROM stdin;
\.


--
-- Data for Name: pidstore_redirect; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.pidstore_redirect (created, updated, id, pid_id) FROM stdin;
\.


--
-- Data for Name: rdm_drafts_files; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_drafts_files (created, updated, id, "json", version_id, key, record_id, object_version_id) FROM stdin;
\.


--
-- Data for Name: rdm_drafts_media_files; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_drafts_media_files (created, updated, id, "json", version_id, key, record_id, object_version_id) FROM stdin;
\.


--
-- Data for Name: rdm_drafts_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_drafts_metadata (created, updated, id, "json", version_id, fork_version_id, expires_at, bucket_id, parent_id, index, media_bucket_id) FROM stdin;
\.


--
-- Data for Name: rdm_parents_community; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_parents_community (community_id, record_id, request_id) FROM stdin;
\.


--
-- Data for Name: rdm_parents_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_parents_metadata (created, updated, id, "json", version_id) FROM stdin;
\.


--
-- Data for Name: rdm_records_access_request_tokens; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_records_access_request_tokens (id, token, created, expires_at, email, full_name, message, record_pid, consent_to_share_personal_data) FROM stdin;
\.


--
-- Data for Name: rdm_records_files; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_records_files (created, updated, id, "json", version_id, key, record_id, object_version_id) FROM stdin;
\.


--
-- Data for Name: rdm_records_files_version; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_records_files_version (created, updated, id, "json", version_id, key, record_id, object_version_id, transaction_id, end_transaction_id, operation_type) FROM stdin;
\.


--
-- Data for Name: rdm_records_media_files; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_records_media_files (created, updated, id, "json", version_id, key, record_id, object_version_id) FROM stdin;
\.


--
-- Data for Name: rdm_records_media_files_version; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_records_media_files_version (created, updated, id, "json", version_id, key, record_id, object_version_id, transaction_id, end_transaction_id, operation_type) FROM stdin;
\.


--
-- Data for Name: rdm_records_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_records_metadata (created, updated, id, "json", version_id, bucket_id, parent_id, index, media_bucket_id, deletion_status) FROM stdin;
\.


--
-- Data for Name: rdm_records_metadata_version; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_records_metadata_version (created, updated, id, "json", version_id, bucket_id, transaction_id, end_transaction_id, operation_type, parent_id, index, media_bucket_id, deletion_status) FROM stdin;
\.


--
-- Data for Name: rdm_records_quota; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_records_quota (created, updated, id, user_id, quota_size, max_file_size, notes, parent_id) FROM stdin;
\.


--
-- Data for Name: rdm_records_secret_links; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_records_secret_links (id, token, created, expires_at, permission_level, origin, description) FROM stdin;
\.


--
-- Data for Name: rdm_users_quota; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_users_quota (created, updated, id, quota_size, max_file_size, notes, user_id) FROM stdin;
\.


--
-- Data for Name: rdm_versions_state; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.rdm_versions_state (latest_index, parent_id, latest_id, next_draft_id) FROM stdin;
\.


--
-- Data for Name: records_buckets; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.records_buckets (record_id, bucket_id) FROM stdin;
\.


--
-- Data for Name: records_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.records_metadata (created, updated, id, "json", version_id) FROM stdin;
\.


--
-- Data for Name: records_metadata_version; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.records_metadata_version (created, updated, id, "json", version_id, transaction_id, end_transaction_id, operation_type) FROM stdin;
\.


--
-- Data for Name: request_events; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.request_events (created, updated, id, "json", version_id, type, request_id) FROM stdin;
\.


--
-- Data for Name: request_files; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.request_files (id, "json", version_id, created, updated, key, record_id, object_version_id) FROM stdin;
\.


--
-- Data for Name: request_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.request_metadata (created, updated, "json", version_id, id, number, expires_at, bucket_id) FROM stdin;
\.


--
-- Data for Name: request_number_seq; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.request_number_seq (value) FROM stdin;
\.


--
-- Data for Name: subject_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.subject_metadata (created, updated, id, "json", version_id) FROM stdin;
\.


--
-- Data for Name: transaction; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.transaction (id, remote_addr, issued_at, user_id) FROM stdin;
\.


--
-- Data for Name: vocabularies_metadata; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.vocabularies_metadata (created, updated, id, "json", version_id) FROM stdin;
\.


--
-- Data for Name: vocabularies_schemes; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.vocabularies_schemes (id, parent_id, name, uri) FROM stdin;
\.


--
-- Data for Name: vocabularies_types; Type: TABLE DATA; Schema: public; Owner: t14
--

COPY public.vocabularies_types (id, pid_type) FROM stdin;
\.


--
-- Name: access_actionsroles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.access_actionsroles_id_seq', 1, false);


--
-- Name: access_actionssystemroles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.access_actionssystemroles_id_seq', 1, false);


--
-- Name: access_actionsusers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.access_actionsusers_id_seq', 1, false);


--
-- Name: accounts_domain_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.accounts_domain_category_id_seq', 1, false);


--
-- Name: accounts_domain_org_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.accounts_domain_org_id_seq', 1, false);


--
-- Name: accounts_domains_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.accounts_domains_id_seq', 1, false);


--
-- Name: accounts_role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.accounts_role_id_seq', 1, false);


--
-- Name: accounts_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.accounts_user_id_seq', 1, false);


--
-- Name: banners_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.banners_id_seq', 1, false);


--
-- Name: collections_collection_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.collections_collection_id_seq', 1, false);


--
-- Name: collections_collection_tree_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.collections_collection_tree_id_seq', 1, false);


--
-- Name: communities_featured_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.communities_featured_id_seq', 1, false);


--
-- Name: files_location_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.files_location_id_seq', 1, false);


--
-- Name: oaiserver_set_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.oaiserver_set_id_seq', 1, false);


--
-- Name: oauth2server_token_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.oauth2server_token_id_seq', 1, false);


--
-- Name: oauthclient_remoteaccount_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.oauthclient_remoteaccount_id_seq', 1, false);


--
-- Name: pages_page_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.pages_page_id_seq', 1, false);


--
-- Name: pages_pagelist_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.pages_pagelist_id_seq', 1, false);


--
-- Name: pidstore_pid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.pidstore_pid_id_seq', 1, false);


--
-- Name: pidstore_recid_recid_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.pidstore_recid_recid_seq', 1, false);


--
-- Name: request_number_seq_value_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.request_number_seq_value_seq', 1, false);


--
-- Name: transaction_id_seq; Type: SEQUENCE SET; Schema: public; Owner: t14
--

SELECT pg_catalog.setval('public.transaction_id_seq', 1, false);


--
-- Name: access_actionsroles access_actionsroles_unique; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionsroles
    ADD CONSTRAINT access_actionsroles_unique UNIQUE (action, exclude, argument, role_id);


--
-- Name: access_actionssystemroles access_actionssystemroles_unique; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionssystemroles
    ADD CONSTRAINT access_actionssystemroles_unique UNIQUE (action, exclude, argument, role_name);


--
-- Name: access_actionsusers access_actionsusers_unique; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionsusers
    ADD CONSTRAINT access_actionsusers_unique UNIQUE (action, exclude, argument, user_id);


--
-- Name: alembic_version alembic_version_pkc; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);


--
-- Name: access_actionsroles pk_access_actionsroles; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionsroles
    ADD CONSTRAINT pk_access_actionsroles PRIMARY KEY (id);


--
-- Name: access_actionssystemroles pk_access_actionssystemroles; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionssystemroles
    ADD CONSTRAINT pk_access_actionssystemroles PRIMARY KEY (id);


--
-- Name: access_actionsusers pk_access_actionsusers; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionsusers
    ADD CONSTRAINT pk_access_actionsusers PRIMARY KEY (id);


--
-- Name: accounts_domain_category pk_accounts_domain_category; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domain_category
    ADD CONSTRAINT pk_accounts_domain_category PRIMARY KEY (id);


--
-- Name: accounts_domain_org pk_accounts_domain_org; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domain_org
    ADD CONSTRAINT pk_accounts_domain_org PRIMARY KEY (id);


--
-- Name: accounts_domains pk_accounts_domains; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domains
    ADD CONSTRAINT pk_accounts_domains PRIMARY KEY (id);


--
-- Name: accounts_role pk_accounts_role; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_role
    ADD CONSTRAINT pk_accounts_role PRIMARY KEY (id);


--
-- Name: accounts_user pk_accounts_user; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_user
    ADD CONSTRAINT pk_accounts_user PRIMARY KEY (id);


--
-- Name: accounts_user_login_information pk_accounts_user_login_information; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_user_login_information
    ADD CONSTRAINT pk_accounts_user_login_information PRIMARY KEY (user_id);


--
-- Name: accounts_user_session_activity pk_accounts_user_session_activity; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_user_session_activity
    ADD CONSTRAINT pk_accounts_user_session_activity PRIMARY KEY (sid_s);


--
-- Name: accounts_useridentity pk_accounts_useridentity; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_useridentity
    ADD CONSTRAINT pk_accounts_useridentity PRIMARY KEY (id, method);


--
-- Name: affiliation_metadata pk_affiliation_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.affiliation_metadata
    ADD CONSTRAINT pk_affiliation_metadata PRIMARY KEY (id);


--
-- Name: audit_logs_metadata pk_audit_logs_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.audit_logs_metadata
    ADD CONSTRAINT pk_audit_logs_metadata PRIMARY KEY (id);


--
-- Name: award_metadata pk_award_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.award_metadata
    ADD CONSTRAINT pk_award_metadata PRIMARY KEY (id);


--
-- Name: banners pk_banners; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.banners
    ADD CONSTRAINT pk_banners PRIMARY KEY (id);


--
-- Name: checks_config pk_checks_config; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.checks_config
    ADD CONSTRAINT pk_checks_config PRIMARY KEY (id);


--
-- Name: checks_run pk_checks_run; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.checks_run
    ADD CONSTRAINT pk_checks_run PRIMARY KEY (id);


--
-- Name: collections_collection pk_collections_collection; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.collections_collection
    ADD CONSTRAINT pk_collections_collection PRIMARY KEY (id);


--
-- Name: collections_collection_tree pk_collections_collection_tree; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.collections_collection_tree
    ADD CONSTRAINT pk_collections_collection_tree PRIMARY KEY (id);


--
-- Name: communities_archivedinvitations pk_communities_archivedinvitations; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_archivedinvitations
    ADD CONSTRAINT pk_communities_archivedinvitations PRIMARY KEY (id);


--
-- Name: communities_featured pk_communities_featured; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_featured
    ADD CONSTRAINT pk_communities_featured PRIMARY KEY (id);


--
-- Name: communities_files pk_communities_files; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_files
    ADD CONSTRAINT pk_communities_files PRIMARY KEY (id);


--
-- Name: communities_members pk_communities_members; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_members
    ADD CONSTRAINT pk_communities_members PRIMARY KEY (id);


--
-- Name: communities_metadata pk_communities_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_metadata
    ADD CONSTRAINT pk_communities_metadata PRIMARY KEY (id);


--
-- Name: files_bucket pk_files_bucket; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_bucket
    ADD CONSTRAINT pk_files_bucket PRIMARY KEY (id);


--
-- Name: files_buckettags pk_files_buckettags; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_buckettags
    ADD CONSTRAINT pk_files_buckettags PRIMARY KEY (bucket_id, key);


--
-- Name: files_files pk_files_files; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_files
    ADD CONSTRAINT pk_files_files PRIMARY KEY (id);


--
-- Name: files_location pk_files_location; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_location
    ADD CONSTRAINT pk_files_location PRIMARY KEY (id);


--
-- Name: files_multipartobject pk_files_multipartobject; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_multipartobject
    ADD CONSTRAINT pk_files_multipartobject PRIMARY KEY (upload_id);


--
-- Name: files_multipartobject_part pk_files_multipartobject_part; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_multipartobject_part
    ADD CONSTRAINT pk_files_multipartobject_part PRIMARY KEY (upload_id, part_number);


--
-- Name: files_object pk_files_object; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_object
    ADD CONSTRAINT pk_files_object PRIMARY KEY (version_id);


--
-- Name: files_objecttags pk_files_objecttags; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_objecttags
    ADD CONSTRAINT pk_files_objecttags PRIMARY KEY (version_id, key);


--
-- Name: funder_metadata pk_funder_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.funder_metadata
    ADD CONSTRAINT pk_funder_metadata PRIMARY KEY (id);


--
-- Name: jobs_job pk_job; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.jobs_job
    ADD CONSTRAINT pk_job PRIMARY KEY (id);


--
-- Name: name_metadata pk_name_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.name_metadata
    ADD CONSTRAINT pk_name_metadata PRIMARY KEY (id);


--
-- Name: oaiserver_set pk_oaiserver_set; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oaiserver_set
    ADD CONSTRAINT pk_oaiserver_set PRIMARY KEY (id);


--
-- Name: oauth2server_client pk_oauth2server_client; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauth2server_client
    ADD CONSTRAINT pk_oauth2server_client PRIMARY KEY (client_id);


--
-- Name: oauth2server_token pk_oauth2server_token; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauth2server_token
    ADD CONSTRAINT pk_oauth2server_token PRIMARY KEY (id);


--
-- Name: oauthclient_remoteaccount pk_oauthclient_remoteaccount; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauthclient_remoteaccount
    ADD CONSTRAINT pk_oauthclient_remoteaccount PRIMARY KEY (id);


--
-- Name: oauthclient_remotetoken pk_oauthclient_remotetoken; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauthclient_remotetoken
    ADD CONSTRAINT pk_oauthclient_remotetoken PRIMARY KEY (id_remote_account, token_type);


--
-- Name: pages_page pk_pages_page; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pages_page
    ADD CONSTRAINT pk_pages_page PRIMARY KEY (id);


--
-- Name: pages_page_version pk_pages_page_version; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pages_page_version
    ADD CONSTRAINT pk_pages_page_version PRIMARY KEY (id, transaction_id);


--
-- Name: pages_pagelist pk_pages_pagelist; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pages_pagelist
    ADD CONSTRAINT pk_pages_pagelist PRIMARY KEY (id);


--
-- Name: pages_pagelist_version pk_pages_pagelist_version; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pages_pagelist_version
    ADD CONSTRAINT pk_pages_pagelist_version PRIMARY KEY (id, transaction_id);


--
-- Name: pidstore_pid pk_pidstore_pid; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pidstore_pid
    ADD CONSTRAINT pk_pidstore_pid PRIMARY KEY (id);


--
-- Name: pidstore_recid pk_pidstore_recid; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pidstore_recid
    ADD CONSTRAINT pk_pidstore_recid PRIMARY KEY (recid);


--
-- Name: pidstore_redirect pk_pidstore_redirect; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pidstore_redirect
    ADD CONSTRAINT pk_pidstore_redirect PRIMARY KEY (id);


--
-- Name: rdm_drafts_files pk_rdm_drafts_files; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_drafts_files
    ADD CONSTRAINT pk_rdm_drafts_files PRIMARY KEY (id);


--
-- Name: rdm_drafts_media_files pk_rdm_drafts_media_files; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_drafts_media_files
    ADD CONSTRAINT pk_rdm_drafts_media_files PRIMARY KEY (id);


--
-- Name: rdm_drafts_metadata pk_rdm_drafts_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_drafts_metadata
    ADD CONSTRAINT pk_rdm_drafts_metadata PRIMARY KEY (id);


--
-- Name: rdm_parents_community pk_rdm_parents_community; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_parents_community
    ADD CONSTRAINT pk_rdm_parents_community PRIMARY KEY (community_id, record_id);


--
-- Name: rdm_parents_metadata pk_rdm_parents_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_parents_metadata
    ADD CONSTRAINT pk_rdm_parents_metadata PRIMARY KEY (id);


--
-- Name: rdm_records_access_request_tokens pk_rdm_records_access_request_tokens; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_access_request_tokens
    ADD CONSTRAINT pk_rdm_records_access_request_tokens PRIMARY KEY (id);


--
-- Name: rdm_records_files pk_rdm_records_files; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_files
    ADD CONSTRAINT pk_rdm_records_files PRIMARY KEY (id);


--
-- Name: rdm_records_files_version pk_rdm_records_files_version; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_files_version
    ADD CONSTRAINT pk_rdm_records_files_version PRIMARY KEY (id, transaction_id);


--
-- Name: rdm_records_media_files pk_rdm_records_media_files; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_media_files
    ADD CONSTRAINT pk_rdm_records_media_files PRIMARY KEY (id);


--
-- Name: rdm_records_media_files_version pk_rdm_records_media_files_version; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_media_files_version
    ADD CONSTRAINT pk_rdm_records_media_files_version PRIMARY KEY (id, transaction_id);


--
-- Name: rdm_records_metadata pk_rdm_records_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_metadata
    ADD CONSTRAINT pk_rdm_records_metadata PRIMARY KEY (id);


--
-- Name: rdm_records_metadata_version pk_rdm_records_metadata_version; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_metadata_version
    ADD CONSTRAINT pk_rdm_records_metadata_version PRIMARY KEY (id, transaction_id);


--
-- Name: rdm_records_quota pk_rdm_records_quota; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_quota
    ADD CONSTRAINT pk_rdm_records_quota PRIMARY KEY (id);


--
-- Name: rdm_records_secret_links pk_rdm_records_secret_links; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_secret_links
    ADD CONSTRAINT pk_rdm_records_secret_links PRIMARY KEY (id);


--
-- Name: rdm_users_quota pk_rdm_users_quota; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_users_quota
    ADD CONSTRAINT pk_rdm_users_quota PRIMARY KEY (id);


--
-- Name: rdm_versions_state pk_rdm_versions_state; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_versions_state
    ADD CONSTRAINT pk_rdm_versions_state PRIMARY KEY (parent_id);


--
-- Name: records_buckets pk_records_buckets; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.records_buckets
    ADD CONSTRAINT pk_records_buckets PRIMARY KEY (record_id, bucket_id);


--
-- Name: records_metadata pk_records_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.records_metadata
    ADD CONSTRAINT pk_records_metadata PRIMARY KEY (id);


--
-- Name: records_metadata_version pk_records_metadata_version; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.records_metadata_version
    ADD CONSTRAINT pk_records_metadata_version PRIMARY KEY (id, transaction_id);


--
-- Name: request_events pk_request_events; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.request_events
    ADD CONSTRAINT pk_request_events PRIMARY KEY (id);


--
-- Name: request_files pk_request_files; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.request_files
    ADD CONSTRAINT pk_request_files PRIMARY KEY (id);


--
-- Name: request_metadata pk_request_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.request_metadata
    ADD CONSTRAINT pk_request_metadata PRIMARY KEY (id);


--
-- Name: request_number_seq pk_request_number_seq; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.request_number_seq
    ADD CONSTRAINT pk_request_number_seq PRIMARY KEY (value);


--
-- Name: jobs_run pk_run; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.jobs_run
    ADD CONSTRAINT pk_run PRIMARY KEY (id);


--
-- Name: subject_metadata pk_subject_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.subject_metadata
    ADD CONSTRAINT pk_subject_metadata PRIMARY KEY (id);


--
-- Name: transaction pk_transaction; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.transaction
    ADD CONSTRAINT pk_transaction PRIMARY KEY (id);


--
-- Name: vocabularies_metadata pk_vocabularies_metadata; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.vocabularies_metadata
    ADD CONSTRAINT pk_vocabularies_metadata PRIMARY KEY (id);


--
-- Name: vocabularies_schemes pk_vocabularies_schemes; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.vocabularies_schemes
    ADD CONSTRAINT pk_vocabularies_schemes PRIMARY KEY (id, parent_id);


--
-- Name: vocabularies_types pk_vocabularies_types; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.vocabularies_types
    ADD CONSTRAINT pk_vocabularies_types PRIMARY KEY (id);


--
-- Name: files_multipartobject uix_item; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_multipartobject
    ADD CONSTRAINT uix_item UNIQUE (upload_id, bucket_id, key);


--
-- Name: accounts_domain_org uq_accounts_domain_org_pid; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domain_org
    ADD CONSTRAINT uq_accounts_domain_org_pid UNIQUE (pid);


--
-- Name: accounts_domains uq_accounts_domains_domain; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domains
    ADD CONSTRAINT uq_accounts_domains_domain UNIQUE (domain);


--
-- Name: accounts_role uq_accounts_role_name; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_role
    ADD CONSTRAINT uq_accounts_role_name UNIQUE (name);


--
-- Name: accounts_user uq_accounts_user_email; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_user
    ADD CONSTRAINT uq_accounts_user_email UNIQUE (email);


--
-- Name: accounts_user uq_accounts_user_username; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_user
    ADD CONSTRAINT uq_accounts_user_username UNIQUE (username);


--
-- Name: affiliation_metadata uq_affiliation_metadata_pid; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.affiliation_metadata
    ADD CONSTRAINT uq_affiliation_metadata_pid UNIQUE (pid);


--
-- Name: award_metadata uq_award_metadata_pid; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.award_metadata
    ADD CONSTRAINT uq_award_metadata_pid UNIQUE (pid);


--
-- Name: collections_collection uq_collections_collection_slug_tree_id; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.collections_collection
    ADD CONSTRAINT uq_collections_collection_slug_tree_id UNIQUE (slug, tree_id);


--
-- Name: collections_collection_tree uq_collections_collection_tree_slug_namespace_id; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.collections_collection_tree
    ADD CONSTRAINT uq_collections_collection_tree_slug_namespace_id UNIQUE (slug, namespace_id);


--
-- Name: communities_archivedinvitations uq_communities_archivedinvitations_request_id; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_archivedinvitations
    ADD CONSTRAINT uq_communities_archivedinvitations_request_id UNIQUE (request_id);


--
-- Name: communities_members uq_communities_members_request_id; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_members
    ADD CONSTRAINT uq_communities_members_request_id UNIQUE (request_id);


--
-- Name: communities_metadata uq_communities_metadata_slug; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_metadata
    ADD CONSTRAINT uq_communities_metadata_slug UNIQUE (slug);


--
-- Name: files_files uq_files_files_uri; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_files
    ADD CONSTRAINT uq_files_files_uri UNIQUE (uri);


--
-- Name: files_location uq_files_location_name; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_location
    ADD CONSTRAINT uq_files_location_name UNIQUE (name);


--
-- Name: files_object uq_files_object_bucket_id; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_object
    ADD CONSTRAINT uq_files_object_bucket_id UNIQUE (bucket_id, version_id, key);


--
-- Name: funder_metadata uq_funder_metadata_pid; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.funder_metadata
    ADD CONSTRAINT uq_funder_metadata_pid UNIQUE (pid);


--
-- Name: name_metadata uq_name_metadata_pid; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.name_metadata
    ADD CONSTRAINT uq_name_metadata_pid UNIQUE (pid);


--
-- Name: oaiserver_set uq_oaiserver_set_spec; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oaiserver_set
    ADD CONSTRAINT uq_oaiserver_set_spec UNIQUE (spec);


--
-- Name: oauthclient_remoteaccount uq_oauthclient_remoteaccount_user_id; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauthclient_remoteaccount
    ADD CONSTRAINT uq_oauthclient_remoteaccount_user_id UNIQUE (user_id, client_id);


--
-- Name: pages_page uq_pages_page_url_lang; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pages_page
    ADD CONSTRAINT uq_pages_page_url_lang UNIQUE (url, lang);


--
-- Name: rdm_records_quota uq_rdm_records_quota_parent_id; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_quota
    ADD CONSTRAINT uq_rdm_records_quota_parent_id UNIQUE (parent_id);


--
-- Name: rdm_users_quota uq_rdm_users_quota_user_id; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_users_quota
    ADD CONSTRAINT uq_rdm_users_quota_user_id UNIQUE (user_id);


--
-- Name: vocabularies_types uq_vocabularies_types_pid_type; Type: CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.vocabularies_types
    ADD CONSTRAINT uq_vocabularies_types_pid_type UNIQUE (pid_type);


--
-- Name: accounts_useridentity_id_user_method; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX accounts_useridentity_id_user_method ON public.accounts_useridentity USING btree (id_user, method);


--
-- Name: idx_checks_run_config_id_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX idx_checks_run_config_id_record_id ON public.checks_run USING btree (config_id, record_id);


--
-- Name: idx_object; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX idx_object ON public.pidstore_pid USING btree (object_type, object_uuid);


--
-- Name: idx_status; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX idx_status ON public.pidstore_pid USING btree (status);


--
-- Name: ix_access_actionsroles_action; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_access_actionsroles_action ON public.access_actionsroles USING btree (action);


--
-- Name: ix_access_actionsroles_argument; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_access_actionsroles_argument ON public.access_actionsroles USING btree (argument);


--
-- Name: ix_access_actionsroles_role_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_access_actionsroles_role_id ON public.access_actionsroles USING btree (role_id);


--
-- Name: ix_access_actionssystemroles_action; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_access_actionssystemroles_action ON public.access_actionssystemroles USING btree (action);


--
-- Name: ix_access_actionssystemroles_argument; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_access_actionssystemroles_argument ON public.access_actionssystemroles USING btree (argument);


--
-- Name: ix_access_actionssystemroles_role_name; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_access_actionssystemroles_role_name ON public.access_actionssystemroles USING btree (role_name);


--
-- Name: ix_access_actionsusers_action; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_access_actionsusers_action ON public.access_actionsusers USING btree (action);


--
-- Name: ix_access_actionsusers_argument; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_access_actionsusers_argument ON public.access_actionsusers USING btree (argument);


--
-- Name: ix_access_actionsusers_user_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_access_actionsusers_user_id ON public.access_actionsusers USING btree (user_id);


--
-- Name: ix_checks_run_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_checks_run_record_id ON public.checks_run USING btree (record_id);


--
-- Name: ix_collections_collection_path; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_collections_collection_path ON public.collections_collection USING btree (path);


--
-- Name: ix_collections_collection_tree_namespace_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_collections_collection_tree_namespace_id ON public.collections_collection_tree USING btree (namespace_id);


--
-- Name: ix_communities_archivedinvitations_active; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_communities_archivedinvitations_active ON public.communities_archivedinvitations USING btree (active);


--
-- Name: ix_communities_files_object_version_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_communities_files_object_version_id ON public.communities_files USING btree (object_version_id);


--
-- Name: ix_communities_files_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_communities_files_record_id ON public.communities_files USING btree (record_id);


--
-- Name: ix_communities_members_active; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_communities_members_active ON public.communities_members USING btree (active);


--
-- Name: ix_communities_metadata_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_communities_metadata_bucket_id ON public.communities_metadata USING btree (bucket_id);


--
-- Name: ix_community_group; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX ix_community_group ON public.communities_members USING btree (community_id, group_id);


--
-- Name: ix_community_user; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX ix_community_user ON public.communities_members USING btree (community_id, user_id);


--
-- Name: ix_files_buckettags_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_files_buckettags_bucket_id ON public.files_buckettags USING btree (bucket_id);


--
-- Name: ix_files_multipartobject_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_files_multipartobject_bucket_id ON public.files_multipartobject USING btree (bucket_id);


--
-- Name: ix_files_object__mimetype; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_files_object__mimetype ON public.files_object USING btree (_mimetype);


--
-- Name: ix_files_object_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_files_object_bucket_id ON public.files_object USING btree (bucket_id);


--
-- Name: ix_files_objecttags_version_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_files_objecttags_version_id ON public.files_objecttags USING btree (version_id);


--
-- Name: ix_jobs_run_parent_run_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_jobs_run_parent_run_id ON public.jobs_run USING btree (parent_run_id);


--
-- Name: ix_name_metadata_internal_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_name_metadata_internal_id ON public.name_metadata USING btree (internal_id);


--
-- Name: ix_oaiserver_set_name; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_oaiserver_set_name ON public.oaiserver_set USING btree (name);


--
-- Name: ix_oauth2server_client_client_secret; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX ix_oauth2server_client_client_secret ON public.oauth2server_client USING btree (client_secret);


--
-- Name: ix_oauth2server_client_user_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_oauth2server_client_user_id ON public.oauth2server_client USING btree (user_id);


--
-- Name: ix_oauth2server_token_access_token; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX ix_oauth2server_token_access_token ON public.oauth2server_token USING btree (access_token);


--
-- Name: ix_oauth2server_token_client_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_oauth2server_token_client_id ON public.oauth2server_token USING btree (client_id);


--
-- Name: ix_oauth2server_token_refresh_token; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX ix_oauth2server_token_refresh_token ON public.oauth2server_token USING btree (refresh_token);


--
-- Name: ix_oauth2server_token_user_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_oauth2server_token_user_id ON public.oauth2server_token USING btree (user_id);


--
-- Name: ix_pages_page_version_end_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_pages_page_version_end_transaction_id ON public.pages_page_version USING btree (end_transaction_id);


--
-- Name: ix_pages_page_version_operation_type; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_pages_page_version_operation_type ON public.pages_page_version USING btree (operation_type);


--
-- Name: ix_pages_page_version_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_pages_page_version_transaction_id ON public.pages_page_version USING btree (transaction_id);


--
-- Name: ix_pages_pagelist_version_end_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_pages_pagelist_version_end_transaction_id ON public.pages_pagelist_version USING btree (end_transaction_id);


--
-- Name: ix_pages_pagelist_version_operation_type; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_pages_pagelist_version_operation_type ON public.pages_pagelist_version USING btree (operation_type);


--
-- Name: ix_pages_pagelist_version_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_pages_pagelist_version_transaction_id ON public.pages_pagelist_version USING btree (transaction_id);


--
-- Name: ix_rdm_drafts_files_object_version_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_drafts_files_object_version_id ON public.rdm_drafts_files USING btree (object_version_id);


--
-- Name: ix_rdm_drafts_files_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_drafts_files_record_id ON public.rdm_drafts_files USING btree (record_id);


--
-- Name: ix_rdm_drafts_media_files_object_version_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_drafts_media_files_object_version_id ON public.rdm_drafts_media_files USING btree (object_version_id);


--
-- Name: ix_rdm_drafts_media_files_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_drafts_media_files_record_id ON public.rdm_drafts_media_files USING btree (record_id);


--
-- Name: ix_rdm_drafts_metadata_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_drafts_metadata_bucket_id ON public.rdm_drafts_metadata USING btree (bucket_id);


--
-- Name: ix_rdm_drafts_metadata_media_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_drafts_metadata_media_bucket_id ON public.rdm_drafts_metadata USING btree (media_bucket_id);


--
-- Name: ix_rdm_parents_community_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_parents_community_record_id ON public.rdm_parents_community USING btree (record_id);


--
-- Name: ix_rdm_records_access_request_tokens_created; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_access_request_tokens_created ON public.rdm_records_access_request_tokens USING btree (created);


--
-- Name: ix_rdm_records_files_object_version_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_files_object_version_id ON public.rdm_records_files USING btree (object_version_id);


--
-- Name: ix_rdm_records_files_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_files_record_id ON public.rdm_records_files USING btree (record_id);


--
-- Name: ix_rdm_records_files_version_end_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_files_version_end_transaction_id ON public.rdm_records_files_version USING btree (end_transaction_id);


--
-- Name: ix_rdm_records_files_version_object_version_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_files_version_object_version_id ON public.rdm_records_files_version USING btree (object_version_id);


--
-- Name: ix_rdm_records_files_version_operation_type; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_files_version_operation_type ON public.rdm_records_files_version USING btree (operation_type);


--
-- Name: ix_rdm_records_files_version_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_files_version_record_id ON public.rdm_records_files_version USING btree (record_id);


--
-- Name: ix_rdm_records_files_version_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_files_version_transaction_id ON public.rdm_records_files_version USING btree (transaction_id);


--
-- Name: ix_rdm_records_media_files_object_version_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_media_files_object_version_id ON public.rdm_records_media_files USING btree (object_version_id);


--
-- Name: ix_rdm_records_media_files_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_media_files_record_id ON public.rdm_records_media_files USING btree (record_id);


--
-- Name: ix_rdm_records_media_files_version_end_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_media_files_version_end_transaction_id ON public.rdm_records_media_files_version USING btree (end_transaction_id);


--
-- Name: ix_rdm_records_media_files_version_object_version_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_media_files_version_object_version_id ON public.rdm_records_media_files_version USING btree (object_version_id);


--
-- Name: ix_rdm_records_media_files_version_operation_type; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_media_files_version_operation_type ON public.rdm_records_media_files_version USING btree (operation_type);


--
-- Name: ix_rdm_records_media_files_version_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_media_files_version_record_id ON public.rdm_records_media_files_version USING btree (record_id);


--
-- Name: ix_rdm_records_media_files_version_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_media_files_version_transaction_id ON public.rdm_records_media_files_version USING btree (transaction_id);


--
-- Name: ix_rdm_records_metadata_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_metadata_bucket_id ON public.rdm_records_metadata USING btree (bucket_id);


--
-- Name: ix_rdm_records_metadata_media_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_metadata_media_bucket_id ON public.rdm_records_metadata USING btree (media_bucket_id);


--
-- Name: ix_rdm_records_metadata_version_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_metadata_version_bucket_id ON public.rdm_records_metadata_version USING btree (bucket_id);


--
-- Name: ix_rdm_records_metadata_version_end_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_metadata_version_end_transaction_id ON public.rdm_records_metadata_version USING btree (end_transaction_id);


--
-- Name: ix_rdm_records_metadata_version_media_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_metadata_version_media_bucket_id ON public.rdm_records_metadata_version USING btree (media_bucket_id);


--
-- Name: ix_rdm_records_metadata_version_operation_type; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_metadata_version_operation_type ON public.rdm_records_metadata_version USING btree (operation_type);


--
-- Name: ix_rdm_records_metadata_version_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_metadata_version_transaction_id ON public.rdm_records_metadata_version USING btree (transaction_id);


--
-- Name: ix_rdm_records_quota_user_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_quota_user_id ON public.rdm_records_quota USING btree (user_id);


--
-- Name: ix_rdm_records_secret_links_created; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_rdm_records_secret_links_created ON public.rdm_records_secret_links USING btree (created);


--
-- Name: ix_records_buckets_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_records_buckets_bucket_id ON public.records_buckets USING btree (bucket_id);


--
-- Name: ix_records_metadata_version_end_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_records_metadata_version_end_transaction_id ON public.records_metadata_version USING btree (end_transaction_id);


--
-- Name: ix_records_metadata_version_operation_type; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_records_metadata_version_operation_type ON public.records_metadata_version USING btree (operation_type);


--
-- Name: ix_records_metadata_version_transaction_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_records_metadata_version_transaction_id ON public.records_metadata_version USING btree (transaction_id);


--
-- Name: ix_request_events_request_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_request_events_request_id ON public.request_events USING btree (request_id);


--
-- Name: ix_request_files_object_version_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_request_files_object_version_id ON public.request_files USING btree (object_version_id);


--
-- Name: ix_request_files_record_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_request_files_record_id ON public.request_files USING btree (record_id);


--
-- Name: ix_request_metadata_bucket_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_request_metadata_bucket_id ON public.request_metadata USING btree (bucket_id);


--
-- Name: ix_request_metadata_number; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX ix_request_metadata_number ON public.request_metadata USING btree (number);


--
-- Name: ix_transaction_user_id; Type: INDEX; Schema: public; Owner: t14
--

CREATE INDEX ix_transaction_user_id ON public.transaction USING btree (user_id);


--
-- Name: uidx_communities_files_record_id_key; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX uidx_communities_files_record_id_key ON public.communities_files USING btree (record_id, key);


--
-- Name: uidx_rdm_drafts_files_record_id_key; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX uidx_rdm_drafts_files_record_id_key ON public.rdm_drafts_files USING btree (record_id, key);


--
-- Name: uidx_rdm_drafts_media_files_record_id_key; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX uidx_rdm_drafts_media_files_record_id_key ON public.rdm_drafts_media_files USING btree (record_id, key);


--
-- Name: uidx_rdm_records_files_record_id_key; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX uidx_rdm_records_files_record_id_key ON public.rdm_records_files USING btree (record_id, key);


--
-- Name: uidx_rdm_records_media_files_record_id_key; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX uidx_rdm_records_media_files_record_id_key ON public.rdm_records_media_files USING btree (record_id, key);


--
-- Name: uidx_request_files_record_id_key; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX uidx_request_files_record_id_key ON public.request_files USING btree (record_id, key);


--
-- Name: uidx_type_pid; Type: INDEX; Schema: public; Owner: t14
--

CREATE UNIQUE INDEX uidx_type_pid ON public.pidstore_pid USING btree (pid_type, pid_value);


--
-- Name: access_actionsroles fk_access_actionsroles_role_id_accounts_role; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionsroles
    ADD CONSTRAINT fk_access_actionsroles_role_id_accounts_role FOREIGN KEY (role_id) REFERENCES public.accounts_role(id) ON DELETE CASCADE;


--
-- Name: access_actionsusers fk_access_actionsusers_user_id_accounts_user; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.access_actionsusers
    ADD CONSTRAINT fk_access_actionsusers_user_id_accounts_user FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) ON DELETE CASCADE;


--
-- Name: accounts_domain_org fk_accounts_domain_org_parent_id_accounts_domain_org; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domain_org
    ADD CONSTRAINT fk_accounts_domain_org_parent_id_accounts_domain_org FOREIGN KEY (parent_id) REFERENCES public.accounts_domain_org(id);


--
-- Name: accounts_domains fk_accounts_domains_category_accounts_domain_category; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domains
    ADD CONSTRAINT fk_accounts_domains_category_accounts_domain_category FOREIGN KEY (category) REFERENCES public.accounts_domain_category(id);


--
-- Name: accounts_domains fk_accounts_domains_org_id_accounts_domain_org; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_domains
    ADD CONSTRAINT fk_accounts_domains_org_id_accounts_domain_org FOREIGN KEY (org_id) REFERENCES public.accounts_domain_org(id);


--
-- Name: accounts_user_login_information fk_accounts_login_information_user_id; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_user_login_information
    ADD CONSTRAINT fk_accounts_login_information_user_id FOREIGN KEY (user_id) REFERENCES public.accounts_user(id);


--
-- Name: accounts_user_session_activity fk_accounts_session_activity_user_id; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_user_session_activity
    ADD CONSTRAINT fk_accounts_session_activity_user_id FOREIGN KEY (user_id) REFERENCES public.accounts_user(id);


--
-- Name: accounts_useridentity fk_accounts_useridentity_id_user_accounts_user; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_useridentity
    ADD CONSTRAINT fk_accounts_useridentity_id_user_accounts_user FOREIGN KEY (id_user) REFERENCES public.accounts_user(id);


--
-- Name: accounts_userrole fk_accounts_userrole_role_id; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_userrole
    ADD CONSTRAINT fk_accounts_userrole_role_id FOREIGN KEY (role_id) REFERENCES public.accounts_role(id);


--
-- Name: accounts_userrole fk_accounts_userrole_user_id; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.accounts_userrole
    ADD CONSTRAINT fk_accounts_userrole_user_id FOREIGN KEY (user_id) REFERENCES public.accounts_user(id);


--
-- Name: checks_config fk_checks_config_community_id_communities_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.checks_config
    ADD CONSTRAINT fk_checks_config_community_id_communities_metadata FOREIGN KEY (community_id) REFERENCES public.communities_metadata(id);


--
-- Name: checks_run fk_checks_run_config_id_checks_config; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.checks_run
    ADD CONSTRAINT fk_checks_run_config_id_checks_config FOREIGN KEY (config_id) REFERENCES public.checks_config(id);


--
-- Name: collections_collection fk_collections_collection_tree_id_collections_collection_tree; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.collections_collection
    ADD CONSTRAINT fk_collections_collection_tree_id_collections_collection_tree FOREIGN KEY (tree_id) REFERENCES public.collections_collection_tree(id);


--
-- Name: communities_archivedinvitations fk_communities_archivedinvitations_community_id_communi_f209; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_archivedinvitations
    ADD CONSTRAINT fk_communities_archivedinvitations_community_id_communi_f209 FOREIGN KEY (community_id) REFERENCES public.communities_metadata(id) ON DELETE CASCADE;


--
-- Name: communities_archivedinvitations fk_communities_archivedinvitations_group_id_accounts_role; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_archivedinvitations
    ADD CONSTRAINT fk_communities_archivedinvitations_group_id_accounts_role FOREIGN KEY (group_id) REFERENCES public.accounts_role(id) ON DELETE RESTRICT;


--
-- Name: communities_archivedinvitations fk_communities_archivedinvitations_request_id_request_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_archivedinvitations
    ADD CONSTRAINT fk_communities_archivedinvitations_request_id_request_metadata FOREIGN KEY (request_id) REFERENCES public.request_metadata(id) ON DELETE SET NULL;


--
-- Name: communities_archivedinvitations fk_communities_archivedinvitations_user_id_accounts_user; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_archivedinvitations
    ADD CONSTRAINT fk_communities_archivedinvitations_user_id_accounts_user FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) ON DELETE RESTRICT;


--
-- Name: communities_featured fk_communities_featured_community_id_communities_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_featured
    ADD CONSTRAINT fk_communities_featured_community_id_communities_metadata FOREIGN KEY (community_id) REFERENCES public.communities_metadata(id);


--
-- Name: communities_files fk_communities_files_object_version_id_files_object; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_files
    ADD CONSTRAINT fk_communities_files_object_version_id_files_object FOREIGN KEY (object_version_id) REFERENCES public.files_object(version_id) ON DELETE RESTRICT;


--
-- Name: communities_files fk_communities_files_record_id_communities_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_files
    ADD CONSTRAINT fk_communities_files_record_id_communities_metadata FOREIGN KEY (record_id) REFERENCES public.communities_metadata(id) ON DELETE RESTRICT;


--
-- Name: communities_members fk_communities_members_community_id_communities_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_members
    ADD CONSTRAINT fk_communities_members_community_id_communities_metadata FOREIGN KEY (community_id) REFERENCES public.communities_metadata(id) ON DELETE CASCADE;


--
-- Name: communities_members fk_communities_members_group_id_accounts_role; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_members
    ADD CONSTRAINT fk_communities_members_group_id_accounts_role FOREIGN KEY (group_id) REFERENCES public.accounts_role(id) ON DELETE RESTRICT;


--
-- Name: communities_members fk_communities_members_request_id_request_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_members
    ADD CONSTRAINT fk_communities_members_request_id_request_metadata FOREIGN KEY (request_id) REFERENCES public.request_metadata(id) ON DELETE SET NULL;


--
-- Name: communities_members fk_communities_members_user_id_accounts_user; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_members
    ADD CONSTRAINT fk_communities_members_user_id_accounts_user FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) ON DELETE RESTRICT;


--
-- Name: communities_metadata fk_communities_metadata_bucket_id_files_bucket; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.communities_metadata
    ADD CONSTRAINT fk_communities_metadata_bucket_id_files_bucket FOREIGN KEY (bucket_id) REFERENCES public.files_bucket(id);


--
-- Name: files_bucket fk_files_bucket_default_location_files_location; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_bucket
    ADD CONSTRAINT fk_files_bucket_default_location_files_location FOREIGN KEY (default_location) REFERENCES public.files_location(id) ON DELETE RESTRICT;


--
-- Name: files_buckettags fk_files_buckettags_bucket_id_files_bucket; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_buckettags
    ADD CONSTRAINT fk_files_buckettags_bucket_id_files_bucket FOREIGN KEY (bucket_id) REFERENCES public.files_bucket(id) ON DELETE CASCADE;


--
-- Name: files_multipartobject fk_files_multipartobject_bucket_id_files_bucket; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_multipartobject
    ADD CONSTRAINT fk_files_multipartobject_bucket_id_files_bucket FOREIGN KEY (bucket_id) REFERENCES public.files_bucket(id) ON DELETE RESTRICT;


--
-- Name: files_multipartobject fk_files_multipartobject_file_id_files_files; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_multipartobject
    ADD CONSTRAINT fk_files_multipartobject_file_id_files_files FOREIGN KEY (file_id) REFERENCES public.files_files(id) ON DELETE RESTRICT;


--
-- Name: files_multipartobject_part fk_files_multipartobject_part_upload_id_files_multipartobject; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_multipartobject_part
    ADD CONSTRAINT fk_files_multipartobject_part_upload_id_files_multipartobject FOREIGN KEY (upload_id) REFERENCES public.files_multipartobject(upload_id) ON DELETE RESTRICT;


--
-- Name: files_object fk_files_object_bucket_id_files_bucket; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_object
    ADD CONSTRAINT fk_files_object_bucket_id_files_bucket FOREIGN KEY (bucket_id) REFERENCES public.files_bucket(id) ON DELETE RESTRICT;


--
-- Name: files_object fk_files_object_file_id_files_files; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_object
    ADD CONSTRAINT fk_files_object_file_id_files_files FOREIGN KEY (file_id) REFERENCES public.files_files(id) ON DELETE RESTRICT;


--
-- Name: files_objecttags fk_files_objecttags_version_id_files_object; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.files_objecttags
    ADD CONSTRAINT fk_files_objecttags_version_id_files_object FOREIGN KEY (version_id) REFERENCES public.files_object(version_id) ON DELETE CASCADE;


--
-- Name: jobs_run fk_jobs_run_job_id_jobs_job; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.jobs_run
    ADD CONSTRAINT fk_jobs_run_job_id_jobs_job FOREIGN KEY (job_id) REFERENCES public.jobs_job(id);


--
-- Name: jobs_run fk_jobs_run_parent_run_id_jobs_run; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.jobs_run
    ADD CONSTRAINT fk_jobs_run_parent_run_id_jobs_run FOREIGN KEY (parent_run_id) REFERENCES public.jobs_run(id);


--
-- Name: oauth2server_client fk_oauth2server_client_user_id_accounts_user; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauth2server_client
    ADD CONSTRAINT fk_oauth2server_client_user_id_accounts_user FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) ON DELETE CASCADE;


--
-- Name: oauth2server_token fk_oauth2server_token_client_id_oauth2server_client; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauth2server_token
    ADD CONSTRAINT fk_oauth2server_token_client_id_oauth2server_client FOREIGN KEY (client_id) REFERENCES public.oauth2server_client(client_id) ON DELETE CASCADE;


--
-- Name: oauth2server_token fk_oauth2server_token_user_id_accounts_user; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauth2server_token
    ADD CONSTRAINT fk_oauth2server_token_user_id_accounts_user FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) ON DELETE CASCADE;


--
-- Name: oauthclient_remotetoken fk_oauthclient_remote_token_remote_account; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauthclient_remotetoken
    ADD CONSTRAINT fk_oauthclient_remote_token_remote_account FOREIGN KEY (id_remote_account) REFERENCES public.oauthclient_remoteaccount(id);


--
-- Name: oauthclient_remoteaccount fk_oauthclient_remoteaccount_user_id_accounts_user; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.oauthclient_remoteaccount
    ADD CONSTRAINT fk_oauthclient_remoteaccount_user_id_accounts_user FOREIGN KEY (user_id) REFERENCES public.accounts_user(id);


--
-- Name: pages_pagelist fk_pages_pagelist_list_id_pages_page; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pages_pagelist
    ADD CONSTRAINT fk_pages_pagelist_list_id_pages_page FOREIGN KEY (list_id) REFERENCES public.pages_page(id);


--
-- Name: pages_pagelist fk_pages_pagelist_page_id_pages_page; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pages_pagelist
    ADD CONSTRAINT fk_pages_pagelist_page_id_pages_page FOREIGN KEY (page_id) REFERENCES public.pages_page(id);


--
-- Name: pidstore_redirect fk_pidstore_redirect_pid_id_pidstore_pid; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.pidstore_redirect
    ADD CONSTRAINT fk_pidstore_redirect_pid_id_pidstore_pid FOREIGN KEY (pid_id) REFERENCES public.pidstore_pid(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: rdm_drafts_files fk_rdm_drafts_files_object_version_id_files_object; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_drafts_files
    ADD CONSTRAINT fk_rdm_drafts_files_object_version_id_files_object FOREIGN KEY (object_version_id) REFERENCES public.files_object(version_id) ON DELETE RESTRICT;


--
-- Name: rdm_drafts_files fk_rdm_drafts_files_record_id_rdm_drafts_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_drafts_files
    ADD CONSTRAINT fk_rdm_drafts_files_record_id_rdm_drafts_metadata FOREIGN KEY (record_id) REFERENCES public.rdm_drafts_metadata(id) ON DELETE RESTRICT;


--
-- Name: rdm_drafts_media_files fk_rdm_drafts_media_files_object_version_id_files_object; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_drafts_media_files
    ADD CONSTRAINT fk_rdm_drafts_media_files_object_version_id_files_object FOREIGN KEY (object_version_id) REFERENCES public.files_object(version_id) ON DELETE RESTRICT;


--
-- Name: rdm_drafts_media_files fk_rdm_drafts_media_files_record_id_rdm_drafts_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_drafts_media_files
    ADD CONSTRAINT fk_rdm_drafts_media_files_record_id_rdm_drafts_metadata FOREIGN KEY (record_id) REFERENCES public.rdm_drafts_metadata(id) ON DELETE RESTRICT;


--
-- Name: rdm_drafts_metadata fk_rdm_drafts_metadata_bucket_id_files_bucket; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_drafts_metadata
    ADD CONSTRAINT fk_rdm_drafts_metadata_bucket_id_files_bucket FOREIGN KEY (bucket_id) REFERENCES public.files_bucket(id);


--
-- Name: rdm_drafts_metadata fk_rdm_drafts_metadata_media_bucket_id_files_bucket; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_drafts_metadata
    ADD CONSTRAINT fk_rdm_drafts_metadata_media_bucket_id_files_bucket FOREIGN KEY (media_bucket_id) REFERENCES public.files_bucket(id);


--
-- Name: rdm_drafts_metadata fk_rdm_drafts_metadata_parent_id_rdm_parents_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_drafts_metadata
    ADD CONSTRAINT fk_rdm_drafts_metadata_parent_id_rdm_parents_metadata FOREIGN KEY (parent_id) REFERENCES public.rdm_parents_metadata(id) ON DELETE RESTRICT;


--
-- Name: rdm_parents_community fk_rdm_parents_community_community_id_communities_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_parents_community
    ADD CONSTRAINT fk_rdm_parents_community_community_id_communities_metadata FOREIGN KEY (community_id) REFERENCES public.communities_metadata(id) ON DELETE CASCADE;


--
-- Name: rdm_parents_community fk_rdm_parents_community_record_id_rdm_parents_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_parents_community
    ADD CONSTRAINT fk_rdm_parents_community_record_id_rdm_parents_metadata FOREIGN KEY (record_id) REFERENCES public.rdm_parents_metadata(id) ON DELETE CASCADE;


--
-- Name: rdm_parents_community fk_rdm_parents_community_request_id_request_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_parents_community
    ADD CONSTRAINT fk_rdm_parents_community_request_id_request_metadata FOREIGN KEY (request_id) REFERENCES public.request_metadata(id) ON DELETE SET NULL;


--
-- Name: rdm_records_files fk_rdm_records_files_object_version_id_files_object; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_files
    ADD CONSTRAINT fk_rdm_records_files_object_version_id_files_object FOREIGN KEY (object_version_id) REFERENCES public.files_object(version_id) ON DELETE RESTRICT;


--
-- Name: rdm_records_files fk_rdm_records_files_record_id_rdm_records_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_files
    ADD CONSTRAINT fk_rdm_records_files_record_id_rdm_records_metadata FOREIGN KEY (record_id) REFERENCES public.rdm_records_metadata(id) ON DELETE RESTRICT;


--
-- Name: rdm_records_media_files fk_rdm_records_media_files_object_version_id_files_object; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_media_files
    ADD CONSTRAINT fk_rdm_records_media_files_object_version_id_files_object FOREIGN KEY (object_version_id) REFERENCES public.files_object(version_id) ON DELETE RESTRICT;


--
-- Name: rdm_records_media_files fk_rdm_records_media_files_record_id_rdm_records_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_media_files
    ADD CONSTRAINT fk_rdm_records_media_files_record_id_rdm_records_metadata FOREIGN KEY (record_id) REFERENCES public.rdm_records_metadata(id) ON DELETE RESTRICT;


--
-- Name: rdm_records_metadata fk_rdm_records_metadata_bucket_id_files_bucket; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_metadata
    ADD CONSTRAINT fk_rdm_records_metadata_bucket_id_files_bucket FOREIGN KEY (bucket_id) REFERENCES public.files_bucket(id);


--
-- Name: rdm_records_metadata fk_rdm_records_metadata_media_bucket_id_files_bucket; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_metadata
    ADD CONSTRAINT fk_rdm_records_metadata_media_bucket_id_files_bucket FOREIGN KEY (media_bucket_id) REFERENCES public.files_bucket(id);


--
-- Name: rdm_records_metadata fk_rdm_records_metadata_parent_id_rdm_parents_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_metadata
    ADD CONSTRAINT fk_rdm_records_metadata_parent_id_rdm_parents_metadata FOREIGN KEY (parent_id) REFERENCES public.rdm_parents_metadata(id) ON DELETE RESTRICT;


--
-- Name: rdm_records_quota fk_rdm_records_quota_parent_id_rdm_parents_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_records_quota
    ADD CONSTRAINT fk_rdm_records_quota_parent_id_rdm_parents_metadata FOREIGN KEY (parent_id) REFERENCES public.rdm_parents_metadata(id) ON DELETE CASCADE;


--
-- Name: rdm_users_quota fk_rdm_users_quota_user_id_accounts_user; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_users_quota
    ADD CONSTRAINT fk_rdm_users_quota_user_id_accounts_user FOREIGN KEY (user_id) REFERENCES public.accounts_user(id) ON DELETE CASCADE;


--
-- Name: rdm_versions_state fk_rdm_versions_state_latest_id_rdm_records_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_versions_state
    ADD CONSTRAINT fk_rdm_versions_state_latest_id_rdm_records_metadata FOREIGN KEY (latest_id) REFERENCES public.rdm_records_metadata(id);


--
-- Name: rdm_versions_state fk_rdm_versions_state_next_draft_id_rdm_drafts_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_versions_state
    ADD CONSTRAINT fk_rdm_versions_state_next_draft_id_rdm_drafts_metadata FOREIGN KEY (next_draft_id) REFERENCES public.rdm_drafts_metadata(id);


--
-- Name: rdm_versions_state fk_rdm_versions_state_parent_id_rdm_parents_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.rdm_versions_state
    ADD CONSTRAINT fk_rdm_versions_state_parent_id_rdm_parents_metadata FOREIGN KEY (parent_id) REFERENCES public.rdm_parents_metadata(id) ON DELETE CASCADE;


--
-- Name: records_buckets fk_records_buckets_bucket_id_files_bucket; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.records_buckets
    ADD CONSTRAINT fk_records_buckets_bucket_id_files_bucket FOREIGN KEY (bucket_id) REFERENCES public.files_bucket(id);


--
-- Name: records_buckets fk_records_buckets_record_id_records_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.records_buckets
    ADD CONSTRAINT fk_records_buckets_record_id_records_metadata FOREIGN KEY (record_id) REFERENCES public.records_metadata(id);


--
-- Name: request_events fk_request_events_request_id_request_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.request_events
    ADD CONSTRAINT fk_request_events_request_id_request_metadata FOREIGN KEY (request_id) REFERENCES public.request_metadata(id) ON DELETE CASCADE;


--
-- Name: request_files fk_request_files_object_version_id_files_object; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.request_files
    ADD CONSTRAINT fk_request_files_object_version_id_files_object FOREIGN KEY (object_version_id) REFERENCES public.files_object(version_id) ON DELETE RESTRICT;


--
-- Name: request_files fk_request_files_record_id_request_metadata; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.request_files
    ADD CONSTRAINT fk_request_files_record_id_request_metadata FOREIGN KEY (record_id) REFERENCES public.request_metadata(id) ON DELETE RESTRICT;


--
-- Name: request_metadata fk_request_metadata_bucket_id_files_bucket; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.request_metadata
    ADD CONSTRAINT fk_request_metadata_bucket_id_files_bucket FOREIGN KEY (bucket_id) REFERENCES public.files_bucket(id) ON DELETE RESTRICT;


--
-- Name: jobs_run fk_run_started_by_id_accounts_user; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.jobs_run
    ADD CONSTRAINT fk_run_started_by_id_accounts_user FOREIGN KEY (started_by_id) REFERENCES public.accounts_user(id);


--
-- Name: transaction fk_transaction_user_id_accounts_user; Type: FK CONSTRAINT; Schema: public; Owner: t14
--

ALTER TABLE ONLY public.transaction
    ADD CONSTRAINT fk_transaction_user_id_accounts_user FOREIGN KEY (user_id) REFERENCES public.accounts_user(id);


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;


--
-- PostgreSQL database dump complete
--

\unrestrict XXRk9erzm2ekHIqCTyVt28hwTj2HYbWoyqAIKbHmxHqORyhBjMgYRDTZWor482U

