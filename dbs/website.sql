--
-- PostgreSQL database dump
--

\restrict inPMxn6j2c3XwpUDkGWikbVLqCQ2w6aqZYmIy1zlWWEd8ZOG3yMzEXamTczAz7I

-- Dumped from database version 15.20 (Debian 15.20-0+deb12u1)
-- Dumped by pg_dump version 15.20 (Debian 15.20-0+deb12u1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: action; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.action (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    content text DEFAULT ''::text,
    image text DEFAULT ''::text,
    indication character varying(250) DEFAULT ''::character varying,
    language_id integer DEFAULT 0,
    link character varying(250) DEFAULT ''::character varying,
    parameter_id integer DEFAULT 0,
    title character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.action OWNER TO new_netuno;

--
-- Name: action_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.action_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.action_id OWNER TO new_netuno;

--
-- Name: action_parameter; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.action_parameter (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    code character varying(250) DEFAULT ''::character varying,
    description character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.action_parameter OWNER TO new_netuno;

--
-- Name: action_parameter_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.action_parameter_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.action_parameter_id OWNER TO new_netuno;

--
-- Name: configuration; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.configuration (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    language_id integer DEFAULT 0,
    parameter_id integer DEFAULT 0,
    value text DEFAULT ''::text,
    value_img text DEFAULT ''::text
);


ALTER TABLE public.configuration OWNER TO new_netuno;

--
-- Name: configuration_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.configuration_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.configuration_id OWNER TO new_netuno;

--
-- Name: configuration_parameter; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.configuration_parameter (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    code character varying(250) DEFAULT ''::character varying,
    configuration_parameter_type_id integer DEFAULT 0,
    description character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.configuration_parameter OWNER TO new_netuno;

--
-- Name: configuration_parameter_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.configuration_parameter_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.configuration_parameter_id OWNER TO new_netuno;

--
-- Name: configuration_parameter_type; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.configuration_parameter_type (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    code character varying(250) DEFAULT ''::character varying,
    name character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.configuration_parameter_type OWNER TO new_netuno;

--
-- Name: configuration_parameter_type_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.configuration_parameter_type_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.configuration_parameter_type_id OWNER TO new_netuno;

--
-- Name: contact; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.contact (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    email character varying(250) DEFAULT ''::character varying,
    file text DEFAULT ''::text,
    message text DEFAULT ''::text,
    moment timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    name character varying(250) DEFAULT ''::character varying,
    subject character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.contact OWNER TO new_netuno;

--
-- Name: contact_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.contact_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.contact_id OWNER TO new_netuno;

--
-- Name: language; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.language (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    code character varying(250) DEFAULT ''::character varying,
    "default" boolean DEFAULT false,
    description character varying(250) DEFAULT ''::character varying,
    locale character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.language OWNER TO new_netuno;

--
-- Name: language_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.language_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.language_id OWNER TO new_netuno;

--
-- Name: netuno_app; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_app (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    name character varying(250) DEFAULT ''::character varying,
    config text DEFAULT ''::text,
    extra text DEFAULT ''::text
);


ALTER TABLE public.netuno_app OWNER TO new_netuno;

--
-- Name: netuno_app_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_app_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_app_id OWNER TO new_netuno;

--
-- Name: netuno_app_meta; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_app_meta (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    key character varying(250) DEFAULT ''::character varying,
    value text DEFAULT ''::text
);


ALTER TABLE public.netuno_app_meta OWNER TO new_netuno;

--
-- Name: netuno_app_meta_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_app_meta_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_app_meta_id OWNER TO new_netuno;

--
-- Name: netuno_app_table; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_app_table (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    app_id integer DEFAULT 0,
    table_id integer DEFAULT 0
);


ALTER TABLE public.netuno_app_table OWNER TO new_netuno;

--
-- Name: netuno_app_table_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_app_table_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_app_table_id OWNER TO new_netuno;

--
-- Name: netuno_auth_history; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_auth_history (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    moment timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    ip character varying(250) DEFAULT ''::character varying,
    success boolean DEFAULT false,
    lock boolean DEFAULT false,
    unlock boolean DEFAULT false
);


ALTER TABLE public.netuno_auth_history OWNER TO new_netuno;

--
-- Name: netuno_auth_history_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_auth_history_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_auth_history_id OWNER TO new_netuno;

--
-- Name: netuno_auth_jwt_token; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_auth_jwt_token (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    short_token character varying(250) DEFAULT ''::character varying,
    access_token text DEFAULT ''::text,
    refresh_token text DEFAULT ''::text,
    created timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    access_expires timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    refresh_expires timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    active boolean DEFAULT true
);


ALTER TABLE public.netuno_auth_jwt_token OWNER TO new_netuno;

--
-- Name: netuno_auth_jwt_token_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_auth_jwt_token_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_auth_jwt_token_id OWNER TO new_netuno;

--
-- Name: netuno_auth_provider; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_auth_provider (
    id integer NOT NULL,
    name character varying(250) DEFAULT ''::character varying,
    code character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.netuno_auth_provider OWNER TO new_netuno;

--
-- Name: netuno_auth_provider_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_auth_provider_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_auth_provider_id OWNER TO new_netuno;

--
-- Name: netuno_auth_provider_user; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_auth_provider_user (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    provider_id integer DEFAULT 0,
    user_id integer DEFAULT 0,
    code character varying(250) DEFAULT ''::character varying,
    moment timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    email character varying(250) DEFAULT ''::character varying,
    name character varying(250) DEFAULT ''::character varying,
    username character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.netuno_auth_provider_user OWNER TO new_netuno;

--
-- Name: netuno_auth_provider_user_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_auth_provider_user_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_auth_provider_user_id OWNER TO new_netuno;

--
-- Name: netuno_client; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_client (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    name character varying(250) DEFAULT ''::character varying,
    token character varying(250) DEFAULT ''::character varying,
    secret character varying(250) DEFAULT ''::character varying,
    active boolean DEFAULT true
);


ALTER TABLE public.netuno_client OWNER TO new_netuno;

--
-- Name: netuno_client_hit; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_client_hit (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    client_id integer DEFAULT 0,
    user_id integer DEFAULT 0,
    moment timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.netuno_client_hit OWNER TO new_netuno;

--
-- Name: netuno_client_hit_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_client_hit_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_client_hit_id OWNER TO new_netuno;

--
-- Name: netuno_client_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_client_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_client_id OWNER TO new_netuno;

--
-- Name: netuno_design; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_design (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    table_id integer DEFAULT 0,
    name character varying(250) DEFAULT ''::character varying,
    title character varying(250) DEFAULT ''::character varying,
    description text,
    x integer DEFAULT 0,
    y integer DEFAULT 0,
    type character varying(50) DEFAULT ''::character varying,
    "unique" boolean DEFAULT false,
    mandatory boolean DEFAULT false,
    width integer DEFAULT 0,
    height integer DEFAULT 0,
    max integer DEFAULT 0,
    min integer DEFAULT 0,
    colspan integer DEFAULT 0,
    rowspan integer DEFAULT 0,
    tdwidth integer DEFAULT 0,
    tdheight integer DEFAULT 0,
    whenresult boolean DEFAULT true,
    whenfilter boolean DEFAULT true,
    whenedit boolean DEFAULT true,
    whenview boolean DEFAULT true,
    whennew boolean DEFAULT true,
    whenexport boolean DEFAULT true,
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    view_user_id integer DEFAULT 0,
    view_group_id integer DEFAULT 0,
    edit_user_id integer DEFAULT 0,
    edit_group_id integer DEFAULT 0,
    properties text DEFAULT ''::text,
    firebase character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.netuno_design OWNER TO new_netuno;

--
-- Name: netuno_design_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_design_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_design_id OWNER TO new_netuno;

--
-- Name: netuno_group; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_group (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    name character varying(250) DEFAULT ''::character varying,
    netuno_group integer DEFAULT 0,
    login_allowed boolean DEFAULT true,
    active boolean DEFAULT true,
    report text DEFAULT ''::text,
    code character varying(250) DEFAULT ''::character varying,
    mail character varying(250) DEFAULT ''::character varying,
    config text DEFAULT ''::text,
    extra text DEFAULT ''::text
);


ALTER TABLE public.netuno_group OWNER TO new_netuno;

--
-- Name: netuno_group_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_group_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_group_id OWNER TO new_netuno;

--
-- Name: netuno_group_rule; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_group_rule (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    group_id integer DEFAULT 0,
    table_id integer DEFAULT 0,
    active boolean DEFAULT true,
    rule_read integer DEFAULT 0,
    rule_write integer DEFAULT 0,
    rule_delete integer DEFAULT 0
);


ALTER TABLE public.netuno_group_rule OWNER TO new_netuno;

--
-- Name: netuno_group_rule_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_group_rule_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_group_rule_id OWNER TO new_netuno;

--
-- Name: netuno_log; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_log (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    moment timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    action integer DEFAULT 0,
    table_id integer DEFAULT 0,
    item_id integer DEFAULT 0,
    data text DEFAULT ''::text
);


ALTER TABLE public.netuno_log OWNER TO new_netuno;

--
-- Name: netuno_log_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_log_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_log_id OWNER TO new_netuno;

--
-- Name: netuno_query_history; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_query_history (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    db character varying(250) DEFAULT ''::character varying,
    moment timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    command text DEFAULT ''::text,
    count integer DEFAULT 0,
    "time" integer DEFAULT 0
);


ALTER TABLE public.netuno_query_history OWNER TO new_netuno;

--
-- Name: netuno_query_history_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_query_history_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_query_history_id OWNER TO new_netuno;

--
-- Name: netuno_query_stored; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_query_stored (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    name character varying(250) DEFAULT ''::character varying,
    moment timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    command text DEFAULT ''::text
);


ALTER TABLE public.netuno_query_stored OWNER TO new_netuno;

--
-- Name: netuno_query_stored_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_query_stored_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_query_stored_id OWNER TO new_netuno;

--
-- Name: netuno_statistic_average; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_statistic_average (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    type_id integer DEFAULT 0,
    average_type_id integer DEFAULT 0,
    moment timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    average integer DEFAULT 0
);


ALTER TABLE public.netuno_statistic_average OWNER TO new_netuno;

--
-- Name: netuno_statistic_average_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_statistic_average_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_statistic_average_id OWNER TO new_netuno;

--
-- Name: netuno_statistic_average_type; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_statistic_average_type (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    code character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.netuno_statistic_average_type OWNER TO new_netuno;

--
-- Name: netuno_statistic_average_type_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_statistic_average_type_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_statistic_average_type_id OWNER TO new_netuno;

--
-- Name: netuno_statistic_moment; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_statistic_moment (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    type_id integer DEFAULT 0,
    moment timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    count integer DEFAULT 0
);


ALTER TABLE public.netuno_statistic_moment OWNER TO new_netuno;

--
-- Name: netuno_statistic_moment_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_statistic_moment_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_statistic_moment_id OWNER TO new_netuno;

--
-- Name: netuno_statistic_type; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_statistic_type (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    code character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.netuno_statistic_type OWNER TO new_netuno;

--
-- Name: netuno_statistic_type_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_statistic_type_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_statistic_type_id OWNER TO new_netuno;

--
-- Name: netuno_table; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_table (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    name character varying(250) DEFAULT ''::character varying,
    title character varying(250) DEFAULT ''::character varying,
    description text,
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    js text,
    report boolean DEFAULT false,
    show_id boolean DEFAULT true,
    control_active boolean DEFAULT true,
    control_user boolean DEFAULT false,
    control_group boolean DEFAULT false,
    export_xls boolean DEFAULT true,
    export_xml boolean DEFAULT true,
    export_json boolean DEFAULT true,
    export_id boolean DEFAULT true,
    export_uid boolean DEFAULT true,
    export_lastchange boolean DEFAULT true,
    big boolean DEFAULT false,
    parent_id integer DEFAULT 0,
    reorder integer DEFAULT 0,
    report_behaviour integer DEFAULT 0,
    firebase character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.netuno_table OWNER TO new_netuno;

--
-- Name: netuno_table_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_table_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_table_id OWNER TO new_netuno;

--
-- Name: netuno_user; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_user (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    name character varying(250) DEFAULT ''::character varying,
    nonce character varying(250) DEFAULT ''::character varying,
    nonce_generator character varying(250) DEFAULT ''::character varying,
    group_id integer DEFAULT 0,
    "user" character varying(250) DEFAULT ''::character varying,
    pass character varying(250) DEFAULT ''::character varying,
    active boolean DEFAULT true,
    no_pass boolean DEFAULT false,
    report text DEFAULT ''::text,
    code character varying(250) DEFAULT ''::character varying,
    mail character varying(250) DEFAULT ''::character varying,
    config text DEFAULT ''::text,
    extra text DEFAULT ''::text
);


ALTER TABLE public.netuno_user OWNER TO new_netuno;

--
-- Name: netuno_user_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_user_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_user_id OWNER TO new_netuno;

--
-- Name: netuno_user_rule; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.netuno_user_rule (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    table_id integer DEFAULT 0,
    active boolean DEFAULT true,
    rule_read integer DEFAULT 0,
    rule_write integer DEFAULT 0,
    rule_delete integer DEFAULT 0
);


ALTER TABLE public.netuno_user_rule OWNER TO new_netuno;

--
-- Name: netuno_user_rule_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.netuno_user_rule_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.netuno_user_rule_id OWNER TO new_netuno;

--
-- Name: organization; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.organization (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    code character varying(250) DEFAULT ''::character varying,
    name character varying(250) DEFAULT ''::character varying,
    parent_id integer DEFAULT 0
);


ALTER TABLE public.organization OWNER TO new_netuno;

--
-- Name: organization_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.organization_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.organization_id OWNER TO new_netuno;

--
-- Name: organization_profile; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.organization_profile (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    organization_id integer DEFAULT 0,
    profile_id integer DEFAULT 0,
    user_group_id integer DEFAULT 0
);


ALTER TABLE public.organization_profile OWNER TO new_netuno;

--
-- Name: organization_profile_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.organization_profile_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.organization_profile_id OWNER TO new_netuno;

--
-- Name: page; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    description text DEFAULT ''::text,
    keywords text DEFAULT ''::text,
    language_id integer DEFAULT 0,
    link character varying(250) DEFAULT ''::character varying,
    menu boolean DEFAULT false,
    menu_title character varying(250) DEFAULT ''::character varying,
    navigable boolean DEFAULT false,
    organization_id integer DEFAULT 0,
    parent_id integer DEFAULT 0,
    social_description text DEFAULT ''::text,
    social_image text DEFAULT ''::text,
    sorter integer DEFAULT 0,
    status_id integer DEFAULT 0,
    template character varying(250) DEFAULT ''::character varying,
    title character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.page OWNER TO new_netuno;

--
-- Name: page_banner; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_banner (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    content text DEFAULT ''::text,
    content_invert_background boolean DEFAULT false,
    edit_mode character varying(250) DEFAULT ''::character varying,
    html_content text DEFAULT ''::text,
    icon character varying(250) DEFAULT ''::character varying,
    image text DEFAULT ''::text,
    image_alt text DEFAULT ''::text,
    image_title character varying(250) DEFAULT ''::character varying,
    metadata text DEFAULT ''::text,
    page_row_col_id integer DEFAULT 0,
    page_version_id integer DEFAULT 0,
    position_x character varying(250) DEFAULT ''::character varying,
    position_y character varying(250) DEFAULT ''::character varying,
    sorter integer DEFAULT 0,
    style text DEFAULT ''::text,
    title text DEFAULT ''::text,
    title_invert_background boolean DEFAULT false,
    type character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.page_banner OWNER TO new_netuno;

--
-- Name: page_banner_action; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_banner_action (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    action_id integer DEFAULT 0,
    page_banner_id integer DEFAULT 0,
    sorter integer DEFAULT 0
);


ALTER TABLE public.page_banner_action OWNER TO new_netuno;

--
-- Name: page_banner_action_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_banner_action_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_banner_action_id OWNER TO new_netuno;

--
-- Name: page_banner_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_banner_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_banner_id OWNER TO new_netuno;

--
-- Name: page_content; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_content (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    content text DEFAULT ''::text,
    content_invert_background boolean DEFAULT false,
    edit_mode character varying(250) DEFAULT ''::character varying,
    html_content text DEFAULT ''::text,
    icon character varying(250) DEFAULT ''::character varying,
    image text DEFAULT ''::text,
    image_alt text DEFAULT ''::text,
    image_max_width integer DEFAULT 0,
    image_title character varying(250) DEFAULT ''::character varying,
    metadata text DEFAULT ''::text,
    page_row_col_id integer DEFAULT 0,
    page_version_id integer DEFAULT 0,
    sorter integer DEFAULT 0,
    style text DEFAULT ''::text,
    title text DEFAULT ''::text,
    title_invert_background boolean DEFAULT false,
    type character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.page_content OWNER TO new_netuno;

--
-- Name: page_content_action; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_content_action (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    action_id integer DEFAULT 0,
    page_content_id integer DEFAULT 0,
    sorter integer DEFAULT 0
);


ALTER TABLE public.page_content_action OWNER TO new_netuno;

--
-- Name: page_content_action_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_content_action_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_content_action_id OWNER TO new_netuno;

--
-- Name: page_content_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_content_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_content_id OWNER TO new_netuno;

--
-- Name: page_functionality; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_functionality (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    content text DEFAULT ''::text,
    content_invert_background boolean DEFAULT false,
    edit_mode character varying(250) DEFAULT ''::character varying,
    html_content text DEFAULT ''::text,
    icon character varying(250) DEFAULT ''::character varying,
    image text DEFAULT ''::text,
    metadata text DEFAULT ''::text,
    page_row_col_id integer DEFAULT 0,
    page_version_id integer DEFAULT 0,
    sorter integer DEFAULT 0,
    style text DEFAULT ''::text,
    title text DEFAULT ''::text,
    title_invert_background boolean DEFAULT false,
    type character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.page_functionality OWNER TO new_netuno;

--
-- Name: page_functionality_action; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_functionality_action (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    action_id integer DEFAULT 0,
    page_functionality_id integer DEFAULT 0,
    sorter integer DEFAULT 0
);


ALTER TABLE public.page_functionality_action OWNER TO new_netuno;

--
-- Name: page_functionality_action_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_functionality_action_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_functionality_action_id OWNER TO new_netuno;

--
-- Name: page_functionality_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_functionality_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_functionality_id OWNER TO new_netuno;

--
-- Name: page_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_id OWNER TO new_netuno;

--
-- Name: page_listing; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_listing (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    content text DEFAULT ''::text,
    content_invert_background boolean DEFAULT false,
    edit_mode character varying(250) DEFAULT ''::character varying,
    html_content text DEFAULT ''::text,
    icon character varying(250) DEFAULT ''::character varying,
    image text DEFAULT ''::text,
    image_alt text DEFAULT ''::text,
    image_title character varying(250) DEFAULT ''::character varying,
    metadata text DEFAULT ''::text,
    page_row_col_id integer DEFAULT 0,
    page_version_id integer DEFAULT 0,
    sorter integer DEFAULT 0,
    style text DEFAULT ''::text,
    title text DEFAULT ''::text,
    title_invert_background boolean DEFAULT false,
    type character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.page_listing OWNER TO new_netuno;

--
-- Name: page_listing_action; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_listing_action (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    action_id integer DEFAULT 0,
    page_listing_id integer DEFAULT 0,
    sorter integer DEFAULT 0
);


ALTER TABLE public.page_listing_action OWNER TO new_netuno;

--
-- Name: page_listing_action_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_listing_action_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_listing_action_id OWNER TO new_netuno;

--
-- Name: page_listing_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_listing_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_listing_id OWNER TO new_netuno;

--
-- Name: page_listing_item; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_listing_item (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    content text DEFAULT ''::text,
    content_invert_background boolean DEFAULT false,
    edit_mode character varying(250) DEFAULT ''::character varying,
    html_content text DEFAULT ''::text,
    image text DEFAULT ''::text,
    image_alt text DEFAULT ''::text,
    image_title character varying(250) DEFAULT ''::character varying,
    link character varying(250) DEFAULT ''::character varying,
    page_listing_id integer DEFAULT 0,
    sorter integer DEFAULT 0,
    title text DEFAULT ''::text,
    title_invert_background boolean DEFAULT false,
    icon character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.page_listing_item OWNER TO new_netuno;

--
-- Name: page_listing_item_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_listing_item_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_listing_item_id OWNER TO new_netuno;

--
-- Name: page_organization; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_organization (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    organization_id integer DEFAULT 0,
    page_id integer DEFAULT 0
);


ALTER TABLE public.page_organization OWNER TO new_netuno;

--
-- Name: page_organization_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_organization_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_organization_id OWNER TO new_netuno;

--
-- Name: page_row; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_row (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    content text DEFAULT ''::text,
    horizontal_gap integer DEFAULT 0,
    icon character varying(250) DEFAULT ''::character varying,
    metadata text DEFAULT ''::text,
    page_row_col_id integer DEFAULT 0,
    page_version_id integer DEFAULT 0,
    sorter integer DEFAULT 0,
    style text DEFAULT ''::text,
    title text DEFAULT ''::text,
    type character varying(250) DEFAULT ''::character varying,
    vertical_gap integer DEFAULT 0
);


ALTER TABLE public.page_row OWNER TO new_netuno;

--
-- Name: page_row_col; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_row_col (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    lg integer DEFAULT 0,
    md integer DEFAULT 0,
    page_row_id integer DEFAULT 0,
    sm integer DEFAULT 0,
    span integer DEFAULT 0,
    title text DEFAULT ''::text,
    xl integer DEFAULT 0,
    xs integer DEFAULT 0,
    xxl integer DEFAULT 0,
    xxxl integer DEFAULT 0
);


ALTER TABLE public.page_row_col OWNER TO new_netuno;

--
-- Name: page_row_col_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_row_col_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_row_col_id OWNER TO new_netuno;

--
-- Name: page_row_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_row_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_row_id OWNER TO new_netuno;

--
-- Name: page_slider; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_slider (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    content text DEFAULT ''::text,
    content_invert_background boolean DEFAULT false,
    edit_mode character varying(250) DEFAULT ''::character varying,
    html_content text DEFAULT ''::text,
    icon character varying(250) DEFAULT ''::character varying,
    image text DEFAULT ''::text,
    image_alt text DEFAULT ''::text,
    image_title character varying(250) DEFAULT ''::character varying,
    metadata text DEFAULT ''::text,
    page_row_col_id integer DEFAULT 0,
    page_version_id integer DEFAULT 0,
    sorter integer DEFAULT 0,
    style text DEFAULT ''::text,
    title text DEFAULT ''::text,
    title_invert_background boolean DEFAULT false,
    type character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.page_slider OWNER TO new_netuno;

--
-- Name: page_slider_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_slider_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_slider_id OWNER TO new_netuno;

--
-- Name: page_slider_item; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_slider_item (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    content text DEFAULT ''::text,
    content_invert_background boolean DEFAULT false,
    edit_mode character varying(250) DEFAULT ''::character varying,
    html_content text DEFAULT ''::text,
    image text DEFAULT ''::text,
    image_alt text DEFAULT ''::text,
    image_title character varying(250) DEFAULT ''::character varying,
    page_slider_id integer DEFAULT 0,
    sorter integer DEFAULT 0,
    title text DEFAULT ''::text,
    title_invert_background boolean DEFAULT false
);


ALTER TABLE public.page_slider_item OWNER TO new_netuno;

--
-- Name: page_slider_item_action; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_slider_item_action (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    action_id integer DEFAULT 0,
    page_slider_item_id integer DEFAULT 0,
    sorter integer DEFAULT 0
);


ALTER TABLE public.page_slider_item_action OWNER TO new_netuno;

--
-- Name: page_slider_item_action_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_slider_item_action_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_slider_item_action_id OWNER TO new_netuno;

--
-- Name: page_slider_item_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_slider_item_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_slider_item_id OWNER TO new_netuno;

--
-- Name: page_status; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_status (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    code character varying(250) DEFAULT ''::character varying,
    description character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.page_status OWNER TO new_netuno;

--
-- Name: page_status_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_status_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_status_id OWNER TO new_netuno;

--
-- Name: page_version; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.page_version (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    page_id integer DEFAULT 0,
    profile_id integer DEFAULT 0,
    status_id integer DEFAULT 0,
    version integer DEFAULT 0
);


ALTER TABLE public.page_version OWNER TO new_netuno;

--
-- Name: page_version_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.page_version_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.page_version_id OWNER TO new_netuno;

--
-- Name: profile; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.profile (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    avatar text DEFAULT ''::text,
    email character varying(250) DEFAULT ''::character varying,
    name character varying(250) DEFAULT ''::character varying,
    profile_user_id integer DEFAULT 0,
    recovery_key character varying(250) DEFAULT ''::character varying,
    recovery_limit timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.profile OWNER TO new_netuno;

--
-- Name: profile_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.profile_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.profile_id OWNER TO new_netuno;

--
-- Name: translation; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.translation (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    entry_id integer DEFAULT 0,
    language_id integer DEFAULT 0,
    value text DEFAULT ''::text
);


ALTER TABLE public.translation OWNER TO new_netuno;

--
-- Name: translation_entry; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.translation_entry (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    code character varying(250) DEFAULT ''::character varying,
    description character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.translation_entry OWNER TO new_netuno;

--
-- Name: translation_entry_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.translation_entry_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.translation_entry_id OWNER TO new_netuno;

--
-- Name: translation_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.translation_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.translation_id OWNER TO new_netuno;

--
-- Name: user_group; Type: TABLE; Schema: public; Owner: new_netuno
--

CREATE TABLE public.user_group (
    id integer NOT NULL,
    uid uuid DEFAULT public.uuid_generate_v4(),
    user_id integer DEFAULT 0,
    group_id integer DEFAULT 0,
    lastchange_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    lastchange_user_id integer DEFAULT 0,
    active boolean DEFAULT true,
    lock boolean DEFAULT false,
    code character varying(250) DEFAULT ''::character varying,
    name character varying(250) DEFAULT ''::character varying
);


ALTER TABLE public.user_group OWNER TO new_netuno;

--
-- Name: user_group_id; Type: SEQUENCE; Schema: public; Owner: new_netuno
--

CREATE SEQUENCE public.user_group_id
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.user_group_id OWNER TO new_netuno;

--
-- Data for Name: action; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.action (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, content, image, indication, language_id, link, parameter_id, title) FROM stdin;
1	0819d117-d63f-482e-847c-ae31e2cc2ac5	2	2	2026-11-13 20:17:43.234478	2	t	f	Documentação		Documentação	1	https://doc.netuno.org/	1	Documentação
2	fb56512c-5b23-4edf-b4ad-9c0e52a01b2b	2	2	2026-11-18 20:29:03.97956	2	t	f	Instalar em 2 minutos		Instalar em 2 minutos	1	https://doc.netuno.org/docs/get-started/installation/	2	Instalar em 2 minutos
3	0ed0b361-5c1f-4bcd-a01e-7e1674dcd41c	2	2	2026-11-18 20:31:12.491489	2	t	f	Ver documentação		Ver documentação	1	https://doc.netuno.org/	3	Ver documentação
\.


--
-- Data for Name: action_parameter; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.action_parameter (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, code, description) FROM stdin;
1	771260d4-a55b-4b3e-a8e0-4b131b698d96	2	2	2026-11-13 20:16:48.592699	2	t	f	doc-panel	Painel - Documentação
2	70cef706-75df-4030-9c7c-11d4e863d2b2	2	2	2026-11-18 20:28:13.22679	2	t	f	button-hero-action	Botão Principal - Instalação
3	37460414-ce6c-4ed6-8b49-79b895cf7c73	2	2	2026-11-18 20:30:31.527997	2	t	f	button-hero-action-doc	Botão Principal - Ver Documentação
4	ec29454d-722f-4410-a9bf-99bccc98a84d	2	2	2026-11-18 20:42:22.376745	2	t	f	doc-panel-documentation	Panel Doc - Documentação
\.


--
-- Data for Name: configuration; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.configuration (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, language_id, parameter_id, value, value_img) FROM stdin;
1	f7ca0cbc-d439-41c0-879b-862ec11a232a	0	0	2026-11-12 19:49:40.310663	0	t	f	0	4	38.7038342	
2	96f3dacf-8059-4a32-8959-3827cc2d0422	0	0	2026-11-12 19:49:40.320991	0	t	f	0	5	-8.9698548	
3	1eae692a-d89c-475f-878e-56ba9a286435	0	0	2026-11-12 19:49:40.329899	0	t	f	1	2	meu@e-mail.org	
4	5e991293-9430-48c9-8d0f-3673fa97b2ee	0	0	2026-11-12 19:49:40.341302	0	t	f	2	2	my@e-mail.org	
5	6dad2c47-66ab-436a-a171-92fb95d3cbdc	0	0	2026-11-12 19:49:40.349334	0	t	f	0	1	Netuno.org, Cluar CMS\r\nOpen Source	
6	c330772c-98b4-4ef7-8578-3fef4f8355c4	0	0	2026-11-12 19:49:40.360102	0	t	f	0	3	99999 9999	
7	e5c3ceb8-3993-4638-bc27-3b8486947ad7	0	0	2026-11-12 19:49:40.367589	0	t	f	0	7	#ff6e1a	
8	d935ca76-61f3-4ec1-8b1f-57013b352318	0	0	2026-11-12 19:49:40.374935	0	t	f	0	9	#141414	
\.


--
-- Data for Name: configuration_parameter; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.configuration_parameter (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, code, configuration_parameter_type_id, description) FROM stdin;
1	2c3a4663-8a09-409f-bddf-b1506b7b9fb7	0	0	2026-11-12 19:49:40.150259	0	t	f	footer-address	5	Rodapé - Endereço
2	199c3736-4996-4b7b-a565-3a2f45ae8971	0	0	2026-11-12 19:49:40.164738	0	t	f	footer-email	5	Rodapé - E-mail
3	4188eaeb-da5e-4433-8944-2d80752c326d	0	0	2026-11-12 19:49:40.173834	0	t	f	footer-phone	5	Rodapé - Telefone
4	7ac5d2fe-7c98-46b2-826c-f8f4d41f9857	0	0	2026-11-12 19:49:40.184632	0	t	f	map-latitude	5	Mapa - Latitude
5	5502693e-8113-429b-852e-9a7364fc48d0	0	0	2026-11-12 19:49:40.191735	0	t	f	map-longitude	5	Mapa - Longitude
6	5af389c8-ca95-4430-8f24-0e8517ff90a0	0	0	2026-11-12 19:49:40.202825	0	t	f	contact-notification-recipient	5	Destinatário da notificação de contacto
7	eba53efb-bfa5-47cf-bd09-8929c6272b00	0	0	2026-11-12 19:49:40.214359	0	t	f	primary-color	4	Cor Primária
8	a2e4625f-fd27-44bf-8c88-8cbc49c6f2b0	0	0	2026-11-12 19:49:40.227844	0	t	f	background-color-light	4	Background Light
9	1d0f0380-8124-49c7-a90f-bc7e03f37b46	0	0	2026-11-12 19:49:40.23691	0	t	f	background-color-dark	4	Background Dark
10	ea3c0727-9ba6-4746-b2ce-06f18b5b2bb6	0	0	2026-11-12 19:49:40.248275	0	t	f	logo	3	Logo
11	316ca6b6-4d86-4157-8a37-7a609e621289	0	0	2026-11-12 19:49:40.256827	0	t	f	text-font-base	2	Tamanho geral do texto
12	704568c7-84ae-49da-b149-c589fc8c8117	0	0	2026-11-12 19:49:40.266217	0	t	f	theme-switch	1	Habilitar switch de tema
13	f0944f7e-82e7-4346-bd8a-00c3341295f4	0	0	2026-11-12 19:49:40.273276	0	t	f	favicon	3	Favicon (PNG)
14	622870ce-e8ff-4362-8bf3-dbd39713918a	0	0	2026-11-12 19:49:40.284452	0	t	f	title	5	Título do Website
\.


--
-- Data for Name: configuration_parameter_type; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.configuration_parameter_type (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, code, name) FROM stdin;
1	2c23ff93-a8b2-4949-82c8-11e3f80f5c07	0	0	2026-11-12 19:49:40.074481	0	t	f	boolean	Booleano
2	a3378b80-ade5-49ae-9583-b0e48ba7b4ee	0	0	2026-11-12 19:49:40.083922	0	t	f	number	Número
3	cb36c216-bce5-4f5a-82a3-8b66593937e5	0	0	2026-11-12 19:49:40.096581	0	t	f	image	Imagem
4	bf5662da-640d-4526-83c6-2a74cd92deff	0	0	2026-11-12 19:49:40.107165	0	t	f	color	Cor
5	9aa06e94-1b26-4f90-8291-51f9d802110d	0	0	2026-11-12 19:49:40.114993	0	t	f	text	Texto
6	aa3da0d9-77b2-48ba-8dd5-cd53e84a9fb8	0	0	2026-11-12 19:49:40.121143	0	t	f	html	HTML
\.


--
-- Data for Name: contact; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.contact (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, email, file, message, moment, name, subject) FROM stdin;
\.


--
-- Data for Name: language; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.language (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, code, "default", description, locale) FROM stdin;
1	b6804103-2f6c-4184-a431-0c8b94ea7322	0	0	2026-11-12 19:49:12.187149	0	t	f	PT	t	Português	pt
2	dd9ca34e-3f70-461d-a42d-234651233658	0	0	2026-11-12 19:49:12.206612	0	t	f	EN	f	English	en
\.


--
-- Data for Name: netuno_app; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_app (id, uid, name, config, extra) FROM stdin;
1	56231b31-0788-4740-a2df-a17fb92d5fc0	new_netuno		
\.


--
-- Data for Name: netuno_app_meta; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_app_meta (id, uid, key, value) FROM stdin;
\.


--
-- Data for Name: netuno_app_table; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_app_table (id, uid, app_id, table_id) FROM stdin;
\.


--
-- Data for Name: netuno_auth_history; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_auth_history (id, uid, user_id, moment, ip, success, lock, unlock) FROM stdin;
1	91aa3a16-cce8-451c-af5a-61842ee70606	1	2026-11-12 19:50:23.517822	[0:0:0:0:0:0:0:1]	t	f	f
2	7ab35f6a-bcad-42cd-bc16-4761774025a2	2	2026-11-12 19:55:56.852772	127.0.0.1	t	f	f
3	50143593-026b-4a4c-b949-9bda184229b5	1	2026-11-12 20:42:56.714865	[0:0:0:0:0:0:0:1]	t	f	f
4	c622d8dc-fe1d-4830-b781-1c7b99440b53	1	2026-11-12 22:25:21.070073	[0:0:0:0:0:0:0:1]	t	f	f
5	d7286c73-f9c9-43f4-a684-d51ab430b3c7	1	2026-11-13 19:20:03.049892	[0:0:0:0:0:0:0:1]	t	f	f
6	d4b5b240-600c-44d5-a90d-dfd6a30e5735	1	2026-11-16 19:33:16.05498	[0:0:0:0:0:0:0:1]	t	f	f
7	c6e89607-a4d1-4938-8b06-9bff5b5bb03a	2	2026-11-16 19:36:50.79779	127.0.0.1	t	f	f
8	98d1731b-1baf-4c8f-8cb7-34417d861749	1	2026-11-16 20:21:00.428129	127.0.0.1	t	f	f
9	89de863f-ca8e-4df9-8ec3-5fe454ebc9bc	1	2026-11-17 19:31:12.168074	[0:0:0:0:0:0:0:1]	t	f	f
10	a2860b6c-a667-4635-9dee-a41cbcf65569	2	2026-11-17 21:03:52.640114	127.0.0.1	t	f	f
11	5009df20-b6cf-483c-9bc2-6d0de351a578	1	2026-11-18 19:50:23.430114	[0:0:0:0:0:0:0:1]	t	f	f
12	995baa06-64a2-4620-b58f-864833ccde23	1	2026-11-20 19:53:49.964933	[0:0:0:0:0:0:0:1]	t	f	f
13	fa8614ec-23bd-4279-b125-e9d6514ec5e6	1	2026-11-23 19:21:48.931021	[0:0:0:0:0:0:0:1]	t	f	f
14	b3aaf3c7-8c8e-48ae-8d48-127678bd0493	2	2026-11-23 19:39:50.435978	127.0.0.1	t	f	f
15	c4ada30a-ba4c-46bd-8bc8-730ad6b190e6	1	2026-11-24 19:04:25.509752	[0:0:0:0:0:0:0:1]	t	f	f
16	ece2f4e8-84dd-4afb-a401-8cc33e387f1a	1	2026-11-26 22:06:11.640982	[0:0:0:0:0:0:0:1]	t	f	f
17	8890a5a1-ba82-4083-b048-4c7848ca9450	1	2026-11-27 18:50:51.014941	[0:0:0:0:0:0:0:1]	t	f	f
18	03b075f1-7092-47b2-b9ad-690395e6d72e	2	2026-11-27 18:51:45.120471	127.0.0.1	t	f	f
19	3d8622c9-29ab-4492-8a08-7581763a692b	1	2026-11-27 19:25:23.876996	[0:0:0:0:0:0:0:1]	t	f	f
20	0ae5783b-08df-4342-968e-176bfd112a68	1	2026-11-27 20:31:33.487487	127.0.0.1	t	f	f
21	ee30ad9a-f25f-4e1d-b9f8-af092b8bde88	1	2026-11-29 20:07:58.444206	[0:0:0:0:0:0:0:1]	t	f	f
22	fe4837f7-0dac-4258-a083-9afbf79a7b5b	2	2026-11-29 20:31:19.935821	127.0.0.1	t	f	f
23	cd058355-2ab6-407a-9b4f-fdfdf0d5e18c	1	2026-11-30 15:07:46.710829	[0:0:0:0:0:0:0:1]	t	f	f
24	77a0aca6-e191-45eb-a07e-2b48831d1800	1	2026-12-01 19:42:26.26833	[0:0:0:0:0:0:0:1]	t	f	f
25	fa19a575-3ae3-4934-a5f0-f09335944fa2	1	2026-12-02 18:07:57.879852	[0:0:0:0:0:0:0:1]	t	f	f
26	ce57cfb9-b97c-4d42-8db1-11eb0059777d	1	2026-12-03 19:49:27.957001	[0:0:0:0:0:0:0:1]	t	f	f
27	bd3530ff-e8b9-4660-8ef1-815be674195a	2	2026-12-03 20:02:17.827709	127.0.0.1	t	f	f
28	6081c04c-d6e9-4487-ace0-edd5af2d2535	1	2026-12-07 13:56:55.666475	[0:0:0:0:0:0:0:1]	t	f	f
29	6cacc50e-95f3-4761-86ed-d35986c41921	1	2026-12-08 20:10:23.245709	[0:0:0:0:0:0:0:1]	t	f	f
30	212abaae-634c-4b0b-9f04-5b1cc612f47a	2	2026-12-08 21:14:13.711128	127.0.0.1	t	f	f
31	79292fb8-df10-4f7f-8b07-7438c0202e1d	1	2026-12-09 20:15:30.371638	[0:0:0:0:0:0:0:1]	t	f	f
32	045aabd6-c882-43f4-9f91-dcc8322a2029	1	2026-12-10 21:07:42.544325	[0:0:0:0:0:0:0:1]	t	f	f
33	a2a74fc7-a1a3-405b-bdae-c7e5fc0bcb4a	1	2026-12-12 13:41:43.136091	[0:0:0:0:0:0:0:1]	t	f	f
34	1922a555-7f31-4638-b3d1-647eee2560b2	1	2026-12-14 19:29:02.544323	[0:0:0:0:0:0:0:1]	t	f	f
35	5fb6ccbf-d3cc-47bc-a8ae-fd5431d9ec09	1	2026-12-15 20:27:09.830295	[0:0:0:0:0:0:0:1]	t	f	f
36	5acbb6a7-4efb-482c-ab97-a5c5f1242c83	1	2026-12-16 19:47:40.73365	[0:0:0:0:0:0:0:1]	t	f	f
37	69a0f3ab-e222-447e-8fd5-80a9665eae90	2	2026-12-16 20:16:01.890873	127.0.0.1	t	f	f
38	1e082097-2a8a-434a-9425-7f73a3b350f3	1	2026-12-17 13:19:19.857088	[0:0:0:0:0:0:0:1]	t	f	f
\.


--
-- Data for Name: netuno_auth_jwt_token; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_auth_jwt_token (id, uid, user_id, short_token, access_token, refresh_token, created, access_expires, refresh_expires, active) FROM stdin;
3	d664a9ba-dfcf-43ae-ac73-857555fe4cd0	2	a1573a1168795ad65f67f7c512fbf605babc3466ce87fec2074fb1f352350ba21f96222a01fbdc080c8234b20102a7718117eafedeb905ca1a237de8999dedb1	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiZDY2NGE5YmEtZGZjZi00M2FlLWFjNzMtODU3NTU1ZmU0Y2QwIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.F-YUebHc09NPvc4GG5uC5UicQw9B-KQz4YStWLL-58U	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiJlM2MzZjRkOS02NDFlLTQ5ZjAtYmZiNy1mNGE1MDBiY2Y5NTAiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6ImQ2NjRhOWJhLWRmY2YtNDNhZS1hYzczLTg1NzU1NWZlNGNkMCJ9.x7hefGLHYi3SsRnU4Mcpkp9Z8BQIa-Mip1-412U4NmU	2026-11-16 19:36:50.78035	2026-11-16 20:36:50.78057	2026-11-17 19:36:50.786035	f
2	1c334d9e-0aa8-4277-9d68-0592dc2c639a	1	82aef1ec0acc5e209fa70706715f187a821e4d7f92f4938574ed123ab6e04dfc713b88b31b93cda113edf490a362b44235950de5373da23b25c1c4e64ce17a8b	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiMWMzMzRkOWUtMGFhOC00Mjc3LTlkNjgtMDU5MmRjMmM2MzlhIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.iW46LkCH0lOOA0UGk1Nmy-IKtRjSXcJ4-Opjk9nCoqM	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiIxOTIyNWFhZS02NTE5LTQxYTMtYWM5Mi01YWNjOGQwYzEyM2IiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjFjMzM0ZDllLTBhYTgtNDI3Ny05ZDY4LTA1OTJkYzJjNjM5YSJ9.5_yi8-jklUzvlCCXKF-5Gs2E4KVl1Ohhc5aUqa_I7lo	2026-11-12 20:58:50.361066	2026-11-13 20:58:50.361448	2026-11-13 20:58:50.373433	t
1	f935f239-d733-4eb1-99a1-896cc51cddce	2	55bd283f8776beb006d3c2fd6f13aae787952c055c55212bb5f75e18866ba44ddbe40084f098fac64e8f8ee673239b4097bb45aa946dd33f6cea17ecaacae0ee	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiZjkzNWYyMzktZDczMy00ZWIxLTk5YTEtODk2Y2M1MWNkZGNlIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.OJbvakbAuL_3tLTrgo6kjW7doIju5o4hUUHav0A-GHE	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiJiYTE1ZGZkYy1kMWMzLTRjN2UtOGVlOC0xNWJiZGQ1NDVlMzIiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6ImY5MzVmMjM5LWQ3MzMtNGViMS05OWExLTg5NmNjNTFjZGRjZSJ9.K_VzOUv2_F7HCuZsJssNofqj5mByaaxmg5rGCmMUnMs	2026-11-12 19:55:56.83543	2026-11-12 20:55:56.835632	2026-11-13 19:55:56.841456	f
5	8a0f79bd-dd2c-4405-927c-ca43248a9554	2	1e55226ba44db2b72109a3c6e8ba0b48e94e363e841d1586bbe7111a0b8a645da72e78a3171437ca04ead3831248a6f3b160b8ebb44baca356e4d4892483dd81	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiOGEwZjc5YmQtZGQyYy00NDA1LTkyN2MtY2E0MzI0OGE5NTU0IiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.ZQokYTy_HGZUqL-nT0hnVqKLpfd89JhkgyJhpQlrCuU	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiJlZjEyNzc5My0zMTBiLTQ0ZWYtODExYy1hOWE3N2UxODU3NDYiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjhhMGY3OWJkLWRkMmMtNDQwNS05MjdjLWNhNDMyNDhhOTU1NCJ9.4RYY1MJgIvE8G6YhCmBG_TfLhn91SqXEAUmydarvhYM	2026-11-17 21:03:52.604636	2026-11-17 22:03:52.605042	2026-11-18 21:03:52.623614	f
4	ca1dda36-5fb9-4a7c-bf3f-545b50105160	3	743af1978c490a1508ee13114fce9348ead40a0348d079cc120b92a86c1e27a481bfb80d72ebe9347da619db70f2ad1a782223a0b5b9401659dfe3255dc156cc	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiY2ExZGRhMzYtNWZiOS00YTdjLWJmM2YtNTQ1YjUwMTA1MTYwIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.p2RRE6W3mI7TMd_m42Zz0g_f0XjQ7ylX0HuLDu7e3xE	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiJhMDkzNDVhZC03ZDVjLTQ2ZDAtYjdmNy0zZjRjNTVkNWY0NGQiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6ImNhMWRkYTM2LTVmYjktNGE3Yy1iZjNmLTU0NWI1MDEwNTE2MCJ9.cuktDTpNer6oxu-9oYM1S_ds8hiDGxhYYMi7DZg7dSM	2026-11-16 20:37:51.230941	2026-11-17 20:37:51.231006	2026-11-17 20:37:51.23677	t
6	19c14ce6-48e1-4260-94ec-1683f683d908	5	4359ea9b9efd881d6d6f6b65af6fb6ae8a13d7c8e68fe64795d116ab771e9a64f50890246260cc7c49390f45dcd3c8ba25ca941b5ee65cab397fe3fb7f6fc5d2	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiMTljMTRjZTYtNDhlMS00MjYwLTk0ZWMtMTY4M2Y2ODNkOTA4IiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.df88uGrrJHNJqDWx3xHvhOKzg8Oazid873RBdMU8aQQ	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiIyMGRlZDM4ZS0xNWVjLTQxNjUtYjNiNy0wNGU0ZjgwMDkzZTIiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjE5YzE0Y2U2LTQ4ZTEtNDI2MC05NGVjLTE2ODNmNjgzZDkwOCJ9.eDf_6hL0B0lGOGnEk203MtseYAjGMZFdU0w0oOa3LGI	2026-11-18 19:50:37.938485	2026-11-19 19:50:37.938983	2026-11-19 19:50:37.949375	t
7	56614684-6182-4b08-b294-10e0c2874745	2	b43030713a4e45d18a296fd2a36809cd23c70f8d427df6a373d7e478d8b20aea5f9671f50b822b90e30cf1828936b97f7720d611cbeba3e8d49e5041e3f9cb0e	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiNTY2MTQ2ODQtNjE4Mi00YjA4LWIyOTQtMTBlMGMyODc0NzQ1IiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.AJ9TzTe72bAmRQrRAJM2yLChffA70L6oDXxwEHEFtSQ	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiIxYTMyNzBmOS05YzlmLTRkZGUtYjhjNi0zNDcyMDRkN2QxM2MiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjU2NjE0Njg0LTYxODItNGIwOC1iMjk0LTEwZTBjMjg3NDc0NSJ9.icAGGoWUPxeWZFMUCUCZGzJ8CJHOT_FMh1VJOHZ104k	2026-11-23 19:39:50.400061	2026-11-23 20:39:50.400518	2026-11-24 19:39:50.409968	f
8	2768e296-0f21-4adf-87f9-d425b08add40	7	6a6ab8b32d0ac62d7d8729ff88880dc348ec5c22c312f6c331c9490cd019a11f0f2cd576b17dd8ecf15a6840f1a550de5c22c522e62f51068427db661db1e495	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiMjc2OGUyOTYtMGYyMS00YWRmLTg3ZjktZDQyNWIwOGFkZDQwIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.CxIjeQNEse_ayt8Ysxh2_m_U4wipnM79DAajmwYQm2k	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiI1ZjhhMDkyYi0xMjcyLTRiYTgtYTNlNi02MzdmMDU3NjU0NmMiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjI3NjhlMjk2LTBmMjEtNGFkZi04N2Y5LWQ0MjViMDhhZGQ0MCJ9.9DrmsIPNeShjuuJ3quOYDsGcm8n9M5bNiEHz8Zx8VFU	2026-11-23 20:40:50.854581	2026-11-24 20:40:50.85466	2026-11-24 20:40:50.85896	t
12	152034ef-b491-45ef-b288-68eaf132b016	11	6161b4762951ba90836ad1fd58116e6ed6bbcbc992928c9f0d2da77e97f39f4348d232ba5357d346e5c80137ece750371fa64e5d781b43c5b4ccbd1b313a1c25	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiMTUyMDM0ZWYtYjQ5MS00NWVmLWIyODgtNjhlYWYxMzJiMDE2IiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.F0gRRHqxWSg7v8lBq9Vy3h0-4XIUnSaPLzVES_vbzNA	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiJjN2Q3Y2ExYy04MmJlLTQxODgtOTY3Yy04NjU3M2U5NzAwM2YiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjE1MjAzNGVmLWI0OTEtNDVlZi1iMjg4LTY4ZWFmMTMyYjAxNiJ9.t3or0KeqaU24Z4l5QXZ0K4apI-Kio1hFNt0qgeLL6gQ	2026-11-30 15:08:18.012487	2026-12-01 15:08:18.013715	2026-12-01 15:08:18.028457	t
10	236855d3-faf0-4cfc-b0cf-6b32215adb46	9	b8ac4034c01b6123afd3555510bcb8396ca2083771a368596d7133d27e9f97444a2b410cd1ffd2bc856e6610c66c078d5207250ac0ac29adf106eea3b79dbfb3	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiMjM2ODU1ZDMtZmFmMC00Y2ZjLWIwY2YtNmIzMjIxNWFkYjQ2IiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.8IzNxCyK_KsuFIleytUmzlBV3BIm1vp2H4XuClwxUN0	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiI1MzU5OTg3MS03ZTliLTRhODktODk3NC03NGQ0MjQwMjJlYWEiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjIzNjg1NWQzLWZhZjAtNGNmYy1iMGNmLTZiMzIyMTVhZGI0NiJ9.rIZeN4Ypk8NdmvFgWqA_2aANck4LnZ1K-sdYt0xduZg	2026-11-27 19:52:46.114473	2026-11-28 19:52:46.114707	2026-11-28 19:52:46.122101	t
9	1915ca5f-619d-48b7-8972-6be62ea110a3	2	0203f45971a8e89aa1fc423288c1536f98d34ff86a8c2be1bc4046dd2bc70afcea26a3ed48193c3922fcb8c07008e4504380b728e4c861bf15edc2ab8fdffd2f	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiMTkxNWNhNWYtNjE5ZC00OGI3LTg5NzItNmJlNjJlYTExMGEzIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.upvwiro6RkB3KuNSiFE2cPCY5PwPbLpu0c1l-UDWLVI	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiJiOGM5NzhjYy0zZDVkLTRhODktOTlhOC0yNjhkN2Q2MGJiNGUiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjE5MTVjYTVmLTYxOWQtNDhiNy04OTcyLTZiZTYyZWExMTBhMyJ9.E8Zq3HssYdRzpke4Q2jRdyf08LeuctgFKJf7KOmM_7I	2026-11-27 18:51:45.106767	2026-11-27 19:51:45.106983	2026-11-28 18:51:45.112329	f
11	f0c985d1-59eb-46b2-8f99-d25c51105931	2	a730c31314efa647b9a385a5ad85076465a9a8be51e6129b19e332c293f52e366252c6312f27591607be9039a1b4d1a827d0633f9d7ff0f15aeee4a42e90e159	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiZjBjOTg1ZDEtNTllYi00NmIyLThmOTktZDI1YzUxMTA1OTMxIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.nEGtVP1_wjCUhqL-ApW6hdcVJG5Rd7XdprOjXCxXg6k	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiJiYjIyYzM2Yy01YzAyLTQyMjUtYmJmYi02NjY0ZGRmZGZiNDMiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6ImYwYzk4NWQxLTU5ZWItNDZiMi04Zjk5LWQyNWM1MTEwNTkzMSJ9.7vrIXcfBYTAhDBS7aFWS8icURUce-tjc-2ztz1mkOAY	2026-11-29 20:31:19.893895	2026-11-29 21:31:19.894207	2026-11-30 20:31:19.904813	f
14	2dba417d-9f20-427d-9f83-cb9d2ee6aa2d	13	f133592847d9135ec77e6453225431846c2615e2aa198e86bfc732851352578286892d8cc058d683049a6e26156ebfae0d3a0976f6dfb4f742dc8d826b054f63	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiMmRiYTQxN2QtOWYyMC00MjdkLTlmODMtY2I5ZDJlZTZhYTJkIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.6ePapSAM_0bQpxfcF2WpcFNr6pR9FX0ZlXxIdGd2YPg	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiI5NjExODdkMS00ZjQxLTRlMWEtYTk3MC01MDMyOTYyODE2M2QiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjJkYmE0MTdkLTlmMjAtNDI3ZC05ZjgzLWNiOWQyZWU2YWEyZCJ9.hg30VWyyzpMbKbkf2A6b6vZsy0ZIe-Z9Pp67z2g0xF0	2026-12-03 21:03:18.82559	2026-12-04 21:03:18.825652	2026-12-04 21:03:18.830607	t
13	e7b6e9e8-6b99-4c4f-9277-b65de2566c82	2	60272f90bbece8dff704ae8f6e83cfca1ec931ef5371fb8be83f2fa7f7d4676fb242031d44b25d745c7a8ba89c6a0edc11caf0a20c1800f2fd922e2bddc407c6	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiZTdiNmU5ZTgtNmI5OS00YzRmLTkyNzctYjY1ZGUyNTY2YzgyIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.jyVXbKAphrJJx4g7TWtLAoz-V3V0fj0oeVfuYHcp_Hk	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiIxNzNjNTJlOC1iZjhhLTQ0N2QtYTFlOC01YjZhN2RiY2Y3NzQiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6ImU3YjZlOWU4LTZiOTktNGM0Zi05Mjc3LWI2NWRlMjU2NmM4MiJ9.VS7Wz4hj4pPyLBCvfnSQGML_fBjzxrZthxOI4Qrj-Bg	2026-12-03 20:02:17.794581	2026-12-03 21:02:17.79494	2026-12-04 20:02:17.803732	f
16	bbc2a6e5-dfc2-466a-b501-1daa2d379ae3	15	6c046a893421e42edf405213e74cb11f167032b2cbe1749bf838b87eeec348df7e3168deff270fe5ef9653e908e84414d488cd882cbff2413ec75987877163c5	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiYmJjMmE2ZTUtZGZjMi00NjZhLWI1MDEtMWRhYTJkMzc5YWUzIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.ceRA3XDa26v01U453m8mFVDpWC4eB5R_izhwyqJ0Sl4	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiIwZjE4YmYzZi04YjY0LTQ3YmItODc3My1iMzJiNTVlYTE4ZGQiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6ImJiYzJhNmU1LWRmYzItNDY2YS1iNTAxLTFkYWEyZDM3OWFlMyJ9.ez_dZW4UczjrxpVIJQ1PVFFBo2eA-1lGl9rIcMGsYek	2026-12-09 20:17:23.010121	2026-12-10 20:17:23.010765	2026-12-10 20:17:23.020663	t
15	6c9aff25-dd2e-47c8-ac43-fc84ff5de13e	2	8371ff9f1db51564e832c7a4b5754bc6282d5ea1c26f9c50c56f52df6b7c078d5b78660800395172c6686cb63165e4a9954a2e151afbe25ff6123f75f2e6a9aa	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiNmM5YWZmMjUtZGQyZS00N2M4LWFjNDMtZmM4NGZmNWRlMTNlIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.OwN7qWdLgpopw1ykweGqOqHmJS9SNWywdbRxCSKXMZE	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiI3MWI4YjY5Mi02OTJjLTQyY2EtOGRhMi02MzlkYzQwZTc0YTkiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjZjOWFmZjI1LWRkMmUtNDdjOC1hYzQzLWZjODRmZjVkZTEzZSJ9.mKJpcXFF4eoa50DX3zEQorv74Xb13cXSXdOQD_oPczc	2026-12-08 21:14:13.685071	2026-12-08 22:14:13.685382	2026-12-09 21:14:13.693118	f
18	966ffb55-cf1a-4171-ad83-5db12dcfaf50	17	50cfed4833857f5b2c72b91e3a6a270b67669c7fac8e4dd6c84df00732acfe8c9947c4dd176a2eaf0d1605c4b603086249879d11e747d570a45e884ece0e99c1	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiOTY2ZmZiNTUtY2YxYS00MTcxLWFkODMtNWRiMTJkY2ZhZjUwIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.gEPGWTkXfWOaE_Df65EyzDNuV0H3xOzK1E-lgs7pd80	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiI2N2QxNzQ2YS02NjRkLTRjNGEtYjU4ZC1iNzUzMmZjOTdhMDAiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6Ijk2NmZmYjU1LWNmMWEtNDE3MS1hZDgzLTVkYjEyZGNmYWY1MCJ9.h60KVm0ZNWfTabe6FCDzR383poPonxgnx2TrfWJraf8	2026-12-17 13:19:05.913857	2026-12-18 13:19:05.914254	2026-12-18 13:19:05.933377	t
17	15ca4b18-44c9-470b-a214-5f1b348dfa8e	2	c9dd29f889c7981d1f49d9315076d555c65482dee5a93b14f42a9bc802f7dbd6a7bb88b84ee07d1beeeba02919fc24e096661975be0d307970d80d44465b678b	eyJhbGciOiJIUzI1NiJ9.eyJfZ3JvdXBfdWlkIjoiYTNhZjUzZTQtNThlYi00NTdmLWEzMjItMGVjMmQwNmY2MjUxIiwidWlkIjoiMTVjYTRiMTgtNDRjOS00NzBiLWEyMTQtNWYxYjM0OGRmYThlIiwiX2FkbWluIjp0cnVlLCJfdXNlcl91aWQiOiIzYzQ5ODM0Yi1iZDUyLTRlMTgtYTUxYi0zZmUyYjk4ZTI1MTUiLCJfdXNlcl9jb2RlIjoiIiwiX2dyb3VwX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2RldiI6ZmFsc2UsIl91c2VyX25hbWUiOiJBZG1pbmlzdHJhdG9yIiwiX2dyb3VwX2NvZGUiOiIiLCJfdXNlciI6ImFkbWluIiwidG9rZW5fdHlwZSI6IkJlYXJlciJ9.q_L9gg0pU52-HLETYBwTThpwi0MrFz9lIkA0vmg1MyU	eyJhbGciOiJIUzI1NiJ9.eyJ1aWQiOiIxMDFkMWNmMy05NWYzLTQ5NjUtYjc1YS1mOGNiZWNjZDQ1M2MiLCJ0b2tlbl90eXBlIjoiQmVhcmVyIiwiZXhwaXJlc19pbiI6ODY0MDAwMDAsInRva2VuX3VpZCI6IjE1Y2E0YjE4LTQ0YzktNDcwYi1hMjE0LTVmMWIzNDhkZmE4ZSJ9.XzmK5G32pOuRhwp_Ilu0uwwaxGrs19IbPlZHuslDl_g	2026-12-16 20:16:01.859372	2026-12-16 21:16:01.859635	2026-12-17 20:16:01.868847	f
\.


--
-- Data for Name: netuno_auth_provider; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_auth_provider (id, name, code) FROM stdin;
1	LDAP	ldap
2	Google	google
3	GitHub	github
4	Discord	discord
5	Microsoft	microsoft
\.


--
-- Data for Name: netuno_auth_provider_user; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_auth_provider_user (id, uid, provider_id, user_id, code, moment, email, name, username) FROM stdin;
\.


--
-- Data for Name: netuno_client; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_client (id, uid, name, token, secret, active) FROM stdin;
\.


--
-- Data for Name: netuno_client_hit; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_client_hit (id, uid, client_id, user_id, moment) FROM stdin;
\.


--
-- Data for Name: netuno_design; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_design (id, uid, table_id, name, title, description, x, y, type, "unique", mandatory, width, height, max, min, colspan, rowspan, tdwidth, tdheight, whenresult, whenfilter, whenedit, whenview, whennew, whenexport, user_id, group_id, view_user_id, view_group_id, edit_user_id, edit_group_id, properties, firebase) FROM stdin;
10	ee19af9d-f679-4f73-8fd7-306d5a4bd6a1	3	language_id	Idioma		1	1	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"language:description"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
11	43661372-66cd-4410-9596-6e79701c161b	3	parameter_id	Parâmetro		1	2	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"configuration_parameter:description"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
12	e016073e-9d9a-4d9d-a3a9-d13c1572f928	3	value	Valor		1	3	textarea	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
14	20d4e793-ee69-407b-a43d-216412e79cdc	4	code	Código		1	1	text	t	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
15	8c740a75-7b23-467f-b9b6-3061ff207e68	4	configuration_parameter_type_id	Tipo		1	3	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"configuration_parameter_type:name"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
16	caca77ab-ea8c-45fb-95cd-f6fab85eadb6	4	description	Descrição		1	2	text	t	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
17	f66aaffc-153c-4d71-b956-143e361fa726	5	code	Código		1	2	text	t	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
18	23916b8a-5cc2-499f-b6d5-d3cdde87e49f	5	name	Nome		1	1	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
19	78fc3376-78c7-4602-8342-7073ed70b283	6	email	Email		1	2	email	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
21	2ab710c9-a490-446c-8683-54659f8cf1b6	6	message	Mensagem		1	4	textarea	f	t	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
23	ac371d77-1966-438d-9be1-fbd972ff7861	6	name	Nome		1	1	text	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
24	eec2eb5c-960c-4f32-a51b-05313f6c4c88	6	subject	Título		1	3	text	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
71	1804b061-2939-4e7b-b952-bb7f1333fc8c	13	content	Conteúdo		1	12	texthtml	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
4	598dc49e-15d6-4e8f-8c66-69aa0502a8db	1	language_id	Idioma		1	1	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"language:description"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
5	9893f152-e233-42c7-b0d2-1c520707e5e8	1	link	Ligação		1	6	text	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
7	78a1c907-6c9a-4c96-ab74-e83f500c8629	1	title	Título		1	3	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
8	1179bec0-9b1b-40c6-a4ce-f8acd70f66fe	2	code	Código		1	1	text	t	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
9	42360af8-ccf9-4b0e-9bdd-341ae17f9953	2	description	Descrição		1	2	text	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
2	afd6c96a-f488-4552-8e60-fba1b0527b4c	1	image	Imagem		1	7	image	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
13	6dc83aa8-54be-488a-b168-1f521fd6030d	3	value_img	Imagem		1	4	image	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
20	07f49fc5-5b8a-4361-b345-0a1aa5dfd0ab	6	file	File		1	6	file	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
22	e3cfdbd1-932d-42d8-82a6-cc6e5e92002d	6	moment	Momento		1	5	datetime	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT_CURRENT":{"default":"false","type":"BOOLEAN","value":"true"}}	
30	56a74ecb-c2c5-4ab8-a2d8-a03ec76ec160	8	name	Nome		1	1	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
32	fe86f96a-9872-4d3b-a54a-6cf6dd3adcc1	9	organization_id	Organização		1	1	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"organization:name"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
33	5f61a6ac-0fae-4819-a8ae-bf8dd76c632e	9	profile_id	Perfil		1	2	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"profile:name"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
34	00ac5c6a-163e-4be3-8488-0621abdc7402	9	user_group_id	Grupo		1	3	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"user_group:name"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
35	08c1c61e-85dd-4c9d-b845-159d4ceff090	10	description	Descrição 		1	6	textarea	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
36	4ecee9d4-233e-4b66-8b06-d5f311d3dfdb	10	keywords	Palavras-Chave		1	7	textarea	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
37	705e5f5c-76d7-4528-8f2e-965b2852ba1c	10	language_id	Idioma		1	1	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"language:description"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
38	fb304f1a-780f-4f78-be01-12fe19e73889	10	link	Ligação		1	3	text	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
39	3cb90148-f466-4118-a11f-63bdcad07d9f	10	menu	Menu		2	9	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"true"}}	
40	189b1e28-9bec-4b94-aa3c-c010c54c0708	10	menu_title	Menu Título		3	9	text	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
41	94505bba-a633-4e21-a912-7c451ef3e8b5	10	navigable	Navegável		1	9	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"true"}}	
42	9cfa7a24-5be0-4366-8436-e413aadf6e3a	10	organization_id	Organização		2	1	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"organization:code"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
43	f56fd82f-694a-4dba-9d7c-bd10412c5f1c	10	parent_id	Pai		1	2	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page:language_id,title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
44	c00a7251-c025-4ab9-b0f5-bc4dd0be6810	10	social_description	Descrição para as Redes Sociais		1	6	textarea	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
45	7f34bf95-eaa8-4f61-bbc0-88a5cf89c8c0	10	social_image	Imagem para as Redes Sociais		1	8	image	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
46	4159c339-5e48-40a6-b3a6-b49a74d36be4	10	sorter	Ordem		1	10	integer	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
26	d57ed53d-9e13-4ffb-98f0-72a6c143095e	7	default	Padrão		1	4	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"true"}}	
27	4fcca786-74cd-49e2-a9c1-e92ddc5dba2a	7	description	Descrição		1	3	text	t	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
28	0df49165-e573-4f37-aad8-8757b40cc86a	7	locale	Localização		1	2	text	t	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
29	ef021e8c-5019-40cb-a1a7-7169e6949c72	8	code	Código		1	2	text	t	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
50	df7c1881-41c0-4244-aabf-091f1eee6315	11	content	Conteúdo		1	11	texthtml	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
51	5c62029c-8e7e-4eb5-b47f-a737adc1c63d	11	content_invert_background	Inverter Cor de Fundo do Conteúdo		1	14	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
52	1521786b-e9d5-478e-8440-d34ad7e6052d	11	edit_mode	Modo de Edição		1	17	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
53	f422b6bc-c60c-4f75-8119-2201c5f7f64a	11	html_content	Conteúdo HTML		1	16	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
54	2b026bce-f321-4290-b2aa-def9d659ba83	11	icon	Ícone		1	21	text	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
55	8a1a63c6-11d8-4666-8f05-226e367eaff0	11	image	Imagem		1	4	image	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
56	b6168d0c-8dc7-4c5b-ab6e-8ee98d266f27	11	image_alt	Imagem Alt		1	8	textarea	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
57	cb3458ab-c939-47aa-bd91-0119dc77a83c	11	image_title	Imagem Título		1	5	text	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
58	ddb7f3e5-1814-4b2d-9282-da0a5cd35a25	11	metadata	Metadata		1	19	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
60	6057dfc2-a369-426b-8d6c-908a2135de22	11	page_version_id	Página		1	2	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_version:page_id,version"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
61	70001f89-9f99-44a2-a36b-17ecdbba471b	11	position_x	Posição X		1	10	text	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
62	7475631d-1d9a-4445-97d8-189eee110d19	11	position_y	Posição Y		2	10	text	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
63	016b3063-140d-48bb-8c17-2e8eea0cc2a4	11	sorter	Ordem		1	7	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
64	eb97befe-cb7e-4855-a51c-ad7451c015c7	11	style	Estilo		1	20	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
65	1fdc333e-3259-4cba-ba03-ae03cb2cfeac	11	title	Título		1	6	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
66	7666d922-9e96-47d9-b32c-d6311a775fcc	11	title_invert_background	Inverter Cor de Fundo do Título 		1	13	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
67	e23e8e9a-1b91-420e-a59c-f869c539dfea	11	type	Tipo		1	12	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
68	9a943faf-ca17-467d-8ee6-62eb6e4b12ec	12	action_id	Ação		1	2	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"action:language_id,title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
69	3d210cc8-e272-4443-a935-fe58f9ec707f	12	page_banner_id	Estandarte		1	1	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_banner:type_id,title,language_id"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
70	8623d501-9206-4bde-8e43-bc626e699b6b	12	sorter	Ordem		1	3	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
48	b9be71e2-4006-42e4-99a9-990d6891e1b2	10	template	Template		1	11	text	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
49	30a48757-aea8-4375-b9e8-8f4d33b00c1a	10	title	Título		1	4	text	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
74	a8b57f5a-dd26-4e14-9d2a-dda4e813340e	13	html_content	Conteúdo HTML		1	16	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
75	0399bf24-42ba-4062-892c-0fd638f3aed8	13	icon	Ícone		1	21	text	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
76	51baeb47-e21d-430f-861c-946c171a78ef	13	image	Imagem		1	5	image	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
77	54ca26ff-37c7-4fe5-ace3-5b87c36bbb85	13	image_alt	Imagem Alt		1	10	textarea	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
79	9396d55b-073b-48eb-88e1-d122647057c5	13	image_title	Imagem Título		1	6	text	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
80	b517af5c-6e4a-4573-b0ad-bc4f14e76a0a	13	metadata	Metadata		1	19	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
81	cfd391f8-f1e2-4d34-9d0e-9d0fff7a098e	13	page_row_col_id	Coluna		1	18	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_row_col:title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
82	adb864f5-c0a7-423d-ab27-8eb2ad704561	13	page_version_id	Página		1	3	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_version:page_id,version"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
83	ef5bb3f8-74cf-420c-aa17-8fb91bb44977	13	sorter	Ordem		1	8	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
84	4065060b-6b23-44c1-927d-d784d200174f	13	style	Estilo		1	20	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
85	b6d5b98f-13a5-4fe7-b74b-f9149a799992	13	title	Título		1	7	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
86	bfb2a9b7-0512-43c4-9f05-cd90e8a39454	13	title_invert_background	Inverter Cor de Fundo do Título 		1	14	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
87	c18a3f9f-17f4-4902-a1dc-ab834b04ddf3	13	type	Tipo		1	13	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
88	90d9bcf8-5faf-4a20-8c6d-5a8ded4a9ff6	14	action_id	Ação		1	2	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"action:language_id,title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
89	0a687b1a-19a5-4849-be12-a06261b1dbe0	14	page_content_id	Conteúdo		1	1	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_content:title,type_id,language_id"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
90	c188ea72-8427-4a07-829e-dc17504a654a	14	sorter	Ordem		1	3	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
91	a5e75104-c679-4ebc-8d6c-8583111a6419	15	content	Conteúdo		1	5	texthtml	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
92	b9292d06-48f4-4cae-9dbf-69c8f3c1ca68	15	content_invert_background	Inverter Cor de Fundo do Conteúdo		1	10	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
93	21f9114a-41f6-4c78-a3ef-63ec551e94d7	15	edit_mode	Modo de Edição		1	17	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
94	9b823ad7-7d5a-44cb-afe8-08f7e8cb07fb	15	html_content	Conteúdo HTML		1	16	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
95	c1d4c7d8-0f78-4383-bbc2-992d84a95366	15	icon	Ícone		1	21	text	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
96	fad6c9ef-061c-462e-b195-ed99fd6eccec	15	image	Imagem		1	6	image	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
73	7470779d-98a5-4487-9f43-05198cc9874e	13	edit_mode	Modo de Edição		1	17	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
101	374e3cc3-733f-48e2-ba52-6e160973ec45	15	style	Estilo		1	20	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
102	205c58a9-56cc-4787-bc50-333e49f4b7ad	15	title	Título		1	3	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
103	251d8eb7-311d-49db-831e-7d7f1a2d28f4	15	title_invert_background	Inverter Cor de Fundo do Título		1	9	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
104	74309696-5b8f-4efe-b999-610fb0b4a396	15	type	Tipo		1	8	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
105	ed28322e-e307-455e-89c7-0851f1856139	16	action_id	Ação		1	2	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"action:language_id,title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
106	166caf66-ba0e-4944-a60c-f2019b0aaa21	16	page_functionality_id	Funcionalidade		1	1	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_functionality:type,title,language_id"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
107	4d1d50aa-f4a3-487c-90ff-7b64093ca616	16	sorter	Ordem		1	3	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
108	c89b50fc-6ed3-4773-9a34-817a545024bd	17	content	Conteúdo		1	6	texthtml	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
109	654c2100-c144-454b-aba0-93c318fcaa85	17	content_invert_background	Inverter Cor de Fundo do Conteúdo		1	13	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
110	5d56ab88-0b55-4225-bfc9-8af6fc8e2326	17	edit_mode	Modo de Edição		1	17	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
111	37e6ceba-f536-4e15-9ec6-921c98bb5211	17	html_content	Conteúdo HTML		1	16	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
112	2a42a8bb-5d33-4541-9d75-29f252ea4f0b	17	icon	Ícone		1	21	text	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
113	6e90624e-0340-4f53-98d2-fbffa41869de	17	image	Imagem		1	7	image	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
114	d41bd5cb-191e-46b7-905e-832652184ed9	17	image_alt	Imagem Alt		1	9	textarea	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
115	05edd530-b8e2-4157-b894-2cfaabda40b9	17	image_title	Imagem Título		1	8	text	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
116	152e656c-b8d0-405e-96ea-fb856dcffddb	17	metadata	Metadata		1	19	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
117	34efbf43-1368-4edd-83fa-480427f30c1b	17	page_row_col_id	Coluna		1	18	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_row_col:title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
118	790dbb0f-76a8-4e84-b2e0-13710fefb066	17	page_version_id	Página		1	3	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_version:page_id,version"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
119	1dde25cd-331a-434d-b2f1-a6d49b7090ac	17	sorter	Ordem		1	10	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
120	577b8575-e674-407a-a3f3-61ec994bbf9b	17	style	Estilo		1	20	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
99	13658ac5-b6d0-4fa0-be76-713ef270d9f0	15	page_version_id	Página		1	2	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_version:page_id,version"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
100	8027c7ab-d1fa-40d8-b7c6-2b89ac5e304c	15	sorter	Ordem		1	7	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
136	fa83465a-0a20-4a0a-8976-ef265c6c63bc	19	sorter	Ordem		1	7	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
137	ddc809ea-99fc-45fd-8fdd-0aa4774b66b9	19	title	Título		1	2	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
139	cb7be840-a4f4-423e-894c-3e0a49c76f4f	20	organization_id	Organização		1	2	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"organization:name"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
140	d5d68c10-3aec-4739-9e03-1fb7ae9a4062	20	page_id	Página		3	1	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page:title,language_id,link"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
141	30a4db9a-bb80-4fd0-a8c6-7f9ad2de8d5f	21	content	Conteúdo		1	2	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
143	a4d92cc5-ea3f-472e-ad00-9bd8d9825500	21	icon	Ícone		1	11	text	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
144	7f221253-7be0-40be-a455-177e02783749	21	metadata	Metadata		1	9	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
124	ddc0a7d8-081e-4b2c-8c12-37d7b744fd68	18	action_id	Ação		1	2	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"action:language_id,title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
126	988aeb44-476a-4c52-ba4e-9c4dbe0723a7	18	sorter	Ordem		1	3	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
127	8b165e8e-3bdb-4653-9af5-d4c8aac6269e	19	content	Conteúdo		1	3	texthtml	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
129	feab5b87-6ef5-4f01-996c-05365d6ab92b	19	edit_mode	Modo de Edição		1	17	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
130	a18180f7-cf86-4396-a5a5-53c7088b1206	19	html_content	Conteúdo HTML		1	16	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
132	a5e8dc6e-f65a-4777-bd75-bbfd226132ff	19	image_alt	Imagem Alt		1	6	textarea	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
134	33e27fad-13f7-4426-8b2a-9055f77d1dbc	19	link	URL		1	8	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
135	3479985e-f254-4bff-91e4-58773d904f25	19	page_listing_id	Listagem		1	1	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_listing:language_id,type_id,title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
138	48807dde-995e-4159-9077-ef4e8ffd3d92	19	title_invert_background	Inverter Cor de Fundo do Título		1	9	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
142	7717b50d-5e62-4c2b-baec-6971ae1ecf55	21	horizontal_gap	Gap Horizontal		1	7	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
122	31b20e08-dfde-4247-ac3d-45653be20bcb	17	title_invert_background	Inverter Cor de Fundo do Título		1	12	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
128	2e709bb9-15e8-421e-b8fd-7352b5c9f46d	19	content_invert_background	Inverter Cor de Fundo do Conteúdo		1	10	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
131	bbbf86a5-66ec-4b02-ba0c-8f7807f1f29b	19	image	Imagem		1	4	image	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{}	
133	8262a97d-4c76-4ab3-bcc5-6115cb5559f7	19	image_title	Imagem Título		1	5	text	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
151	581deb33-e13d-454f-97fc-70f49eb75493	21	vertical_gap	Gap Vertical		1	8	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
152	e96bc355-f8ef-4349-a17a-74fe115a18eb	22	lg	LG		1	5	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
153	d0a10d44-2df4-4813-ac81-e1c6d4ea90dc	22	md	MD		1	4	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
154	87776a89-ce1d-4944-9fa8-e9e4cae742fe	22	page_row_id	Linha		1	9	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_row:title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
155	26b5c6d3-81a8-49ad-81b3-ae0f569e7235	22	sm	SM		1	3	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
156	f1ffc403-dcb4-48a7-bf7d-b60eb9147a18	22	span	Span		1	1	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
157	ad3b204e-d917-4709-a788-f0aa59d55b89	22	title	Título		1	0	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
158	c0b4513d-e8af-4bbe-b9fc-27b56e2f948c	22	xl	XL		1	6	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
159	46fe96f5-6aeb-4170-bfa3-629193bdef88	22	xs	XS		1	2	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
160	361c533c-6bd6-4a64-9a72-e60dd6c7bd0b	22	xxl	XXL		1	7	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
161	79ead012-2f25-433d-91e6-a2e54224fe91	22	xxxl	XXXL		1	8	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
162	205fdd02-fb5f-45a8-b6f9-0e518d4ac864	23	content	Conteúdo		1	1	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
163	63cc70a4-ca06-405e-9dac-303d3336193c	23	content_invert_background	Inverter Cor de Fundo do Conteúdo		1	11	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
164	062e343b-6114-47e2-aa53-d4efc042e8c0	23	edit_mode	Modo de Edição		1	17	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
146	6658bae3-cbd1-4596-b8bb-0330023e474d	21	page_version_id	Página		1	6	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_version:page_id,version"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
147	f7f2f198-16f6-417b-bdb2-049054ca151a	21	sorter	Ordem		1	4	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":"#.##0"},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"true"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
148	c480d660-0f16-4bc1-91ea-fd72a142624f	21	style	Estilo		1	10	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
149	321bf9a5-e31f-4239-9fd4-d83c9f992f5d	21	title	Título		1	1	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
150	fe369a05-e1d4-4184-ba69-eaee18177ffc	21	type	Tipo		1	5	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
167	16147453-2d8e-40e6-830a-0392806f2c10	23	image	Imagem		1	2	image	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
168	cd9d078c-1d7a-4f3f-a683-26b8d6033132	23	image_alt	Imagem Alt		1	3	textarea	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
169	40a0e429-fd5f-44c7-b13d-42b6398f3f53	23	image_title	Imagem Título		1	4	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
170	e9a7d4be-62f5-423c-8331-521cd17b1244	23	metadata	Metadata		1	19	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
171	6ee8b6ab-67b4-4ee3-8073-adc44f679d7b	23	page_row_col_id	Coluna		1	18	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_row_col:title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
172	20e278f7-5bfa-4137-a898-6f151046f4ec	23	page_version_id	Página		1	6	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_version:page_id,version"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
173	50533d54-f6e0-40b8-9de9-45362a872d8e	23	sorter	Ordem		1	7	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
174	d465537d-af2e-4f3b-8a62-36ed30a082ed	23	style	Estilo		1	20	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
175	fbd1d465-e7f6-4491-94e0-12cef76a3dfa	23	title	Título		1	8	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
176	6fb588a7-627a-42b9-a1c8-6a9c7a8ba35e	23	title_invert_background	Inverter Cor de Fundo do Título		1	10	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
177	6a10cf9a-190d-4412-9208-7add12e33488	23	type	Tipo		1	9	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
178	9a3ec12f-18fd-4a72-92e6-d11db3a0d50e	24	content	Conteúdo		1	1	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
179	cf82cdb7-b0ff-43d0-816e-58536c0fb06d	24	content_invert_background	Inverter Cor de Fundo do Conteúdo		1	9	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
180	1f0f27bc-71a0-4048-aa82-cea3c01729c0	24	edit_mode	Modo de Edição		1	17	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
181	0876790e-bfa7-4da3-a4c7-1e217e4cf1df	24	html_content	Conteúdo HTML		1	16	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
182	00561a73-1486-431d-ad77-b1a77407b7ed	24	image	Imagem		1	2	image	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
183	f21c21c8-fbc7-4ab9-a3f0-d91c432101a1	24	image_alt	Imagem Alt		1	3	textarea	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
184	f13b2cd1-ab24-4b6c-a051-a852a223e386	24	image_title	Imagem Título		1	4	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
185	a99ddb06-02ac-413c-ba72-223a94a4337b	24	page_slider_id	Slider		1	7	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_slider:language_id,type_id,title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
186	7aaf16f1-6459-4ff6-bc94-30a41b75d14e	24	sorter	Ordem		1	5	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
187	67216b85-e057-407e-b9bf-12f33b3b196f	24	title	Título		1	6	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
188	b0ba7e5c-bde1-42c9-99ad-62c793d8de96	24	title_invert_background	Inverter Cor de Fundo do Título		1	8	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
189	c951011e-bd1e-47cd-9ad0-7c22ad00b394	25	action_id	Ação		1	2	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"action:language_id,title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
190	700de7b2-9092-44a3-93ad-d0b6c3f217ff	25	page_slider_item_id	Slider		1	1	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_slider_item:title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
192	c71d80aa-2d6f-4857-bcb8-0c0f2414f39c	26	code	Código		1	1	text	t	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
194	80d4f1c5-eeb0-40b0-b5e0-02a0514e3687	27	created_at	Data de Criação		1	4	datetime	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"DEFAULT_CURRENT":{"default":"false","type":"BOOLEAN","value":"true"}}	
196	8d7fa762-dbe0-4a21-8654-f3e7d3c4b71e	27	profile_id	Perfil		1	5	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"profile:profile_user_id"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
197	2e1f26fd-5356-4a02-b9e7-1e1296a55da3	27	status_id	Estado		1	3	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_status:description"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
199	4cfb855e-bb4b-4142-b942-af228da7a905	28	avatar	Avatar		1	5	image	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
200	1ef4cb87-d488-44e1-8d36-0c0748740267	28	email	Email		1	4	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
201	1643233f-c5b7-423b-bc92-02306cf8f4f9	28	name	Nome		1	1	text	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
202	9ace776a-17ed-425b-b199-24cc767eb589	28	profile_user_id	Utilizador		1	2	user	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"ALLOW_USER_LOGGED":{"default":"false","type":"BOOLEAN","value":"false"},"GROUPS":{"default":"","type":"STRING","value":""},"GROUPS_MODE":{"default":"all|exclude|only","type":"CHOICE","value":"all"},"USERS":{"default":"","type":"STRING","value":""},"USERS_MODE":{"default":"all|exclude|only","type":"CHOICE","value":"all"}}	
203	d809713b-8d13-4a0c-829a-1ea09818dd3b	28	recovery_key	Chave de Recuperação		1	6	text	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
204	237d83a6-a7b1-42e2-ba43-c7b44b296170	28	recovery_limit	Limite de Recuperação		1	7	datetime	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{"DEFAULT_CURRENT":{"default":"false","type":"BOOLEAN","value":"false"}}	
206	ab8755a2-c066-46a9-b86d-e6c205b29c1c	29	language_id	Idioma		1	1	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"language:description"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
207	280da215-ffb4-46f2-af1a-544626821394	29	value	Valor		1	3	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
208	628d2589-f5a4-4940-a906-795556aa8813	30	code	Código		1	1	text	t	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
209	f09f30f1-82b9-42a9-80ff-edec930e2f03	30	description	Descrição		1	2	text	t	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
210	6901313f-bbbd-4b0b-98e6-8309adb6fba6	31	code	Código		1	2	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
211	c87f3c64-4d64-4128-b2d9-8cc2a2dc5dd4	31	name	Nome		1	1	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
193	565984dc-f941-496d-839e-91467c6027e3	26	description	Descrição		1	2	text	t	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
205	852b7098-e10c-406b-aa2b-f2bff5eb5f4b	29	entry_id	Chave		1	2	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"translation_entry:description"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
121	d52e78e0-851b-4664-a623-09ecb12dd5fc	17	title	Título		1	4	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
125	a17829d7-05d2-4963-b26e-af709f8efe8f	18	page_listing_id	Listagem		1	1	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_listing:type,title,language_id"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
145	79952083-c109-4c42-82b2-7fea8b0f7979	21	page_row_col_id	Coluna		1	3	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_row_col:title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
165	77cd3891-1e17-4448-9d92-1c888a9328e3	23	html_content	Conteúdo HTML		1	16	texthtml	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{}	
191	c621ed00-db69-4d68-aa40-fa20cc910387	25	sorter	Ordem		1	3	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"#.##0","type":"STRING","value":""},"MASK_REVERSE":{"default":"true","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
1	ac731020-6529-43ca-ae4c-3d052b36bead	1	content	Conteúdo		1	4	texthtml	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{}	
6	20cd6e54-30a7-4ff4-b501-ced6346bb3dc	1	parameter_id	Parâmetro		1	8	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"action_parameter:description"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
25	85947258-e736-414f-91dd-4419dbe3bcfc	7	code	Código		1	1	text	t	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
31	45caa7e1-bb80-440e-aac8-e1c51dae3753	8	parent_id	Pai		1	3	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"organization:name"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
47	42c93a94-8be2-463f-82d1-2ea5e619db4a	10	status_id	Estado		1	5	select	f	t	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_status:description"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
59	0ac0cdba-4b32-41c1-b4f1-51b8a8d4f648	11	page_row_col_id	Coluna		1	18	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_row_col:title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
72	aae043e0-d902-4641-8e50-3f507a473c4c	13	content_invert_background	Inverter Cor de Fundo do Conteúdo		1	15	checkbox	f	f	0	0	0	0	0	0	0	0	t	f	t	t	t	t	0	0	0	0	0	0	{"DEFAULT":{"default":"true","type":"BOOLEAN","value":"false"}}	
78	b67a4769-a525-4c03-b6c1-364000c705bc	13	image_max_width	Largura Máxima da Imagem		1	9	integer	f	f	0	0	0	0	0	0	0	0	f	f	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
97	7569abe6-cfc5-430b-88df-e497667f5c5f	15	metadata	Metadata		1	19	textarea	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{}	
3	a83d83ee-9e39-48ca-80a9-eab9a3524f3e	1	indication	Indicação		1	5	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
123	38418464-035e-4f93-992f-cee23ca249e5	17	type	Tipo		1	11	text	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
166	e0a6ed00-1fa7-49b1-9489-4b840b58605e	23	icon	Ícone		1	21	text	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
98	d3bff4e2-187e-4fdc-a9d3-3ac294f05355	15	page_row_col_id	Coluna		1	18	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page_row_col:title"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
212	faa8d145-c77c-4559-8156-1e2de446b3fe	19	icon	Ícone		1	18	text	f	f	0	0	0	0	0	0	0	0	f	t	t	t	t	t	0	0	0	0	0	0	{"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"}}	
195	cb09815f-0fa5-432c-b499-2e70d9080d0e	27	page_id	Página		1	1	select	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"COLUMN_SEPARATOR":{"default":" - ","type":"LINK_SEPARATOR","value":" - "},"LINK":{"default":"","type":"LINK","value":"page:title,language_id"},"MAX_COLUMN_LENGTH":{"default":"0","type":"INTEGER","value":"0"},"ONLY_ACTIVES":{"default":"false","type":"BOOLEAN","value":"false"},"SERVICE":{"default":"com/Select.netuno","type":"STRING","value":"com/Select.netuno"}}	
198	f5dc8eeb-0c2f-4fc1-a893-a67b8a33c7f8	27	version	Versão		1	2	integer	f	f	0	0	0	0	0	0	0	0	t	t	t	t	t	t	0	0	0	0	0	0	{"LARGE_NUMBERS":{"default":"false","type":"BOOLEAN","value":"false"},"MASK":{"default":"","type":"STRING","value":""},"MASK_REVERSE":{"default":"false","type":"BOOLEAN","value":"false"},"MASK_SELECTONFOCUS":{"default":"false","type":"BOOLEAN","value":"false"},"SIGN":{"default":"false","type":"BOOLEAN","value":"false"}}	
\.


--
-- Data for Name: netuno_group; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_group (id, uid, name, netuno_group, login_allowed, active, report, code, mail, config, extra) FROM stdin;
1	ac62b8a1-a74c-49fc-b0fa-8d8ea8e8b48a	Developer	-2	t	t					
2	a3af53e4-58eb-457f-a322-0ec2d06f6251	Administrator	-1	t	t					
3	961ae499-0be6-4f1b-b35a-2eb3a4d74b94	Perfil	0	f	t		profile			
\.


--
-- Data for Name: netuno_group_rule; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_group_rule (id, uid, group_id, table_id, active, rule_read, rule_write, rule_delete) FROM stdin;
\.


--
-- Data for Name: netuno_log; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_log (id, uid, user_id, group_id, moment, action, table_id, item_id, data) FROM stdin;
1	92e4d5f7-6b04-4fa8-8cad-15bc49ea74a2	0	0	2026-11-12 19:49:12.007527	1	31	1	{"code":"administrator","name":"Administrador"}
2	0b01557e-44c1-4f11-9e14-8211125c8058	0	0	2026-11-12 19:49:12.025812	1	31	2	{"code":"editor","name":"Editor"}
3	72a924d6-2a78-4e25-8de9-494dc622e9e6	0	0	2026-11-12 19:49:12.072221	1	28	1	{"avatar":"","email":"admin@admin.com","name":"admin","profile_user_id":"2","recovery_key":"","recovery_limit":""}
4	27ace04c-83bf-4139-8845-00d63b63f72e	0	0	2026-11-12 19:49:12.112272	1	8	1	{"code":"base","name":"Base","parent_id":"0"}
5	798152d4-4809-46d3-a7a1-47759fd7c111	0	0	2026-11-12 19:49:12.150436	1	9	1	{"organization_id":"1","profile_id":"1","user_group_id":"1"}
6	aab48cee-df94-4aab-a659-f3da9d6ad9e3	0	0	2026-11-12 19:49:12.189594	1	7	1	{"code":"PT","default":"true","description":"Portugu\\u00EAs","locale":"pt"}
7	993bb8fa-26f1-41a5-9c5e-cdc9ffc1bacc	0	0	2026-11-12 19:49:12.207773	1	7	2	{"code":"EN","default":"false","description":"English","locale":"en"}
8	ebde42c4-6b07-4037-a2fb-58d3df8ac543	0	0	2026-11-12 19:49:12.247408	1	26	1	{"code":"published","description":"Publicada"}
9	c6ac2c4c-e6f2-48eb-bcc3-524bd1836b57	0	0	2026-11-12 19:49:12.266749	1	26	2	{"code":"draft","description":"Rascunho"}
10	8ff91d22-ff4c-4b95-a838-e53b6ea49d52	0	0	2026-11-12 19:49:12.314269	1	10	1	{"description":"","keywords":"","language_id":"1","link":"/","menu":"true","menu_title":"In\\u00EDcio","navigable":"true","organization_id":"0","parent_id":"0","social_description":"","social_image":"","sorter":"10","status_id":"1","template":"Default","title":"P\\u00E1gina Inicial"}
11	3dfd3fc3-f64b-4cc3-a9b8-ed59f6125b7a	0	0	2026-11-12 19:49:12.3437	1	10	2	{"description":"Description","keywords":"","language_id":"2","link":"/","menu":"true","menu_title":"Home","navigable":"true","organization_id":"0","parent_id":"0","social_description":"","social_image":"","sorter":"10","status_id":"1","template":"Default","title":"Home"}
12	1978f362-a3df-4bf7-ac3f-c8fb0071bb02	0	0	2026-11-12 19:49:12.380929	1	20	1	{"organization_id":"1","page_id":"1"}
13	97f1387c-67ba-47ee-9340-ba73e7e8f414	0	0	2026-11-12 19:49:12.399918	1	20	2	{"organization_id":"1","page_id":"2"}
14	d2ef7022-d246-474d-b59c-7cd574ab195a	0	0	2026-11-12 19:49:12.483511	1	30	1	{"code":"row-editor-field-type","description":"Formul\\u00E1rio de Linha - Campo Tipo"}
15	fa16848a-4cbf-4dcd-bef5-475422d32af8	0	0	2026-11-12 19:49:12.494611	1	30	2	{"code":"row-editor-button-new-item","description":"Formul\\u00E1rio de Linha - Bot\\u00E3o Novo Item"}
16	6af65ee7-2ecb-40b3-820e-146b2e023403	0	0	2026-11-12 19:49:12.513845	1	30	3	{"code":"sortable-col-item-field-title","description":"Formul\\u00E1rio de Linha - Campo T\\u00EDtulo"}
17	30938a26-acbc-4fc8-b676-0131019af675	0	0	2026-11-12 19:49:12.529195	1	30	4	{"code":"sortable-col-item-button-edit-title","description":"Formul\\u00E1rio de Linha - Bot\\u00E3o Editar T\\u00EDtulo"}
18	ebbf447a-be0c-4a98-9e95-b52cee1ac465	0	0	2026-11-12 19:49:12.548504	1	30	5	{"code":"contact-form-validate-message-required","description":"Formul\\u00E1rio de Contato - Mensagem Valida\\u00E7\\u00E3o - Obrigat\\u00F3rio"}
19	cef3dcf1-09b6-48fe-9916-4e071cbdc319	0	0	2026-11-12 19:49:12.560799	1	30	6	{"code":"contact-form-validate-message-email","description":"Formul\\u00E1rio de Contato - Mensagem Valida\\u00E7\\u00E3o - E-mail"}
20	44f85094-ea76-4dff-aebb-3bd0179d7460	0	0	2026-11-12 19:49:12.575313	1	30	7	{"code":"contact-form-fail","description":"Formul\\u00E1rio de Contato - Falhou"}
21	3772fbcb-ea9e-4daa-a5eb-9f256dff73cd	0	0	2026-11-12 19:49:12.586998	1	30	8	{"code":"contact-form-success","description":"Formul\\u00E1rio de Contato - Sucesso"}
22	2779c56d-8031-4447-8247-c9a8d9c87a9a	0	0	2026-11-12 19:49:12.600358	1	30	9	{"code":"contact-form-name","description":"Formul\\u00E1rio de Contato - Nome"}
23	3bbd19f6-fdab-4861-bd4a-1fc700c1ca8e	0	0	2026-11-12 19:49:12.619975	1	30	10	{"code":"contact-form-email","description":"Formul\\u00E1rio de Contato - E-mail"}
24	63550cd0-dd7f-45b7-ba81-1bf30dc47d2e	0	0	2026-11-12 19:49:12.630896	1	30	11	{"code":"contact-form-subject","description":"Formul\\u00E1rio de Contato - T\\u00EDtulo"}
25	745b9b16-27f1-4db9-9c9d-ecd171862231	0	0	2026-11-12 19:49:12.647372	1	30	12	{"code":"contact-form-message","description":"Formul\\u00E1rio de Contato - Mensagem"}
26	02afc722-e542-493b-9670-ce5645912ce0	0	0	2026-11-12 19:49:12.66378	1	30	13	{"code":"contact-form-send","description":"Formul\\u00E1rio de Contato - Enviar"}
27	2cfcb5ac-c6f7-4a1d-864f-5dba01d1ffed	0	0	2026-11-12 19:49:12.680115	1	30	14	{"code":"login-form-user-blocked-message","description":"Formul\\u00E1rio de Login - Utilizador Bloqueado - Message"}
28	1246f07e-2bd1-4860-a75d-2e2643b6d277	0	0	2026-11-12 19:49:12.694945	1	30	15	{"code":"recovery-mail-message","description":"E-mail de Recupera\\u00E7\\u00E3o de Palavra-Passe - Mensagem"}
29	ff37f318-a4a6-4416-bf6c-d95610c1f6f5	0	0	2026-11-12 19:49:12.705819	1	30	16	{"code":"recovery-mail-subject","description":"E-mail de Recupera\\u00E7\\u00E3o de Palavra-Passe - Assunto"}
30	983096c6-061d-440e-8754-ab98ca923862	0	0	2026-11-12 19:49:12.721024	1	30	17	{"code":"login-form-user-blocked-description","description":"Formul\\u00E1rio de Login - Utilizador Bloqueado - Descri\\u00E7\\u00E3o"}
31	6b26e75a-ad9b-40b0-8974-4ab8d733a447	0	0	2026-11-12 19:49:12.731848	1	30	18	{"code":"login-form-subject","description":"Formul\\u00E1rio de Login - T\\u00EDtulo"}
32	dae667ff-b306-4152-96b0-e89c2b739f09	0	0	2026-11-12 19:49:12.739627	1	30	19	{"code":"login-form-username","description":"Formul\\u00E1rio de Login - Utilizador"}
33	fa3dfdce-5415-4e68-b752-ec598972f3b5	0	0	2026-11-12 19:49:12.752934	1	30	20	{"code":"login-form-password","description":"Formul\\u00E1rio de Login - Palavra-passe"}
34	482180f0-316b-4f41-8424-f29e3dde28ac	0	0	2026-11-12 19:49:12.766275	1	30	21	{"code":"login-form-wrong-credentials-message","description":"Formul\\u00E1rio de Login - Credenciais Incorretas - Message"}
35	021a878c-2d66-41bf-b966-08361c05dc34	0	0	2026-11-12 19:49:12.779764	1	30	22	{"code":"login-form-remember","description":"Formul\\u00E1rio de Login - Relembrar"}
36	485db530-417c-46eb-877e-fe93d89dbd80	0	0	2026-11-12 19:49:12.790504	1	30	23	{"code":"login-form-validate-message-required","description":"Formul\\u00E1rio de Login - Mensagem Valida\\u00E7\\u00E3o - Obrigat\\u00F3rio"}
37	3cfea68d-c30f-408c-90fc-ad99fa0d6068	0	0	2026-11-12 19:49:12.803573	1	30	24	{"code":"login-form-sign-in","description":"Formul\\u00E1rio de Login - Sign In"}
38	549c00fc-e71f-4c23-9ea2-be991c147635	0	0	2026-11-12 19:49:12.813355	1	30	25	{"code":"login-form-providers-title","description":"Formul\\u00E1rio de Login - Providers - T\\u00EDtulo"}
39	deaacf34-b03f-4517-bd02-fce9aae89274	0	0	2026-11-12 19:49:12.825029	1	30	26	{"code":"login-form-forgot-password","description":"Formul\\u00E1rio de Login - Esqueceu Palavra-passe"}
40	1b84d186-8ae7-4a14-b7f3-7868699ab973	0	0	2026-11-12 19:49:12.838583	1	30	27	{"code":"login-form-register","description":"Formul\\u00E1rio de Login - Registar"}
41	d234ac5c-b3de-4333-9a21-c493dc54c128	0	0	2026-11-12 19:49:12.84987	1	30	28	{"code":"login-form-division-title","description":"Formul\\u00E1rio de Login - Descri\\u00E7\\u00E3o da Divis\\u00E3o"}
42	b531d8f7-43e2-49b7-8ad5-3d7c08ea4c13	0	0	2026-11-12 19:49:12.866425	1	30	29	{"code":"login-form-wrong-credentials-description","description":"Formul\\u00E1rio de Login - Credenciais Incorretas - Descri\\u00E7\\u00E3o"}
43	9fdc9fac-1eee-4479-a4ee-dc7d3bf057dd	0	0	2026-11-12 19:49:12.879042	1	30	30	{"code":"login-form-invalid-username-message","description":"Formul\\u00E1rio de Login - Utilizador Inv\\u00E1lido"}
44	d2b947b2-3e26-47a7-a304-857457cc17db	0	0	2026-11-12 19:49:12.891487	1	30	31	{"code":"login-form-login-provider","description":"Formul\\u00E1rio de Login - Entrar com Providers"}
45	b26e97ce-ce83-4884-928b-adeec10f782d	0	0	2026-11-12 19:49:12.90345	1	30	32	{"code":"register-form-confirm-password","description":"Formul\\u00E1rio de Registo - Confirmar Palavra-passe"}
46	52dfe2b5-ee67-48b6-a8ad-7d52e22bd41e	0	0	2026-11-12 19:49:12.915155	1	30	33	{"code":"register-form-providers-title","description":"Formul\\u00E1rio de Registo - Providers - T\\u00EDtulo"}
47	6c83d26b-895f-4149-98c4-b4bc38da8e34	0	0	2026-11-12 19:49:12.929282	1	30	34	{"code":"register-form-subject","description":"Formul\\u00E1rio de Registo - T\\u00EDtulo"}
48	fab401b6-2ba9-4eb7-8c2a-0109e6bc863d	0	0	2026-11-12 19:49:12.944723	1	30	35	{"code":"register-form-register-provider","description":"Formul\\u00E1rio de Registo - Registar com Providers"}
49	fabf4c4b-2bcf-4340-af54-4be80ccdb3cc	0	0	2026-11-12 19:49:12.957359	1	30	36	{"code":"register-form-register","description":"Formulario de Registo - Criar Conta"}
50	5d3af6f5-fe37-4c87-b134-b464387a284a	0	0	2026-11-12 19:49:12.967349	1	30	37	{"code":"register-form-name","description":"Formul\\u00E1rio de Registo - Nome"}
51	cfe80e54-f4a8-42e2-876c-25c209adcb3e	0	0	2026-11-12 19:49:12.980689	1	30	38	{"code":"register-form-username","description":"Formul\\u00E1rio de Registo - Utilizador"}
52	6e742d8f-9ec0-40d6-be8d-9827daf3746e	0	0	2026-11-12 19:49:12.994239	1	30	39	{"code":"register-form-password","description":"Formul\\u00E1rio de Registo - Palavra-passe"}
53	4af4b085-c2c9-4cf1-a9c8-2db46fd94fd0	0	0	2026-11-12 19:49:13.006926	1	30	40	{"code":"register-form-mail","description":"Formul\\u00E1rio de Registo - E-mail"}
54	f67ad934-b3b5-45e4-9e40-bf2288b95f0f	0	0	2026-11-12 19:49:13.01652	1	30	41	{"code":"register-form-validate-message-required","description":"Formul\\u00E1rio de Registo - Mensagem Valida\\u00E7\\u00E3o - Obrigat\\u00F3rio"}
55	8b5f4646-4b71-49ee-a312-953363ba8da7	0	0	2026-11-12 19:49:13.033255	1	30	42	{"code":"register-form-division-title","description":"Formulario de Registo - Descri\\u00E7\\u00E3o da Divis\\u00E3o"}
56	d24b1b53-d242-4c26-9d60-a3af3fab5488	0	0	2026-11-12 19:49:13.052158	1	30	43	{"code":"register-form-sign-in","description":"Formul\\u00E1rio de Registo - Iniciar Sess\\u00E3o"}
57	348427fe-83cc-4220-b2d1-51496cc340a1	0	0	2026-11-12 19:49:13.068655	1	30	44	{"code":"register-form-mail-valid-message","description":"Formul\\u00E1rio de Registo - Valida\\u00E7\\u00E3o de E-mail - Mensagem"}
58	c70a0c9c-6740-49d6-9afe-9aa244c09683	0	0	2026-11-12 19:49:13.079512	1	30	45	{"code":"register-form-name-valid-message","description":"Formul\\u00E1rio de Registo - Valida\\u00E7\\u00E3o de Nome - Mensagem"}
59	775e9dea-3790-40b3-bb26-df7d575531c3	0	0	2026-11-12 19:49:13.089862	1	30	46	{"code":"register-form-username-valid-message","description":"Formul\\u00E1rio de Registo - Valida\\u00E7\\u00E3o de Utilizador - Mensagem"}
60	6c245747-4243-4ffb-9065-bbc8d880981f	0	0	2026-11-12 19:49:13.104426	1	30	47	{"code":"register-form-password-valid-message","description":"Formul\\u00E1rio de Registo - Valida\\u00E7\\u00E3o de Palavra-passe - Mensagem"}
61	5538a3a0-c72d-4f95-9b71-fd65364ffbd4	0	0	2026-11-12 19:49:13.117412	1	30	48	{"code":"register-form-passwords-not-equals-message","description":"Formul\\u00E1rio de Registo - Palavras-passes Diferentes - Mensagem"}
62	3361ab0c-c171-4b25-a9b2-ab0df6dfc718	0	0	2026-11-12 19:49:13.135191	1	30	49	{"code":"register-form-success-description","description":"Formul\\u00E1rio de Registo - Sucesso - Descri\\u00E7\\u00E3o"}
63	0bc7690c-a5d0-441f-bd88-951d4d9eaf2a	0	0	2026-11-12 19:49:13.152078	1	30	50	{"code":"register-form-success-message","description":"Formul\\u00E1rio de Registo - Sucesso - Mensagem"}
64	a5a7d457-56db-4688-bbf0-9d94daea184b	0	0	2026-11-12 19:49:13.165736	1	30	51	{"code":"register-form-existing-mail-message","description":"Formul\\u00E1rio de Registo - E-mail Existente - Mensagem"}
65	f8cd2e05-b20d-48e1-b5a3-ac13fab2d20b	0	0	2026-11-12 19:49:13.175787	1	30	52	{"code":"register-form-existing-mail-description","description":"Formul\\u00E1rio de Registo - E-mail Existente - Descri\\u00E7\\u00E3o"}
66	5d07818b-55f5-4691-a0fc-0e11284ece51	0	0	2026-11-12 19:49:13.18854	1	30	53	{"code":"register-form-existing-username-message","description":"Formul\\u00E1rio de Registo - Utilizador Existente - Mensagem"}
67	30d269be-ad92-4d58-819e-58504bf4de6b	0	0	2026-11-12 19:49:13.200602	1	30	54	{"code":"register-form-existing-username-description","description":"Formul\\u00E1rio de Registo - Utilizador Existente - Descri\\u00E7\\u00E3o"}
68	b5405edc-2bb4-4441-9720-710e05fa390f	0	0	2026-11-12 19:49:13.211366	1	30	55	{"code":"register-form-failed-message","description":"Formul\\u00E1rio de Registo - Falha - Mensagem"}
69	dbb1a23b-0643-41b8-9b7a-66b763a02639	0	0	2026-11-12 19:49:13.224381	1	30	56	{"code":"register-form-failed-description","description":"Formul\\u00E1rio de Registo - Falha - Descri\\u00E7\\u00E3o"}
70	77807a07-614a-430b-8945-86b56284f5b1	0	0	2026-11-12 19:49:13.236044	1	30	57	{"code":"profile-form-name-validate-message","description":"Formul\\u00E1rio do Perfil - Valida\\u00E7\\u00E3o Nome - Mensagem"}
71	07bad015-a253-451f-9d29-ef8cb79d43b9	0	0	2026-11-12 19:49:13.246777	1	30	58	{"code":"page-form-sorter","description":"P\\u00E1ginas - Formul\\u00E1rio - Campo - Ordem"}
72	eee1743a-c4ef-448a-a396-e6d03e899743	0	0	2026-11-12 19:49:13.260568	1	30	59	{"code":"recovery-modal-title","description":"Modal Recuperar Acesso - T\\u00EDtulo"}
73	d5efe231-93ed-4303-91bc-c931ba662e1f	0	0	2026-11-12 19:49:13.274265	1	30	60	{"code":"profile-form-mail-validate-message","description":"Formul\\u00E1rio do Perfil - Valida\\u00E7\\u00E3o do E-mail - Mensagem"}
74	e30ef010-3966-4d71-8bb0-08795578fd08	0	0	2026-11-12 19:49:13.28597	1	30	61	{"code":"recovery-form-title","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - T\\u00EDtulo"}
75	02c46685-835b-4cbe-bee9-827c97ffb2c4	0	0	2026-11-12 19:49:13.298697	1	30	62	{"code":"recovery-form-failed-description","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - Falha - Descri\\u00E7\\u00E3o"}
76	edcb382e-c630-4c71-80bc-013a2b1b31b1	0	0	2026-11-12 19:49:13.310768	1	30	63	{"code":"profile-form-image-upload","description":"Formul\\u00E1rio do Perfil - Imagem - Carregar Outra"}
77	969afeee-ae25-4977-b332-a7f355acbbd6	0	0	2026-11-12 19:49:13.325316	1	30	64	{"code":"profile-form-validate-password-message","description":"Formul\\u00E1rio do Perfil - Valida\\u00E7\\u00E3o de Palavra-passe - Mensagem"}
78	f44c29a5-12b2-4e0a-8e2f-1f451a77dd59	0	0	2026-11-12 19:49:13.339824	1	30	65	{"code":"recovery-form-passwords-not-equals-message","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - Palavras-passes Diferentes - Mensagem"}
79	f74914ad-f778-465d-94e8-30bace6483c1	0	0	2026-11-12 19:49:13.35405	1	30	66	{"code":"profile-form-password-not-equals-message","description":"Formul\\u00E1rio do Perfil - Palavras-passes Diferentes - Mensagem"}
80	3e8e26e6-3f1f-4a5c-b524-802911fe030e	0	0	2026-11-12 19:49:13.366652	1	30	67	{"code":"profile-page-general-info","description":"P\\u00E1gina de Perfil - Informa\\u00E7\\u00F5es Gerais"}
81	31310805-2bb3-45d2-b4cc-7c89c096ca64	0	0	2026-11-12 19:49:13.379876	1	30	68	{"code":"profile-form-success-message","description":"Formul\\u00E1rio do Perfil - Sucesso - Mensagem"}
82	f4ed6ea3-99c3-4d31-86ac-543e429635c3	0	0	2026-11-12 19:49:13.394972	1	30	69	{"code":"recovery-modal-mail","description":"Modal de Recupera\\u00E7\\u00E3o de Acesso - E-mail"}
83	81c66752-5c4d-4f22-a699-95fe95431329	0	0	2026-11-12 19:49:13.412755	1	30	70	{"code":"recovery-modal-validate-message-required","description":"Modal de Recupera\\u00E7\\u00E3o de Acesso - Mensagem Valida\\u00E7\\u00E3o - Obrigat\\u00F3rio"}
84	feecc882-10d4-40df-b310-c9791ccec733	0	0	2026-11-12 19:49:13.429243	1	30	71	{"code":"recovery-modal-mail-valid-message","description":"Modal de Recupera\\u00E7\\u00E3o de Acesso - Valida\\u00E7\\u00E3o de E-mail - Mensagem"}
85	9461acce-9856-4881-94b9-20619d27d33a	0	0	2026-11-12 19:49:13.444959	1	30	72	{"code":"recovery-modal-cancel","description":"Modal de Recupera\\u00E7\\u00E3o de Acesso - Cancelar"}
86	ce5c036d-467a-4071-98b4-3fcf26ecaedf	0	0	2026-11-12 19:49:13.463333	1	30	73	{"code":"recovery-modal-send","description":"Modal de Recupera\\u00E7\\u00E3o de Acesso - Enviar"}
87	5ea85cd0-ad49-4f71-ba01-682bbb1e09cc	0	0	2026-11-12 19:49:13.478919	1	30	74	{"code":"recovery-modal-success-message","description":"Modal de Recupera\\u00E7\\u00E3o de Acesso - Sucesso - Mensagem"}
88	dc721d86-9a88-47de-a808-2d9653dcfc66	0	0	2026-11-12 19:49:13.489403	1	30	75	{"code":"recovery-modal-success-description","description":"Modal de Recupera\\u00E7\\u00E3o de Acesso - Sucesso - Descri\\u00E7\\u00E3o"}
89	23cadcd4-ee58-400d-8637-2f84f8b8cafb	0	0	2026-11-12 19:49:13.503744	1	30	76	{"code":"recovery-modal-failed-message","description":"Modal de Recupera\\u00E7\\u00E3o de Acesso - Failed - Message"}
90	50938c65-4cf0-414d-9012-db4279b6b00c	0	0	2026-11-12 19:49:13.515802	1	30	77	{"code":"recovery-modal-failed-description","description":"Modal de Recupera\\u00E7\\u00E3o de Acesso - Failed - Descri\\u00E7\\u00E3o"}
91	2abeaabb-bc80-455a-bb2f-aab40d675382	0	0	2026-11-12 19:49:13.53111	1	30	78	{"code":"profile-form-success-description","description":"Formul\\u00E1rio do Perfil - Sucesso - Descri\\u00E7\\u00E3o"}
92	033de894-1ede-4041-8348-d78fa258e0bd	0	0	2026-11-12 19:49:13.547448	1	30	79	{"code":"recovery-form-password","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - Palavra-passe"}
93	7809b2b4-00e1-4d98-8a07-4f310aa01848	0	0	2026-11-12 19:49:13.562619	1	30	80	{"code":"profile-form-user-exists-message","description":"Formul\\u00E1rio do Perfil - Utilizador Existente - Mensagem"}
94	b7c40df7-6b77-4b86-b684-2daa3e745a35	0	0	2026-11-12 19:49:13.576874	1	30	81	{"code":"recovery-form-reset-password","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - Redefinir Palavra-passe"}
95	c23945c1-9c5f-4c59-817b-b07bbcad9019	0	0	2026-11-12 19:49:13.591094	1	30	82	{"code":"profile-form-user-exists-description","description":"Formul\\u00E1rio do Perfil - Utilizador Existente - Descri\\u00E7\\u00E3o"}
96	6a9924e7-0a49-4747-8596-8ba52bb6a884	0	0	2026-11-12 19:49:13.602783	1	30	83	{"code":"recovery-form-validate-message-required","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - Mensagem Valida\\u00E7\\u00E3o - Obrigat\\u00F3rio"}
97	aeddb5a6-9d5c-4855-9bec-fc0ce43a8d66	0	0	2026-11-12 19:49:13.616181	1	30	84	{"code":"profile-form-failed-message","description":"Formul\\u00E1rio do Perfil - Falha - Mensagem"}
98	3f3c22f3-d0db-4fe4-8a7a-f6961944499d	0	0	2026-11-12 19:49:13.629558	1	30	85	{"code":"recovery-form-password-valid-message","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - Valida\\u00E7\\u00E3o de Palavra-passe"}
99	c46073c7-7d50-4b1b-a386-f48b9ef39217	0	0	2026-11-12 19:49:13.643023	1	30	86	{"code":"recovery-form-success-message","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - Sucesso - Mensagem"}
100	8f0b8d10-ba3e-4067-a009-dd22e3ed588f	0	0	2026-11-12 19:49:13.654762	1	30	87	{"code":"profile-form-failed-description","description":"Formul\\u00E1rio do Perfil - Falha - Descri\\u00E7\\u00E3o"}
101	9dd823dc-6f94-4a3f-a0c3-e140ab782ee9	0	0	2026-11-12 19:49:13.670247	1	30	88	{"code":"recovery-form-success-description","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - Sucesso - Descri\\u00E7\\u00E3o"}
102	dcbbbd8d-8b34-43b8-b764-9d2556a16f7a	0	0	2026-11-12 19:49:13.682571	1	30	89	{"code":"recovery-form-failed-message","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - Falha - Mensagem"}
103	ac7b77cc-e981-432d-a74a-dcc18ca7df79	0	0	2026-11-12 19:49:13.704883	1	30	90	{"code":"profile-page-previous","description":"P\\u00E1gina de Perfil - Voltar atr\\u00E1s"}
104	2f168b5c-e5e5-48ed-8a39-3c1dac0fce79	0	0	2026-11-12 19:49:13.72065	1	30	91	{"code":"profile-page-title","description":"P\\u00E1gina de Perfil - T\\u00EDtulo"}
105	21e57444-93e9-4116-ada2-e8867726818f	0	0	2026-11-12 19:49:13.734054	1	30	92	{"code":"profile-form-image-scale","description":"Formul\\u00E1rio do Perfil - Imagem - Dimensionar"}
106	ddd3504e-7a4b-4199-bbbb-0f1b2ba01b2f	0	0	2026-11-12 19:49:13.744646	1	30	93	{"code":"profile-form-name","description":"Formul\\u00E1rio do Perfil - Nome"}
107	2c2c8250-6727-4431-94b2-516d9cf2afed	0	0	2026-11-12 19:49:13.760969	1	30	94	{"code":"profile-form-username","description":"Formul\\u00E1rio do Perfil - Utilizador"}
108	9bd09778-4941-47e9-98e1-6288f4cbc536	0	0	2026-11-12 19:49:13.77328	1	30	95	{"code":"profile-form-image-ratation","description":"Formul\\u00E1rio do Perfil - Imagem - Rodar"}
109	67fac07c-76f8-4e69-bb9e-8481ad6733d8	0	0	2026-11-12 19:49:13.793803	1	30	96	{"code":"profile-form-mail","description":"Formul\\u00E1rio do Perfil - E-mail"}
110	c83a3331-572d-4f7b-8bb0-d074d470b39b	0	0	2026-11-12 19:49:13.808437	1	30	97	{"code":"profile-form-password","description":"Formul\\u00E1rio do Perfil - Palavra-passe"}
111	18fa6c58-9573-4f79-ac95-e6bec847cd00	0	0	2026-11-12 19:49:13.823669	1	30	98	{"code":"profile-form-image-background-color","description":"Formul\\u00E1rio do Perfil - Imagem - Cor de Fundo"}
112	642e8b02-bace-4ad9-84ec-e690c4813f1d	0	0	2026-11-12 19:49:13.837767	1	30	99	{"code":"profile-form-confirm-password","description":"Formul\\u00E1rio do Perfil - Confirme Palavra-passe"}
113	94283f40-8729-4913-a0b6-3b435fd58186	0	0	2026-11-12 19:49:13.85364	1	30	100	{"code":"profile-form-update","description":"Formul\\u00E1rio do Perfil - Atualizar Perfil"}
114	49e4f776-18ff-44b5-a296-da5c5bc66f28	0	0	2026-11-12 19:49:13.872068	1	30	101	{"code":"profile-form-image-background-color-description","description":"Formul\\u00E1rio do Perfil - Imagem - Cor de Fundo - Descri\\u00E7\\u00E3o"}
115	ff97f351-f5ba-4f05-b6ab-b5528bd38973	0	0	2026-11-12 19:49:13.889457	1	30	102	{"code":"profile-form-validate-message-required","description":"Formul\\u00E1rio do Perfil - Mensagem Valida\\u00E7\\u00E3o - Obrigat\\u00F3rio"}
116	f2178a5d-6f22-47f3-8e7f-3f89da8c28cd	0	0	2026-11-12 19:49:13.907312	1	30	103	{"code":"profile-form-image-undo","description":"Formul\\u00E1rio do Perfil - Imagem - Desfazer"}
117	a272a112-fa2e-43bd-b938-55746415b027	0	0	2026-11-12 19:49:13.92511	1	30	104	{"code":"profile-form-image-config","description":"Formul\\u00E1rio do Perfil - Imagem - Configurar"}
118	9ad8b380-4832-4f35-bb0d-7ec48448394f	0	0	2026-11-12 19:49:13.938636	1	30	105	{"code":"side-menu-options-manage","description":"Menu Lateral - Op\\u00E7\\u00F5es - Gest\\u00E3o"}
119	ac9e39db-9b0d-4446-9a44-10092d569107	0	0	2026-11-12 19:49:13.96033	1	30	106	{"code":"side-menu-options-pages","description":"Menu Lateral - Op\\u00E7\\u00F5es - P\\u00E1ginas"}
120	7978bfeb-f574-4816-916d-73e62e4ab1f3	0	0	2026-11-12 19:49:13.986032	1	30	107	{"code":"side-menu-options-users","description":"Menu Lateral - Op\\u00E7\\u00F5es - Utilizadores"}
121	3d00c4f9-073a-41f7-bef7-e512d57acbfb	0	0	2026-11-12 19:49:14.002977	1	30	108	{"code":"side-menu-options-actions","description":"Menu Lateral - Op\\u00E7\\u00F5es - A\\u00E7\\u00F5es"}
122	f0a509ce-a780-4f5e-a62b-1d4c575b1d1d	0	0	2026-11-12 19:49:14.021564	1	30	109	{"code":"language-table-inactive-success-message","description":"Tabela de Idioma - Desactivar - Sucesso - Mensagem"}
123	84ece2d0-e54c-4cb9-95ad-1421ad3912e5	0	0	2026-11-12 19:49:14.039377	1	30	110	{"code":"side-menu-options-languages","description":"Menu Lateral - Op\\u00E7\\u00F5es - Idiomas"}
124	c27dabb6-dc2c-4bee-8bcb-c6ee58a83a0d	0	0	2026-11-12 19:49:14.05423	1	30	111	{"code":"side-menu-options-configurations","description":"Menu Lateral - Op\\u00E7\\u00F5es - Configura\\u00E7\\u00F5es"}
125	85acd687-9a7a-48b8-967a-29028b2bd0ae	0	0	2026-11-12 19:49:14.070168	1	30	112	{"code":"side-menu-options-translations","description":"Menu Lateral - Op\\u00E7\\u00F5es - Tradu\\u00E7\\u00F5es"}
126	37b75897-00ba-4c69-92f4-4150232303fe	0	0	2026-11-12 19:49:14.090912	1	30	113	{"code":"user-menu-edit-profile","description":"Menu Utilizador - Editar Perfil"}
127	38e11125-9d4c-4935-b235-99941e8a27d6	0	0	2026-11-12 19:49:14.107356	1	30	114	{"code":"user-menu-return-site","description":"Menu Utilizador - Voltar ao site"}
128	58166034-f54e-47b3-95b6-e57ffa3ea33a	0	0	2026-11-12 19:49:14.128433	1	30	115	{"code":"user-menu-sign-out","description":"Menu Utilizador - Terminar Sess\\u00E3o"}
129	387922a5-d683-4815-b777-ad59db6c2617	0	0	2026-11-12 19:49:14.146708	1	30	116	{"code":"side-menu-load-user-info-failed-message","description":"Menu Lateral - Falha ao Carregar Utilizador - Mensagem"}
130	bbbb4bc7-05bf-4144-a98f-c5298393c277	0	0	2026-11-12 19:49:14.168903	1	30	117	{"code":"side-menu-load-user-info-failed-description","description":"Menu Lateral - Falha ao Carregar Utilizador - Descri\\u00E7\\u00E3o"}
131	779a9508-a863-4383-9a27-a5ab3db82ed8	0	0	2026-11-12 19:49:14.187981	1	30	118	{"code":"page-page-title","description":"P\\u00E1gina de P\\u00E1ginas - T\\u00EDtulo"}
132	8fa3665c-0162-4461-801e-1b1cfcd7ebdd	0	0	2026-11-12 19:49:14.207055	1	30	119	{"code":"page-table-language","description":"Tabela de P\\u00E1ginas - Idioma"}
133	a45c12ab-b134-4bf5-bdb2-d2a9c2db5585	0	0	2026-11-12 19:49:14.226982	1	30	120	{"code":"page-table-title","description":"Tabela de P\\u00E1ginas - T\\u00EDtulo"}
134	29d0e5e9-29ea-4ffd-992a-51c5031b1026	0	0	2026-11-12 19:49:14.239605	1	30	121	{"code":"page-table-template","description":"Tabela de P\\u00E1ginas - Template"}
135	1c4ad302-7eb1-4012-af61-6659c8ff77e3	0	0	2026-11-12 19:49:14.25684	1	30	122	{"code":"page-table-link","description":"Tabela de P\\u00E1ginas - Liga\\u00E7\\u00E3o"}
136	bcb24c9f-267a-4134-932e-dd061cb86c36	0	0	2026-11-12 19:49:14.27565	1	30	123	{"code":"page-table-menu","description":"Tabela de P\\u00E1ginas - Menu"}
137	966190b3-444a-4a1b-b15d-9bb7377279f2	0	0	2026-11-12 19:49:14.289683	1	30	124	{"code":"page-table-actions","description":"Tabela de P\\u00E1ginas - A\\u00E7\\u00F5es"}
138	3807b121-0b24-4585-b503-286b41cbc39f	0	0	2026-11-12 19:49:14.311365	1	30	125	{"code":"user-page-title","description":"P\\u00E1gina de Utilizadores - T\\u00EDtulo"}
139	d8be7394-ab5b-4f74-b110-70925aa24819	0	0	2026-11-12 19:49:14.328018	1	30	126	{"code":"user-page-new","description":"P\\u00E1gina de Utilizadores - Novo"}
140	13a45204-47ac-4554-98b1-ce3487dbf2df	0	0	2026-11-12 19:49:14.340931	1	30	127	{"code":"user-table-active","description":"Tabela de Utilizadores - Activo"}
141	f918a79d-c612-4321-acc1-40b1f25dacd1	0	0	2026-11-12 19:49:14.360395	1	30	128	{"code":"user-table-name","description":"Tabela de Utilizadores - Nome"}
142	dc26cffc-24cb-4349-9492-8d916a3242d8	0	0	2026-11-12 19:49:14.379898	1	30	129	{"code":"user-table-mail","description":"Tabela de Utilizadores - E-mail"}
143	190ce6ec-b022-4fbe-92c3-3d10cd5a1554	0	0	2026-11-12 19:49:14.398264	1	30	130	{"code":"user-table-group","description":"Tabela de Utilizadores - Grupo"}
144	0fde48b1-8bfc-49fb-8245-4e504053fd98	0	0	2026-11-12 19:49:14.420566	1	30	131	{"code":"user-table-actions","description":"Tabela de Utilizadores - A\\u00E7\\u00F5es"}
145	8b38489a-7ef8-45b0-a8c2-c5a084e0af66	0	0	2026-11-12 19:49:14.438875	1	30	132	{"code":"user-table-actions-edit-title","description":"Tabela de Utilizadores - A\\u00E7\\u00F5es - Editar - T\\u00EDtulo"}
146	538f384a-f8ea-42f1-9b9e-6fc9d9a30781	0	0	2026-11-12 19:49:14.455961	1	30	133	{"code":"user-table-user","description":"Tabela de Utilizadores - Utilizador"}
147	28fd9dab-12dc-4364-a6ef-45c9859065c8	0	0	2026-11-12 19:49:14.473077	1	30	134	{"code":"user-table-active-success-message","description":"Tabela de Utilizadores - Ativo - Sucesso - Mensagem"}
148	8fd4a7c3-638d-4bc8-b88a-1bb3cd1c2d7a	0	0	2026-11-12 19:49:14.490664	1	30	135	{"code":"user-table-active-success-description","description":"Tabela de Utilizadores - Ativo - Sucesso - Descri\\u00E7\\u00E3o"}
149	b1a9bcd2-ee0a-4d58-a417-46f68b452040	0	0	2026-11-12 19:49:14.504517	1	30	136	{"code":"user-table-active-failed-message","description":"Tabela de Utilizadores - Ativo - Failed - Mensagem"}
150	979f9e0e-c5c9-46a6-88d8-c90b7aa8cf8a	0	0	2026-11-12 19:49:14.520444	1	30	137	{"code":"user-table-active-failed-description","description":"Tabela de Utilizadores - Ativo - Failed - Descri\\u00E7\\u00E3o"}
151	00698ff8-7829-477b-bd46-50577c138534	0	0	2026-11-12 19:49:14.53822	1	30	138	{"code":"user-table-load-failed-message","description":"Tabela de Utilizadores - Falha no Carregamento - Mensagem"}
152	171cd7a9-2ee5-4d0d-b261-6230c377631a	0	0	2026-11-12 19:49:14.551671	1	30	139	{"code":"user-table-load-failed-description","description":"Tabela de Utilizadores - Falha no Carregamento - Descri\\u00E7\\u00E3o"}
153	8e2f7d19-6b8a-4666-b31a-2767ccf27da2	0	0	2026-11-12 19:49:14.568164	1	30	140	{"code":"user-table-inactive-success-message","description":"Tabela de Utilizadores - Inativo - Sucesso - Mensagem"}
154	6043feaa-ef6c-4299-afcf-972a5548c251	0	0	2026-11-12 19:49:14.583878	1	30	141	{"code":"user-table-inactive-success-description","description":"Tabela de Utilizadores - Inativo - Sucesso - Description"}
155	cbbbddf4-b5e3-4f45-90dd-e8b02833078f	0	0	2026-11-12 19:49:14.599091	1	30	142	{"code":"user-table-inactive-failed-description","description":"Tabela de Utilizadores - Inativo - Falha - Descri\\u00E7\\u00E3o"}
156	944aef22-0a48-4db9-8d24-7c095ab3ca52	0	0	2026-11-12 19:49:14.61147	1	30	143	{"code":"user-table-inactive-failed-message","description":"Tabela de Utilizadores - Inativo - Falha - Mensagem"}
157	7b840a70-815c-4961-a78a-eae251f20279	0	0	2026-11-12 19:49:14.629624	1	30	144	{"code":"action-table-active","description":"Tabela de A\\u00E7\\u00F5es - Activo"}
158	eda0e685-ab56-4144-bbdc-c99df4eb5bce	0	0	2026-11-12 19:49:14.648909	1	30	145	{"code":"action-table-language","description":"Tabela de A\\u00E7\\u00F5es - Idioma"}
159	e426735f-665b-4aea-98d7-0b9ad8ff32bc	0	0	2026-11-12 19:49:14.667288	1	30	146	{"code":"action-table-title","description":"Tabela de A\\u00E7\\u00F5es - T\\u00EDtulo"}
160	d7b813ee-3d7b-4528-af5e-bfac766b64a3	0	0	2026-11-12 19:49:14.681786	1	30	147	{"code":"action-table-content","description":"Tabela de A\\u00E7\\u00F5es - Conte\\u00FAdo"}
161	c2945f00-edb2-4b8a-ac4a-3c1d44ad8170	0	0	2026-11-12 19:49:14.700187	1	30	148	{"code":"action-table-indication","description":"Tabela de A\\u00E7\\u00F5es - Indica\\u00E7\\u00E3o"}
162	610926c5-b47d-4751-8558-55a33902fa60	0	0	2026-11-12 19:49:14.718859	1	30	149	{"code":"action-table-link","description":"Tabela de A\\u00E7\\u00F5es - Liga\\u00E7\\u00E3o"}
163	43432190-ff7c-41c9-8c39-09c5424ca708	0	0	2026-11-12 19:49:14.739131	1	30	150	{"code":"action-table-actions","description":"Tabela de A\\u00E7\\u00F5es - A\\u00E7\\u00F5es"}
164	d4988784-fb43-47f9-8454-39fafe97f405	0	0	2026-11-12 19:49:14.75425	1	30	151	{"code":"action-page-title","description":"P\\u00E1gina de A\\u00E7\\u00F5es - T\\u00EDtulo"}
165	e3758f37-39a6-49c7-975b-f543fd99d19e	0	0	2026-11-12 19:49:14.769215	1	30	152	{"code":"action-modal-new-title","description":"Modal de A\\u00E7\\u00F5es - T\\u00EDtulo - Nova"}
166	c90e5870-fcb2-41b7-8f39-e6527d79d875	0	0	2026-11-12 19:49:14.788213	1	30	153	{"code":"action-modal-edit-title","description":"Modal de A\\u00E7\\u00F5es - T\\u00EDtulo - Editar"}
167	00c76ec5-68fd-4399-af4d-67db04bade0e	0	0	2026-11-12 19:49:14.80566	1	30	154	{"code":"action-form-language","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Idioma"}
168	1c34d5a4-ab90-4856-b8b9-221b37f54736	0	0	2026-11-12 19:49:14.820933	1	30	155	{"code":"action-form-title","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - T\\u00EDtulo"}
169	6dc71bd3-d07a-4ba9-b985-fa192adb3c61	0	0	2026-11-12 19:49:14.83916	1	30	156	{"code":"action-form-content","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Conte\\u00FAdo"}
170	8baacf0d-76bd-44df-89a5-d73e2ac2d4d3	0	0	2026-11-12 19:49:14.858742	1	30	157	{"code":"action-form-indication","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Indica\\u00E7\\u00E3o"}
171	2de97144-49af-433c-a131-ff030c1d66d7	0	0	2026-11-12 19:49:14.872833	1	30	158	{"code":"action-form-link","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Liga\\u00E7\\u00E3o"}
172	9e4b29b6-11cb-48e2-b92c-5d7eea2d018e	0	0	2026-11-12 19:49:14.886104	1	30	159	{"code":"action-form-active","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Activo"}
173	5a416612-8f45-4648-9c07-4374d8ceb160	0	0	2026-11-12 19:49:14.900791	1	30	160	{"code":"action-form-image","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Imagem"}
174	2a1cce74-ee84-4baf-b755-82099f3e4ab3	0	0	2026-11-12 19:49:14.918738	1	30	161	{"code":"action-form-cancel","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Cancelar"}
175	52e3d57d-43e7-449c-af42-9bd5d8c1d2b8	0	0	2026-11-12 19:49:14.934559	1	30	162	{"code":"action-form-save","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Guardar"}
176	d034157b-ea58-4add-83b6-0f2068c5298e	0	0	2026-11-12 19:49:14.949027	1	30	163	{"code":"page-modal-new-title","description":"Modal de P\\u00E1ginas - T\\u00EDtulo - Nova"}
177	322252d9-f3c5-4877-80ee-ae1ae8620644	0	0	2026-11-12 19:49:14.967392	1	30	164	{"code":"page-modal-edit-title","description":"Modal de P\\u00E1ginas - T\\u00EDtulo - Editar"}
178	60afe2b7-c19b-4511-a6a6-a150bc64e4b7	0	0	2026-11-12 19:49:14.984959	1	30	165	{"code":"page-page-sync","description":"P\\u00E1ginas - Bot\\u00E3o - Sincronizar"}
179	5472a798-2b52-4356-bf80-9100829f6e3b	0	0	2026-11-12 19:49:15.001009	1	30	166	{"code":"page-form-title","description":"Formul\\u00E1rio de P\\u00E1ginas - T\\u00EDtulo"}
180	8fed2767-7591-4ae4-aef7-d9a1633e1f82	0	0	2026-11-12 19:49:15.01222	1	30	167	{"code":"page-form-description","description":"Formul\\u00E1rio de P\\u00E1ginas - Descri\\u00E7\\u00E3o"}
181	185fe0dc-0861-4844-ae61-6bf5c35a5ec9	0	0	2026-11-12 19:49:15.028482	1	30	168	{"code":"page-form-keywords","description":"Formul\\u00E1rio de P\\u00E1ginas - Palavras-Chave"}
182	32d9bc44-357e-46b4-b858-cf74d3a9aad6	0	0	2026-11-12 19:49:15.045893	1	30	169	{"code":"page-form-link","description":"Formul\\u00E1rio de P\\u00E1ginas - Liga\\u00E7\\u00E3o"}
183	65ff5eb1-f65a-4924-a056-661212d13aa8	0	0	2026-11-12 19:49:15.065104	1	30	170	{"code":"page-form-parent","description":"Formul\\u00E1rio de P\\u00E1ginas - P\\u00E1gina Parente"}
184	aa772f1f-5557-46b4-bc41-f65e922e9734	0	0	2026-11-12 19:49:15.076567	1	30	171	{"code":"page-form-menu","description":"Formul\\u00E1rio de P\\u00E1ginas - Mostrar no Menu"}
185	e4707da9-1718-43a3-972b-35bfbc3c4e9e	0	0	2026-11-12 19:49:15.094448	1	30	172	{"code":"page-form-navigable","description":"Formul\\u00E1rio de P\\u00E1ginas - Naveg\\u00E1vel"}
186	7194bfb7-df9e-4f68-8e8e-c9aabc271790	0	0	2026-11-12 19:49:15.113641	1	30	173	{"code":"page-form-menu-title","description":"Formul\\u00E1rio de P\\u00E1ginas - T\\u00EDtulo no Menu"}
187	646f1808-9b78-407a-854d-7c0a6707b3cb	0	0	2026-11-12 19:49:15.130387	1	30	174	{"code":"page-form-cancel","description":"Formul\\u00E1rio de P\\u00E1ginas - Cancelar"}
188	6c109542-0089-4dd7-ad76-bb6a673789c9	0	0	2026-11-12 19:49:15.143573	1	30	175	{"code":"page-form-save","description":"Formul\\u00E1rio de P\\u00E1ginas - Guardar"}
189	1f5836ff-04de-40df-83d7-84d79a260157	0	0	2026-11-12 19:49:15.160519	1	30	176	{"code":"page-form-add","description":"Formul\\u00E1rio de P\\u00E1ginas - Adicionar"}
190	fa9ed1e9-951b-467d-b0a8-34cbda71a02f	0	0	2026-11-12 19:49:15.179816	1	30	177	{"code":"page-form-social-description","description":"Formul\\u00E1rio de P\\u00E1ginas - Descri\\u00E7\\u00E3o para Redes Sociais"}
191	14da3887-a221-48ed-b12e-374d9b165793	0	0	2026-11-12 19:49:15.195223	1	30	178	{"code":"page-form-social-image","description":"Formul\\u00E1rio de P\\u00E1ginas - Imagem para partilha do link"}
192	289d5588-79eb-4a79-92d7-cf85ba896e31	0	0	2026-11-12 19:49:15.211039	1	30	179	{"code":"page-form-structure","description":"Formul\\u00E1rio de P\\u00E1ginas - Estrutura"}
193	b14fd4fd-0372-444e-bb34-c487bd583247	0	0	2026-11-12 19:49:15.233984	1	30	180	{"code":"page-drawer-new-title","description":"Formul\\u00E1rio de P\\u00E1ginas - Nova P\\u00E1gina"}
194	e7c63085-4ed5-4a81-91b0-9c60a02e3522	0	0	2026-11-12 19:49:15.253475	1	30	181	{"code":"page-drawer-config-title","description":"Formul\\u00E1rio de P\\u00E1ginas - Configura\\u00E7\\u00F5es da P\\u00E1gina"}
195	41ad9fdb-3b72-493d-a844-09aa3fb11279	0	0	2026-11-12 19:49:15.269522	1	30	182	{"code":"admin-bar-site-config","description":"Barra de Administrador - Configura\\u00E7\\u00F5es do Site"}
196	616bac4c-0b22-46a0-82ed-c4d8fb252b50	0	0	2026-11-12 19:49:15.286305	1	30	183	{"code":"admin-bar-switch-see","description":"Barra de Administrador - Switch - Ver"}
197	a52c6161-6256-4848-8034-1d345ccbf189	0	0	2026-11-12 19:49:15.306994	1	30	184	{"code":"admin-bar-switch-edit","description":"Barra de Administrador - Switch - Editar"}
198	a8ffe07f-7082-41ce-a8aa-eeccbd2c31fb	0	0	2026-11-12 19:49:15.325954	1	30	185	{"code":"extra-bar-admin-save","description":"Barra Extra de Administrador - Bot\\u00E3o - Guardar"}
199	3d2a8621-c794-44ee-aaa1-71dc70a8886a	0	0	2026-11-12 19:49:15.344424	1	30	186	{"code":"extra-bar-admin-publish","description":"Barra Extra de Administrador - Bot\\u00E3o - Publicar"}
200	b699343b-6587-4129-b7ad-da250d2b4a6e	0	0	2026-11-12 19:49:15.365334	1	30	187	{"code":"user-form-active","description":"Formul\\u00E1rio de Utilizadores - Activo"}
201	3d340d7e-a9d4-4e00-bc85-49dd05293713	0	0	2026-11-12 19:49:15.386584	1	30	188	{"code":"user-form-name","description":"Formul\\u00E1rio de Utilizadores - Nome"}
202	c08a449c-89db-4f09-89b5-71ceb3d5d7ac	0	0	2026-11-12 19:49:15.407665	1	30	189	{"code":"user-form-username","description":"Formul\\u00E1rio de Utilizadores - Utilizador"}
203	7aba7694-7296-439e-a2b1-033c1a91d11a	0	0	2026-11-12 19:49:15.427896	1	30	190	{"code":"user-form-password","description":"Formul\\u00E1rio de Utilizadores - Palavra-passe"}
204	b7d27579-3398-4421-b649-cf7792ecb2fa	0	0	2026-11-12 19:49:15.451123	1	30	191	{"code":"user-form-email","description":"Formul\\u00E1rio de Utilizadores - E-mail"}
205	a3b885d5-7533-4153-ac30-4ff3a5c0a4f3	0	0	2026-11-12 19:49:15.475635	1	30	192	{"code":"user-form-cancel","description":"Formul\\u00E1rio de Utilizadores - Cancelar"}
206	7b9b4915-386c-4bde-a3c9-e7e2bdb23baf	0	0	2026-11-12 19:49:15.498598	1	30	193	{"code":"user-form-save","description":"Formul\\u00E1rio de Utilizadores - Guardar"}
207	c88b8f95-cf32-4b4b-99ff-f9ed82be89f3	0	0	2026-11-12 19:49:15.517504	1	30	194	{"code":"user-modal-title-new","description":"Modal de Utilizadores - T\\u00EDtulo - Novo"}
208	0c0f679a-e309-41cf-a7ce-691ef197aade	0	0	2026-11-12 19:49:15.540261	1	30	195	{"code":"user-modal-title-edit","description":"Modal de Utilizadores - T\\u00EDtulo - Editar"}
209	5bb2200a-df02-42b8-8701-d41eeef4702c	0	0	2026-11-12 19:49:15.560067	1	30	196	{"code":"user-form-group","description":"Formul\\u00E1rio de Utilizadores - Grupo"}
210	45999cf4-fadd-4802-ada8-435de03d9e16	0	0	2026-11-12 19:49:15.578229	1	30	197	{"code":"user-form-validate-message-required","description":"Formul\\u00E1rio de Utilizadores - Valida\\u00E7\\u00E3o Mensagem - Obrigat\\u00F3rio"}
211	4ba363c5-417d-46a3-bc6f-356fff5f5ab1	0	0	2026-11-12 19:49:15.593941	1	30	198	{"code":"user-form-load-groups-failed-message","description":"Formul\\u00E1rio de Utilizadores - Carregar Grupos - Falha - Mensagem"}
212	14da4a31-655d-4b04-813e-9c4ae2cd7eef	0	0	2026-11-12 19:49:15.612108	1	30	199	{"code":"user-form-load-groups-failed-description","description":"Formul\\u00E1rio de Utilizadores - Carregar Grupos - Falha - Descri\\u00E7\\u00E3o"}
213	e3d5bdb4-8fbe-471a-9926-0a89ff5515ea	0	0	2026-11-12 19:49:15.630326	1	30	200	{"code":"user-form-save-success-description","description":"Formul\\u00E1rio de Utilizadores - Guardar - Sucesso - Descri\\u00E7\\u00E3o"}
214	d8567bec-3265-4a8e-bae1-a8c49a31a75d	0	0	2026-11-12 19:49:15.649137	1	30	201	{"code":"user-form-save-success-message","description":"Formul\\u00E1rio de Utilizadores - Guardar - Sucesso - Mensagem"}
918	c74bd730-3ee4-4974-a6c8-0290577cffef	0	0	2026-11-12 19:49:28.457436	1	29	248	{"entry_id":"210","language_id":"2","value":"Code"}
215	9b82806a-e2a5-4cc0-9029-7867f1a2db69	0	0	2026-11-12 19:49:15.667408	1	30	202	{"code":"user-form-save-failed-message","description":"Formul\\u00E1rio de Utilizadores - Guardar - Falha - Mensagem"}
216	7d83ee37-6127-41e7-8fa7-ebdbfebb9b4e	0	0	2026-11-12 19:49:15.681178	1	30	203	{"code":"user-form-save-failed-description","description":"Formul\\u00E1rio de Utilizadores - Guardar - Falha - Descri\\u00E7\\u00E3o"}
217	5dfbcb94-c5b0-4bf2-a2bd-632b536c1ba8	0	0	2026-11-12 19:49:15.697122	1	30	204	{"code":"user-form-edit-success-message","description":"Formul\\u00E1rio de Utilizadores - Editar - Sucesso - Mensagem"}
218	2872f731-3f1b-49f6-9665-095136e6c59b	0	0	2026-11-12 19:49:15.71179	1	30	205	{"code":"user-form-edit-success-description","description":"Formul\\u00E1rio de Utilizadores - Editar - Sucesso - Descri\\u00E7\\u00E3o"}
219	1dc8f25d-a079-45a7-86bc-0ad991922b40	0	0	2026-11-12 19:49:15.723292	1	30	206	{"code":"user-form-edit-failed-message","description":"Formul\\u00E1rio de Utilizadores - Editar - Falha - Mensagem"}
220	aff943b8-6ff1-4559-8186-175e6cb68d16	0	0	2026-11-12 19:49:15.736984	1	30	207	{"code":"user-form-edit-failed-description","description":"Formul\\u00E1rio de Utilizadores - Editar - Falha - Descri\\u00E7\\u00E3o"}
221	453b1d0e-62bf-4b3c-ad3a-30f471a7868a	0	0	2026-11-12 19:49:15.748869	1	30	208	{"code":"language-table-active","description":"Tabela de Idioma - Ativo"}
222	2081db99-9e3a-4bc8-9a34-8cdb22e41b6a	0	0	2026-11-12 19:49:15.763461	1	30	209	{"code":"language-table-description","description":"Tabela de Idioma - Descri\\u00E7\\u00E3o"}
223	3748ca4a-b958-454b-8823-cb9ac8eab305	0	0	2026-11-12 19:49:15.777802	1	30	210	{"code":"language-table-code","description":"Tabela de Idioma - C\\u00F3digo"}
224	44920747-8a15-434d-a442-1d89648fc67c	0	0	2026-11-12 19:49:15.792679	1	30	211	{"code":"language-table-locale","description":"Tabela de Idioma - Localiza\\u00E7\\u00E3o"}
225	d6273957-ce18-486d-b9c6-a8e56ca03d98	0	0	2026-11-12 19:49:15.807055	1	30	212	{"code":"language-table-default","description":"Tabela de Idioma - Padr\\u00E3o"}
226	9a759a5e-1308-4b5a-baa7-bfd1492d7cdb	0	0	2026-11-12 19:49:15.828637	1	30	213	{"code":"language-table-actions","description":"Tabela de Idioma - A\\u00E7\\u00F5es"}
227	12198bee-372b-4d06-9fe5-513dbc9f88f7	0	0	2026-11-12 19:49:15.850164	1	30	214	{"code":"language-page-title","description":"P\\u00E1gina de Idioma - T\\u00EDtulo"}
228	18f9ebb3-7ee7-494e-9e1a-c844741fa645	0	0	2026-11-12 19:49:15.869536	1	30	215	{"code":"language-page-new","description":"P\\u00E1gina de Idioma - Novo"}
229	fd0c27ce-980d-4255-ac2c-ec89b3cce6a1	0	0	2026-11-12 19:49:15.890042	1	30	216	{"code":"language-load-failed-message","description":"P\\u00E1gina de Idioma - Falha no Carregamento - Mensagem"}
230	49e4072c-3384-4f92-b78b-1bff50ecbc89	0	0	2026-11-12 19:49:15.908531	1	30	217	{"code":"member-form-user","description":"Formul\\u00E1rio de Membros - Utilizador"}
231	426fd306-8c4b-4037-8884-782d109e03f1	0	0	2026-11-12 19:49:15.928222	1	30	218	{"code":"language-load-failed-description","description":"P\\u00E1gina de Idioma - Falha no Carregamento - Descri\\u00E7\\u00E3o"}
232	95041250-5979-4d86-a788-666f158c87f1	0	0	2026-11-12 19:49:15.94101	1	30	219	{"code":"language-table-active-failed-message","description":"Tabela de Idioma - Activar - Falha - Mensagem"}
233	6af31889-0105-4d85-9a11-075aaa6af028	0	0	2026-11-12 19:49:15.957109	1	30	220	{"code":"language-table-inactive-failed-message","description":"Tabela de Idioma - Desactivar - Falha - Mensagem"}
234	4ca0ab73-4229-40b3-82c9-26b951d5c285	0	0	2026-11-12 19:49:15.974938	1	30	221	{"code":"language-table-default-success-message","description":"Tabela de Idioma - Padr\\u00E3o - Sucesso - Mensagem"}
235	05fc0a52-9257-492d-97ce-75e125816347	0	0	2026-11-12 19:49:15.992653	1	30	222	{"code":"language-form-active","description":"Formul\\u00E1rio de Idioma - Activo"}
236	885ea273-a16d-41ef-883c-47914e15c91f	0	0	2026-11-12 19:49:16.008517	1	30	223	{"code":"language-table-default-failed-message","description":"Tabela de Idioma - Padr\\u00E3o - Falha - Mensagem"}
237	2a06dac6-42bb-48b4-a8dd-19f7da8f679a	0	0	2026-11-12 19:49:16.025184	1	30	224	{"code":"language-table-active-success-message","description":"Tabela de Idioma - Activar - Sucesso - Mensagem"}
238	8819988a-55d6-49da-bb4a-45466f08a401	0	0	2026-11-12 19:49:16.044494	1	30	225	{"code":"language-form-default","description":"Formul\\u00E1rio de Idioma - Padr\\u00E3o"}
239	b5a3c201-6a82-4ea4-930b-f9b670ea4ddd	0	0	2026-11-12 19:49:16.061612	1	30	226	{"code":"language-form-description","description":"Formul\\u00E1rio de Idioma - Descri\\u00E7\\u00E3o"}
240	183ed610-7ff2-4f21-9149-29f2d8ec511a	0	0	2026-11-12 19:49:16.074994	1	30	227	{"code":"language-form-code","description":"Formul\\u00E1rio de Idioma - C\\u00F3digo"}
241	659b6a48-1cee-42c7-80b2-575c931fc5ad	0	0	2026-11-12 19:49:16.092113	1	30	228	{"code":"language-form-locale","description":"Formul\\u00E1rio de Idioma - Localidade"}
242	b25d2de0-2903-43de-8ba6-1b85abc826de	0	0	2026-11-12 19:49:16.110298	1	30	229	{"code":"language-form-save","description":"Formul\\u00E1rio de Idioma - Salvar"}
243	d8d38080-7e55-4567-84f4-e05f759e02e1	0	0	2026-11-12 19:49:16.124406	1	30	230	{"code":"language-form-cancel","description":"Formul\\u00E1rio de Idioma - Cancelar"}
244	de4bc878-2194-4a6c-ae8a-31c4d7046d94	0	0	2026-11-12 19:49:16.138389	1	30	231	{"code":"language-form-validate-message-required","description":"Formul\\u00E1rio de Idioma - Valida\\u00E7\\u00E3o Mensagem - Obrigar\\u00F3rio"}
245	e86cdb85-ad16-40a4-a830-3e6cfa202b57	0	0	2026-11-12 19:49:16.153958	1	30	232	{"code":"language-form-save-success-message","description":"Formul\\u00E1rio de Idioma - Guardar - Sucesso - Mensagem"}
246	502bcec1-6f30-447f-861f-edf1bdb89ef7	0	0	2026-11-12 19:49:16.169775	1	30	233	{"code":"language-form-save-failed-message","description":"Formul\\u00E1rio de Idioma - Guardar - falha - Mensagem"}
247	46a9b2af-222c-40cb-86e9-1282d90f9b03	0	0	2026-11-12 19:49:16.187132	1	30	234	{"code":"configuration-page-load-failed-message","description":"P\\u00E1gina de Configura\\u00E7\\u00E3o - Falha no Carregamento - Mensagem"}
248	81f58af2-c1c1-40d8-b779-59a8e6b960c7	0	0	2026-11-12 19:49:16.206642	1	30	235	{"code":"language-modal-new-title","description":"Modal de Idioma - Novo - T\\u00EDtulo"}
249	9d0a58f1-1ddd-4417-864a-cbd079a5832f	0	0	2026-11-12 19:49:16.222256	1	30	236	{"code":"language-modal-edit-title","description":"Modal de Idioma - Editar - T\\u00EDtulo"}
250	2571cf6c-267f-4ffa-b693-1d8735a9151a	0	0	2026-11-12 19:49:16.238933	1	30	237	{"code":"language-form-edit-success-message","description":"Formul\\u00E1rio de Idioma - Editar - Sucesso - Mensagem"}
251	655fa8f7-259f-4936-93c0-b6561e75b7a2	0	0	2026-11-12 19:49:16.25538	1	30	238	{"code":"language-form-edit-failed-message","description":"Formul\\u00E1rio de Idioma - Editar - Falha - Mensagem"}
252	d00ff7e8-6464-4f55-bc90-bfe29090dbc2	0	0	2026-11-12 19:49:16.270815	1	30	239	{"code":"configuration-table-language","description":"Tabela de Configura\\u00E7\\u00E3o - Idioma"}
253	1e893a33-6904-4580-9129-903efe3833aa	0	0	2026-11-12 19:49:16.286009	1	30	240	{"code":"configuration-table-parameter","description":"Tabela de Configura\\u00E7\\u00E3o - Par\\u00E2metro"}
254	918602ff-3c3e-4f1d-8ed1-cd08db690bd8	0	0	2026-11-12 19:49:16.301236	1	30	241	{"code":"configuration-table-value","description":"Tabela de Configura\\u00E7\\u00E3o - Valor"}
255	3c285a01-45c1-4ecd-91f5-653ddbaf15aa	0	0	2026-11-12 19:49:16.316778	1	30	242	{"code":"configuration-table-actions","description":"Tabela de Configura\\u00E7\\u00E3o - A\\u00E7\\u00F5es"}
256	f20ea755-a5ba-4169-9576-2ddec70d38b3	0	0	2026-11-12 19:49:16.333941	1	30	243	{"code":"configuration-page-title","description":"P\\u00E1gina de Configura\\u00E7\\u00E3o - T\\u00EDtulo"}
257	f7648727-f4af-4a84-a134-248f577cf1ce	0	0	2026-11-12 19:49:16.354827	1	30	244	{"code":"configuration-page-new","description":"P\\u00E1gina de Configura\\u00E7\\u00E3o - Nova"}
258	fc5b4183-ce58-4a75-8a3b-fbc1ba6e736c	0	0	2026-11-12 19:49:16.371132	1	30	245	{"code":"configuration-form-parameter_code","description":"Formul\\u00E1rio de Configura\\u00E7\\u00E3o - Param\\u00EAtro"}
259	72e6b291-7015-4947-832a-b40fb3cb3e57	0	0	2026-11-12 19:49:16.387801	1	30	246	{"code":"configuration-form-language_code","description":"Formul\\u00E1rio de Configura\\u00E7\\u00E3o - Idioma"}
260	fdfb3334-c544-427d-86f4-9a191f49527e	0	0	2026-11-12 19:49:16.406046	1	30	247	{"code":"configuration-form-value","description":"Formul\\u00E1rio de Configura\\u00E7\\u00E3o - Valor"}
261	0e26f0a7-2875-4206-a08f-896e70189c0d	0	0	2026-11-12 19:49:16.42397	1	30	248	{"code":"configuration-form-save","description":"Formul\\u00E1rio de Configura\\u00E7\\u00E3o - Salvar"}
262	38f2cb4d-9064-40c0-89e5-232758d572d6	0	0	2026-11-12 19:49:16.443079	1	30	249	{"code":"configuration-form-cancel","description":"Formul\\u00E1rio de Configura\\u00E7\\u00E3o - Cancelar"}
263	ce1ad939-5596-450f-bd45-e74c33b9e3a9	0	0	2026-11-12 19:49:16.462849	1	30	250	{"code":"configuration-form-validate-message-required","description":"Formul\\u00E1rio de Configura\\u00E7\\u00E3o - Valida\\u00E7\\u00E3o Mensagem - Obrigar\\u00F3rio"}
264	4d86d921-3f48-46bf-abbd-9c82307ae925	0	0	2026-11-12 19:49:16.484144	1	30	251	{"code":"configuration-modal-edit-success-message","description":"Formul\\u00E1rio de Configura\\u00E7\\u00E3o - Editar - Sucesso - Mensagem"}
265	54b3d2ee-c69f-4e43-86d1-3c86c4b07155	0	0	2026-11-12 19:49:16.506264	1	30	252	{"code":"configuration-form-edit-failed-message","description":"Formul\\u00E1rio de Configura\\u00E7\\u00E3o - Editar - Falha - Mensagem"}
266	48a12baf-4ac5-42f1-a9f9-f439bd0664f6	0	0	2026-11-12 19:49:16.525569	1	30	253	{"code":"configuration-modal-new-title","description":"Modal de Configura\\u00E7\\u00E3o - Nova - T\\u00EDtulo"}
267	07fd5957-fa80-491c-9afc-f8ab9a66a68a	0	0	2026-11-12 19:49:16.540614	1	30	254	{"code":"configuration-modal-edit-title","description":"Modal de Configura\\u00E7\\u00E3o - Editar - T\\u00EDtulo"}
268	af412c8c-3539-47f6-9b98-6549875404c6	0	0	2026-11-12 19:49:16.556963	1	30	255	{"code":"configuration-form-new-success-message","description":"Formul\\u00E1rio de Configura\\u00E7\\u00E3o - Nova - Sucesso - Mensagem"}
269	6c9f0dec-d90b-4cbb-9f65-1875a101ad1f	0	0	2026-11-12 19:49:16.57456	1	30	256	{"code":"configuration-form-new-failed-message","description":"Formul\\u00E1rio de Configura\\u00E7\\u00E3o - Nova - Falha - Mensagem"}
270	be57213e-9d33-4ddf-9576-e102894036db	0	0	2026-11-12 19:49:16.592961	1	30	257	{"code":"translation-table-language","description":"Tabela de Tradu\\u00E7\\u00E3o - Idioma"}
271	83bfe54b-0c6e-4e1c-946e-b1bdc92f5ed5	0	0	2026-11-12 19:49:16.606918	1	30	258	{"code":"translation-table-entry","description":"Tabela de Tradu\\u00E7\\u00E3o - Chave"}
272	bd099d74-66ef-40fb-b5c2-224c3121984e	0	0	2026-11-12 19:49:16.62496	1	30	259	{"code":"translation-table-value","description":"Tabela de Tradu\\u00E7\\u00E3o - Valor"}
273	d7d81093-d4f5-4b3a-89b7-95c824f3792f	0	0	2026-11-12 19:49:16.640436	1	30	260	{"code":"translation-table-actions","description":"Tabela de Tradu\\u00E7\\u00E3o - A\\u00E7\\u00F5es"}
274	db507fd1-47f6-46ca-9b3d-ea17e28f8a5d	0	0	2026-11-12 19:49:16.656391	1	30	261	{"code":"translation-page-title","description":"P\\u00E1gina de Tradu\\u00E7\\u00E3o - T\\u00EDtulo"}
275	9e081785-e366-4ace-8da5-42f805a9a54b	0	0	2026-11-12 19:49:16.671705	1	30	262	{"code":"translation-page-new","description":"P\\u00E1gina de Tradu\\u00E7\\u00E3o - Nova"}
276	44b286bc-f935-4463-a9d8-85fe4351970c	0	0	2026-11-12 19:49:16.685508	1	30	263	{"code":"translation-load-failed-message","description":"P\\u00E1gina de Tradu\\u00E7\\u00E3o - Falha no Carregamento - Mensagem"}
277	518b2fb6-d78c-4969-acf2-39c80240885c	0	0	2026-11-12 19:49:16.702888	1	30	264	{"code":"translation-form-value","description":"Formul\\u00E1rio de Tradu\\u00E7\\u00E3o - Valor"}
278	c81e3468-aaaf-4574-9228-26a91bff9376	0	0	2026-11-12 19:49:16.719806	1	30	265	{"code":"translation-form-save","description":"Formul\\u00E1rio de Tradu\\u00E7\\u00E3o - Salvar"}
279	dcef5785-8b9f-4b3e-bcdf-e64119ecda6f	0	0	2026-11-12 19:49:16.732213	1	30	266	{"code":"translation-form-cancel","description":"Formul\\u00E1rio de Tradu\\u00E7\\u00E3o - Cancelar"}
280	44785505-80c6-4e2b-869c-ba11112bbaa9	0	0	2026-11-12 19:49:16.747573	1	30	267	{"code":"translation-form-validate-message-required","description":"Formul\\u00E1rio de Tradu\\u00E7\\u00E3o - Valida\\u00E7\\u00E3o Mensagem - Obrigar\\u00F3rio"}
281	f01a65e2-a953-4bde-a716-61ea0381d09a	0	0	2026-11-12 19:49:16.763835	1	30	268	{"code":"translation-form-new-success-message","description":"Formul\\u00E1rio de Tradu\\u00E7\\u00E3o - Nova - Sucesso - Mensagem"}
282	4c316ff3-35c5-41d6-b007-d3c38b13197b	0	0	2026-11-12 19:49:16.775679	1	30	269	{"code":"translation-form-new-failed-message","description":"Formul\\u00E1rio de Tradu\\u00E7\\u00E3o - Nova - falha - Mensagem"}
283	7beffa8e-7ad3-42bf-a4ed-c031e6f9f913	0	0	2026-11-12 19:49:16.791152	1	30	270	{"code":"translation-form-edit-success-message","description":"Formul\\u00E1rio de Tradu\\u00E7\\u00E3o - Editar - Sucesso - Mensagem"}
284	78fa31d0-9b7e-4ba1-bb55-58afde8b6d1b	0	0	2026-11-12 19:49:16.805687	1	30	271	{"code":"translation-form-edit-failed-message","description":"Formul\\u00E1rio de Tradu\\u00E7\\u00E3o - Editar - falha - Mensagem"}
285	a79270c9-6f29-4c19-8974-29c5b11db8ff	0	0	2026-11-12 19:49:16.824118	1	30	272	{"code":"translation-modal-new-title","description":"Modal de Tradu\\u00E7\\u00E3o - Nova - T\\u00EDtulo"}
286	7bb155f9-d294-4aed-8a11-2040c2ae0463	0	0	2026-11-12 19:49:16.841472	1	30	273	{"code":"translation-modal-edit-title","description":"Modal de Tradu\\u00E7\\u00E3o - Editar - T\\u00EDtulo"}
287	312a82d3-a085-43d8-9175-5fc4e247f5a3	0	0	2026-11-12 19:49:16.860388	1	30	274	{"code":"translation-form-language","description":"Formul\\u00E1rio de Tradu\\u00E7\\u00E3o - Idioma"}
288	b3e4d92e-1d36-4785-b64a-72e3dcc63613	0	0	2026-11-12 19:49:16.8795	1	30	275	{"code":"translation-form-entry","description":"Formul\\u00E1rio de Tradu\\u00E7\\u00E3o - Chave"}
289	d452e31a-8ac8-4566-a552-3c80a94b5e38	0	0	2026-11-12 19:49:16.897487	1	30	276	{"code":"organization-page-title","description":"P\\u00E1gina de Organiza\\u00E7\\u00F5es - T\\u00EDtulo"}
290	3b5bafd2-979e-4319-a9b7-5ff93b8d86da	0	0	2026-11-12 19:49:16.921379	1	30	277	{"code":"organization-page-new","description":"P\\u00E1gina de Organiza\\u00E7\\u00F5es - Nova"}
291	674fe249-eeef-4b5c-89eb-26db2ee7e83b	0	0	2026-11-12 19:49:16.93713	1	30	278	{"code":"side-menu-options-organizations","description":"Menu Lateral - Op\\u00E7\\u00F5es - Organiza\\u00E7\\u00F5es"}
292	f60d6ce0-399c-450e-9fa8-8c409ca7d7fa	0	0	2026-11-12 19:49:16.952171	1	30	279	{"code":"organization-table-active","description":"P\\u00E1gina de Organiza\\u00E7\\u00F5es - Tabela - Ativo"}
293	2703d246-68d7-485a-a59b-74d79151a6c4	0	0	2026-11-12 19:49:16.967672	1	30	280	{"code":"organization-table-actions","description":"P\\u00E1gina de Organiza\\u00E7\\u00F5es - Tabela - A\\u00E7\\u00F5es"}
294	10e8a5b5-b546-42c8-ace7-f0468713f810	0	0	2026-11-12 19:49:16.984639	1	30	281	{"code":"organization-table-parent","description":"P\\u00E1gina de Organiza\\u00E7\\u00F5es - Tabela - Pai"}
295	b16d80ea-c410-4e9b-acf8-044de2daec69	0	0	2026-11-12 19:49:17.003854	1	30	282	{"code":"organization-table-code","description":"P\\u00E1gina de Organiza\\u00E7\\u00F5es - Tabela - C\\u00F3digo"}
296	1fdac483-2384-486b-874d-b11b5dfd30d6	0	0	2026-11-12 19:49:17.019953	1	30	283	{"code":"organization-table-name","description":"P\\u00E1gina de Organiza\\u00E7\\u00F5es - Tabela - Nome"}
297	f0d3a971-47fe-4218-99bd-04a1517d5293	0	0	2026-11-12 19:49:17.036919	1	30	284	{"code":"organization-form-edit-success-message","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Edi\\u00E7\\u00E3o - Sucesso - Mensagem"}
298	71090dd5-e5e8-4333-b7ee-dfe945a2e4c2	0	0	2026-11-12 19:49:17.055309	1	30	285	{"code":"organization-form-edit-failed-message","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Edi\\u00E7\\u00E3o - Falha - Mensagem"}
299	cb0183a1-1a68-455f-bf54-9441495f3bf0	0	0	2026-11-12 19:49:17.073897	1	30	286	{"code":"organization-form-save-success-message","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Registar - Sucesso - Mensagem"}
300	e8dbf30f-1292-4c95-a7b0-7cd75730aa25	0	0	2026-11-12 19:49:17.093734	1	30	287	{"code":"organization-form-save-failed-message","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Registar - Falha - Mensagem"}
301	2393664e-fddf-48ba-8e82-b13e93f5bd19	0	0	2026-11-12 19:49:17.112369	1	30	288	{"code":"organization-modal-new-title","description":"Modal de Organiza\\u00E7\\u00F5es - Nova - T\\u00EDtulo"}
302	1386accb-c19b-45a0-99ab-9e640fc1cfd1	0	0	2026-11-12 19:49:17.13173	1	30	289	{"code":"organization-modal-edit-title","description":"Modal de Organiza\\u00E7\\u00F5es - Edi\\u00E7\\u00E3o - T\\u00EDtulo"}
303	4a7bfa3e-3136-4957-9cd4-7fa207a7ca12	0	0	2026-11-12 19:49:17.158189	1	30	290	{"code":"organization-form-code","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - C\\u00F3digo"}
304	9ed28dba-3197-424e-bfee-6483ebabc67c	0	0	2026-11-12 19:49:17.180339	1	30	291	{"code":"organization-form-parent","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Pai"}
305	42946bfe-22ca-4528-a4ca-acd084964656	0	0	2026-11-12 19:49:17.200076	1	30	292	{"code":"organization-form-name","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Nome"}
306	a73b25f2-ae45-4224-bef0-82565c9296cc	0	0	2026-11-12 19:49:17.220153	1	30	293	{"code":"organization-form-validate-message-required","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Valida\\u00E7\\u00E3o - Obrigat\\u00F3rio"}
307	805d571a-c3d0-4330-b66c-6a0b97ef6fe7	0	0	2026-11-12 19:49:17.238778	1	30	294	{"code":"organization-form-cancel","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Cancelar"}
308	bd1c9958-7f17-4ccd-b755-efbe0ee11754	0	0	2026-11-12 19:49:17.258696	1	30	295	{"code":"organization-form-save","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Salvar"}
309	de6a3b83-2cf1-4930-bcd1-0f3d656d1478	0	0	2026-11-12 19:49:17.278324	1	30	296	{"code":"organization-form-active","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Activo"}
310	76188253-2783-469c-a19a-223c135820d9	0	0	2026-11-12 19:49:17.302794	1	30	297	{"code":"organization-table-inactive-success-message","description":"Tabela de Organiza\\u00E7\\u00F5es - Inativo - Sucesso - Mensagem"}
311	da9fb3bc-7f1c-4fe7-91b1-b318b7ef1f29	0	0	2026-11-12 19:49:17.323455	1	30	298	{"code":"organization-table-active-success-message","description":"Tabela de Organiza\\u00E7\\u00F5es - Ativo - Sucesso - Mensagem"}
312	702732d4-1e87-4152-bafd-cb13dcf65824	0	0	2026-11-12 19:49:17.342418	1	30	299	{"code":"organization-table-active-failed-message","description":"Tabela de Organiza\\u00E7\\u00F5es - Ativo - Falha - Mensagem"}
313	59bd24f3-0011-43fd-b55e-18cf2cb99b59	0	0	2026-11-12 19:49:17.360096	1	30	300	{"code":"organization-table-inactive-failed-message","description":"Tabela de Organiza\\u00E7\\u00F5es - Inativo - Falha - Mensagem"}
314	c5cdde87-0bfa-43c9-9af9-7b65a54e7241	0	0	2026-11-12 19:49:17.377827	1	30	301	{"code":"side-menu-options-members","description":"Menu Lateral - Op\\u00E7\\u00F5es - Membros"}
315	3b8cf310-8043-4421-8850-2bd55d731b56	0	0	2026-11-12 19:49:17.394926	1	30	302	{"code":"member-page-title","description":"P\\u00E1gina de Membros - T\\u00EDtulo"}
316	1e0184c3-4529-4dd2-91fa-c46aa09badac	0	0	2026-11-12 19:49:17.414282	1	30	303	{"code":"member-page-new","description":"P\\u00E1gina de Membros - Nova"}
317	f8b67f3a-359b-4656-a304-466c7e55df6a	0	0	2026-11-12 19:49:17.43308	1	30	304	{"code":"member-table-inactive-success-message","description":"Tabela de Membros - Desactivo - Sucesso"}
318	1ba3e9d2-a370-4ad0-9d55-6271608beb5d	0	0	2026-11-12 19:49:17.450817	1	30	305	{"code":"member-table-active-success-message","description":"Tabela de Membros - Activo - Sucesso"}
319	06398d52-5b86-473d-9984-461d223967ba	0	0	2026-11-12 19:49:17.469406	1	30	306	{"code":"member-table-inactive-failed-message","description":"Tabela de Membros - Desactivo - Falha"}
320	5a157681-70e7-406c-9e2f-3072ad203667	0	0	2026-11-12 19:49:17.492649	1	30	307	{"code":"member-table-active-failed-message","description":"Tabela de Membros - Activo - Falha"}
321	056b2a28-cdf8-4275-83b1-a15b164f1d92	0	0	2026-11-12 19:49:17.513283	1	30	308	{"code":"member-table-load-failed","description":"Tabela de Membros - Carregar - Falha"}
322	20eca295-b4da-4323-a057-00ffb589292d	0	0	2026-11-12 19:49:17.531626	1	30	309	{"code":"member-table-active","description":"Tabela de Membros - Activo"}
323	868eab06-e8ba-47f8-adc1-daaa1bfc8422	0	0	2026-11-12 19:49:17.547701	1	30	310	{"code":"member-table-user","description":"Tabela de Membros - Utilizador"}
324	48733190-7bfd-4465-aa23-d7b5332acc21	0	0	2026-11-12 19:49:17.563674	1	30	311	{"code":"member-table-organization","description":"Tabela de Membros - Organiza\\u00E7\\u00E3o"}
325	76f86a86-448e-4e71-a638-5059049447b6	0	0	2026-11-12 19:49:17.580354	1	30	312	{"code":"member-table-group","description":"Tabela de Membros - Grupo"}
326	bfbc1291-cb77-43e3-bfff-d9534f8c092d	0	0	2026-11-12 19:49:17.598315	1	30	313	{"code":"member-table-actions","description":"Tabela de Membros - A\\u00E7\\u00F5es"}
327	550e9254-52f0-4c42-a9e9-dc80486f39d7	0	0	2026-11-12 19:49:17.61602	1	30	314	{"code":"member-form-edit-failed-message","description":"Formul\\u00E1rio de Membros - Editar - Falha"}
328	369a62ae-78ac-4aa9-a786-70d5a6cd57e3	0	0	2026-11-12 19:49:17.633545	1	30	315	{"code":"member-form-save-success-message","description":"Formul\\u00E1rio de Membros - Registar - Sucesso"}
329	ab80d9ca-da72-4c0f-b2ec-add65080d07f	0	0	2026-11-12 19:49:17.654647	1	30	316	{"code":"member-form-save-failed-message","description":"Formul\\u00E1rio de Membros - Registar - Falha"}
330	7e7e14df-5c38-4a09-8a58-aa02ad07b06c	0	0	2026-11-12 19:49:17.676398	1	30	317	{"code":"member-form-edit-success-message","description":"Formul\\u00E1rio de Membros - Editar - Sucesso"}
331	4aea297b-7c20-4cbb-afb8-a2e2e20e4d9e	0	0	2026-11-12 19:49:17.695934	1	30	318	{"code":"member-modal-new-title","description":"Formul\\u00E1rio de Membros - T\\u00EDtulo - Novo"}
332	aa8fe9b8-b227-4a8a-b13a-f2dd11d2a337	0	0	2026-11-12 19:49:17.714229	1	30	319	{"code":"member-modal-edit-title","description":"Formul\\u00E1rio de Membros - T\\u00EDtulo - Editar"}
333	3c034d53-68e7-4911-b710-d9c03809ed5f	0	0	2026-11-12 19:49:17.734338	1	30	320	{"code":"member-form-cancel","description":"Formul\\u00E1rio de Membros - Cancelar"}
334	ce180534-993d-4bd1-99cf-e60ea699222e	0	0	2026-11-12 19:49:17.755507	1	30	321	{"code":"member-form-save","description":"Formul\\u00E1rio de Membros - Guardar"}
335	9586d7eb-e935-4e83-8462-52d28c20cccf	0	0	2026-11-12 19:49:17.772531	1	30	322	{"code":"member-form-close","description":"Formul\\u00E1rio de Membros - Fechar"}
336	05eaf483-aeb4-4f8c-be2d-33d16d95ec0d	0	0	2026-11-12 19:49:17.793646	1	30	323	{"code":"member-form-active","description":"Formul\\u00E1rio de Membros - Activo"}
337	a968ef76-4b65-4ae7-ab14-1f982e694b27	0	0	2026-11-12 19:49:17.819964	1	30	324	{"code":"member-form-validate-message-required","description":"Formul\\u00E1rio de Membros - Obrigat\\u00F3rio - Mensagem"}
338	c3b15d5a-8482-450e-8833-f627a5539079	0	0	2026-11-12 19:49:17.841654	1	30	325	{"code":"member-form-organization","description":"Formul\\u00E1rio de Membros - Organiza\\u00E7\\u00E3o"}
339	a75885bd-333c-44b3-8a0b-c27ca516d9f2	0	0	2026-11-12 19:49:17.860131	1	30	326	{"code":"sortable-slider-item-notification-title-success","description":"Editor - Item Arrast\\u00E1vel - Notifica\\u00E7\\u00E3o - Sucesso ao salvar t\\u00EDtulo"}
340	2338158e-304a-424b-86a1-92a6766ff54d	0	0	2026-11-12 19:49:17.879183	1	30	327	{"code":"member-form-group","description":"Formul\\u00E1rio de Membros - Grupo"}
341	27fbf993-63f6-447b-b117-ecf302d51230	0	0	2026-11-12 19:49:17.900452	1	30	328	{"code":"sortable-slider-item-notification-content-success","description":"Editor - Item Arrast\\u00E1vel - Notifica\\u00E7\\u00E3o - Sucesso ao salvar conte\\u00FAdo"}
342	62d30b33-8a3f-40e5-8f59-0e432cd68f1a	0	0	2026-11-12 19:49:17.921313	1	30	329	{"code":"recovery-form-confirm-password","description":"Formul\\u00E1rio de Recupera\\u00E7\\u00E3o de Acesso - Confirmar Palavra-passe"}
343	42ea9dd8-2db7-454c-9281-14c359256e8c	0	0	2026-11-12 19:49:17.940168	1	30	330	{"code":"member-form-already-exists-validation-message","description":"Formul\\u00E1rio de Membros - Valida\\u00E7\\u00E3o - J\\u00E1 existente - Mensagem"}
344	00aa1ee2-d81f-487f-9dd9-3ad7f3b90e2a	0	0	2026-11-12 19:49:17.960013	1	30	331	{"code":"organization-form-already-exists-message","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Valida\\u00E7\\u00E3o - J\\u00E1 existente - Mensagem"}
345	5d7faa7e-02f0-4b20-a9ea-8c1513962e15	0	0	2026-11-12 19:49:17.979792	1	30	332	{"code":"member-form-validation-hierarchy-breakdown","description":"Formul\\u00E1rio de Membros - Valida\\u00E7\\u00E3o - Quebra de Hierarquia"}
346	24b42471-e667-4171-81b9-9be72a6769d0	0	0	2026-11-12 19:49:17.998094	1	30	333	{"code":"configuration-table-parameter-type","description":"P\\u00E1gina de Configura\\u00E7\\u00E3o - Coluna de tipo"}
347	1ccfe942-3f76-4ba6-b2a5-002e4d07c895	0	0	2026-11-12 19:49:18.016339	1	30	334	{"code":"configuration-table-value-img","description":"P\\u00E1gina de Configura\\u00E7\\u00E3o - Coluna de imagem"}
348	dbdb56de-3995-488d-acdd-524f2f57498e	0	0	2026-11-12 19:49:18.037416	1	30	335	{"code":"page-clone-notification-load-languages-fail","description":"P\\u00E1ginas - Clonar - Notifica\\u00E7\\u00E3o - Falha ao carregar idiomas"}
349	b1886661-1a39-425e-9526-972a07b319a7	0	0	2026-11-12 19:49:18.056452	1	30	336	{"code":"page-clone-notification-load-versions-fail","description":"P\\u00E1ginas - Clonar - Notifica\\u00E7\\u00E3o - Falha ao carregar vers\\u00F5es"}
350	d5df042e-4f6f-481e-8e8d-428fc58fc492	0	0	2026-11-12 19:49:18.078621	1	30	337	{"code":"page-clone-notification-clone-success","description":"P\\u00E1ginas - Clonar - Notifica\\u00E7\\u00E3o - Sucesso ao clonar"}
351	1b1e27fb-b52e-4be2-9cda-e3d77f1e198f	0	0	2026-11-12 19:49:18.101454	1	30	338	{"code":"page-clone-notification-clone-fail","description":"P\\u00E1ginas - Clonar - Notifica\\u00E7\\u00E3o - Falha ao clonar"}
352	ddba054f-a9fc-4194-b06b-19f7697600e9	0	0	2026-11-12 19:49:18.123398	1	30	339	{"code":"page-drawer-clone-title","description":"P\\u00E1ginas - Clonar - Drawer - T\\u00EDtulo"}
353	80227cc4-3727-4c8f-a040-f784dfce9dfa	0	0	2026-11-12 19:49:18.143151	1	30	340	{"code":"page-form-clone","description":"P\\u00E1ginas - Clonar - Formul\\u00E1rio - Bot\\u00E3o Clonar"}
354	cf7a19eb-b3c9-41ee-8397-a797747b92c1	0	0	2026-11-12 19:49:18.166291	1	30	341	{"code":"page-clone-validation-title","description":"P\\u00E1ginas - Clonar - Valida\\u00E7\\u00E3o - T\\u00EDtulo"}
355	14bfeba6-429f-4823-b53d-bf5427f806a6	0	0	2026-11-12 19:49:18.185918	1	30	342	{"code":"page-clone-validation-link","description":"P\\u00E1ginas - Clonar - Valida\\u00E7\\u00E3o - Link"}
356	7f7515d3-96d6-4a52-992b-9e92ac640f56	0	0	2026-11-12 19:49:18.204697	1	30	343	{"code":"page-form-language","description":"P\\u00E1ginas - Formul\\u00E1rio - Campo - Idioma"}
357	5d088f6f-3d6f-4c2e-b291-511916a63c61	0	0	2026-11-12 19:49:18.222912	1	30	344	{"code":"page-form-language-tooltip","description":"P\\u00E1ginas - Formul\\u00E1rio - Campo - Idioma - Dica"}
358	ef82ec4a-a320-44ce-98ae-1bd43e62a20a	0	0	2026-11-12 19:49:18.242853	1	30	345	{"code":"page-form-language-placeholder","description":"P\\u00E1ginas - Formul\\u00E1rio - Campo - Idioma - Placeholder"}
359	3fedd174-5a72-4893-bca7-a05c64ad952d	0	0	2026-11-12 19:49:18.262086	1	30	346	{"code":"page-form-version","description":"P\\u00E1ginas - Formul\\u00E1rio - Campo - Vers\\u00E3o"}
360	76447c74-59a8-4b5f-88d4-95b882f956ec	0	0	2026-11-12 19:49:18.284343	1	30	347	{"code":"page-form-version-tooltip","description":"P\\u00E1ginas - Formul\\u00E1rio - Campo - Vers\\u00E3o - Dica"}
361	80cae127-d58b-44ca-a90d-6dc2047e69b2	0	0	2026-11-12 19:49:18.304482	1	30	348	{"code":"page-form-version-placeholder","description":"P\\u00E1ginas - Formul\\u00E1rio - Campo - Vers\\u00E3o - Placeholder"}
362	4f22c0c6-1528-4221-ac8a-eb135fe473be	0	0	2026-11-12 19:49:18.324231	1	30	349	{"code":"page-form-published","description":"P\\u00E1ginas - Formul\\u00E1rio - Campo - Publicada"}
363	8ef50299-7ff5-4c52-b5cb-988af8bff7b0	0	0	2026-11-12 19:49:18.34237	1	30	350	{"code":"page-clone-tag-current","description":"P\\u00E1ginas - Clonar - Tag - Atual"}
364	c4ecef70-a01d-4564-a81c-1303b9288887	0	0	2026-11-12 19:49:18.36414	1	30	351	{"code":"page-clone-tag-published","description":"P\\u00E1ginas - Clonar - Tag - Publicada"}
365	8ad0b753-c7c0-423f-99bf-5c38c2425b57	0	0	2026-11-12 19:49:18.383105	1	30	352	{"code":"page-form-validate-message-required","description":"P\\u00E1ginas - Formul\\u00E1rio - Mensagem Valida\\u00E7\\u00E3o - Obrigat\\u00F3rio"}
366	7899db85-bb9b-4807-b65f-aa432bf7cc08	0	0	2026-11-12 19:49:18.401566	1	30	353	{"code":"page-form-upload","description":"P\\u00E1ginas - Formul\\u00E1rio - Bot\\u00E3o Upload"}
367	c7de867a-f544-48c6-86bb-02a3a51db676	0	0	2026-11-12 19:49:18.41858	1	30	354	{"code":"page-configuration-notification-create-success","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Sucesso ao criar"}
368	5f8fe9ef-76db-403f-83ea-6ffd2af5adc1	0	0	2026-11-12 19:49:18.439211	1	30	355	{"code":"page-configuration-notification-update-success","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Sucesso ao atualizar"}
369	079f2168-283c-4673-81a1-555a40cc67b5	0	0	2026-11-12 19:49:18.461805	1	30	356	{"code":"page-configuration-notification-create-fail","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Falha ao criar"}
370	56c26310-5c78-4e2f-a5e4-881935e33f09	0	0	2026-11-12 19:49:18.481914	1	30	357	{"code":"page-configuration-notification-update-fail","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Falha ao atualizar"}
371	dcc6f3ed-1c88-4a2a-9083-49e8719d8f2b	0	0	2026-11-12 19:49:18.5004	1	30	358	{"code":"page-configuration-notification-structure-order-success","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Sucesso ao salvar ordem das estruturas"}
372	ddee18b2-c85f-422e-bbc4-56635f54be99	0	0	2026-11-12 19:49:18.522632	1	30	359	{"code":"page-configuration-notification-structure-order-fail","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Falha ao salvar ordem das estruturas"}
373	fc4e96bc-88dc-4e63-accf-146a6e1d7fa6	0	0	2026-11-12 19:49:18.548045	1	30	360	{"code":"page-configuration-validation-title","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Valida\\u00E7\\u00E3o - T\\u00EDtulo"}
374	1fc43d62-533e-4731-b809-b03884b15fca	0	0	2026-11-12 19:49:18.566214	1	30	361	{"code":"page-configuration-validation-template","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Valida\\u00E7\\u00E3o - Template"}
375	cc1df01d-b764-4976-89b3-9cdf4d33530f	0	0	2026-11-12 19:49:18.587613	1	30	362	{"code":"page-configuration-validation-link","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Valida\\u00E7\\u00E3o - Link"}
376	87c851ea-10cf-44a9-9895-368f1ab0dbaa	0	0	2026-11-12 19:49:18.608065	1	30	363	{"code":"page-configuration-tooltip-link-root","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Dica - Link raiz n\\u00E3o pode ser alterado"}
377	0192e172-98f0-4336-a481-a9684b7dd6bd	0	0	2026-11-12 19:49:18.625838	1	30	364	{"code":"page-configuration-tooltip-parent","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Dica - Selecionar p\\u00E1gina parente"}
378	d511299a-e02a-420a-8591-41678ec4be36	0	0	2026-11-12 19:49:18.643576	1	30	365	{"code":"page-configuration-placeholder-parent","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Placeholder - Selecionar p\\u00E1gina pai"}
379	c8e851d1-090d-4663-9a57-b3e5192ca258	0	0	2026-11-12 19:49:18.665779	1	30	366	{"code":"page-versions-drawer-title","description":"P\\u00E1ginas - Vers\\u00F5es - Drawer - T\\u00EDtulo"}
380	b7e02a5b-53bf-4dc1-a6ff-d2b0fb037df7	0	0	2026-11-12 19:49:18.682021	1	30	367	{"code":"page-versions-tag-current","description":"P\\u00E1ginas - Vers\\u00F5es - Tag - Atual"}
381	613391d1-ed60-4749-99a2-b77236205f6b	0	0	2026-11-12 19:49:18.699915	1	30	368	{"code":"page-versions-tag-published","description":"P\\u00E1ginas - Vers\\u00F5es - Tag - Publicada"}
382	9ceab3fa-98a3-4428-b0be-f4b1660dd5a2	0	0	2026-11-12 19:49:18.722154	1	30	369	{"code":"page-versions-popconfirm-delete-description","description":"P\\u00E1ginas - Vers\\u00F5es - Popconfirm - Descri\\u00E7\\u00E3o Remover"}
383	c9915e2c-ea81-42a0-b1ee-558538182c0f	0	0	2026-11-12 19:49:18.748088	1	30	370	{"code":"page-versions-popconfirm-ok","description":"P\\u00E1ginas - Vers\\u00F5es - Popconfirm - Bot\\u00E3o Sim"}
384	267d34e4-fbe4-4d69-bc39-7a572a61a19d	0	0	2026-11-12 19:49:18.771536	1	30	371	{"code":"page-versions-popconfirm-cancel","description":"P\\u00E1ginas - Vers\\u00F5es - Popconfirm - Bot\\u00E3o N\\u00E3o"}
385	d6a3f76f-76bf-45ce-8953-09b3304c136c	0	0	2026-11-12 19:49:18.789684	1	30	372	{"code":"page-versions-load-more-button","description":"P\\u00E1ginas - Vers\\u00F5es - Bot\\u00E3o - Carregar Mais"}
386	0293f8cd-a020-4f97-9ef0-5b261da4f2c5	0	0	2026-11-12 19:49:18.810697	1	30	373	{"code":"admin-bar-clone-page","description":"Barra de Administrador - Bot\\u00E3o - Clonar P\\u00E1gina"}
387	7491d336-b399-4a74-b624-90306603844a	0	0	2026-11-12 19:49:18.831008	1	30	374	{"code":"sortable-slider-item-field-title","description":"Editor - Item Arrast\\u00E1vel - Campo - T\\u00EDtulo"}
388	7189b83e-49b8-4002-94c0-af47156ad25f	0	0	2026-11-12 19:49:18.8538	1	30	375	{"code":"sortable-slider-item-button-edit-title","description":"Editor - Item Arrast\\u00E1vel - Bot\\u00E3o - Editar T\\u00EDtulo"}
389	660de06b-c9b2-4c9d-badf-31d63915f4b2	0	0	2026-11-12 19:49:18.879136	1	30	376	{"code":"sortable-slider-item-field-content","description":"Editor - Item Arrast\\u00E1vel - Campo - Conte\\u00FAdo"}
390	373adf63-ce81-44d0-8bfd-9fcec811e884	0	0	2026-11-12 19:49:18.897485	1	30	377	{"code":"sortable-slider-item-button-edit-content","description":"Editor - Item Arrast\\u00E1vel - Bot\\u00E3o - Editar Conte\\u00FAdo"}
391	2a4f7ebc-2558-4c60-bef6-78db31d2f354	0	0	2026-11-12 19:49:18.917395	1	30	378	{"code":"sortable-slider-item-mode-label","description":"Editor - Item Arrast\\u00E1vel - R\\u00F3tulo - Modo"}
392	24e737f5-bb7b-42d0-ac48-d7b741aeed09	0	0	2026-11-12 19:49:18.937123	1	30	379	{"code":"sortable-slider-item-mode-code","description":"Editor - Item Arrast\\u00E1vel - Modo - C\\u00F3digo"}
393	73d07fd7-4675-4f2b-a363-65928f8df7af	0	0	2026-11-12 19:49:18.95375	1	30	380	{"code":"sortable-slider-item-mode-visual","description":"Editor - Item Arrast\\u00E1vel - Modo - Visual"}
394	231e3a9b-3a9d-4417-bb28-d89c79105ba1	0	0	2026-11-12 19:49:18.973772	1	30	381	{"code":"sortable-slider-item-field-actions","description":"Editor - Item Arrast\\u00E1vel - Campo - A\\u00E7\\u00F5es"}
395	5971d475-028a-4806-8663-325f0e4256fd	0	0	2026-11-12 19:49:18.99424	1	30	382	{"code":"sortable-slider-item-placeholder-add","description":"Editor - Item Arrast\\u00E1vel - Placeholder - Adicionar"}
396	623287d3-6ab2-44ea-a6fe-417ffed7fded	0	0	2026-11-12 19:49:19.018836	1	30	383	{"code":"sortable-slider-item-field-section","description":"Editor - Item Arrast\\u00E1vel - Campo - Sec\\u00E7\\u00E3o"}
397	67c46da8-8e50-421e-a0ad-3d594219e413	0	0	2026-11-12 19:49:19.038202	1	30	384	{"code":"sortable-slider-item-field-uid","description":"Editor - Item Arrast\\u00E1vel - Campo - UID"}
398	66c8ef80-f2e4-478f-915d-ed60998a884c	0	0	2026-11-12 19:49:19.056011	1	30	385	{"code":"sortable-slider-item-modal-title-edit-title","description":"Editor - Item Arrast\\u00E1vel - Modal - T\\u00EDtulo Editar T\\u00EDtulo"}
399	dfd03d18-475f-4842-b9a6-d8fc893bedae	0	0	2026-11-12 19:49:19.0724	1	30	386	{"code":"sortable-slider-item-invert-background","description":"Editor - Item Arrast\\u00E1vel - Switch - Inverter cor de fundo"}
400	8481bd83-11a8-4865-a43f-c0072794da31	0	0	2026-11-12 19:49:19.089418	1	30	387	{"code":"sortable-slider-item-modal-save","description":"Editor - Item Arrast\\u00E1vel - Modal - Bot\\u00E3o Salvar"}
401	525053fe-faf0-43a4-83a2-f4f0e911d864	0	0	2026-11-12 19:49:19.106362	1	30	388	{"code":"sortable-slider-item-modal-cancel","description":"Editor - Item Arrast\\u00E1vel - Modal - Bot\\u00E3o Cancelar"}
402	bead1604-d405-4570-81c3-1852c3321315	0	0	2026-11-12 19:49:19.124086	1	30	389	{"code":"sortable-slider-item-modal-title-edit-content","description":"Editor - Item Arrast\\u00E1vel - Modal - T\\u00EDtulo Editar Conte\\u00FAdo"}
403	2ad05575-c538-4be4-b4cd-0e200d2baf72	0	0	2026-11-12 19:49:19.143732	1	30	390	{"code":"sortable-list-item-notification-title-success","description":"Editor - Item Arrast\\u00E1vel (Lista) - Notifica\\u00E7\\u00E3o - Sucesso ao salvar t\\u00EDtulo"}
404	2a1d0354-2de3-478d-9c11-62ebc8fe4ae8	0	0	2026-11-12 19:49:19.160457	1	30	391	{"code":"sortable-list-item-notification-content-success","description":"Editor - Item Arrast\\u00E1vel (Lista) - Notifica\\u00E7\\u00E3o - Sucesso ao salvar conte\\u00FAdo"}
405	f0125d38-bbe8-4cd1-bb9c-0cdac76d315e	0	0	2026-11-12 19:49:19.175991	1	30	392	{"code":"sortable-list-item-field-title","description":"Editor - Item Arrast\\u00E1vel (Lista) - Campo - T\\u00EDtulo"}
406	5b431041-f992-4b0d-ad1f-6987007489ce	0	0	2026-11-12 19:49:19.194377	1	30	393	{"code":"sortable-list-item-button-edit-title","description":"Editor - Item Arrast\\u00E1vel (Lista) - Bot\\u00E3o - Editar T\\u00EDtulo"}
407	474ed23f-05ee-4fe3-9a4c-344a270b1cfa	0	0	2026-11-12 19:49:19.212583	1	30	394	{"code":"sortable-list-item-field-content","description":"Editor - Item Arrast\\u00E1vel (Lista) - Campo - Conte\\u00FAdo"}
408	e6401517-cc18-4076-82b2-19972b906b2c	0	0	2026-11-12 19:49:19.23283	1	30	395	{"code":"sortable-list-item-button-edit-content","description":"Editor - Item Arrast\\u00E1vel (Lista) - Bot\\u00E3o - Editar Conte\\u00FAdo"}
409	24847fb8-ace7-4d1a-9c51-1e77f721baf3	0	0	2026-11-12 19:49:19.253227	1	30	396	{"code":"sortable-list-item-mode-label","description":"Editor - Item Arrast\\u00E1vel (Lista) - R\\u00F3tulo - Modo"}
410	721f44e6-a0f3-45a7-b5a6-1e7b954f2085	0	0	2026-11-12 19:49:19.269631	1	30	397	{"code":"sortable-list-item-mode-code","description":"Editor - Item Arrast\\u00E1vel (Lista) - Modo - C\\u00F3digo"}
411	2d65123f-6a0a-464a-96ec-19ee59d1958f	0	0	2026-11-12 19:49:19.287068	1	30	398	{"code":"sortable-list-item-mode-visual","description":"Editor - Item Arrast\\u00E1vel (Lista) - Modo - Visual"}
412	afbd76a1-d547-4ac1-a4e8-a7fcc6d60b3f	0	0	2026-11-12 19:49:19.305217	1	30	399	{"code":"sortable-list-item-field-link","description":"Editor - Item Arrast\\u00E1vel (Lista) - Campo - Link"}
413	20d35903-64c9-4e61-a1e8-cbef3154df18	0	0	2026-11-12 19:49:19.323281	1	30	400	{"code":"sortable-list-item-field-section","description":"Editor - Item Arrast\\u00E1vel (Lista) - Campo - Sec\\u00E7\\u00E3o"}
414	58f72286-19f5-46d2-8b3c-2b2bdbeb7490	0	0	2026-11-12 19:49:19.342673	1	30	401	{"code":"sortable-list-item-field-uid","description":"Editor - Item Arrast\\u00E1vel (Lista) - Campo - UID"}
415	11e53c22-9398-41f4-bfd5-94baccef90d0	0	0	2026-11-12 19:49:19.362169	1	30	402	{"code":"sortable-list-item-modal-title-edit-title","description":"Editor - Item Arrast\\u00E1vel (Lista) - Modal - T\\u00EDtulo Editar T\\u00EDtulo"}
416	9d9d106e-20ce-43cb-870f-362fcaba083c	0	0	2026-11-12 19:49:19.390236	1	30	403	{"code":"sortable-list-item-invert-background","description":"Editor - Item Arrast\\u00E1vel (Lista) - Switch - Inverter cor de fundo"}
417	0dd145e6-2d71-4e9b-b861-8fce29f94607	0	0	2026-11-12 19:49:19.411702	1	30	404	{"code":"sortable-list-item-modal-save","description":"Editor - Item Arrast\\u00E1vel (Lista) - Modal - Bot\\u00E3o Salvar"}
418	0e7822ba-4805-45f3-bd0e-b42df4d7b412	0	0	2026-11-12 19:49:19.433465	1	30	405	{"code":"sortable-list-item-modal-cancel","description":"Editor - Item Arrast\\u00E1vel (Lista) - Modal - Bot\\u00E3o Cancelar"}
419	3d9c8921-93bd-4558-82d2-c6976de3a9cd	0	0	2026-11-12 19:49:19.458339	1	30	406	{"code":"sortable-list-item-modal-title-edit-content","description":"Editor - Item Arrast\\u00E1vel (Lista) - Modal - T\\u00EDtulo Editar Conte\\u00FAdo"}
420	95eaf399-abc2-4cbd-a18f-70c29ae5281b	0	0	2026-11-12 19:49:19.47995	1	30	407	{"code":"section-editor-button-apply","description":"Editor de Sec\\u00E7\\u00E3o - Bot\\u00E3o - Aplicar"}
421	250e9add-63ac-416c-8986-02e2b26295e0	0	0	2026-11-12 19:49:19.502347	1	30	408	{"code":"section-editor-field-title","description":"Editor de Sec\\u00E7\\u00E3o - Campo - T\\u00EDtulo"}
422	60b9d8fe-b027-40e0-be66-8c0895c78036	0	0	2026-11-12 19:49:19.521481	1	30	409	{"code":"section-editor-button-edit-title","description":"Editor de Sec\\u00E7\\u00E3o - Bot\\u00E3o - Editar T\\u00EDtulo"}
423	49cdf830-e683-4f58-afd6-cef9fdcbc64d	0	0	2026-11-12 19:49:19.53973	1	30	410	{"code":"section-editor-field-content","description":"Editor de Sec\\u00E7\\u00E3o - Campo - Conte\\u00FAdo"}
424	2e891482-2a4f-491e-b6c7-0f4452a41963	0	0	2026-11-12 19:49:19.558117	1	30	411	{"code":"section-editor-button-edit-content","description":"Editor de Sec\\u00E7\\u00E3o - Bot\\u00E3o - Editar Conte\\u00FAdo"}
425	dac13d7c-b044-4e2f-95cb-9b4c027e5e1e	0	0	2026-11-12 19:49:19.579347	1	30	412	{"code":"section-editor-mode-label","description":"Editor de Sec\\u00E7\\u00E3o - R\\u00F3tulo - Modo"}
426	077eb9f6-fda9-4809-b1e8-9037c9d8e760	0	0	2026-11-12 19:49:19.599258	1	30	413	{"code":"section-editor-mode-code","description":"Editor de Sec\\u00E7\\u00E3o - Modo - C\\u00F3digo"}
427	bca064df-67bc-4e45-be09-80fcd289b64c	0	0	2026-11-12 19:49:19.61881	1	30	414	{"code":"section-editor-mode-visual","description":"Editor de Sec\\u00E7\\u00E3o - Modo - Visual"}
428	8e10d544-db40-4da5-9e71-8249561fa787	0	0	2026-11-12 19:49:19.639888	1	30	415	{"code":"section-editor-field-order","description":"Editor de Sec\\u00E7\\u00E3o - Campo - Ordem"}
429	89076279-be73-4ad3-b7d2-44c8975ea8b0	0	0	2026-11-12 19:49:19.660702	1	30	416	{"code":"section-editor-modal-title-edit-title","description":"Editor de Sec\\u00E7\\u00E3o - Modal - T\\u00EDtulo Editar T\\u00EDtulo"}
430	4a513e8a-e237-46e4-8994-4807af454779	0	0	2026-11-12 19:49:19.681671	1	30	417	{"code":"section-editor-invert-background","description":"Editor de Sec\\u00E7\\u00E3o - Switch - Inverter cor de fundo"}
431	d54c1361-2aab-4042-9c13-c364fc7489fc	0	0	2026-11-12 19:49:19.699974	1	30	418	{"code":"section-editor-modal-save","description":"Editor de Sec\\u00E7\\u00E3o - Modal - Bot\\u00E3o Salvar"}
432	a3f91b1c-70aa-40c4-b6de-11807e060346	0	0	2026-11-12 19:49:19.718885	1	30	419	{"code":"section-editor-modal-cancel","description":"Editor de Sec\\u00E7\\u00E3o - Modal - Bot\\u00E3o Cancelar"}
433	651bf9aa-c80b-4abd-ace4-483f03a2373c	0	0	2026-11-12 19:49:19.740411	1	30	420	{"code":"action-table-image","description":"A\\u00E7\\u00F5es - Tabela - Coluna - Imagem"}
434	048b4409-8cdd-4e97-b6d4-392fc385b0b5	0	0	2026-11-12 19:49:19.761796	1	30	421	{"code":"section-editor-modal-title-edit-content","description":"Editor de Sec\\u00E7\\u00E3o - Modal - T\\u00EDtulo Editar Conte\\u00FAdo"}
435	84813e1c-950e-4925-b3f2-0ff78d3c735c	0	0	2026-11-12 19:49:19.780627	1	30	422	{"code":"section-editor-button-hide-ai","description":"Editor de Sec\\u00E7\\u00E3o - Bot\\u00E3o - Esconder AI"}
436	5c77d712-3d7c-45f4-9941-22fb2c9b7131	0	0	2026-11-12 19:49:19.799396	1	30	423	{"code":"section-editor-button-ai-assistant","description":"Editor de Sec\\u00E7\\u00E3o - Bot\\u00E3o - Assistente AI"}
437	65522bef-aad5-44ae-a2be-4edd1c2c58ac	0	0	2026-11-12 19:49:19.818919	1	30	424	{"code":"section-editor-label-ai-instructions","description":"Editor de Sec\\u00E7\\u00E3o - R\\u00F3tulo - Instru\\u00E7\\u00F5es para a IA"}
438	b7adeb87-0c82-4c9f-9c7c-28a93dc8ad06	0	0	2026-11-12 19:49:19.84007	1	30	425	{"code":"section-editor-placeholder-ai-instructions","description":"Editor de Sec\\u00E7\\u00E3o - Placeholder - Instru\\u00E7\\u00F5es para a IA"}
439	e1682f98-a943-4251-b90a-b4c3dc2baf20	0	0	2026-11-12 19:49:19.861656	1	30	426	{"code":"section-editor-button-generate","description":"Editor de Sec\\u00E7\\u00E3o - Bot\\u00E3o - Gerar"}
440	f6bf5ce9-0b6b-4cd6-897e-4ae00fb382e6	0	0	2026-11-12 19:49:19.883109	1	30	427	{"code":"section-editor-notification-ai-prompt-required","description":"Editor de Sec\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Prompt da IA obrigat\\u00F3rio"}
441	6a8c8728-1b48-466c-9087-7b782c7b50b0	0	0	2026-11-12 19:49:19.905736	1	30	428	{"code":"section-editor-notification-ai-generate-success","description":"Editor de Sec\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Sucesso ao gerar conte\\u00FAdo"}
442	3f28a75f-0be5-45a8-b5d2-907e2b80b7ea	0	0	2026-11-12 19:49:19.926292	1	30	429	{"code":"section-editor-notification-ai-generate-fail","description":"Editor de Sec\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Falha ao gerar conte\\u00FAdo"}
443	0c721165-234f-490b-998c-95865f006d82	0	0	2026-11-12 19:49:19.949052	1	30	430	{"code":"section-editor-notification-title-success","description":"Editor de Sec\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Sucesso ao atualizar t\\u00EDtulo"}
444	91a8dab8-2da6-4560-8626-ad760aa7d434	0	0	2026-11-12 19:49:19.971492	1	30	431	{"code":"section-editor-notification-content-success","description":"Editor de Sec\\u00E7\\u00E3o - Notifica\\u00E7\\u00E3o - Sucesso ao atualizar conte\\u00FAdo"}
445	d6782a60-cb7f-4cd2-9d4c-2fd53471d9fd	0	0	2026-11-12 19:49:19.991899	1	30	432	{"code":"banner-editor-field-type","description":"Editor - Banner - Campo - Tipo"}
446	5fcc6a9e-cfb7-494b-9989-468e646a6923	0	0	2026-11-12 19:49:20.01298	1	30	433	{"code":"banner-editor-field-actions","description":"Editor - Banner - Campo - A\\u00E7\\u00F5es"}
447	a7bd2368-1cb7-4009-9a50-3654b452e272	0	0	2026-11-12 19:49:20.035605	1	30	434	{"code":"banner-editor-placeholder-add","description":"Editor - Banner - Placeholder - Adicionar"}
448	a4828802-69e7-48f1-8b0f-310bd4d66320	0	0	2026-11-12 19:49:20.057021	1	30	435	{"code":"content-editor-field-type","description":"Editor - Conte\\u00FAdo - Campo - Tipo"}
449	64797c40-0cef-454f-b2cb-8ad94befc4e4	0	0	2026-11-12 19:49:20.081581	1	30	436	{"code":"content-editor-field-actions","description":"Editor - Conte\\u00FAdo - Campo - A\\u00E7\\u00F5es"}
450	e0b83378-a715-468e-a53f-87a161610abe	0	0	2026-11-12 19:49:20.107344	1	30	437	{"code":"content-editor-placeholder-add","description":"Editor - Conte\\u00FAdo - Placeholder - Adicionar"}
451	e9155bed-6064-4efe-8ecc-9e8ef67ba7fe	0	0	2026-11-12 19:49:20.128951	1	30	438	{"code":"functionality-editor-field-type","description":"Editor - Funcionalidade - Campo - Tipo"}
452	4114cd83-e86b-4f65-b887-0362e478c616	0	0	2026-11-12 19:49:20.152647	1	30	439	{"code":"functionality-editor-field-actions","description":"Editor - Funcionalidade - Campo - A\\u00E7\\u00F5es"}
453	34f376b2-87e5-44e7-8628-9c210fdb17cc	0	0	2026-11-12 19:49:20.180246	1	30	440	{"code":"functionality-editor-placeholder-add","description":"Editor - Funcionalidade - Placeholder - Adicionar"}
454	18918e49-39cc-4b0f-868c-f0ea970b7215	0	0	2026-11-12 19:49:20.204073	1	30	441	{"code":"list-editor-field-type","description":"Editor - Lista - Campo - Tipo"}
455	5ecfd24f-4634-443b-9ebc-084b7fc5ced3	0	0	2026-11-12 19:49:20.223368	1	30	442	{"code":"list-editor-field-actions","description":"Editor - Lista - Campo - A\\u00E7\\u00F5es"}
456	f029c003-f860-40e8-8412-d0f17eee0cd5	0	0	2026-11-12 19:49:20.242368	1	30	443	{"code":"list-editor-placeholder-add","description":"Editor - Lista - Placeholder - Adicionar"}
457	02cce8c1-ecfd-450d-9a22-1ec2f984f016	0	0	2026-11-12 19:49:20.260207	1	30	444	{"code":"list-editor-button-new-item","description":"Editor - Lista - Bot\\u00E3o - Novo Item"}
458	157aac08-5e7d-4957-8234-f451cdf0d7e9	0	0	2026-11-12 19:49:20.281539	1	30	445	{"code":"action-modal-notification-load-languages-fail","description":"A\\u00E7\\u00F5es - Modal - Notifica\\u00E7\\u00E3o - Falha ao carregar idiomas"}
711	e2816ba4-8d88-4f80-814a-9dd188b94422	0	0	2026-11-12 19:49:26.199097	1	29	41	{"entry_id":"16","language_id":"2","value":"Cluar - Password Recovery"}
459	77a53ad5-986d-43cd-996d-3e39b3d35e78	0	0	2026-11-12 19:49:20.303587	1	30	446	{"code":"action-form-upload","description":"A\\u00E7\\u00F5es - Formul\\u00E1rio - Bot\\u00E3o Upload"}
460	9aadf1ab-0390-4aaa-979d-55a378e2b717	0	0	2026-11-12 19:49:20.324225	1	30	447	{"code":"action-form-parameter","description":"A\\u00E7\\u00F5es - Formul\\u00E1rio - Campo Par\\u00E2metro"}
461	ab283e45-db98-4bf3-b310-1ef41f5f906e	0	0	2026-11-12 19:49:20.34675	1	30	448	{"code":"action-form-validate-message-required","description":"A\\u00E7\\u00F5es - Formul\\u00E1rio - Mensagem Valida\\u00E7\\u00E3o - Obrigat\\u00F3rio"}
462	c0872404-ba67-4b00-87b6-a31fa85d9aa7	0	0	2026-11-12 19:49:20.366342	1	30	449	{"code":"action-form-parameter-placeholder","description":"A\\u00E7\\u00F5es - Formul\\u00E1rio - Placeholder - Selecionar Par\\u00E2metro"}
463	9f6bbf9f-9e8a-4904-9e58-0f9327a26144	0	0	2026-11-12 19:49:20.386935	1	30	450	{"code":"action-parameter-select-notification-load-fail","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Falha ao carregar"}
464	23fdfefb-c5cb-475e-b231-130a14018621	0	0	2026-11-12 19:49:20.407121	1	30	451	{"code":"action-parameter-select-notification-fill-required","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Preencher obrigat\\u00F3rios"}
465	481bd267-08e0-4134-a3d5-d71673b0bda8	0	0	2026-11-12 19:49:20.428765	1	30	452	{"code":"action-parameter-select-notification-create-fail","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Falha ao criar"}
466	c7af1f76-d055-4503-a1e7-ad1ee67881f8	0	0	2026-11-12 19:49:20.454393	1	30	453	{"code":"action-parameter-select-notification-update-success","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Sucesso ao atualizar"}
467	994a26fb-1948-4214-abf6-8c9079f9094c	0	0	2026-11-12 19:49:20.474393	1	30	454	{"code":"action-parameter-select-notification-update-fail","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Falha ao atualizar"}
468	da849f78-95b6-434e-ab01-822dfa35affc	0	0	2026-11-12 19:49:20.496756	1	30	455	{"code":"action-parameter-select-notification-delete-success","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Sucesso ao apagar"}
469	05ecaf82-e7be-4635-a5d1-f37a98c38979	0	0	2026-11-12 19:49:20.518426	1	30	456	{"code":"action-parameter-select-notification-delete-fail","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Falha ao apagar"}
470	a2705b4a-33fc-407a-bf80-8c22b0b85d53	0	0	2026-11-12 19:49:20.543772	1	30	457	{"code":"action-parameter-select-empty","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Lista Vazia"}
471	71d0495a-1801-4b68-942a-7e51722ba852	0	0	2026-11-12 19:49:20.567771	1	30	458	{"code":"action-parameter-select-placeholder-code","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Placeholder - C\\u00F3digo"}
472	2c92c5d4-1f2c-4db3-9ab0-753a1ce447eb	0	0	2026-11-12 19:49:20.591006	1	30	459	{"code":"action-parameter-select-placeholder-description","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Placeholder - Descri\\u00E7\\u00E3o"}
473	171149ef-68d7-40fc-9717-1e07f5dfde76	0	0	2026-11-12 19:49:20.614054	1	30	460	{"code":"action-parameter-select-popconfirm-delete-title","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Popconfirm - Apagar"}
474	57cff889-014d-4240-81cf-c4181907e915	0	0	2026-11-12 19:49:20.637782	1	30	461	{"code":"action-parameter-select-button-save","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Bot\\u00E3o - Salvar"}
475	3e95a4dc-18bb-4eec-9963-08ad63b5f0f6	0	0	2026-11-12 19:49:20.658868	1	30	462	{"code":"action-parameter-select-button-cancel","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Bot\\u00E3o - Cancelar"}
476	478979f1-c64b-40f3-b650-a4fd36e0c409	0	0	2026-11-12 19:49:20.683776	1	30	463	{"code":"action-parameter-select-button-create","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Bot\\u00E3o - Criar par\\u00E2metro"}
477	7fcea0a9-d9e7-4e36-a666-30a5ea4210ca	0	0	2026-11-12 19:49:20.707588	1	30	464	{"code":"action-parameter-select-button-new","description":"A\\u00E7\\u00F5es - Par\\u00E2metro Select - Bot\\u00E3o - Novo par\\u00E2metro"}
478	d6bdb4db-5854-4e40-9bab-dc1c0cfa6331	0	0	2026-11-12 19:49:20.72965	1	30	465	{"code":"action-table-notification-load-fail","description":"A\\u00E7\\u00F5es - Tabela - Notifica\\u00E7\\u00E3o - Falha ao carregar"}
479	b493ca6b-e75d-47a1-95de-fb26760b18fb	0	0	2026-11-12 19:49:20.752779	1	30	466	{"code":"action-table-filter-active","description":"A\\u00E7\\u00F5es - Tabela - Filtro - Activo"}
480	b4a5b4c3-a359-4db1-adde-5ef082813428	0	0	2026-11-12 19:49:20.775088	1	30	467	{"code":"action-table-filter-inactive","description":"A\\u00E7\\u00F5es - Tabela - Filtro - Inactivo"}
481	208605a3-f510-4a07-9b85-cfc0ab79ca18	0	0	2026-11-12 19:49:20.794331	1	30	468	{"code":"action-table-parameter","description":"A\\u00E7\\u00F5es - Tabela - Coluna - Par\\u00E2metro"}
482	9a74ecfa-7646-4d7a-9ae7-02e011e01fa0	0	0	2026-11-12 19:49:20.819026	1	30	469	{"code":"action-table-button-edit","description":"A\\u00E7\\u00F5es - Tabela - Bot\\u00E3o - Editar"}
483	d22132e8-473c-4720-8959-2f7c81f8ad78	0	0	2026-11-12 19:49:20.841386	1	30	470	{"code":"action-table-button-delete","description":"A\\u00E7\\u00F5es - Tabela - Bot\\u00E3o - Apagar"}
484	51b684d5-939a-4d43-a14e-8330be8faa7b	0	0	2026-11-12 19:49:20.863514	1	30	471	{"code":"monaco-editor-action-format-html","description":"Editor - Monaco - A\\u00E7\\u00E3o - Formatar HTML"}
485	65ed8365-38f0-4c57-a4f3-4f4abfd04d22	0	0	2026-11-12 19:49:20.886285	1	30	472	{"code":"action-table-popconfirm-delete-title","description":"A\\u00E7\\u00F5es - Tabela - Popconfirm - Apagar"}
486	807f6790-34c5-40f1-bd85-803d20860304	0	0	2026-11-12 19:49:20.907137	1	30	473	{"code":"monaco-editor-shortcut-format","description":"Editor - Monaco - Atalho - Formatar"}
487	b6f44923-ff08-4a56-abfa-ed3895559ab9	0	0	2026-11-12 19:49:20.926682	1	30	474	{"code":"action-table-inactive-success-message","description":"A\\u00E7\\u00F5es - Tabela - Notifica\\u00E7\\u00E3o - Sucesso ao desativar"}
488	b319a5b6-5288-4d8e-82f1-da8cf5d9790a	0	0	2026-11-12 19:49:20.950618	1	30	475	{"code":"action-table-active-success-message","description":"A\\u00E7\\u00F5es - Tabela - Notifica\\u00E7\\u00E3o - Sucesso ao ativar"}
489	3b2f526a-53e0-48d1-84d8-b9597de4a693	0	0	2026-11-12 19:49:20.977765	1	30	476	{"code":"action-table-inactive-failed-message","description":"A\\u00E7\\u00F5es - Tabela - Notifica\\u00E7\\u00E3o - Falha ao desativar"}
490	32b1b222-3168-4011-bc11-68871d455a0d	0	0	2026-11-12 19:49:21.001492	1	30	477	{"code":"action-table-active-failed-message","description":"A\\u00E7\\u00F5es - Tabela - Notifica\\u00E7\\u00E3o - Falha ao ativar"}
491	7ea71b2f-c851-4add-8014-1f03782894f4	0	0	2026-11-12 19:49:21.025679	1	30	478	{"code":"slider-editor-button-new-item","description":"Editor - Slider - Bot\\u00E3o - Novo Item"}
492	16f95098-09e1-4a61-8242-af759a417206	0	0	2026-11-12 19:49:21.045583	1	30	479	{"code":"page-form-sorter-placeholder","description":"P\\u00E1ginas - Formul\\u00E1rio - Placeholder - Ordem"}
493	79e842f7-d2df-40fa-b77f-dcdc1184dd48	0	0	2026-11-12 19:49:21.064271	1	30	480	{"code":"page-configuration-tooltip-sorter","description":"P\\u00E1ginas - Configura\\u00E7\\u00E3o - Dica - Ordem Autom\\u00E1tica"}
494	a48423dc-1d61-48f4-934b-76c8481a01b2	0	0	2026-11-12 19:49:21.082181	1	30	481	{"code":"configuration-form-parameter-placeholder","description":"Configura\\u00E7\\u00E3o - Formul\\u00E1rio - Placeholder - Selecionar Par\\u00E2metro"}
495	4ea55f3c-35de-4f8b-9e7b-69f39f116072	0	0	2026-11-12 19:49:21.102916	1	30	482	{"code":"configuration-parameter-select-notification-fill-required","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Preencher obrigat\\u00F3rios"}
712	3347213c-34f4-4087-b66a-f32df950b4d5	0	0	2026-11-12 19:49:26.20687	1	29	42	{"entry_id":"14","language_id":"2","value":"Login blocked"}
496	f63e8761-e1e0-4333-bade-b96f8a38d671	0	0	2026-11-12 19:49:21.126083	1	30	483	{"code":"configuration-parameter-select-notification-create-fail","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Falha ao criar"}
497	9f1091d6-c97d-41e5-9bc1-b7d61053a17d	0	0	2026-11-12 19:49:21.152205	1	30	484	{"code":"configuration-parameter-select-notification-update-success","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Sucesso ao atualizar"}
498	9d9f1ed1-8c6b-4ffe-89c4-6261e28dd018	0	0	2026-11-12 19:49:21.176044	1	30	485	{"code":"configuration-parameter-select-notification-update-fail","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Falha ao atualizar"}
499	601cdd8d-84f7-4eeb-92c6-7f971f97c9f7	0	0	2026-11-12 19:49:21.197429	1	30	486	{"code":"configuration-parameter-select-notification-delete-success","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Sucesso ao apagar"}
500	8c603c42-3687-425f-8672-d7acbf37e49e	0	0	2026-11-12 19:49:21.221174	1	30	487	{"code":"configuration-parameter-select-notification-delete-fail","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Notifica\\u00E7\\u00E3o - Falha ao apagar"}
501	1be8c508-f162-4b8b-8b83-b6792586258e	0	0	2026-11-12 19:49:21.244023	1	30	488	{"code":"configuration-parameter-select-empty","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Lista Vazia"}
502	56e358f2-1e7c-440e-ad9c-7baa5f71d153	0	0	2026-11-12 19:49:21.267489	1	30	489	{"code":"configuration-parameter-select-placeholder-code","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Placeholder - C\\u00F3digo"}
503	8ec3df5c-c19b-4370-a890-eaa451670e85	0	0	2026-11-12 19:49:21.294048	1	30	490	{"code":"configuration-parameter-select-placeholder-description","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Placeholder - Descri\\u00E7\\u00E3o"}
504	6e059771-8538-4576-bdcd-5422aab03f8d	0	0	2026-11-12 19:49:21.321219	1	30	491	{"code":"configuration-parameter-select-placeholder-select","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Placeholder - Selecione"}
505	421fccb2-337d-4319-9b83-ed2373047cb1	0	0	2026-11-12 19:49:21.3433	1	30	492	{"code":"configuration-parameter-select-placeholder-select-type","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Placeholder - Selecione um tipo"}
506	c1d2cd59-aaba-45e7-901f-69942abae40f	0	0	2026-11-12 19:49:21.368486	1	30	493	{"code":"configuration-parameter-select-popconfirm-delete-title","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Popconfirm - Apagar"}
507	67b957d3-2fc6-4370-a5ee-76ad14b6f72c	0	0	2026-11-12 19:49:21.396679	1	30	494	{"code":"configuration-parameter-select-button-save","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Bot\\u00E3o - Salvar"}
508	7af8e39b-f236-4a4d-b258-7c4170229052	0	0	2026-11-12 19:49:21.425392	1	30	495	{"code":"configuration-parameter-select-button-cancel","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Bot\\u00E3o - Cancelar"}
509	c8591452-332b-48c7-8f19-046f5646b04d	0	0	2026-11-12 19:49:21.45008	1	30	496	{"code":"configuration-parameter-select-button-create","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Bot\\u00E3o - Criar par\\u00E2metro"}
510	3b6d553a-caf8-4968-a0fa-7e9368ad57cb	0	0	2026-11-12 19:49:21.476618	1	30	497	{"code":"configuration-parameter-select-button-new","description":"Configura\\u00E7\\u00E3o - Par\\u00E2metro Select - Bot\\u00E3o - Novo par\\u00E2metro"}
511	d7ddb6a8-b0f4-40b9-ab0b-cad2e8fdbde7	0	0	2026-11-12 19:49:21.501692	1	30	498	{"code":"translation-form-entry-placeholder","description":"Tradu\\u00E7\\u00E3o - Formul\\u00E1rio - Placeholder - Selecionar Entrada"}
512	455bf431-004e-49c6-93d8-d76f5190e423	0	0	2026-11-12 19:49:21.524326	1	30	499	{"code":"translation-parameter-select-notification-fill-required","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Notifica\\u00E7\\u00E3o - Preencher obrigat\\u00F3rios"}
513	3403a37a-cb5e-471e-88c6-5f799c52b7d7	0	0	2026-11-12 19:49:21.552421	1	30	500	{"code":"translation-parameter-select-notification-create-fail","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Notifica\\u00E7\\u00E3o - Falha ao criar"}
514	ea718c95-0b7b-43b8-8dbd-9fbbb9fb7345	0	0	2026-11-12 19:49:21.581611	1	30	501	{"code":"translation-parameter-select-notification-update-success","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Notifica\\u00E7\\u00E3o - Sucesso ao atualizar"}
515	5ff0b57a-340d-4d24-bdf4-0cfe86d81e9d	0	0	2026-11-12 19:49:21.603762	1	30	502	{"code":"translation-parameter-select-notification-update-fail","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Notifica\\u00E7\\u00E3o - Falha ao atualizar"}
516	b232eef5-6aec-49e7-9b9b-7abbc0a45d55	0	0	2026-11-12 19:49:21.624696	1	30	503	{"code":"translation-parameter-select-notification-delete-success","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Notifica\\u00E7\\u00E3o - Sucesso ao apagar"}
517	add4fa8e-dd8a-442c-9ca6-eb5e7c43570d	0	0	2026-11-12 19:49:21.651662	1	30	504	{"code":"translation-parameter-select-notification-delete-fail","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Notifica\\u00E7\\u00E3o - Falha ao apagar"}
518	5e3271bf-c700-43b7-9de6-2dbf3286b5e5	0	0	2026-11-12 19:49:21.674864	1	30	505	{"code":"translation-parameter-select-empty","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Lista Vazia"}
519	f80d02a8-4864-499e-a8e1-00d843a29701	0	0	2026-11-12 19:49:21.699868	1	30	506	{"code":"translation-parameter-select-placeholder-code","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Placeholder - C\\u00F3digo"}
520	9a109476-5604-48c6-b5ab-892900e9894c	0	0	2026-11-12 19:49:21.724917	1	30	507	{"code":"translation-parameter-select-placeholder-description","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Placeholder - Descri\\u00E7\\u00E3o"}
521	1a21be5d-10f4-4e28-9809-28fdd90719a4	0	0	2026-11-12 19:49:21.751314	1	30	508	{"code":"translation-parameter-select-popconfirm-delete-title","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Popconfirm - Apagar"}
522	f6cde60f-4a6b-4151-896a-c5ab1602923a	0	0	2026-11-12 19:49:21.775208	1	30	509	{"code":"translation-parameter-select-button-save","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Bot\\u00E3o - Salvar"}
523	fd9b4e62-6283-4b16-9880-fa29547061da	0	0	2026-11-12 19:49:21.8039	1	30	510	{"code":"translation-parameter-select-button-cancel","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Bot\\u00E3o - Cancelar"}
524	96cb48b8-b4f4-475e-9b9b-e8891f2c872a	0	0	2026-11-12 19:49:21.837818	1	30	511	{"code":"translation-parameter-select-button-create","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Bot\\u00E3o - Criar entrada"}
525	04a8b098-51e7-4d11-8d49-e377488890ff	0	0	2026-11-12 19:49:21.864022	1	30	512	{"code":"translation-parameter-select-button-new","description":"Tradu\\u00E7\\u00E3o - Entrada Select - Bot\\u00E3o - Nova entrada"}
526	64f144e8-12b6-40ca-ae30-1b1ee6cb8562	0	0	2026-11-12 19:49:21.887633	1	30	513	{"code":"action-table-delete-success-message","description":"A\\u00E7\\u00F5es - Tabela - Notifica\\u00E7\\u00E3o - Sucesso ao apagar"}
527	daf3b075-cc3b-49a9-b59c-cf1ff2eb5db6	0	0	2026-11-12 19:49:21.911089	1	30	514	{"code":"side-menu-options-language","description":"Menu Lateral - Op\\u00E7\\u00F5es - Trocar idioma"}
528	4d8639af-1105-4c87-9188-7f58733054ef	0	0	2026-11-12 19:49:21.935216	1	30	515	{"code":"action-table-delete-failed-message","description":"A\\u00E7\\u00F5es - Tabela - Notifica\\u00E7\\u00E3o - Falha ao apagar"}
529	064f0b99-c6f4-4ae1-a9ca-33a5bb18d4d3	0	0	2026-11-12 19:49:21.956509	1	30	516	{"code":"page-table-delete-success-message","description":"Tabela de P\\u00E1ginas - Notifica\\u00E7\\u00E3o - Sucesso ao apagar"}
861	4427abe6-9875-429e-bf83-dd7e68d98006	0	0	2026-11-12 19:49:27.831823	1	29	191	{"entry_id":"94","language_id":"1","value":"Nome de Utilizador"}
530	15fc796a-c01e-42c7-941c-7450bcf66840	0	0	2026-11-12 19:49:21.977961	1	30	517	{"code":"configuration-table-popconfirm-delete-title","description":"Configura\\u00E7\\u00E3o - Tabela - Popconfirm - Apagar"}
531	06edc1a9-5e11-4a2f-9f9b-03b0e493c5cb	0	0	2026-11-12 19:49:22.00068	1	30	518	{"code":"configuration-table-delete-success-message","description":"Configura\\u00E7\\u00E3o - Tabela - Notifica\\u00E7\\u00E3o - Sucesso ao apagar"}
532	33e461ee-8093-4b12-b39f-1964847adf6a	0	0	2026-11-12 19:49:22.024719	1	30	519	{"code":"page-table-delete-failed-message","description":"Tabela de P\\u00E1ginas - Notifica\\u00E7\\u00E3o - Falha ao apagar"}
533	45ef0699-e092-4751-b497-5dc43a2735e7	0	0	2026-11-12 19:49:22.047748	1	30	520	{"code":"configuration-table-delete-failed-message","description":"Configura\\u00E7\\u00E3o - Tabela - Notifica\\u00E7\\u00E3o - Falha ao apagar"}
534	7e2726a5-d794-4ca9-95b1-0cf7720c9349	0	0	2026-11-12 19:49:22.070083	1	30	521	{"code":"translation-table-popconfirm-delete-title","description":"Tradu\\u00E7\\u00E3o - Tabela - Popconfirm - Apagar"}
535	6e00a7d0-772c-49ff-8e3a-bd08571b92c9	0	0	2026-11-12 19:49:22.094898	1	30	522	{"code":"page-table-popconfirm-delete-title","description":"Tabela de P\\u00E1ginas - Popconfirm - Apagar"}
536	54ff8f75-3942-40c9-9cbf-48a0a62a3235	0	0	2026-11-12 19:49:22.116792	1	30	523	{"code":"translation-table-delete-success-message","description":"Tradu\\u00E7\\u00E3o - Tabela - Notifica\\u00E7\\u00E3o - Sucesso ao apagar"}
537	d984f698-58ce-4f39-a0eb-32db42f6fb53	0	0	2026-11-12 19:49:22.138979	1	30	524	{"code":"side-menu-options-theme-light","description":"Menu Lateral - Op\\u00E7\\u00F5es - Alterar para Claro"}
538	cb83d368-7229-444b-968b-1f973fca024c	0	0	2026-11-12 19:49:22.165899	1	30	525	{"code":"translation-table-delete-failed-message","description":"Tradu\\u00E7\\u00E3o - Tabela - Notifica\\u00E7\\u00E3o - Falha ao apagar"}
539	e8b932ab-159e-4521-8665-a4274289ce43	0	0	2026-11-12 19:49:22.186991	1	30	526	{"code":"side-menu-options-theme-dark","description":"Menu Lateral - Op\\u00E7\\u00F5es - Alterar para Escuro"}
540	035ffcef-f114-4fcf-866c-738fc0e61e80	0	0	2026-11-12 19:49:22.212208	1	30	527	{"code":"organization-table-load-failed","description":"Tabela de Organiza\\u00E7\\u00F5es - Carregar - Falha"}
541	1040e0bf-21ce-4b5e-b406-85328900da08	0	0	2026-11-12 19:49:22.242883	1	30	528	{"code":"page-configuration-validation-menu-title","description":"Configura\\u00E7\\u00E3o de P\\u00E1ginas - Valida\\u00E7\\u00E3o - T\\u00EDtulo do Menu"}
542	31487bdd-5b15-400e-8fce-8c0c2722cea9	0	0	2026-11-12 19:49:22.268146	1	30	529	{"code":"page-form-edit-failed-message","description":"Formul\\u00E1rio de P\\u00E1ginas - Editar - Falha - Mensagem"}
543	ed126dc4-3caa-4ff4-9731-e5c62a7c9556	0	0	2026-11-12 19:49:22.293813	1	30	530	{"code":"page-form-edit-success-message","description":"Formul\\u00E1rio de P\\u00E1ginas - Editar - Sucesso - Mensagem"}
544	05a69164-cae3-4048-85a6-a46fa31923dd	0	0	2026-11-12 19:49:22.318601	1	30	531	{"code":"page-form-save-failed-message","description":"Formul\\u00E1rio de P\\u00E1ginas - Guardar - Falha - Mensagem"}
545	715893c6-d00b-4d72-a203-3f321e5aa437	0	0	2026-11-12 19:49:22.34904	1	30	532	{"code":"page-form-save-success-message","description":"Formul\\u00E1rio de P\\u00E1ginas - Guardar - Sucesso - Mensagem"}
546	bda37f8a-7127-445a-9b57-3bcaa481224c	0	0	2026-11-12 19:49:22.379043	1	30	533	{"code":"page-table-active-failed-message","description":"Tabela de P\\u00E1ginas - Ativar - Falha - Mensagem"}
547	b5d064e6-c0eb-4436-9f25-ce2679ff20f7	0	0	2026-11-12 19:49:22.404707	1	30	534	{"code":"page-table-active-success-message","description":"Tabela de P\\u00E1ginas - Ativar - Sucesso - Mensagem"}
548	bff37ee5-20e5-4051-9638-66f0d58c9a12	0	0	2026-11-12 19:49:22.428451	1	30	535	{"code":"page-table-inactive-failed-message","description":"Tabela de P\\u00E1ginas - Desativar - Falha - Mensagem"}
549	a5448a0a-3039-4343-b9e4-a12e5ded28f7	0	0	2026-11-12 19:49:22.455818	1	30	536	{"code":"page-table-inactive-success-message","description":"Tabela de P\\u00E1ginas - Desativar - Sucesso - Mensagem"}
550	9e552920-bc68-4504-b87f-064d9b9e9f0d	0	0	2026-11-12 19:49:22.478739	1	30	537	{"code":"slider-editor-field-type","description":"Editor de Slider - Campo - Tipo"}
551	6b30706e-ee16-4678-9aad-436c09a9da6b	0	0	2026-11-12 19:49:22.508766	1	30	538	{"code":"text-sub-banner","description":"Texto do Sub-banner"}
552	7b1842f4-7458-49b5-a9ef-f8af41111525	0	0	2026-11-12 19:49:22.538633	1	30	539	{"code":"theme-switch-activate-dark","description":"Alternador de Tema - Ativar - Escuro"}
553	0acb6a02-5061-432a-9f31-b8ad09a26a78	0	0	2026-11-12 19:49:22.561242	1	30	540	{"code":"theme-switch-activate-light","description":"Alternador de Tema - Ativar - Claro"}
554	35330108-34ea-49d4-bdf9-c7ecd0625a0a	0	0	2026-11-12 19:49:22.586549	1	30	541	{"code":"organization-table-popconfirm-delete-title","description":"Tabela de Organiza\\u00E7\\u00F5es - Popconfirm - Apagar"}
555	96f10f86-670c-4707-9232-a56edd74776c	0	0	2026-11-12 19:49:22.614787	1	30	542	{"code":"organization-table-button-edit","description":"Organiza\\u00E7\\u00F5es - Tabela - Bot\\u00E3o - Editar"}
556	39a87f78-8a13-4fa0-9450-ac2ed3fccf61	0	0	2026-11-12 19:49:22.642391	1	30	543	{"code":"organization-table-button-delete","description":"Organiza\\u00E7\\u00F5es - Tabela - Bot\\u00E3o - Apagar"}
557	f3de9559-fa32-47d0-ad30-6fe0a3a73f65	0	0	2026-11-12 19:49:22.672343	1	30	544	{"code":"organization-table-delete-success-message","description":"Organiza\\u00E7\\u00F5es - Tabela - Notifica\\u00E7\\u00E3o - Sucesso ao apagar"}
558	bbf687d6-290f-469b-9daa-96c920d710e5	0	0	2026-11-12 19:49:22.695995	1	30	545	{"code":"organization-table-delete-failed-message","description":"Organiza\\u00E7\\u00F5es - Tabela - Notifica\\u00E7\\u00E3o - Falha ao apagar"}
559	a6a89cfd-dcb6-4c20-9456-56cc742284df	0	0	2026-11-12 19:49:22.727016	1	30	546	{"code":"user-table-popconfirm-delete-title","description":"Tabela de Utilizadores - Popconfirm - Apagar"}
560	63017ece-48e8-4f8a-bb6d-247675b6b04e	0	0	2026-11-12 19:49:22.754973	1	30	547	{"code":"user-table-button-delete","description":"Utilizadores - Tabela - Bot\\u00E3o - Apagar"}
561	a2d7e75a-5d42-4fea-aaba-97617fd8371b	0	0	2026-11-12 19:49:22.783469	1	30	548	{"code":"user-table-delete-success-message","description":"Utilizadores - Tabela - Notifica\\u00E7\\u00E3o - Sucesso ao apagar"}
562	03e84120-606e-48bc-babd-571d0e5e879d	0	0	2026-11-12 19:49:22.807181	1	30	549	{"code":"user-table-delete-failed-message","description":"Utilizadores - Tabela - Notifica\\u00E7\\u00E3o - Falha ao apagar"}
563	1547548a-840d-4fd7-8083-5ffb77dbf535	0	0	2026-11-12 19:49:22.83443	1	30	550	{"code":"member-table-popconfirm-delete-title","description":"Tabela de Membros - Popconfirm - Apagar"}
564	574c858f-c6e1-452f-a67d-c1f48403f297	0	0	2026-11-12 19:49:22.862954	1	30	551	{"code":"member-table-button-delete","description":"Membros - Tabela - Bot\\u00E3o - Apagar"}
565	0ecf67e5-91a2-4742-9b13-37237f9b456c	0	0	2026-11-12 19:49:22.886837	1	30	552	{"code":"member-table-delete-success-message","description":"Membros - Tabela - Notifica\\u00E7\\u00E3o - Sucesso ao apagar"}
566	a0575aa3-6a71-47ae-ad9f-bf484461176a	0	0	2026-11-12 19:49:22.910983	1	30	553	{"code":"member-table-delete-failed-message","description":"Membros - Tabela - Notifica\\u00E7\\u00E3o - Falha ao apagar"}
567	5126823b-9627-4ea5-a85d-002c769fe5c6	0	0	2026-11-12 19:49:22.941291	1	30	554	{"code":"toolbar-undo","description":"Editor - Barra de Ferramentas - Desfazer"}
568	7fc11187-4121-44e3-ba66-b57dfea93708	0	0	2026-11-12 19:49:22.967029	1	30	555	{"code":"toolbar-redo","description":"Editor - Barra de Ferramentas - Refazer"}
569	d29051e1-f8f0-41ca-8d4b-4cca35a1aede	0	0	2026-11-12 19:49:22.988074	1	30	556	{"code":"toolbar-styles","description":"Editor - Barra de Ferramentas - Estilos"}
570	7dce157f-a988-4a54-b76e-0ef6ca29bcd7	0	0	2026-11-12 19:49:23.012305	1	30	557	{"code":"toolbar-font","description":"Editor - Barra de Ferramentas - Fonte"}
571	0c980574-ce2f-4381-86ba-4b71904b7046	0	0	2026-11-12 19:49:23.036834	1	30	558	{"code":"toolbar-font-size-decrease","description":"Editor - Barra de Ferramentas - Diminuir tamanho da fonte"}
572	752fea2f-dc14-4f29-a936-5205fa963c9a	0	0	2026-11-12 19:49:23.062808	1	30	559	{"code":"toolbar-font-size-increase","description":"Editor - Barra de Ferramentas - Aumentar tamanho da fonte"}
573	230d12b7-1c26-45d2-be38-0ae1e4392725	0	0	2026-11-12 19:49:23.095557	1	30	560	{"code":"toolbar-bold","description":"Editor - Barra de Ferramentas - Negrito"}
574	c3c606fe-8105-4756-bcde-baac29b1c076	0	0	2026-11-12 19:49:23.119677	1	30	561	{"code":"toolbar-italic","description":"Editor - Barra de Ferramentas - It\\u00E1lico"}
575	ecef1d60-4e14-4f6c-9913-7152615f9348	0	0	2026-11-12 19:49:23.141104	1	30	562	{"code":"toolbar-underline","description":"Editor - Barra de Ferramentas - Sublinhado"}
576	5c164e20-80a5-4f8c-841c-8ec1752bb10e	0	0	2026-11-12 19:49:23.163504	1	30	563	{"code":"toolbar-link","description":"Editor - Barra de Ferramentas - Inserir Link"}
577	50cc81b8-6de2-4ff0-841e-b1842725efbd	0	0	2026-11-12 19:49:23.190764	1	30	564	{"code":"toolbar-html-mode","description":"Editor - Barra de Ferramentas - Modo HTML"}
578	8eafd9d0-ad06-41c3-991a-c179e9ff2329	0	0	2026-11-12 19:49:23.21448	1	30	565	{"code":"toolbar-align-left","description":"Editor - Barra de Ferramentas - Alinhar \\u00E0 Esquerda"}
579	88e56957-ae06-46b8-8649-a48032244829	0	0	2026-11-12 19:49:23.239648	1	30	566	{"code":"toolbar-align-center","description":"Editor - Barra de Ferramentas - Alinhar ao Centro"}
580	204964f2-1132-4985-af1e-3e9e36a8b887	0	0	2026-11-12 19:49:23.263357	1	30	567	{"code":"toolbar-align-right","description":"Editor - Barra de Ferramentas - Alinhar \\u00E0 Direita"}
581	fe4081cc-cb87-45a6-8372-735634df5a98	0	0	2026-11-12 19:49:23.286778	1	30	568	{"code":"toolbar-insert-image","description":"Editor - Barra de Ferramentas - Inserir Imagem"}
582	f703a0c9-c149-4617-ada5-9f1d48bdf0f2	0	0	2026-11-12 19:49:23.310616	1	30	569	{"code":"toolbar-image-upload-label","description":"Editor - Barra de Ferramentas - Formul\\u00E1rio - Upload de Imagem"}
583	f40bac7e-12f3-4696-a920-5b8b2950772c	0	0	2026-11-12 19:49:23.333594	1	30	570	{"code":"toolbar-image-url-label","description":"Editor - Barra de Ferramentas - Formul\\u00E1rio - URL da Imagem"}
584	b42d66ba-7452-4a62-9c4d-0f941f64bb1b	0	0	2026-11-12 19:49:23.355971	1	30	571	{"code":"toolbar-insert-columns","description":"Editor - Barra de Ferramentas - Inserir Colunas"}
585	d253d68f-1bd8-434b-9007-e7a50917c68f	0	0	2026-11-12 19:49:23.379082	1	30	572	{"code":"toolbar-columns-layout-label","description":"Editor - Barra de Ferramentas - Formul\\u00E1rio - Layout das Colunas"}
586	d888dc2d-7476-40e4-95d1-285c83a78040	0	0	2026-11-12 19:49:23.400375	1	30	573	{"code":"image-editor-field-image","description":"Sec\\u00E7\\u00E3o - Editor de Imagem - Campo - Imagem"}
587	e0c39aff-37c6-440c-8fbe-f8d1bd7a8c53	0	0	2026-11-12 19:49:23.422417	1	30	574	{"code":"image-editor-field-title","description":"Sec\\u00E7\\u00E3o - Editor de Imagem - Campo - T\\u00EDtulo da Imagem"}
588	767692d7-9fc7-45f7-b0fd-b4aad5e5833b	0	0	2026-11-12 19:49:23.451527	1	30	575	{"code":"image-editor-field-alt","description":"Sec\\u00E7\\u00E3o - Editor de Imagem - Campo - T\\u00EDtulo Alt"}
589	135216bc-4d35-4d7a-8827-c5e7d2648037	0	0	2026-11-12 19:49:23.474417	1	30	576	{"code":"page-section-new-section","description":"Sec\\u00E7\\u00E3o - Nova Sec\\u00E7\\u00E3o"}
590	96933ade-a300-489e-b235-82a117dad031	0	0	2026-11-12 19:49:23.501229	1	30	577	{"code":"user-table-button-organizations","description":"Tabela de Utilizadores - Bot\\u00E3o - Organiza\\u00E7\\u00F5es"}
591	5bf6abc6-58d0-4caa-98be-ce881501a5b6	0	0	2026-11-12 19:49:23.530088	1	30	578	{"code":"member-table-button-edit","description":"Tabela de Membros - Bot\\u00E3o - Editar"}
592	0a8d191f-1d6e-412b-a0ff-c34735f24ff9	0	0	2026-11-12 19:49:23.559144	1	30	579	{"code":"page-table-button-edit","description":"Tabela de P\\u00E1ginas - Bot\\u00E3o - Editar"}
593	c7a938e6-1c59-4b49-8814-e958a515119e	0	0	2026-11-12 19:49:23.584142	1	30	580	{"code":"page-table-button-delete","description":"Tabela de P\\u00E1ginas - Bot\\u00E3o - Apagar"}
594	e562e6c4-be19-47f2-991a-4b0c4d5d60e9	0	0	2026-11-12 19:49:23.609181	1	30	581	{"code":"translation-table-button-edit","description":"Tabela de Tradu\\u00E7\\u00E3o - Bot\\u00E3o - Editar"}
595	57c46489-3b2c-47f9-84e0-8b178d17d213	0	0	2026-11-12 19:49:23.637753	1	30	582	{"code":"translation-table-button-delete","description":"Tabela de Tradu\\u00E7\\u00E3o - Bot\\u00E3o - Apagar"}
596	9e502ce3-c5f6-4c2c-b813-043b622cfa50	0	0	2026-11-12 19:49:23.662156	1	30	583	{"code":"language-table-button-edit","description":"Tabela de Idiomas - Bot\\u00E3o - Editar"}
597	1a6841ea-8a0f-4d20-9043-99cdea055a49	0	0	2026-11-12 19:49:23.690766	1	30	584	{"code":"user-members-organizations-title","description":"Utilizador - Membros - T\\u00EDtulo - Organiza\\u00E7\\u00F5es do Utilizador"}
598	3144cf15-1dc9-4a2a-8e9e-75f2901c0d81	0	0	2026-11-12 19:49:23.718439	1	30	585	{"code":"organization-members-title","description":"Organiza\\u00E7\\u00E3o - Membros - T\\u00EDtulo - Membros da Organiza\\u00E7\\u00E3o"}
599	83739096-5275-4a08-bd11-c38aed16903d	0	0	2026-11-12 19:49:23.745938	1	30	586	{"code":"organization-table-button-members","description":"Tabela de Organiza\\u00E7\\u00F5es - Bot\\u00E3o - Membros"}
600	591f876e-6a18-47af-bb6e-2ad28f58a04b	0	0	2026-11-12 19:49:23.776749	1	30	587	{"code":"action-form-edit-success-message","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Editar - Sucesso"}
601	753f9b31-c6be-4ae1-8517-3ea8a8c2c731	0	0	2026-11-12 19:49:23.800898	1	30	588	{"code":"action-form-save-success-message","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Guardar - Sucesso"}
602	4ce0c2ba-5542-4e50-8cd4-14c77814a007	0	0	2026-11-12 19:49:23.827821	1	30	589	{"code":"action-form-edit-failed-message","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Editar - Falha"}
603	c2b75222-5d78-4d6a-bb50-6e8f045a5242	0	0	2026-11-12 19:49:23.857865	1	30	590	{"code":"action-form-save-failed-message","description":"Formul\\u00E1rio de A\\u00E7\\u00F5es - Guardar - Falha"}
604	bba0745b-e10a-4443-bcd2-0969203f46ba	0	0	2026-11-12 19:49:23.890662	1	30	591	{"code":"page-table-load-failed-message","description":"Tabela de P\\u00E1ginas - Falha ao Carregar"}
605	9b269b3c-714d-45de-a90a-ee9a2d532cfb	0	0	2026-11-12 19:49:23.921229	1	30	592	{"code":"page-page-new","description":"P\\u00E1gina de P\\u00E1ginas - Nova"}
606	5cbc7687-febd-4a88-86c4-f7979fae0f6a	0	0	2026-11-12 19:49:23.945472	1	30	593	{"code":"action-page-new","description":"P\\u00E1gina de A\\u00E7\\u00F5es - Nova"}
607	d397bcbd-af1b-4922-b94c-4b8a32e47219	0	0	2026-11-12 19:49:23.971412	1	30	594	{"code":"user-form-organization","description":"Formul\\u00E1rio de Utilizadores - Organiza\\u00E7\\u00E3o"}
608	c6e124e0-312d-441c-bf2c-dafc2f009bd5	0	0	2026-11-12 19:49:23.995141	1	30	595	{"code":"organization-form-validation-hierarchy-breakdown","description":"Formul\\u00E1rio de Organiza\\u00E7\\u00F5es - Valida\\u00E7\\u00E3o - Quebra de Hierarquia"}
609	c74c031a-c05b-4bb9-9578-f0012cc42d2a	0	0	2026-11-12 19:49:24.017938	1	30	596	{"code":"entry-in-use","description":"Erro - Entrada de tradu\\u00E7\\u00E3o a ser usada"}
610	9a726c59-b1cf-4e62-93e2-f5d83745b8ae	0	0	2026-11-12 19:49:24.041308	1	30	597	{"code":"action-in-use","description":"Erro - A\\u00E7\\u00E3o a ser usada"}
611	9800d0a9-0a1d-4460-b000-2bfc3229f7a0	0	0	2026-11-12 19:49:24.070165	1	30	598	{"code":"configuration-parameter-in-use","description":"Erro - Par\\u00E2metro de configura\\u00E7\\u00E3o a ser usado"}
612	74bc70fb-bf7d-468b-95b8-c1cb43cb5786	0	0	2026-11-12 19:49:24.094814	1	30	599	{"code":"action-parameter-in-use","description":"Erro - Par\\u00E2metro de a\\u00E7\\u00E3o a ser usado"}
613	2cce95ab-7943-4e40-89ce-82da767dc163	0	0	2026-11-12 19:49:24.121137	1	30	600	{"code":"action-not-found","description":"Erro - A\\u00E7\\u00E3o n\\u00E3o encontrada"}
614	40e6b9df-d38d-4e81-9fb5-fd65f75cfd71	0	0	2026-11-12 19:49:24.144207	1	30	601	{"code":"cannot-delete-self","description":"Erro - O utilizador n\\u00E3o pode remover-se a si pr\\u00F3prio"}
615	6e22e094-f2b3-45f6-a6e0-9cbe18b7917e	0	0	2026-11-12 19:49:24.170729	1	30	602	{"code":"code-already-in-use","description":"Erro - C\\u00F3digo j\\u00E1 em uso"}
616	ef628db9-acf1-426d-80ce-0584ce2d9c83	0	0	2026-11-12 19:49:24.194136	1	30	603	{"code":"code-required","description":"Erro - C\\u00F3digo obrigat\\u00F3rio"}
617	af1c012e-f91a-498d-90a8-6519f2203082	0	0	2026-11-12 19:49:24.219225	1	30	604	{"code":"configuration-not-found","description":"Erro - Configura\\u00E7\\u00E3o n\\u00E3o encontrada"}
618	b01acc08-c947-47dd-b8e2-214ba3360ae9	0	0	2026-11-12 19:49:24.244216	1	30	605	{"code":"description-required","description":"Erro - Descri\\u00E7\\u00E3o obrigat\\u00F3ria"}
619	bff6f132-0c33-4162-b6de-aeee5a378fec	0	0	2026-11-12 19:49:24.270372	1	30	606	{"code":"entry-code-already-exists","description":"Erro - C\\u00F3digo de entrada de tradu\\u00E7\\u00E3o j\\u00E1 existe"}
620	9c88e63f-5b0b-43bf-83f6-9696a3ba3777	0	0	2026-11-12 19:49:24.298719	1	30	607	{"code":"entry-not-found","description":"Erro - Entrada de tradu\\u00E7\\u00E3o n\\u00E3o encontrada"}
621	13efb231-8a33-487a-9498-d6ff505b42cc	0	0	2026-11-12 19:49:24.323555	1	30	608	{"code":"group-not-found","description":"Erro - Grupo n\\u00E3o encontrado"}
622	756aec10-6ab9-459f-a466-6ea9afe3342f	0	0	2026-11-12 19:49:24.350227	1	30	609	{"code":"hierarchy-breakdown","description":"Erro - Quebra de hierarquia"}
623	8346fca0-69cb-46c9-b7e8-98101a9e9572	0	0	2026-11-12 19:49:24.376612	1	30	610	{"code":"invalid-altcha-payload","description":"Erro - Valida\\u00E7\\u00E3o Altcha inv\\u00E1lida"}
624	d26df9b6-b816-42ae-8917-a93c3d6d144a	0	0	2026-11-12 19:49:24.399807	1	30	611	{"code":"invalid-provider-data","description":"Erro - Dados do provedor de autentica\\u00E7\\u00E3o inv\\u00E1lidos"}
625	bb03e86c-479d-4486-b0ea-2cec488c530b	0	0	2026-11-12 19:49:24.424028	1	30	612	{"code":"invalid-user","description":"Erro - Utilizador inv\\u00E1lido"}
626	0ca5ceee-0a7e-4996-a9db-6c5d7ade61ef	0	0	2026-11-12 19:49:24.447956	1	30	613	{"code":"language-code-required","description":"Erro - C\\u00F3digo de idioma obrigat\\u00F3rio"}
627	5776a2d8-2d16-47af-a7e8-8f04fc2152ca	0	0	2026-11-12 19:49:24.472173	1	30	614	{"code":"language-exists","description":"Erro - Idioma j\\u00E1 existe"}
628	7ed68dbd-f86f-4458-a47e-a21d5f993b52	0	0	2026-11-12 19:49:24.497698	1	30	615	{"code":"language-not-found","description":"Erro - Idioma n\\u00E3o encontrado"}
629	c4dd0f83-89ac-48c3-a691-83b055a5d4fe	0	0	2026-11-12 19:49:24.522201	1	30	616	{"code":"link-required","description":"Erro - Link obrigat\\u00F3rio"}
630	03414d10-e62c-466a-8a4a-ab66e11a030e	0	0	2026-11-12 19:49:24.549619	1	30	617	{"code":"member-not-found","description":"Erro - Membro n\\u00E3o encontrado"}
631	aefddf3b-4f37-4986-ab94-cda473fe143c	0	0	2026-11-12 19:49:24.57161	1	30	618	{"code":"membership-not-found","description":"Erro - Associa\\u00E7\\u00E3o n\\u00E3o encontrada"}
632	af7f96b5-bdb7-404a-99ec-1b5ef3ea98ec	0	0	2026-11-12 19:49:24.597265	1	30	619	{"code":"openai-service-failed","description":"Erro - Falha no servi\\u00E7o da IA"}
633	7bb69df5-1044-4c7d-8d43-124ff4616135	0	0	2026-11-12 19:49:24.621652	1	30	620	{"code":"organization-has-members","description":"Erro - Organiza\\u00E7\\u00E3o com membros"}
634	99d125a3-dd81-4787-915a-64b4495d04cb	0	0	2026-11-12 19:49:24.649104	1	30	621	{"code":"organization-has-pages","description":"Erro - Organiza\\u00E7\\u00E3o com p\\u00E1ginas"}
635	9882049c-f9f1-4a04-b804-cb8dd3fe140d	0	0	2026-11-12 19:49:24.676019	1	30	622	{"code":"organization-not-found","description":"Erro - Organiza\\u00E7\\u00E3o n\\u00E3o encontrada"}
636	9c5150a3-f028-4913-a9e2-f59d9c605411	0	0	2026-11-12 19:49:24.704715	1	30	623	{"code":"invalid-page-version-uid","description":"Erro - P\\u00E1gina com vers\\u00E3o inv\\u00E1lida"}
637	7fd5d6e8-e8d5-488c-9ece-90c7a2c1200a	0	0	2026-11-12 19:49:24.734102	1	30	624	{"code":"page-has-children","description":"Erro - P\\u00E1gina com filhos"}
638	0cc9efba-8965-40b8-9081-221a4767423f	0	0	2026-11-12 19:49:24.757878	1	30	625	{"code":"page-has-no-previous-version","description":"Erro - P\\u00E1gina sem vers\\u00E3o anterior"}
639	4afb1eef-3a88-465c-884e-832eda2c9db9	0	0	2026-11-12 19:49:24.782482	1	30	626	{"code":"page-has-no-published-version","description":"Erro - P\\u00E1gina sem vers\\u00E3o publicada"}
640	254b0081-04b2-439c-8f70-14befb7cac16	0	0	2026-11-12 19:49:24.804669	1	30	627	{"code":"page-link-already-exists","description":"Erro - Link de p\\u00E1gina j\\u00E1 existe"}
641	ec2fccee-62af-4656-98db-d6754aac8b5b	0	0	2026-11-12 19:49:24.83181	1	30	628	{"code":"page-menu-title-required","description":"Erro - T\\u00EDtulo de menu da p\\u00E1gina obrigat\\u00F3rio"}
642	ceacc4dc-b973-446f-9892-514503dc4dc0	0	0	2026-11-12 19:49:24.856105	1	30	629	{"code":"page-not-found","description":"Erro - P\\u00E1gina n\\u00E3o encontrada"}
643	a2d322ac-8337-4c5f-a6d4-364f01df9ddf	0	0	2026-11-12 19:49:24.883355	1	30	630	{"code":"page-version-not-found","description":"Erro - Vers\\u00E3o de p\\u00E1gina n\\u00E3o encontrada"}
644	c3a17957-7104-4b08-96b3-7735cf05c672	0	0	2026-11-12 19:49:24.908857	1	30	631	{"code":"page-version-uid-required","description":"Erro - UID da vers\\u00E3o de p\\u00E1gina obrigat\\u00F3rio"}
645	4bab097b-85f3-40c6-b80a-d3427dbed97d	0	0	2026-11-12 19:49:24.933467	1	30	632	{"code":"parameter-code-already-exists","description":"Erro - C\\u00F3digo de par\\u00E2metro j\\u00E1 existe"}
646	be2158ef-a5cf-4c83-bac2-c9b1edef3ff0	0	0	2026-11-12 19:49:24.959475	1	30	633	{"code":"parameter-not-found","description":"Erro - Par\\u00E2metro n\\u00E3o encontrado"}
647	6b9fdfab-b1d2-4c60-90a8-6626733d0804	0	0	2026-11-12 19:49:24.984772	1	30	634	{"code":"parameter-type-not-found","description":"Erro - Tipo de par\\u00E2metro n\\u00E3o encontrado"}
648	1ec2f3aa-4b60-408b-ac5b-6339283ee6a0	0	0	2026-11-12 19:49:25.011651	1	30	635	{"code":"parent-organization-not-found","description":"Erro - Organiza\\u00E7\\u00E3o pai n\\u00E3o encontrada"}
649	f0a251b1-41f4-48cf-b3a2-c57faf6db7fc	0	0	2026-11-12 19:49:25.038998	1	30	636	{"code":"profile-already-member","description":"Erro - Perfil j\\u00E1 \\u00E9 membro"}
650	ba0a89fb-e85a-4a60-a63c-06fc97d7bf33	0	0	2026-11-12 19:49:25.067658	1	30	637	{"code":"profile-not-found","description":"Erro - Perfil n\\u00E3o encontrado"}
651	691baa4e-e599-4de1-a6d2-32b00d115ffc	0	0	2026-11-12 19:49:25.093979	1	30	638	{"code":"prompt-required","description":"Erro - Prompt obrigat\\u00F3rio"}
652	8599a21e-ee84-43a6-a2ed-e8595ebac68d	0	0	2026-11-12 19:49:25.120693	1	30	639	{"code":"published-required","description":"Erro - Campo publicado obrigat\\u00F3rio"}
653	4cc3d724-798c-475c-b883-8cf2b67e1a26	0	0	2026-11-12 19:49:25.148319	1	30	640	{"code":"recaptcha-validation-failed","description":"Erro - Falha na valida\\u00E7\\u00E3o do reCAPTCHA"}
654	1d9c7267-f440-41e7-8f09-35421a5bfbc4	0	0	2026-11-12 19:49:25.174109	1	30	641	{"code":"source-page-not-found","description":"Erro - P\\u00E1gina de origem n\\u00E3o encontrada"}
655	a7383904-58da-45eb-b7a7-c00cec097f62	0	0	2026-11-12 19:49:25.19974	1	30	642	{"code":"title-required","description":"Erro - T\\u00EDtulo obrigat\\u00F3rio"}
656	e87da0de-5dad-4539-8935-89d703d4213c	0	0	2026-11-12 19:49:25.225778	1	30	643	{"code":"translation-not-found","description":"Erro - Tradu\\u00E7\\u00E3o n\\u00E3o encontrada"}
657	428599db-ec76-4971-868d-46fe67b96415	0	0	2026-11-12 19:49:25.252171	1	30	644	{"code":"type-code-required","description":"Erro - C\\u00F3digo de tipo obrigat\\u00F3rio"}
658	9fc493db-1340-4cbb-b033-58bdbb87e1af	0	0	2026-11-12 19:49:25.275742	1	30	645	{"code":"uid-required","description":"Erro - UID obrigat\\u00F3rio"}
659	d5a5ed33-b051-45b8-a74a-f6ea4ea14dd3	0	0	2026-11-12 19:49:25.301602	1	30	646	{"code":"user-exists","description":"Erro - Utilizador j\\u00E1 existe"}
660	54831f09-670d-4394-91e3-3634a863eb7a	0	0	2026-11-12 19:49:25.329102	1	30	647	{"code":"user-in-multiple-organizations","description":"Erro - Utilizador em m\\u00FAltiplas organiza\\u00E7\\u00F5es"}
661	a8602a9e-f476-4858-92f8-b172fba2b0db	0	0	2026-11-12 19:49:25.35585	1	30	648	{"code":"user-needs-at-least-one-organization","description":"Erro - Utilizador precisa de pelo menos uma organiza\\u00E7\\u00E3o"}
662	9a8e5698-9d21-4c31-b1af-889d4ede4060	0	0	2026-11-12 19:49:25.382429	1	30	649	{"code":"user-not-active","description":"Erro - Utilizador n\\u00E3o ativo"}
663	64009c4e-97b3-4354-aece-c585029a876d	0	0	2026-11-12 19:49:25.405112	1	30	650	{"code":"user-not-found","description":"Erro - Utilizador n\\u00E3o encontrado"}
664	31dd883e-af79-4984-a458-a96834dc99c4	0	0	2026-11-12 19:49:25.433296	1	30	651	{"code":"user-unauthorized","description":"Erro - Utilizador n\\u00E3o autorizado"}
665	e97535dd-7abe-4a8d-bfb0-be4de58c5c86	0	0	2026-11-12 19:49:25.456979	1	30	652	{"code":"email-already-exists","description":"Erro - E-mail j\\u00E1 existe"}
666	3aadae68-cab3-4b9c-a2df-81fd781883fd	0	0	2026-11-12 19:49:25.48756	1	30	653	{"code":"user-already-exists","description":"Erro - Nome de utilizador j\\u00E1 existe"}
667	99bd0b9f-22e6-4346-9817-aeebf300b21c	0	0	2026-11-12 19:49:25.515629	1	30	654	{"code":"contact-mail-subject","description":"Formul\\u00E1rio de Contato - Assunto do e-mail"}
668	614116f9-4012-417d-89e0-b9bdc3c828f8	0	0	2026-11-12 19:49:25.541973	1	30	655	{"code":"page-table-button-organizations","description":"Tabela de P\\u00E1ginas - Bot\\u00E3o - Organiza\\u00E7\\u00F5es"}
669	8c340f7d-2d20-4db7-ad1e-19abf6c93fe3	0	0	2026-11-12 19:49:25.56864	1	30	656	{"code":"page-organizations-title","description":"Tabela de P\\u00E1ginas - Modal - Organiza\\u00E7\\u00F5es da P\\u00E1gina"}
670	42843b2c-2265-4faa-91c4-8fe393d26d04	0	0	2026-11-12 19:49:25.594146	1	30	657	{"code":"page-organization-table-reassigned-message","description":"Tabela de P\\u00E1ginas - Organiza\\u00E7\\u00F5es - Notifica\\u00E7\\u00E3o - Reatribu\\u00EDdo"}
671	5e49abec-174d-49fc-970f-8034fcd678c7	0	0	2026-11-12 19:49:25.715335	1	29	1	{"entry_id":"1","language_id":"1","value":"Tipo"}
672	d61aee83-389c-49d8-a94e-1b2ca56cf5d6	0	0	2026-11-12 19:49:25.728709	1	29	2	{"entry_id":"2","language_id":"1","value":"Nova Coluna"}
673	f22af4bf-abc7-449e-ac63-3fe02059f779	0	0	2026-11-12 19:49:25.735838	1	29	3	{"entry_id":"3","language_id":"1","value":"Descri\\u00E7\\u00E3o"}
674	2815c126-6ed2-424c-8524-f22aafe0ad7a	0	0	2026-11-12 19:49:25.749479	1	29	4	{"entry_id":"4","language_id":"1","value":"Editar Descri\\u00E7\\u00E3o"}
675	af62bc37-76d3-4a07-a356-e743c0624602	0	0	2026-11-12 19:49:25.76471	1	29	5	{"entry_id":"188","language_id":"1","value":"Nome"}
676	60f681a4-5ee1-4528-bb6f-19ae9e0441e8	0	0	2026-11-12 19:49:25.783447	1	29	6	{"entry_id":"5","language_id":"1","value":"${label} \\u00E9 de preenchimento obrigat\\u00F3rio.<br>"}
677	8af27f84-5673-42b8-8dbe-0315ed6a1679	0	0	2026-11-12 19:49:25.795456	1	29	7	{"entry_id":"6","language_id":"1","value":"${label} n\\u00E3o \\u00E9 um e-mail v\\u00E1lido.<br>"}
678	94857607-4ae9-4a3c-a11f-69dde2eb2a93	0	0	2026-11-12 19:49:25.808787	1	29	8	{"entry_id":"7","language_id":"1","value":"N\\u00E3o foi poss\\u00EDvel enviar os dados, tente novamente mais tarde."}
679	a02edb8d-eb84-45ba-a125-7f1dbe5e76ac	0	0	2026-11-12 19:49:25.821391	1	29	9	{"entry_id":"23","language_id":"2","value":"${label} is mandatory."}
680	8f74012a-5f99-4d68-8ca6-9e8b5b53e2c0	0	0	2026-11-12 19:49:25.835407	1	29	10	{"entry_id":"8","language_id":"1","value":"Os dados foram enviados com sucesso, obrigado."}
681	e71e3f7a-6a36-4271-8e6f-035978acc646	0	0	2026-11-12 19:49:25.847337	1	29	11	{"entry_id":"23","language_id":"1","value":"${label} \\u00E9 de preenchimento obrigat\\u00F3rio."}
682	1c230580-ea5c-4c60-a559-61364a7508ba	0	0	2026-11-12 19:49:25.863586	1	29	12	{"entry_id":"9","language_id":"1","value":"Nome"}
683	137f3ee4-47e3-4629-b5c8-92fc31a7eeda	0	0	2026-11-12 19:49:25.880838	1	29	13	{"entry_id":"10","language_id":"1","value":"E-mail"}
684	3c3a4ebb-1d42-4d47-a473-c1b60e83c4af	0	0	2026-11-12 19:49:25.899825	1	29	14	{"entry_id":"24","language_id":"1","value":"Iniciar Sess\\u00E3o"}
685	330496e0-b8fa-4bf1-b804-b4b7ea5970eb	0	0	2026-11-12 19:49:25.914114	1	29	15	{"entry_id":"11","language_id":"1","value":"T\\u00EDtulo"}
686	fe590b6a-53b5-46ff-ae61-6683ebf0628a	0	0	2026-11-12 19:49:25.924593	1	29	16	{"entry_id":"12","language_id":"1","value":"Mensagem"}
687	5befecb2-c094-4cda-bef1-638575745685	0	0	2026-11-12 19:49:25.935354	1	29	17	{"entry_id":"24","language_id":"2","value":"Sign In"}
688	7314e762-577e-414f-9953-11b5c593991f	0	0	2026-11-12 19:49:25.948575	1	29	18	{"entry_id":"13","language_id":"1","value":"Enviar"}
689	ddbfc67c-98cb-42dd-a69d-d7cd7411f46b	0	0	2026-11-12 19:49:25.960787	1	29	19	{"entry_id":"5","language_id":"2","value":"${label} is mandatory.<br>"}
690	6a4a7afe-e153-4569-94f3-a2a8c0880f4c	0	0	2026-11-12 19:49:25.971987	1	29	20	{"entry_id":"6","language_id":"2","value":"${label} is not a valid e-mail.<br>"}
691	0b439879-3f7a-4720-bfca-b7404c5bdd42	0	0	2026-11-12 19:49:25.983975	1	29	21	{"entry_id":"7","language_id":"2","value":"Unable to send data, please try again later.<br>"}
692	0c7b7452-082f-4bd4-ab56-419f35e8e1bb	0	0	2026-11-12 19:49:25.991187	1	29	22	{"entry_id":"25","language_id":"2","value":"Sign in with your details."}
693	f9531dde-9388-4d68-8dc2-91a96cf5a3b4	0	0	2026-11-12 19:49:26.001923	1	29	23	{"entry_id":"8","language_id":"2","value":"Data has been sent successfully, thank you.<br>"}
694	1933bd17-2908-4525-9305-3b1be9dc5d43	0	0	2026-11-12 19:49:26.012415	1	29	24	{"entry_id":"9","language_id":"2","value":"Name"}
695	b8ecc318-79b5-404e-918b-6c6a88efb283	0	0	2026-11-12 19:49:26.024493	1	29	25	{"entry_id":"25","language_id":"1","value":"Iniciar sess\\u00E3o com seus dados."}
696	bfe0a925-0f55-4924-96fa-6b240123eaab	0	0	2026-11-12 19:49:26.034731	1	29	26	{"entry_id":"10","language_id":"2","value":"E-mail"}
697	7b0476c0-87f2-487a-b393-4695be47b845	0	0	2026-11-12 19:49:26.046372	1	29	27	{"entry_id":"11","language_id":"2","value":"Subject"}
698	c2eca7d4-b4db-4a65-9f46-fb78e2f0f735	0	0	2026-11-12 19:49:26.05428	1	29	28	{"entry_id":"26","language_id":"1","value":"Esqueceu-se da palavra-passe?"}
699	fb1978fc-a7f4-4fc3-b0c1-b37988b52821	0	0	2026-11-12 19:49:26.062676	1	29	29	{"entry_id":"12","language_id":"2","value":"Message"}
700	7f8dcec9-2b80-44ff-b438-efcdb93afd60	0	0	2026-11-12 19:49:26.073499	1	29	30	{"entry_id":"13","language_id":"2","value":"Send"}
701	893926be-2a89-4cfe-9349-d511a6cce38d	0	0	2026-11-12 19:49:26.081367	1	29	31	{"entry_id":"26","language_id":"2","value":"Forgot your password?"}
702	455b425a-1020-4bc4-876d-58a006e35b3c	0	0	2026-11-12 19:49:26.09586	1	29	32	{"entry_id":"27","language_id":"1","value":"Criar Conta"}
703	70b88d1e-05e3-45ee-8562-9782ee919323	0	0	2026-11-12 19:49:26.108459	1	29	33	{"entry_id":"27","language_id":"2","value":"Register"}
704	d4ae3d59-3512-4816-b8ff-5bbde470ce9b	0	0	2026-11-12 19:49:26.120111	1	29	34	{"entry_id":"28","language_id":"1","value":"ou"}
705	0ed3efbb-4a46-48fe-8c56-5dff93361f1b	0	0	2026-11-12 19:49:26.133461	1	29	35	{"entry_id":"28","language_id":"2","value":"or"}
706	2e987f5e-f232-49bf-b6b6-2bb6569dc13c	0	0	2026-11-12 19:49:26.141328	1	29	36	{"entry_id":"29","language_id":"1","value":"Por favor verifique as credenciais inseridas."}
707	d53a4f62-b108-4fee-b2f9-5ab38496c4cf	0	0	2026-11-12 19:49:26.152082	1	29	37	{"entry_id":"21","language_id":"1","value":"Login Inv\\u00E1lido"}
708	99164b6e-93c6-4db3-9001-b4cfdf6bd435	0	0	2026-11-12 19:49:26.1631	1	29	38	{"entry_id":"21","language_id":"2","value":"Invalid login"}
709	c47a23d6-1125-4f11-add8-57989c843944	0	0	2026-11-12 19:49:26.174408	1	29	39	{"entry_id":"14","language_id":"1","value":"Login bloqueado"}
710	367c997e-3895-42c9-8847-cf38dbabedd0	0	0	2026-11-12 19:49:26.186356	1	29	40	{"entry_id":"16","language_id":"1","value":"Cluar - Recupera\\u00E7\\u00E3o de Password"}
713	37070b62-4bec-4f1e-9e51-f3b4806c2e4d	0	0	2026-11-12 19:49:26.219287	1	29	43	{"entry_id":"17","language_id":"1","value":"O login foi bloqueado, realize o processo de desbloqueio ou contacte o suporte."}
714	84d53f0d-2a87-4143-8943-9db482329b85	0	0	2026-11-12 19:49:26.26645	1	29	44	{"entry_id":"15","language_id":"2","value":"Dear <span style=\\"font-weight: bold;\\">${name}<\\/span>, To recover your password click <a href=\\"${link}\\" target=\\"_blank\\">here<\\/a>. Thank you."}
715	45bb219f-fb6f-4511-b83f-724575137138	0	0	2026-11-12 19:49:26.276745	1	29	45	{"entry_id":"15","language_id":"1","value":"Caro ${name}, Para recupera\\u00E7\\u00E3o da password clique <a href=\\"${link}\\" target=\\"_blank\\">aqui<\\/a>. Obrigado."}
716	79362b56-2de3-4e6e-803b-40adaf7b8282	0	0	2026-11-12 19:49:26.289957	1	29	46	{"entry_id":"17","language_id":"2","value":"Your login has been blocked, complete the unblocking process or contact the support."}
717	d49f3142-ae73-4e7e-b4b1-bee2baada76c	0	0	2026-11-12 19:49:26.298742	1	29	47	{"entry_id":"18","language_id":"1","value":"Iniciar sess\\u00E3o."}
718	aece47dd-2a47-49d9-8426-293b117e1528	0	0	2026-11-12 19:49:26.311047	1	29	48	{"entry_id":"29","language_id":"2","value":"Please verify your credentials."}
719	6aa7197a-81a1-4bce-b603-4b325c4bcf7a	0	0	2026-11-12 19:49:26.324179	1	29	49	{"entry_id":"18","language_id":"2","value":"Sign In."}
720	b0e5c8b9-f167-492c-a9a1-4a8b46b305e1	0	0	2026-11-12 19:49:26.334929	1	29	50	{"entry_id":"31","language_id":"1","value":"Entrar com ${label}"}
721	4c49d693-bcd2-4b9c-80de-51f883ed5b1f	0	0	2026-11-12 19:49:26.34732	1	29	51	{"entry_id":"31","language_id":"2","value":"Login with ${label}"}
722	96159335-3cdc-406f-8e09-523ab19642a4	0	0	2026-11-12 19:49:26.360725	1	29	52	{"entry_id":"19","language_id":"1","value":"Utilizador"}
723	3eca2900-a6cc-47ba-b5df-68af587a0114	0	0	2026-11-12 19:49:26.375115	1	29	53	{"entry_id":"30","language_id":"1","value":"Utilizador inv\\u00E1lido, somente letras min\\u00FAsculas e mai\\u00FAsculas."}
724	d00e766c-6b4b-4819-934c-cf2933b59f86	0	0	2026-11-12 19:49:26.3849	1	29	54	{"entry_id":"19","language_id":"2","value":"Username"}
725	e9c362a8-f85b-486e-a61e-88e725f33eec	0	0	2026-11-12 19:49:26.397353	1	29	55	{"entry_id":"20","language_id":"1","value":"Palavra-passe"}
726	1eb1a3da-b1f6-49ac-ad56-2ca41bfe27d2	0	0	2026-11-12 19:49:26.407834	1	29	56	{"entry_id":"30","language_id":"2","value":"Invalid username, only uppercase or lowercase letters."}
727	93631557-ad6e-4647-bee9-68045f7431d1	0	0	2026-11-12 19:49:26.41941	1	29	57	{"entry_id":"20","language_id":"2","value":"Password"}
728	2aeea3ae-7bb8-491a-af6e-baa5030d2ed6	0	0	2026-11-12 19:49:26.429942	1	29	58	{"entry_id":"22","language_id":"1","value":"Relembrar"}
729	8c2d6aa7-5a27-46f2-b169-113d30753db8	0	0	2026-11-12 19:49:26.442682	1	29	59	{"entry_id":"34","language_id":"1","value":"Criar conta."}
730	f20b5a04-d01e-4954-b11b-d4b965c1bc8e	0	0	2026-11-12 19:49:26.453177	1	29	60	{"entry_id":"22","language_id":"2","value":"Remember"}
731	7650ff63-3d32-4c5c-914b-71f8964590f7	0	0	2026-11-12 19:49:26.463625	1	29	61	{"entry_id":"34","language_id":"2","value":"Register."}
732	3156a8cb-6673-435e-8978-369ea77c19d7	0	0	2026-11-12 19:49:26.473968	1	29	62	{"entry_id":"35","language_id":"1","value":"Registar com ${label}"}
733	77c89079-97c8-4e6c-8399-a331a0a0be2c	0	0	2026-11-12 19:49:26.484141	1	29	63	{"entry_id":"35","language_id":"2","value":"Register with ${label}"}
734	1d8d8427-d119-403e-9eee-de53679db39b	0	0	2026-11-12 19:49:26.492953	1	29	64	{"entry_id":"37","language_id":"1","value":"Nome"}
735	2069e50c-cecc-404e-b78b-4fc8e800e42b	0	0	2026-11-12 19:49:26.504271	1	29	65	{"entry_id":"37","language_id":"2","value":"Name"}
736	f84cf25e-b5f2-4916-a290-0cbe725f2cdf	0	0	2026-11-12 19:49:26.514394	1	29	66	{"entry_id":"38","language_id":"1","value":"Utilizador"}
737	007375eb-7a81-4042-ac5f-3142daaea46f	0	0	2026-11-12 19:49:26.523785	1	29	67	{"entry_id":"38","language_id":"2","value":"Username"}
738	bbd06ae9-3568-46c5-a900-04bb49e6e4a7	0	0	2026-11-12 19:49:26.534295	1	29	68	{"entry_id":"40","language_id":"1","value":"E-mail"}
739	cb010a4c-d2a9-4ce4-8bf5-e9d2d3317cfc	0	0	2026-11-12 19:49:26.541857	1	29	69	{"entry_id":"40","language_id":"2","value":"E-mail"}
740	fdf44cb5-4eaf-445b-901f-90e18a9fa36c	0	0	2026-11-12 19:49:26.552796	1	29	70	{"entry_id":"39","language_id":"1","value":"Palavra-passe"}
741	83bb7dc6-204b-4f5e-8419-914c699d44ee	0	0	2026-11-12 19:49:26.560951	1	29	71	{"entry_id":"39","language_id":"2","value":"Password"}
742	e60c749d-2b78-448d-9004-f8bfa5df0557	0	0	2026-11-12 19:49:26.571812	1	29	72	{"entry_id":"353","language_id":"2","value":"Upload"}
743	54ecc73f-a227-450d-931d-1fd4e1c8acc9	0	0	2026-11-12 19:49:26.579168	1	29	73	{"entry_id":"32","language_id":"1","value":"Confirmar a Palavra-passe"}
744	35c93be6-0f14-45cc-8754-4d62f4acd4f9	0	0	2026-11-12 19:49:26.586668	1	29	74	{"entry_id":"53","language_id":"1","value":"Utilizador Existente"}
745	0c4caf32-38a5-4968-b93b-7828e79a8a64	0	0	2026-11-12 19:49:26.596787	1	29	75	{"entry_id":"326","language_id":"2","value":"Item title updated!"}
746	3994d4fd-41ad-4cca-9a12-b20ff088eb0c	0	0	2026-11-12 19:49:26.604908	1	29	76	{"entry_id":"36","language_id":"1","value":"Criar Conta"}
747	3cf9857c-5758-41f6-8ea8-efd65013ac49	0	0	2026-11-12 19:49:26.615442	1	29	77	{"entry_id":"68","language_id":"1","value":"Edi\\u00E7\\u00E3o do Perfil"}
748	758530cb-87d1-4b1e-bba0-920f3f9235d3	0	0	2026-11-12 19:49:26.625074	1	29	78	{"entry_id":"55","language_id":"1","value":"Erro na Cria\\u00E7\\u00E3o de Conta"}
749	7f9b80a4-821e-4ed4-9d02-589941fe6d15	0	0	2026-11-12 19:49:26.634414	1	29	79	{"entry_id":"36","language_id":"2","value":"Register"}
750	8f3241f5-026a-4c0f-a784-04e43e3b42bb	0	0	2026-11-12 19:49:26.64496	1	29	80	{"entry_id":"194","language_id":"1","value":"Novo Utilizador"}
751	cf955359-b199-4ade-b8f5-cdf6b20365fb	0	0	2026-11-12 19:49:26.653883	1	29	81	{"entry_id":"56","language_id":"1","value":"N\\u00E3o foi poss\\u00EDvel criar a conta, contacte-nos atrav\\u00E9s do chat de suporte."}
752	665ebb9b-3b50-4cfb-9c70-e1a9e40dabdb	0	0	2026-11-12 19:49:26.664477	1	29	82	{"entry_id":"68","language_id":"2","value":"Edit Profile"}
753	37885184-d7d9-4a66-b2fa-26360dbd46e6	0	0	2026-11-12 19:49:26.673431	1	29	83	{"entry_id":"59","language_id":"1","value":"Recuperar o acesso"}
754	cc651bcc-bd2e-49fc-b945-d4f2338acaab	0	0	2026-11-12 19:49:26.684618	1	29	84	{"entry_id":"78","language_id":"1","value":"Os dados do seu perfil foram alterados com sucesso."}
755	f23a5f61-c450-4560-a189-aee9b5e9ccbf	0	0	2026-11-12 19:49:26.691873	1	29	85	{"entry_id":"70","language_id":"1","value":"${label} \\u00E9 de preenchimento obrigat\\u00F3rio."}
756	839c6a9c-9fba-457e-bc0e-99ed769c146e	0	0	2026-11-12 19:49:26.704207	1	29	86	{"entry_id":"70","language_id":"2","value":"${label} is mandatory."}
757	1dfc2622-5235-4eb4-8c20-6c7b55b46127	0	0	2026-11-12 19:49:26.713256	1	29	87	{"entry_id":"78","language_id":"2","value":"Your profile has been updated successfully."}
758	5d00361c-1f36-41c4-aec7-5fb0dab0b0dc	0	0	2026-11-12 19:49:26.726448	1	29	88	{"entry_id":"71","language_id":"2","value":"The mail entered is not valid."}
759	a1112d0e-f204-43ae-a297-78a01679fed0	0	0	2026-11-12 19:49:26.736039	1	29	89	{"entry_id":"72","language_id":"1","value":"Cancelar"}
760	bf0cd0b2-74bd-483b-a8d3-80e05ca55543	0	0	2026-11-12 19:49:26.74691	1	29	90	{"entry_id":"80","language_id":"1","value":"Utilizador existente"}
761	1c5596d1-8392-4d3b-902d-acaf7e344dee	0	0	2026-11-12 19:49:26.757098	1	29	91	{"entry_id":"73","language_id":"1","value":"Enviar"}
762	40f63e63-fa96-4604-8ab7-36f3755a15d1	0	0	2026-11-12 19:49:26.769411	1	29	92	{"entry_id":"74","language_id":"1","value":"Altera\\u00E7\\u00E3o de Palavra-passe"}
763	946e5edb-65bf-4f23-a88e-bf44f2fcfbf8	0	0	2026-11-12 19:49:26.779273	1	29	93	{"entry_id":"74","language_id":"2","value":"Password change"}
764	5ffe603b-f9b3-4f71-80d3-713e4dbe053d	0	0	2026-11-12 19:49:26.790697	1	29	94	{"entry_id":"75","language_id":"1","value":"Foi enviado um e-mail para a altera\\u00E7\\u00E3o da Palavra-passe."}
765	1d9eefd3-9cc8-47e5-aa6b-1d057c8b57de	0	0	2026-11-12 19:49:26.799708	1	29	95	{"entry_id":"82","language_id":"1","value":"Nome de utilizador ou e-mail j\\u00E1 existentes."}
766	348de041-59c7-4799-96cd-0d4ff8d23d71	0	0	2026-11-12 19:49:26.809735	1	29	96	{"entry_id":"75","language_id":"2","value":"An email has been sent to change the password."}
767	3dceaa0f-4232-48d7-ab3c-0cce54a52464	0	0	2026-11-12 19:49:26.821669	1	29	97	{"entry_id":"61","language_id":"1","value":"Recuperar Acesso"}
768	f4c8202c-d058-4837-8a39-b5fdc96110f3	0	0	2026-11-12 19:49:26.830132	1	29	98	{"entry_id":"82","language_id":"2","value":"Username or e-mail already exists."}
769	9f5facd7-3476-4127-913a-c7427052fa93	0	0	2026-11-12 19:49:26.840913	1	29	99	{"entry_id":"79","language_id":"2","value":"Password"}
770	97ddd511-8113-45f4-a0db-72a2e6c97811	0	0	2026-11-12 19:49:26.852507	1	29	100	{"entry_id":"329","language_id":"1","value":"Confirmar a Palavra-passe"}
771	8b7a562f-cb1e-47b0-927d-23832c468a2b	0	0	2026-11-12 19:49:26.863871	1	29	101	{"entry_id":"84","language_id":"1","value":"Erro na Edi\\u00E7\\u00E3o do Perfil"}
772	67c27710-5f69-4b3e-a6a5-62a4be776c68	0	0	2026-11-12 19:49:26.873541	1	29	102	{"entry_id":"81","language_id":"2","value":"Reset Password"}
773	59472d77-621c-485f-a09f-27539afbae9b	0	0	2026-11-12 19:49:26.883866	1	29	103	{"entry_id":"83","language_id":"1","value":"${label} \\u00E9 de preenchimento obrigat\\u00F3rio."}
774	d645fb77-80c4-4aa7-9d25-01c3165aa956	0	0	2026-11-12 19:49:26.892381	1	29	104	{"entry_id":"84","language_id":"2","value":"Failed to update profile"}
775	1720d28a-8e6d-40d6-b893-33507f6299b5	0	0	2026-11-12 19:49:26.902847	1	29	105	{"entry_id":"83","language_id":"2","value":"${label} is mandatory."}
776	7b5a560c-7cdb-4370-b6ba-7806d31c3167	0	0	2026-11-12 19:49:26.909571	1	29	106	{"entry_id":"65","language_id":"1","value":"As palavras-passes n\\u00E3o s\\u00E3o iguais."}
777	9c658c73-f93f-4d40-b405-ff87f7699a11	0	0	2026-11-12 19:49:26.92204	1	29	107	{"entry_id":"85","language_id":"1","value":"Palavra-passe dever\\u00E1 ter entre 8 a 25 caracteres."}
778	c93415a3-0e66-4496-b344-ad76356e11e3	0	0	2026-11-12 19:49:26.930335	1	29	108	{"entry_id":"87","language_id":"1","value":"Ocorreu um erro na edi\\u00E7\\u00E3o do seu perfil, por favor contacte-nos atrav\\u00E9s do chat de suporte."}
779	02128e56-7447-404d-a257-253148f9fd36	0	0	2026-11-12 19:49:26.942624	1	29	109	{"entry_id":"85","language_id":"2","value":"The password must be between 8 and 25 characters long."}
780	935ad9e8-56c1-4239-9917-3e2d6e9320dc	0	0	2026-11-12 19:49:26.951505	1	29	110	{"entry_id":"86","language_id":"1","value":"Altera\\u00E7\\u00E3o de Palavra-passe"}
781	7e6dc227-5a01-4525-add4-21e47cf2094b	0	0	2026-11-12 19:49:26.962287	1	29	111	{"entry_id":"87","language_id":"2","value":"An error occurred while editing your profile, please contact us via support chat."}
782	946ab36f-33bd-4283-a0d8-9d2ef8eb266c	0	0	2026-11-12 19:49:26.970115	1	29	112	{"entry_id":"86","language_id":"2","value":"Password Change"}
783	55a32c7d-ad3f-4a6a-8e45-de5eeae61ff3	0	0	2026-11-12 19:49:26.979655	1	29	113	{"entry_id":"89","language_id":"1","value":"Erro na altera\\u00E7\\u00E3o de palavra-passe"}
784	5faece2f-9dc4-408d-81a9-b6faa4efd582	0	0	2026-11-12 19:49:26.99111	1	29	114	{"entry_id":"63","language_id":"1","value":"Carregar Outra Imagem"}
785	09f72661-b0f3-462e-9921-1bff24c5a9ef	0	0	2026-11-12 19:49:27.002103	1	29	115	{"entry_id":"89","language_id":"2","value":"Failed to change password"}
786	679cbc68-9545-4c20-87a1-26aeca223ec8	0	0	2026-11-12 19:49:27.01223	1	29	116	{"entry_id":"62","language_id":"2","value":"It was not possible to change your password, please contact us through the support chat."}
787	495282ef-6d97-4e5f-adaf-50bc78ee7ce0	0	0	2026-11-12 19:49:27.023589	1	29	117	{"entry_id":"63","language_id":"2","value":"Upload Another Image"}
788	127bb0f6-cc57-4b26-a4bb-e1fb525dd50e	0	0	2026-11-12 19:49:27.033762	1	29	118	{"entry_id":"90","language_id":"2","value":"Previous"}
789	558b952e-27be-454e-a877-66bad6db763f	0	0	2026-11-12 19:49:27.044321	1	29	119	{"entry_id":"104","language_id":"1","value":"Configurar Imagem"}
790	a944035d-ffa4-40c6-853e-0244ccfa750b	0	0	2026-11-12 19:49:27.051715	1	29	120	{"entry_id":"67","language_id":"1","value":"Informa\\u00E7\\u00F5es Gerais"}
791	9ce97021-20a7-4e0b-879b-8f06fd0f294d	0	0	2026-11-12 19:49:27.059144	1	29	121	{"entry_id":"93","language_id":"1","value":"Nome"}
792	a8f1c21d-5a4f-4767-9373-8775506539bd	0	0	2026-11-12 19:49:27.070985	1	29	122	{"entry_id":"93","language_id":"2","value":"Name"}
793	cbd54006-a726-4f92-b157-d1d5785a0271	0	0	2026-11-12 19:49:27.082071	1	29	123	{"entry_id":"94","language_id":"2","value":"Username"}
794	f76baec2-b664-472e-a961-670c323d5065	0	0	2026-11-12 19:49:27.091473	1	29	124	{"entry_id":"96","language_id":"1","value":"E-mail"}
795	3fa686a3-6427-41f8-a49d-0f30c5341c16	0	0	2026-11-12 19:49:27.101824	1	29	125	{"entry_id":"104","language_id":"2","value":"configure image"}
796	7f0b8142-e292-4e00-9062-605ebe32a27a	0	0	2026-11-12 19:49:27.11334	1	29	126	{"entry_id":"96","language_id":"2","value":"E-mail"}
797	fe03a83b-587a-462f-8878-e1c98e2c2985	0	0	2026-11-12 19:49:27.127868	1	29	127	{"entry_id":"97","language_id":"1","value":"Palavra-passe"}
798	b82ed21a-0940-4bdb-87be-58009e5a146f	0	0	2026-11-12 19:49:27.139881	1	29	128	{"entry_id":"97","language_id":"2","value":"Password"}
799	acbfd954-119b-4df4-9a74-c52e2177d712	0	0	2026-11-12 19:49:27.150691	1	29	129	{"entry_id":"99","language_id":"1","value":"Confirme nova Palavra-passe"}
800	07cbc4c5-67ff-4489-96a3-a57c15de2161	0	0	2026-11-12 19:49:27.160463	1	29	130	{"entry_id":"99","language_id":"2","value":"Confirm Password"}
801	e7269eec-e21c-4d6f-a8b4-24f56bdcbdff	0	0	2026-11-12 19:49:27.175123	1	29	131	{"entry_id":"57","language_id":"1","value":"Nome inv\\u00E1lido, apenas letras min\\u00FAsculas e mai\\u00FAsculas."}
802	1aeb994a-1129-4237-9388-fcb327480d32	0	0	2026-11-12 19:49:27.18604	1	29	132	{"entry_id":"60","language_id":"2","value":"The entered mail is not valid."}
803	b327d1e8-8327-42aa-b7cd-5c46539964a2	0	0	2026-11-12 19:49:27.202011	1	29	133	{"entry_id":"64","language_id":"2","value":"Password must be between 8 and 25 characters long."}
804	cef86bf9-13e0-40fd-8d58-779c46582335	0	0	2026-11-12 19:49:27.212943	1	29	134	{"entry_id":"66","language_id":"1","value":"As palavras-passes n\\u00E3o s\\u00E3o iguais."}
805	6ec22a39-e304-4e6b-b675-4bcb48655b8d	0	0	2026-11-12 19:49:27.221191	1	29	135	{"entry_id":"66","language_id":"2","value":"The passwords are not equal."}
806	d5837a72-8bb4-4243-8441-6523f09d340a	0	0	2026-11-12 19:49:27.228464	1	29	136	{"entry_id":"353","language_id":"1","value":"Upload"}
807	887c706f-b2d7-4bf3-942e-0431391dcc7d	0	0	2026-11-12 19:49:27.242178	1	29	137	{"entry_id":"67","language_id":"2","value":"General Information"}
808	51b00ed2-42df-4923-8e8f-7afc3693f482	0	0	2026-11-12 19:49:27.251993	1	29	138	{"entry_id":"32","language_id":"2","value":"Confirm Password"}
809	501d577c-f970-42b3-aac4-cbfb3c0ff2f6	0	0	2026-11-12 19:49:27.266176	1	29	139	{"entry_id":"42","language_id":"1","value":"ou"}
810	640f9aff-3ac5-4106-9ceb-e2c4b76f46aa	0	0	2026-11-12 19:49:27.277519	1	29	140	{"entry_id":"53","language_id":"2","value":"Username already exists"}
811	98e5b0ec-5c77-4185-9898-751193f3d1b2	0	0	2026-11-12 19:49:27.286228	1	29	141	{"entry_id":"42","language_id":"2","value":"or"}
812	b56cd8c2-a6c0-43b1-874e-6741b9b20696	0	0	2026-11-12 19:49:27.293715	1	29	142	{"entry_id":"43","language_id":"1","value":"Iniciar Sess\\u00E3o"}
813	55b97f65-28c4-4275-8af7-25a0d341e23f	0	0	2026-11-12 19:49:27.305999	1	29	143	{"entry_id":"514","language_id":"1","value":"Trocar idioma"}
862	137b0851-ad11-4f38-8077-4d345274f2ce	0	0	2026-11-12 19:49:27.84344	1	29	192	{"entry_id":"100","language_id":"1","value":"Atualizar Perfil"}
814	25acf53e-d1f8-49f7-b836-5cb70434b0b8	0	0	2026-11-12 19:49:27.313549	1	29	144	{"entry_id":"54","language_id":"1","value":"Este utilizador j\\u00E1 existe, fa\\u00E7a a recupera\\u00E7\\u00E3o do acesso no ecr\\u00E3 de login ou escolha outro."}
815	586023db-43a3-4c5b-a596-751e156d057e	0	0	2026-11-12 19:49:27.326736	1	29	145	{"entry_id":"326","language_id":"1","value":"T\\u00EDtulo do item atualizado!"}
816	1185c53f-3ee1-4588-97b1-257ee074c4cb	0	0	2026-11-12 19:49:27.337633	1	29	146	{"entry_id":"43","language_id":"2","value":"Sign In"}
817	b8213a92-c2b0-448c-bffb-6f07b1212971	0	0	2026-11-12 19:49:27.348158	1	29	147	{"entry_id":"41","language_id":"1","value":"${label} \\u00E9 de preenchimento obrigat\\u00F3rio."}
818	9d49d40c-5a65-414b-982c-9c4a4e860953	0	0	2026-11-12 19:49:27.360502	1	29	148	{"entry_id":"54","language_id":"2","value":"This username already exists, regain access on the sign-in page or choose another one."}
819	5364b627-3689-443c-9123-6d17a0ebfa94	0	0	2026-11-12 19:49:27.372321	1	29	149	{"entry_id":"41","language_id":"2","value":"${label} is mandatory."}
820	61482b55-1e64-4016-ac8f-d208e78cc56b	0	0	2026-11-12 19:49:27.381754	1	29	150	{"entry_id":"45","language_id":"1","value":"Nome inv\\u00E1lido, apenas letras min\\u00FAsculas e mai\\u00FAsculas."}
821	d9e07063-5503-4274-b739-5c124a59dc90	0	0	2026-11-12 19:49:27.388913	1	29	151	{"entry_id":"55","language_id":"2","value":"Failed to Create Account"}
822	d058c6a1-feab-43e7-b36b-b72e889f0381	0	0	2026-11-12 19:49:27.400596	1	29	152	{"entry_id":"45","language_id":"2","value":"Invalid name, only lowercase and uppercase letters."}
823	6c4e374f-e4d0-447d-bddd-1162bfd2bd10	0	0	2026-11-12 19:49:27.410785	1	29	153	{"entry_id":"46","language_id":"1","value":"Utilizador inv\\u00E1lido, apenas letras min\\u00FAsculas e mai\\u00FAsculas."}
824	eb149930-5a8e-44ab-97c1-408aeba19575	0	0	2026-11-12 19:49:27.421959	1	29	154	{"entry_id":"56","language_id":"2","value":"It was not possible to create an account. Please contact us through the support chat."}
825	7c62b70b-0623-4ee9-9478-0e02ecd762b4	0	0	2026-11-12 19:49:27.432658	1	29	155	{"entry_id":"46","language_id":"2","value":"Invalid username, only lowercase and uppercase letters."}
826	88cb5a48-73ab-456f-8325-08a0efeb3905	0	0	2026-11-12 19:49:27.444852	1	29	156	{"entry_id":"52","language_id":"2","value":"This e-mail already exists, regain access on the sign-in page or choose another one."}
827	2aa27cab-a8b4-4a0a-ae6f-fa31f9b126c4	0	0	2026-11-12 19:49:27.457401	1	29	157	{"entry_id":"44","language_id":"1","value":"O e-mail inserido n\\u00E3o \\u00E9 v\\u00E1lido."}
828	027de691-65f3-43ff-9225-b3cfcde25733	0	0	2026-11-12 19:49:27.465641	1	29	158	{"entry_id":"44","language_id":"2","value":"The entered mail is not valid."}
829	f801e142-fc8d-403d-9567-537b6a201c77	0	0	2026-11-12 19:49:27.4776	1	29	159	{"entry_id":"59","language_id":"2","value":"Access Recovery"}
830	62771713-5021-46fd-b03d-ab48a46ecdd5	0	0	2026-11-12 19:49:27.490366	1	29	160	{"entry_id":"47","language_id":"1","value":"Palavra-passe dever\\u00E1 ter entre 8 a 25 caracteres."}
831	8f150d88-96de-4e6f-8b4d-f2c1ae8323a1	0	0	2026-11-12 19:49:27.500509	1	29	161	{"entry_id":"47","language_id":"2","value":"Password must be between 8 and 25 characters."}
832	a5b21334-f6cd-4565-af6f-afbcb0c74d6c	0	0	2026-11-12 19:49:27.513213	1	29	162	{"entry_id":"69","language_id":"1","value":"Endere\\u00E7o de E-mail"}
833	26b2df6d-05d1-4cec-a6d6-b985735c4866	0	0	2026-11-12 19:49:27.525748	1	29	163	{"entry_id":"48","language_id":"1","value":"As palavras-passes n\\u00E3o s\\u00E3o iguais."}
834	bc52b232-b087-42f7-b3fc-243db143fd58	0	0	2026-11-12 19:49:27.53742	1	29	164	{"entry_id":"48","language_id":"2","value":"The passwords are not the same."}
835	71be4d04-5b9b-4094-9dc3-6e3516818286	0	0	2026-11-12 19:49:27.550585	1	29	165	{"entry_id":"69","language_id":"2","value":"Email address"}
836	942d335b-71b6-41c5-be78-b4b609f932da	0	0	2026-11-12 19:49:27.560419	1	29	166	{"entry_id":"50","language_id":"1","value":"Conta Criada"}
837	fbb5355c-7388-4957-93d3-f4188cc957c8	0	0	2026-11-12 19:49:27.571225	1	29	167	{"entry_id":"50","language_id":"2","value":"Account Created"}
838	6fdcee37-58b2-47ac-a1a0-71106d86aa57	0	0	2026-11-12 19:49:27.584425	1	29	168	{"entry_id":"71","language_id":"1","value":"O e-mail inserido n\\u00E3o \\u00E9 v\\u00E1lido."}
839	6704b538-f1c6-482c-9657-fca3c25cfb47	0	0	2026-11-12 19:49:27.59679	1	29	169	{"entry_id":"49","language_id":"1","value":"A conta foi criada com sucesso, pode iniciar sess\\u00E3o."}
840	d1469b7d-a874-4240-a25c-93fbef4169d4	0	0	2026-11-12 19:49:27.604895	1	29	170	{"entry_id":"49","language_id":"2","value":"Account successfully created, you can sign in."}
841	354aa455-7add-444a-8a27-a7b4d7b6121e	0	0	2026-11-12 19:49:27.616568	1	29	171	{"entry_id":"72","language_id":"2","value":"Cancel"}
842	dd7ca9fa-74d5-449d-b51b-fbbdadad1a37	0	0	2026-11-12 19:49:27.626706	1	29	172	{"entry_id":"51","language_id":"1","value":"E-mail existente"}
843	f6671359-c7fb-42d2-8671-15edb08f9f25	0	0	2026-11-12 19:49:27.637281	1	29	173	{"entry_id":"51","language_id":"2","value":"E-mail already exists"}
844	bf33b047-0c7f-44ac-b78e-7fd8d72b890a	0	0	2026-11-12 19:49:27.647948	1	29	174	{"entry_id":"73","language_id":"2","value":"Send"}
845	090fc3cf-caf8-454a-a6f3-d1557c8ed4cb	0	0	2026-11-12 19:49:27.658698	1	29	175	{"entry_id":"52","language_id":"1","value":"Este e-mail j\\u00E1 existe, fa\\u00E7a a recupera\\u00E7\\u00E3o no ecr\\u00E3 de login ou escolha outro."}
846	e8d50970-b198-4cfd-9163-991362bcfce8	0	0	2026-11-12 19:49:27.667098	1	29	176	{"entry_id":"76","language_id":"1","value":"Erro na Altera\\u00E7\\u00E3o da Palavra-passe"}
847	732b8d43-87e4-4a4b-95f9-63fc4fd6dc43	0	0	2026-11-12 19:49:27.675706	1	29	177	{"entry_id":"76","language_id":"2","value":"Error changing password"}
848	2a2221d9-c311-4acb-b20c-2f06af3cecd9	0	0	2026-11-12 19:49:27.689503	1	29	178	{"entry_id":"77","language_id":"2","value":"Impossible to change password, contact us through support chat."}
849	76235924-c064-4c91-b5f8-ddfb884cef72	0	0	2026-11-12 19:49:27.697903	1	29	179	{"entry_id":"77","language_id":"1","value":"N\\u00E3o foi poss\\u00EDvel alterar a palavra-passe, contacte-nos atrav\\u00E9s do chat de suporte."}
850	888f989f-8c0b-4774-9221-9ce258091789	0	0	2026-11-12 19:49:27.711571	1	29	180	{"entry_id":"79","language_id":"1","value":"Palavra-passe"}
851	f21a6952-f090-4341-ae18-a3fdf744eba7	0	0	2026-11-12 19:49:27.724008	1	29	181	{"entry_id":"329","language_id":"2","value":"Confirm Password"}
852	c19d3245-d606-499f-9781-a3076d2a4d98	0	0	2026-11-12 19:49:27.734781	1	29	182	{"entry_id":"81","language_id":"1","value":"Redefinir Palavra-passe"}
853	30c598db-45fe-40a8-8668-c6be07cc7034	0	0	2026-11-12 19:49:27.746896	1	29	183	{"entry_id":"65","language_id":"2","value":"Passwords are not equal."}
854	a8295e07-151b-4bce-9585-1c39e4f670f6	0	0	2026-11-12 19:49:27.757072	1	29	184	{"entry_id":"88","language_id":"1","value":"A sua palavra-passe foi alterada com sucesso."}
855	7a8011ef-6e79-45bc-9d4d-42f500ca9daa	0	0	2026-11-12 19:49:27.767574	1	29	185	{"entry_id":"88","language_id":"2","value":"Your password has been changed successfully."}
856	0badfced-7883-43cc-9afd-c9ce89910e1f	0	0	2026-11-12 19:49:27.775361	1	29	186	{"entry_id":"62","language_id":"1","value":"N\\u00E3o foi poss\\u00EDvel alterar a sua palavra-passe, por favor contacte-nos atrav\\u00E9s do chat de suporte."}
857	17e76ce0-2f82-4f72-8dbd-50559204a5d7	0	0	2026-11-12 19:49:27.787599	1	29	187	{"entry_id":"61","language_id":"2","value":"Recover Access"}
858	635b196e-9e99-4db1-9ffa-202856b65edc	0	0	2026-11-12 19:49:27.795251	1	29	188	{"entry_id":"90","language_id":"1","value":"Voltar atr\\u00E1s"}
859	ccb00e24-513b-433d-b4b6-441f59ed0629	0	0	2026-11-12 19:49:27.808493	1	29	189	{"entry_id":"91","language_id":"1","value":"Editar Perfil"}
860	3c3d5c52-e38d-4420-8744-e9ad35ba46f5	0	0	2026-11-12 19:49:27.817268	1	29	190	{"entry_id":"91","language_id":"2","value":"Edit Profile"}
863	17bdc42f-c11f-47d6-8a10-15396c0e5ea7	0	0	2026-11-12 19:49:27.853131	1	29	193	{"entry_id":"100","language_id":"2","value":"Update Profile"}
864	8b6330f2-855e-4d5e-a1ec-a2f141e3f8b4	0	0	2026-11-12 19:49:27.8605	1	29	194	{"entry_id":"102","language_id":"1","value":"${label} \\u00E9 de preenchimento obrigat\\u00F3rio."}
865	110e4a24-2c7c-4d5e-9b0f-57f5e3eef7ec	0	0	2026-11-12 19:49:27.87334	1	29	195	{"entry_id":"102","language_id":"2","value":"${label} is mandatory."}
866	80915687-df30-450f-99e3-adc9f4fd0b30	0	0	2026-11-12 19:49:27.882276	1	29	196	{"entry_id":"57","language_id":"2","value":"Invalid name, only lowercase and uppercase letters."}
867	f5dbd094-148f-4e21-b890-1df2c526a6f6	0	0	2026-11-12 19:49:27.895332	1	29	197	{"entry_id":"60","language_id":"1","value":"O e-mail inserido n\\u00E3o \\u00E9 v\\u00E1lido."}
868	fe7f0d9b-eba7-49b8-8df4-69cc69d584dd	0	0	2026-11-12 19:49:27.908372	1	29	198	{"entry_id":"192","language_id":"1","value":"Cancelar"}
869	fae4746c-1db1-4f61-b9e8-d6b0e687e301	0	0	2026-11-12 19:49:27.91834	1	29	199	{"entry_id":"64","language_id":"1","value":"Palavra-Passe dever\\u00E1 ter entre 8 a 25 caracteres."}
870	f4754492-1cc7-4cdf-93cc-41897a19f071	0	0	2026-11-12 19:49:27.930431	1	29	200	{"entry_id":"366","language_id":"2","value":"Page Versions"}
871	509f2494-9ddd-434c-a7d3-85ca6e11b976	0	0	2026-11-12 19:49:27.939327	1	29	201	{"entry_id":"92","language_id":"1","value":"Dimensionar:"}
872	44b56133-a437-4da0-b5ad-029a0bb92774	0	0	2026-11-12 19:49:27.954306	1	29	202	{"entry_id":"92","language_id":"2","value":"Scale"}
873	7f4ef748-8a44-49b9-8421-2a4f932d629c	0	0	2026-11-12 19:49:27.966091	1	29	203	{"entry_id":"229","language_id":"2","value":"Save"}
874	10ed86b2-b390-402b-aed6-0ccae64d0ce6	0	0	2026-11-12 19:49:27.97665	1	29	204	{"entry_id":"229","language_id":"1","value":"Guardar"}
875	2c61ec11-4dc7-42e8-8bd9-a534860e793d	0	0	2026-11-12 19:49:27.98839	1	29	205	{"entry_id":"195","language_id":"1","value":"Editar Utilizador"}
876	2fac0c5f-336f-4f76-849d-2cc1c5861fc5	0	0	2026-11-12 19:49:27.999739	1	29	206	{"entry_id":"98","language_id":"2","value":"Background Color:"}
877	60c9ce50-2d48-4445-8505-99dc958963cf	0	0	2026-11-12 19:49:28.013392	1	29	207	{"entry_id":"197","language_id":"1","value":"${label} \\u00E9 obrigat\\u00F3rio."}
878	4c616bb9-837c-4275-8d22-9a7159d69f20	0	0	2026-11-12 19:49:28.02212	1	29	208	{"entry_id":"470","language_id":"2","value":"Delete"}
879	f96614fd-afeb-4634-955e-ae2e6965dcfc	0	0	2026-11-12 19:49:28.035666	1	29	209	{"entry_id":"101","language_id":"1","value":"Apenas para imagens com transpar\\u00EAncia."}
880	ee6f5bbc-26f9-4c98-a2bc-0667603208da	0	0	2026-11-12 19:49:28.043844	1	29	210	{"entry_id":"470","language_id":"1","value":"Apagar"}
881	cadf3c3f-a2e1-48f6-94ad-5bc197f6a935	0	0	2026-11-12 19:49:28.055884	1	29	211	{"entry_id":"230","language_id":"2","value":"Cancel"}
882	530e2f31-7293-417c-987f-12427746a7b7	0	0	2026-11-12 19:49:28.066134	1	29	212	{"entry_id":"375","language_id":"1","value":"Editar T\\u00EDtulo"}
883	44885bb9-5184-4de8-a8fa-c1a8c3839492	0	0	2026-11-12 19:49:28.079385	1	29	213	{"entry_id":"319","language_id":"2","value":"Edit Member"}
884	2afa4bbc-8646-4235-8a7c-a7ae40f7bd97	0	0	2026-11-12 19:49:28.09125	1	29	214	{"entry_id":"103","language_id":"1","value":"Desfazer"}
885	42a7856c-004e-4c7b-a60c-3ac908060b0a	0	0	2026-11-12 19:49:28.100969	1	29	215	{"entry_id":"274","language_id":"1","value":"Idioma"}
886	d2c73294-741c-4dc9-9738-af1bb92670c8	0	0	2026-11-12 19:49:28.113786	1	29	216	{"entry_id":"95","language_id":"1","value":"Rodar:"}
887	303c4ec4-fc49-42cb-9c6d-059b1a3b161f	0	0	2026-11-12 19:49:28.124163	1	29	217	{"entry_id":"95","language_id":"2","value":"Rotation:"}
888	4c5d421b-b538-4ee7-b45b-9f3e5286c73e	0	0	2026-11-12 19:49:28.132986	1	29	218	{"entry_id":"197","language_id":"2","value":"${label} is mandatory."}
889	46d887d8-0e35-4d54-9843-cb8d9e24046e	0	0	2026-11-12 19:49:28.140564	1	29	219	{"entry_id":"195","language_id":"2","value":"Edit User"}
890	c5b4ea51-08a6-46f4-95ab-9a6155adc5fc	0	0	2026-11-12 19:49:28.153304	1	29	220	{"entry_id":"103","language_id":"2","value":"Discard"}
891	b003a7d5-4778-4013-933c-483f1e02d409	0	0	2026-11-12 19:49:28.161631	1	29	221	{"entry_id":"101","language_id":"2","value":"For transparent images only."}
892	9ecb987f-fb4a-49a3-bbe2-c7780f47b773	0	0	2026-11-12 19:49:28.171671	1	29	222	{"entry_id":"200","language_id":"1","value":""}
893	5b8b14e0-78ce-40b2-ae46-fb40457a0195	0	0	2026-11-12 19:49:28.181882	1	29	223	{"entry_id":"200","language_id":"2","value":""}
894	fd623f87-6e22-4547-ac81-84d38bca23e4	0	0	2026-11-12 19:49:28.194044	1	29	224	{"entry_id":"203","language_id":"1","value":""}
895	579a043b-adee-465b-b88f-7105805b97f5	0	0	2026-11-12 19:49:28.203807	1	29	225	{"entry_id":"203","language_id":"2","value":""}
896	95ec6c0a-0cfe-44f5-a9c1-2505e8259969	0	0	2026-11-12 19:49:28.215717	1	29	226	{"entry_id":"199","language_id":"1","value":""}
897	5c72fa6a-0302-43cb-9ee3-c69841095287	0	0	2026-11-12 19:49:28.227507	1	29	227	{"entry_id":"199","language_id":"2","value":""}
898	328fee81-3747-4b54-8ce9-be17871f681f	0	0	2026-11-12 19:49:28.235313	1	29	228	{"entry_id":"201","language_id":"1","value":"Utilizador registado com sucesso."}
899	d32a45d0-4cc6-46dc-a9fc-619e085a80dc	0	0	2026-11-12 19:49:28.244979	1	29	229	{"entry_id":"201","language_id":"2","value":"User successfully registered."}
900	ba962d85-c1bd-450f-853d-06a517276f9e	0	0	2026-11-12 19:49:28.25514	1	29	230	{"entry_id":"202","language_id":"1","value":"Falha ao registar utilizador."}
901	262f7d2b-156a-49e4-92b2-0862b7f34543	0	0	2026-11-12 19:49:28.264345	1	29	231	{"entry_id":"202","language_id":"2","value":"Failed to register user."}
902	2f1f7279-c88f-4d9b-927a-e298acb20c10	0	0	2026-11-12 19:49:28.277642	1	29	232	{"entry_id":"198","language_id":"1","value":"Falha ao carregar grupos."}
903	dff6f7c6-81c7-412f-ab50-dd527ef26f8b	0	0	2026-11-12 19:49:28.285051	1	29	233	{"entry_id":"198","language_id":"2","value":"Failed to load groups."}
904	3df33fc3-0a4e-4672-b785-d662dae37bbb	0	0	2026-11-12 19:49:28.297612	1	29	234	{"entry_id":"205","language_id":"1","value":""}
905	ae72aabc-63c3-413f-b850-28ff90afd9e5	0	0	2026-11-12 19:49:28.309666	1	29	235	{"entry_id":"205","language_id":"2","value":""}
906	7a54676b-ebf0-4c74-bee8-51e5492b9757	0	0	2026-11-12 19:49:28.32004	1	29	236	{"entry_id":"207","language_id":"1","value":""}
907	9e463326-4e2b-42d7-bd30-dbb410e97d5f	0	0	2026-11-12 19:49:28.330078	1	29	237	{"entry_id":"207","language_id":"2","value":""}
908	58feecc4-e32c-4c93-ba94-6d58d330f2ca	0	0	2026-11-12 19:49:28.338563	1	29	238	{"entry_id":"204","language_id":"1","value":"Utilizador atualizado com sucesso."}
909	6a3126ad-b44b-4eae-bc84-1424c914fea8	0	0	2026-11-12 19:49:28.351046	1	29	239	{"entry_id":"204","language_id":"2","value":"User successfully edited"}
910	98c01f0d-50c4-44a4-8520-c0af3ab5b272	0	0	2026-11-12 19:49:28.36038	1	29	240	{"entry_id":"206","language_id":"1","value":"Falha ao editar utilizador."}
911	f85b6599-e238-4c5b-94ae-9c37cc1be6c5	0	0	2026-11-12 19:49:28.374725	1	29	241	{"entry_id":"206","language_id":"2","value":"Failed to edit user"}
912	38a73550-c23e-4133-b4ff-d7c28840c166	0	0	2026-11-12 19:49:28.384841	1	29	242	{"entry_id":"218","language_id":"2","value":""}
913	6baa09f7-512e-40c3-8712-31730ec42180	0	0	2026-11-12 19:49:28.399017	1	29	243	{"entry_id":"218","language_id":"1","value":""}
914	bec4ba5b-e720-4c4d-8237-ab103acdc59a	0	0	2026-11-12 19:49:28.411402	1	29	244	{"entry_id":"109","language_id":"1","value":"Idioma desactivado com sucesso."}
915	bbff218c-ee13-400d-a039-5440bc7dc717	0	0	2026-11-12 19:49:28.422781	1	29	245	{"entry_id":"208","language_id":"2","value":"Active"}
916	ae6a0e59-fc1d-41ba-a0ab-b5163559f7a1	0	0	2026-11-12 19:49:28.431404	1	29	246	{"entry_id":"208","language_id":"1","value":"Activo"}
917	12510502-d9fd-4401-9226-3696690a4a6e	0	0	2026-11-12 19:49:28.446278	1	29	247	{"entry_id":"209","language_id":"1","value":"Descri\\u00E7\\u00E3o"}
919	5f7c2189-918a-4528-abad-cc08f7771ffe	0	0	2026-11-12 19:49:28.46764	1	29	249	{"entry_id":"210","language_id":"1","value":"C\\u00F3digo"}
920	a800e9cd-93c0-4ad8-94a5-7bdbc50279da	0	0	2026-11-12 19:49:28.480697	1	29	250	{"entry_id":"211","language_id":"2","value":"Locale"}
921	6e1bde23-23b8-4bbc-bd07-cb0eb841f474	0	0	2026-11-12 19:49:28.488879	1	29	251	{"entry_id":"211","language_id":"1","value":"Localiza\\u00E7\\u00E3o"}
922	2fa90636-8295-49f8-903b-722ccd688819	0	0	2026-11-12 19:49:28.499257	1	29	252	{"entry_id":"212","language_id":"2","value":"Default"}
923	e83b0477-b001-47ca-950b-edb2794d2971	0	0	2026-11-12 19:49:28.509792	1	29	253	{"entry_id":"212","language_id":"1","value":"Padr\\u00E3o"}
924	8c74f8a3-6deb-4952-aeeb-569321773d74	0	0	2026-11-12 19:49:28.521918	1	29	254	{"entry_id":"213","language_id":"2","value":"Actions"}
925	58530ead-7292-4882-a5ec-58fcd574c797	0	0	2026-11-12 19:49:28.533418	1	29	255	{"entry_id":"214","language_id":"2","value":"Languages"}
926	1733d160-900b-4de1-9c84-3853f537b1a6	0	0	2026-11-12 19:49:28.544378	1	29	256	{"entry_id":"214","language_id":"1","value":"Idiomas"}
927	e3e66168-8221-4568-8fc8-386bcc01f9a5	0	0	2026-11-12 19:49:28.55394	1	29	257	{"entry_id":"215","language_id":"2","value":"New"}
928	3c1d3cfc-6e9b-4a01-8e7d-c4fed3c7e645	0	0	2026-11-12 19:49:28.564255	1	29	258	{"entry_id":"215","language_id":"1","value":"Novo"}
929	4c8f2900-88bd-4928-b726-d6d83d9ad64c	0	0	2026-11-12 19:49:28.575691	1	29	259	{"entry_id":"216","language_id":"2","value":"Failed to load languages."}
930	f3b7ed7e-1419-442f-8297-bb5f9fe6264c	0	0	2026-11-12 19:49:28.585789	1	29	260	{"entry_id":"219","language_id":"2","value":"Failed to activate language."}
931	354f3506-3c78-4d91-b4e0-4ecb225e68e3	0	0	2026-11-12 19:49:28.593928	1	29	261	{"entry_id":"219","language_id":"1","value":"Falha ao activar idioma."}
932	21e6c85d-65f0-4612-82fc-a142c7efbefb	0	0	2026-11-12 19:49:28.60491	1	29	262	{"entry_id":"220","language_id":"2","value":"Failed to deactivate language."}
933	d99c1548-a8b4-4b8c-9672-b26320c3c3ae	0	0	2026-11-12 19:49:28.613625	1	29	263	{"entry_id":"222","language_id":"2","value":"Active"}
934	d0d10486-0487-4417-824e-2ffd6af5f70e	0	0	2026-11-12 19:49:28.623581	1	29	264	{"entry_id":"222","language_id":"1","value":"Activo"}
935	217acbf1-13b0-4e68-866a-80799ea4c2d2	0	0	2026-11-12 19:49:28.633922	1	29	265	{"entry_id":"223","language_id":"2","value":"Failed to set language as default."}
936	ae5ef0ce-f465-4c1d-aa25-4c5357434214	0	0	2026-11-12 19:49:28.642755	1	29	266	{"entry_id":"223","language_id":"1","value":"Falha ao definir idioma como padr\\u00E3o."}
937	6c4081b8-b0f4-4b77-ae19-99cd4ac1c2ba	0	0	2026-11-12 19:49:28.653891	1	29	267	{"entry_id":"224","language_id":"1","value":"Idioma activado com sucesso."}
938	a09e1073-e594-4d73-b89e-99bd16df02c8	0	0	2026-11-12 19:49:28.661742	1	29	268	{"entry_id":"225","language_id":"2","value":"Default"}
939	77d6c7be-24b6-4e1a-a2fd-fbf106d42216	0	0	2026-11-12 19:49:28.672767	1	29	269	{"entry_id":"225","language_id":"1","value":"Padr\\u00E3o"}
940	e9cc685e-af5c-47f0-aa0f-04d5e63d2bc2	0	0	2026-11-12 19:49:28.680381	1	29	270	{"entry_id":"226","language_id":"2","value":"Description"}
941	721b84f5-ee0d-45b9-b388-403a6cdf871f	0	0	2026-11-12 19:49:28.692138	1	29	271	{"entry_id":"226","language_id":"1","value":"Descri\\u00E7\\u00E3o"}
942	72828f8b-27ea-41a5-975c-65bd57fbe849	0	0	2026-11-12 19:49:28.702394	1	29	272	{"entry_id":"227","language_id":"1","value":"C\\u00F3digo"}
943	e66003cf-5171-4ab4-bf9b-6ac2159d8153	0	0	2026-11-12 19:49:28.711096	1	29	273	{"entry_id":"228","language_id":"2","value":"Locale"}
944	0501ff98-33e9-42cc-a230-3db85aa1000c	0	0	2026-11-12 19:49:28.720744	1	29	274	{"entry_id":"228","language_id":"1","value":"Localidade"}
945	13925c84-16f9-4b8b-9f01-67103206cb47	0	0	2026-11-12 19:49:28.731328	1	29	275	{"entry_id":"98","language_id":"1","value":"Cor de Fundo:"}
946	2e7be335-8f7f-427c-b7ed-bbeceebcb376	0	0	2026-11-12 19:49:28.738996	1	29	276	{"entry_id":"163","language_id":"1","value":"Nova P\\u00E1gina"}
947	774d629d-c9ee-4329-9e92-62067efdad47	0	0	2026-11-12 19:49:28.749799	1	29	277	{"entry_id":"163","language_id":"2","value":"New Page"}
948	f26c3cbb-d09b-4d9f-82c2-82626ea55b52	0	0	2026-11-12 19:49:28.759485	1	29	278	{"entry_id":"164","language_id":"1","value":"Editar P\\u00E1gina"}
949	cbc46225-b513-4139-aa0e-a81b89962644	0	0	2026-11-12 19:49:28.769945	1	29	279	{"entry_id":"164","language_id":"2","value":"Edit Page"}
950	66d3f8ec-bc07-4539-b1b3-58ca16155a7d	0	0	2026-11-12 19:49:28.77997	1	29	280	{"entry_id":"166","language_id":"1","value":"T\\u00EDtulo"}
951	93e2a6f9-0bd5-4da2-bf7a-14688389d1ca	0	0	2026-11-12 19:49:28.787987	1	29	281	{"entry_id":"166","language_id":"2","value":"Title"}
952	9e523e65-81e2-413f-b7a5-1d35995c724e	0	0	2026-11-12 19:49:28.799377	1	29	282	{"entry_id":"167","language_id":"1","value":"Descri\\u00E7\\u00E3o"}
953	d87f2f02-a9cb-43fc-b2ee-458c28534422	0	0	2026-11-12 19:49:28.807732	1	29	283	{"entry_id":"167","language_id":"2","value":"Description"}
954	424127ba-77cb-4e7e-889f-0a83025193d0	0	0	2026-11-12 19:49:28.820013	1	29	284	{"entry_id":"168","language_id":"1","value":"Palavras-Chave"}
955	833641d0-9976-4b53-a96c-ee85ceafac9b	0	0	2026-11-12 19:49:28.828527	1	29	285	{"entry_id":"168","language_id":"2","value":"Keywords"}
956	c31f56bd-c89d-444f-be37-5ea30adac9a2	0	0	2026-11-12 19:49:28.842118	1	29	286	{"entry_id":"472","language_id":"2","value":"Delete this action?"}
957	5a229356-2542-485f-84f7-3b9d7444bff3	0	0	2026-11-12 19:49:28.856425	1	29	287	{"entry_id":"169","language_id":"1","value":"Liga\\u00E7\\u00E3o"}
958	d2e99984-1e29-44e5-84a1-7f31e365bb7b	0	0	2026-11-12 19:49:28.867278	1	29	288	{"entry_id":"169","language_id":"2","value":"Link"}
959	98e07bd2-9413-4b96-8f74-5c8dfa40a1c0	0	0	2026-11-12 19:49:28.879101	1	29	289	{"entry_id":"170","language_id":"1","value":"P\\u00E1gina Parente"}
960	1b66829e-cff4-4a1e-81ec-a5f2bec55d9d	0	0	2026-11-12 19:49:28.889003	1	29	290	{"entry_id":"170","language_id":"2","value":"Parent Page"}
961	b32a26c7-210c-4fdd-ac67-f48f6fa6332a	0	0	2026-11-12 19:49:28.896002	1	29	291	{"entry_id":"171","language_id":"1","value":"Mostrar no Menu"}
962	b5e5592c-e1b4-41e8-bb6e-c523e3e1a6ad	0	0	2026-11-12 19:49:28.908891	1	29	292	{"entry_id":"171","language_id":"2","value":"Show in Menu"}
963	ec7923d4-ca45-4eff-a806-e292bfc8cacf	0	0	2026-11-12 19:49:28.919027	1	29	293	{"entry_id":"172","language_id":"1","value":"Naveg\\u00E1vel"}
964	ce28bcca-26db-46f5-9612-30209ad1d4ac	0	0	2026-11-12 19:49:28.929199	1	29	294	{"entry_id":"172","language_id":"2","value":"Navigable"}
965	ef98fd46-4308-4534-8e47-5f974616631d	0	0	2026-11-12 19:49:28.94076	1	29	295	{"entry_id":"173","language_id":"1","value":"T\\u00EDtulo no Menu"}
966	ae6c0b08-9b3b-4222-94b5-fa388366301c	0	0	2026-11-12 19:49:28.952671	1	29	296	{"entry_id":"173","language_id":"2","value":"Menu Title"}
967	50118fab-67e7-49f9-8564-eb947bcc896b	0	0	2026-11-12 19:49:28.962381	1	29	297	{"entry_id":"174","language_id":"1","value":"Cancelar"}
968	bc075419-5214-4f16-b5d2-3d15b6d3c476	0	0	2026-11-12 19:49:28.97445	1	29	298	{"entry_id":"174","language_id":"2","value":"Cancel"}
969	519e71be-eb93-4ae2-8080-a0a25fbcf8e9	0	0	2026-11-12 19:49:28.985507	1	29	299	{"entry_id":"175","language_id":"1","value":"Guardar"}
970	3ed36799-76d7-4352-b565-6515e1067929	0	0	2026-11-12 19:49:28.994568	1	29	300	{"entry_id":"175","language_id":"2","value":"Save"}
971	df56ee36-ad4e-4a7a-a1ea-67a8a78c543b	0	0	2026-11-12 19:49:29.00518	1	29	301	{"entry_id":"176","language_id":"1","value":"Adicionar"}
972	a551a4ca-b20f-4ecf-ae2b-b2183ac66a32	0	0	2026-11-12 19:49:29.01372	1	29	302	{"entry_id":"176","language_id":"2","value":"Add"}
973	44f576e3-e2ee-4ded-82db-2ebb853a3709	0	0	2026-11-12 19:49:29.02343	1	29	303	{"entry_id":"177","language_id":"1","value":"Descri\\u00E7\\u00E3o para Redes Sociais"}
974	c3ade8e9-fbb7-4a27-836b-630dc59d6d30	0	0	2026-11-12 19:49:29.029818	1	29	304	{"entry_id":"177","language_id":"2","value":"Description for Social Media"}
975	2f937e83-8eaf-48b2-9680-3cc8f5102bd9	0	0	2026-11-12 19:49:29.03966	1	29	305	{"entry_id":"178","language_id":"1","value":"Imagem para partilha do link"}
976	0792d5d6-d6d8-4c28-9f99-0cef793e3db7	0	0	2026-11-12 19:49:29.046102	1	29	306	{"entry_id":"178","language_id":"2","value":"Image for sharing the link"}
977	eec6f5b8-7ad0-450d-b729-91f3459cd43e	0	0	2026-11-12 19:49:29.055522	1	29	307	{"entry_id":"179","language_id":"1","value":"Estrutura"}
978	ceb1e7ff-fb6a-4014-a5e9-a6113eaa94a9	0	0	2026-11-12 19:49:29.061979	1	29	308	{"entry_id":"179","language_id":"2","value":"Structure"}
979	db37eaa8-05ca-4792-81ec-f0f1de801c26	0	0	2026-11-12 19:49:29.072479	1	29	309	{"entry_id":"180","language_id":"1","value":"Nova P\\u00E1gina"}
980	c5640189-6f5d-4d6f-a065-879da96b1293	0	0	2026-11-12 19:49:29.080923	1	29	310	{"entry_id":"180","language_id":"2","value":"New Page"}
981	9c5471d0-36f4-4230-8bb5-7cb0a061a893	0	0	2026-11-12 19:49:29.092002	1	29	311	{"entry_id":"181","language_id":"1","value":"Configura\\u00E7\\u00F5es da P\\u00E1gina"}
982	c1fbfabe-b179-4719-9547-a7c28ee8e231	0	0	2026-11-12 19:49:29.103005	1	29	312	{"entry_id":"181","language_id":"2","value":"Page Settings"}
983	f74c2f29-c0eb-4e66-baac-1942ea9f1d51	0	0	2026-11-12 19:49:29.113719	1	29	313	{"entry_id":"182","language_id":"1","value":"Configura\\u00E7\\u00F5es do Site"}
984	302eba4c-05fc-436f-aea4-b160cccdcc36	0	0	2026-11-12 19:49:29.124076	1	29	314	{"entry_id":"182","language_id":"2","value":"Site Settings"}
985	4af72055-42e2-4b85-829a-1768b3bb1c75	0	0	2026-11-12 19:49:29.132618	1	29	315	{"entry_id":"183","language_id":"1","value":"Ver"}
986	fba85711-b7c2-4eff-8e85-81ed23bc7efd	0	0	2026-11-12 19:49:29.143539	1	29	316	{"entry_id":"183","language_id":"2","value":"See"}
987	96c93a9c-8400-4a74-b2bc-99d4d030a78b	0	0	2026-11-12 19:49:29.155141	1	29	317	{"entry_id":"184","language_id":"1","value":"Editar"}
988	6fa731f3-80c5-4a6a-bb35-335cf9d47965	0	0	2026-11-12 19:49:29.16362	1	29	318	{"entry_id":"184","language_id":"2","value":"Edit"}
989	cc14436f-0e13-4614-a7be-36d464258172	0	0	2026-11-12 19:49:29.175937	1	29	319	{"entry_id":"185","language_id":"1","value":"Guardar"}
990	d64c1759-e3b6-4654-8e73-9506e2142719	0	0	2026-11-12 19:49:29.185883	1	29	320	{"entry_id":"185","language_id":"2","value":"Save"}
991	6ca07731-784b-4f76-9e76-2c60ca746df6	0	0	2026-11-12 19:49:29.196957	1	29	321	{"entry_id":"186","language_id":"1","value":"Publicar"}
992	fcb50a2b-f056-43df-922e-59c3247b2998	0	0	2026-11-12 19:49:29.207128	1	29	322	{"entry_id":"186","language_id":"2","value":"Publish"}
993	806e86ed-0876-47e8-87ac-3de5d4e47728	0	0	2026-11-12 19:49:29.219507	1	29	323	{"entry_id":"187","language_id":"1","value":"Activo"}
994	279deef4-d294-4fa5-b370-abcbc0037f24	0	0	2026-11-12 19:49:29.228333	1	29	324	{"entry_id":"187","language_id":"2","value":"Active"}
995	7a71099f-c261-4b6b-8f99-dcf5df28eb95	0	0	2026-11-12 19:49:29.242287	1	29	325	{"entry_id":"113","language_id":"1","value":"Editar Perfil"}
996	f51bbc24-4910-4ec1-bcb1-6bf533b8e547	0	0	2026-11-12 19:49:29.252579	1	29	326	{"entry_id":"113","language_id":"2","value":"Edit Profile"}
997	b6ef0253-6941-4c1a-ac56-5f4371266ab5	0	0	2026-11-12 19:49:29.263178	1	29	327	{"entry_id":"114","language_id":"1","value":"Voltar ao site"}
998	ecd9b167-10d0-4a9a-8d15-43cd3b32565f	0	0	2026-11-12 19:49:29.271319	1	29	328	{"entry_id":"114","language_id":"2","value":"Return to the site"}
999	d6d51ee2-5664-43d0-8cf6-0de53044f7d0	0	0	2026-11-12 19:49:29.282232	1	29	329	{"entry_id":"188","language_id":"2","value":"Name"}
1000	89c878e9-385f-4064-a646-7152ecf773a1	0	0	2026-11-12 19:49:29.290717	1	29	330	{"entry_id":"115","language_id":"1","value":"Terminar Sess\\u00E3o"}
1001	29205933-76b5-4f4e-94a9-ede0e98cada2	0	0	2026-11-12 19:49:29.301758	1	29	331	{"entry_id":"189","language_id":"1","value":"Utilizador"}
1002	c3a30d9d-184d-4a2c-a460-f743d38bfce6	0	0	2026-11-12 19:49:29.309134	1	29	332	{"entry_id":"115","language_id":"2","value":"Sign Out"}
1003	35514e8f-3df4-432d-9303-7b55246f591a	0	0	2026-11-12 19:49:29.319907	1	29	333	{"entry_id":"189","language_id":"2","value":"Username"}
1004	762810f9-8452-44e7-a046-9951dc21342c	0	0	2026-11-12 19:49:29.328269	1	29	334	{"entry_id":"105","language_id":"1","value":"Gest\\u00E3o"}
1005	87cf831c-47c0-482e-8746-630fdeae8ede	0	0	2026-11-12 19:49:29.33847	1	29	335	{"entry_id":"105","language_id":"2","value":"Manager"}
1006	8060cc30-ccb3-4cbb-acd5-9c9bd194b74a	0	0	2026-11-12 19:49:29.348541	1	29	336	{"entry_id":"106","language_id":"1","value":"P\\u00E1ginas"}
1007	5c838a44-7d39-44d5-8987-70bded1ff540	0	0	2026-11-12 19:49:29.358722	1	29	337	{"entry_id":"106","language_id":"2","value":"Pages"}
1008	5ada968c-67a8-4c04-87ea-bd54b914ceb4	0	0	2026-11-12 19:49:29.369453	1	29	338	{"entry_id":"190","language_id":"1","value":"Palavra-passe"}
1009	23d5f8ef-32a7-4e7b-9670-c948a63c47ab	0	0	2026-11-12 19:49:29.379735	1	29	339	{"entry_id":"190","language_id":"2","value":"Password"}
1010	ebfcd12b-b1c5-41b8-adf9-f429895d339a	0	0	2026-11-12 19:49:29.393033	1	29	340	{"entry_id":"107","language_id":"1","value":"Utilizadores"}
1011	16559e33-1abf-45a3-8f1b-ce285fd8157e	0	0	2026-11-12 19:49:29.40486	1	29	341	{"entry_id":"108","language_id":"1","value":"A\\u00E7\\u00F5es"}
1012	bf816bb4-450c-4c1f-bf5e-0a15031dbf4d	0	0	2026-11-12 19:49:29.416001	1	29	342	{"entry_id":"108","language_id":"2","value":"Actions"}
1013	280095fa-bd0b-459a-98f7-65bd2c417e6c	0	0	2026-11-12 19:49:29.425911	1	29	343	{"entry_id":"191","language_id":"1","value":"E-mail"}
1014	a3afeb0c-a7c8-4677-934c-3d80d985f15c	0	0	2026-11-12 19:49:29.436169	1	29	344	{"entry_id":"191","language_id":"2","value":"E-mail"}
1015	f339f091-01c3-4c41-9b1c-6f99a825181a	0	0	2026-11-12 19:49:29.446275	1	29	345	{"entry_id":"196","language_id":"1","value":"Grupo"}
1016	e9df6a0f-63cc-4593-8ad7-0bfb46ed8759	0	0	2026-11-12 19:49:29.45687	1	29	346	{"entry_id":"110","language_id":"1","value":"Idiomas"}
1017	bd2fd1a0-cb09-4985-81a1-87e9d3b49854	0	0	2026-11-12 19:49:29.467506	1	29	347	{"entry_id":"196","language_id":"2","value":"Group"}
1018	ad86ec27-3dbc-4a84-84aa-81c6ee93abd0	0	0	2026-11-12 19:49:29.476485	1	29	348	{"entry_id":"110","language_id":"2","value":"Languages"}
1019	bc660eaa-c034-427a-93f7-2724933ff8f4	0	0	2026-11-12 19:49:29.487939	1	29	349	{"entry_id":"194","language_id":"2","value":"New User"}
1020	0b079da9-ad74-4c43-a72b-27eeb0f388cd	0	0	2026-11-12 19:49:29.496678	1	29	350	{"entry_id":"111","language_id":"1","value":"Configura\\u00E7\\u00F5es"}
1021	7aecd0aa-c2a3-4d76-8531-28d3f74eac98	0	0	2026-11-12 19:49:29.507372	1	29	351	{"entry_id":"111","language_id":"2","value":"Configurations"}
1022	0a372d84-b7c9-4504-86db-75f13076d9d3	0	0	2026-11-12 19:49:29.517484	1	29	352	{"entry_id":"335","language_id":"2","value":"Failed to load languages."}
1023	d413cad6-4bbe-405b-acfc-e998648c71bd	0	0	2026-11-12 19:49:29.525215	1	29	353	{"entry_id":"192","language_id":"2","value":"Cancel"}
1024	60652868-7212-4313-868a-fc39afe38b32	0	0	2026-11-12 19:49:29.535712	1	29	354	{"entry_id":"112","language_id":"1","value":"Tradu\\u00E7\\u00F5es"}
1025	fb205411-c2a0-46a4-aa15-1367a6115eaa	0	0	2026-11-12 19:49:29.543822	1	29	355	{"entry_id":"112","language_id":"2","value":"Translations"}
1026	86b888cd-aa40-421e-9be2-3a5bab62523f	0	0	2026-11-12 19:49:29.555035	1	29	356	{"entry_id":"116","language_id":"1","value":"Dados do Utilizador"}
1027	df070289-dfa7-4499-a15c-72d8bea5d3a6	0	0	2026-11-12 19:49:29.563707	1	29	357	{"entry_id":"193","language_id":"1","value":"Guardar"}
1028	4f3e932b-5551-47a3-a317-2a1a96208625	0	0	2026-11-12 19:49:29.573334	1	29	358	{"entry_id":"116","language_id":"2","value":"User Info"}
1029	df24fbe2-1eb4-4c09-8504-ab39ee27ce9b	0	0	2026-11-12 19:49:29.58414	1	29	359	{"entry_id":"193","language_id":"2","value":"Save"}
1030	1c72f260-ad55-4397-82a4-a9ced65c378e	0	0	2026-11-12 19:49:29.594905	1	29	360	{"entry_id":"117","language_id":"1","value":"Ocorreu um erro a carregar os dados, por favor tente novamente."}
1031	0e5dc922-3fe6-4364-8770-064544a15d57	0	0	2026-11-12 19:49:29.608411	1	29	361	{"entry_id":"295","language_id":"1","value":"Salvar"}
1032	7c1213ed-5c3c-4dac-95ca-31ed53b47184	0	0	2026-11-12 19:49:29.620085	1	29	362	{"entry_id":"117","language_id":"2","value":"An error occurred while loading user info, please try again."}
1033	2d2de0a2-6c2e-47b5-8e74-e5e2fea4a219	0	0	2026-11-12 19:49:29.633913	1	29	363	{"entry_id":"514","language_id":"2","value":"Change language"}
1034	4e661a42-c731-48fd-8890-f50a52f9cec5	0	0	2026-11-12 19:49:29.649488	1	29	364	{"entry_id":"107","language_id":"2","value":"Users"}
1035	658541dc-6628-4b9e-b534-87a925ed66d7	0	0	2026-11-12 19:49:29.658736	1	29	365	{"entry_id":"118","language_id":"1","value":"P\\u00E1ginas"}
1036	eb3209c2-1d5f-4b2e-9122-b6dcaf5c7701	0	0	2026-11-12 19:49:29.672049	1	29	366	{"entry_id":"472","language_id":"1","value":"Apagar esta a\\u00E7\\u00E3o?"}
1037	db7957a8-fc71-4d8a-a8eb-b14ae8428dac	0	0	2026-11-12 19:49:29.681767	1	29	367	{"entry_id":"118","language_id":"2","value":"Pages"}
1038	9fbecff0-831c-4570-917f-c1808dc7de82	0	0	2026-11-12 19:49:29.696395	1	29	368	{"entry_id":"151","language_id":"1","value":"A\\u00E7\\u00F5es"}
1039	85eaf03e-226c-4bcb-8f4b-9267271a26be	0	0	2026-11-12 19:49:29.704928	1	29	369	{"entry_id":"151","language_id":"2","value":"Actions"}
1040	6b93a1fd-bf7f-4aed-89c1-e71d7cf9d4e8	0	0	2026-11-12 19:49:29.717966	1	29	370	{"entry_id":"119","language_id":"1","value":"Idioma"}
1041	29019152-b991-4285-bf0b-6cdba830417e	0	0	2026-11-12 19:49:29.725857	1	29	371	{"entry_id":"119","language_id":"2","value":"Language"}
1042	f8fcd6b3-1d2b-4a30-87e6-77ea382483d7	0	0	2026-11-12 19:49:29.738888	1	29	372	{"entry_id":"376","language_id":"2","value":"Content"}
1043	0db1cdf8-3dba-4447-9fee-89bee70d7694	0	0	2026-11-12 19:49:29.747028	1	29	373	{"entry_id":"120","language_id":"1","value":"T\\u00EDtulo"}
1044	f2829f89-b913-4895-b86d-20fafe591022	0	0	2026-11-12 19:49:29.760133	1	29	374	{"entry_id":"120","language_id":"2","value":"Title"}
1045	1893e8fa-adbf-499c-b84e-d2c09940eb62	0	0	2026-11-12 19:49:29.774605	1	29	375	{"entry_id":"121","language_id":"1","value":"Template"}
1046	2fc0fe34-5e5c-40d0-b039-d3ab829aaa44	0	0	2026-11-12 19:49:29.789154	1	29	376	{"entry_id":"121","language_id":"2","value":"Template"}
1047	316af8d1-b3ac-425e-b2c1-436d0e0e503f	0	0	2026-11-12 19:49:29.801254	1	29	377	{"entry_id":"122","language_id":"1","value":"Liga\\u00E7\\u00E3o"}
1048	2bf9c882-808b-4814-a290-8443ede45022	0	0	2026-11-12 19:49:29.809192	1	29	378	{"entry_id":"122","language_id":"2","value":"Link"}
1049	020b4248-59dc-4cc2-93b4-cabe24c82017	0	0	2026-11-12 19:49:29.822733	1	29	379	{"entry_id":"123","language_id":"1","value":"Mostrar no Menu"}
1050	cc9d2679-fbdc-4500-bef8-6b7fcc28ecae	0	0	2026-11-12 19:49:29.831749	1	29	380	{"entry_id":"123","language_id":"2","value":"Show in Menu"}
1051	68ae3520-3a31-46bd-a306-21579609aab5	0	0	2026-11-12 19:49:29.843911	1	29	381	{"entry_id":"152","language_id":"1","value":"Nova A\\u00E7\\u00E3o"}
1052	a18f0a84-66ca-4aa9-8da4-bf9c53846222	0	0	2026-11-12 19:49:29.854561	1	29	382	{"entry_id":"152","language_id":"2","value":"New Action"}
1053	c65a0dcf-872e-4f59-9424-282b17c9c62b	0	0	2026-11-12 19:49:29.863033	1	29	383	{"entry_id":"153","language_id":"1","value":"Editar A\\u00E7\\u00E3o"}
1054	b6155007-0af4-4339-bb3a-8dc3d065cf4c	0	0	2026-11-12 19:49:29.871272	1	29	384	{"entry_id":"153","language_id":"2","value":"Edit Action"}
1055	4f5c1695-ea2b-4ac7-bb2a-d0340083cf94	0	0	2026-11-12 19:49:29.880577	1	29	385	{"entry_id":"154","language_id":"1","value":"Idioma"}
1056	ca282d1a-08d8-4cca-a70c-bad204bd2173	0	0	2026-11-12 19:49:29.888654	1	29	386	{"entry_id":"154","language_id":"2","value":"Language"}
1057	f6ca01b0-5e39-46a4-8075-581309c709c6	0	0	2026-11-12 19:49:29.898054	1	29	387	{"entry_id":"155","language_id":"1","value":"T\\u00EDtulo"}
1058	6e7deae0-8e77-49c7-8018-9ccf058811e3	0	0	2026-11-12 19:49:29.905861	1	29	388	{"entry_id":"155","language_id":"2","value":"Title"}
1059	f164362f-d6fd-422b-a9d7-366086d3537a	0	0	2026-11-12 19:49:29.914832	1	29	389	{"entry_id":"156","language_id":"1","value":"Conte\\u00FAdo"}
1060	b17c0e92-70dc-4168-93c9-c704c812a6e9	0	0	2026-11-12 19:49:29.924711	1	29	390	{"entry_id":"156","language_id":"2","value":"Content"}
1061	ad9605cd-7926-49a6-9017-86c5cb057db4	0	0	2026-11-12 19:49:29.93705	1	29	391	{"entry_id":"157","language_id":"1","value":"Indica\\u00E7\\u00E3o"}
1062	94adfbaa-3c6e-49aa-a018-2de3c8fca8c6	0	0	2026-11-12 19:49:29.947457	1	29	392	{"entry_id":"157","language_id":"2","value":"Indication"}
1063	508999b8-b7c0-43ca-9b05-9ffd01ef3abc	0	0	2026-11-12 19:49:29.957129	1	29	393	{"entry_id":"158","language_id":"1","value":"Liga\\u00E7\\u00E3o"}
1064	28639d9e-d71c-4511-b642-178bc5d27de9	0	0	2026-11-12 19:49:29.967318	1	29	394	{"entry_id":"158","language_id":"2","value":"Link"}
1065	b9046a21-5703-418b-bee2-bb1a49d0a94d	0	0	2026-11-12 19:49:29.978985	1	29	395	{"entry_id":"159","language_id":"1","value":"Activo"}
1066	3350fb29-48e1-405d-af23-c29595149cc2	0	0	2026-11-12 19:49:29.990401	1	29	396	{"entry_id":"159","language_id":"2","value":"Active"}
1067	b123a838-a83e-4e01-a434-767aa685e48e	0	0	2026-11-12 19:49:30.002295	1	29	397	{"entry_id":"160","language_id":"1","value":"Imagem"}
1068	4a90f0b4-3521-4ea3-935f-a11f44e05b42	0	0	2026-11-12 19:49:30.015663	1	29	398	{"entry_id":"160","language_id":"2","value":"Image"}
1069	68629fed-eb38-436b-b32e-06460c2662a5	0	0	2026-11-12 19:49:30.025235	1	29	399	{"entry_id":"161","language_id":"1","value":"Cancelar"}
1070	d0768892-5b8b-491a-895b-260e580c9783	0	0	2026-11-12 19:49:30.036912	1	29	400	{"entry_id":"161","language_id":"2","value":"Cancel"}
1071	d6c1ca9d-8e44-4752-8ddf-a0ca1841dc80	0	0	2026-11-12 19:49:30.047725	1	29	401	{"entry_id":"162","language_id":"1","value":"Guardar"}
1072	12f78173-436e-4c92-b00a-bff7ba0c4b65	0	0	2026-11-12 19:49:30.06108	1	29	402	{"entry_id":"162","language_id":"2","value":"Save"}
1073	856f2202-d50e-4652-9726-147ea2acafa5	0	0	2026-11-12 19:49:30.071622	1	29	403	{"entry_id":"144","language_id":"1","value":"Activo"}
1074	5f4c6d73-6e1d-4436-8c93-cba3457aea03	0	0	2026-11-12 19:49:30.084142	1	29	404	{"entry_id":"144","language_id":"2","value":"Active"}
1075	e0071a84-3465-434f-a28d-fc955f7c9845	0	0	2026-11-12 19:49:30.091881	1	29	405	{"entry_id":"145","language_id":"1","value":"Idioma"}
1076	640c8c90-fd35-46bc-97db-5918313eb747	0	0	2026-11-12 19:49:30.104608	1	29	406	{"entry_id":"145","language_id":"2","value":"Language"}
1077	2d9410a8-2930-4679-a4ae-ce7559d9dbc5	0	0	2026-11-12 19:49:30.114334	1	29	407	{"entry_id":"146","language_id":"1","value":"T\\u00EDtulo"}
1078	0a1ce18a-6843-4060-9264-de0d5d89a470	0	0	2026-11-12 19:49:30.125641	1	29	408	{"entry_id":"146","language_id":"2","value":"Title"}
1079	8f24d0ce-c235-47ed-a92e-7edfc4c303f1	0	0	2026-11-12 19:49:30.13555	1	29	409	{"entry_id":"147","language_id":"1","value":"Conte\\u00FAdo"}
1080	84c64359-a8f0-4ac6-954b-95c670fe7ddb	0	0	2026-11-12 19:49:30.145386	1	29	410	{"entry_id":"147","language_id":"2","value":"Content"}
1081	060f1ef7-c665-4606-9897-c2bb8142e889	0	0	2026-11-12 19:49:30.153374	1	29	411	{"entry_id":"148","language_id":"1","value":"Indica\\u00E7\\u00E3o"}
1082	07b7ce2d-e19a-4be1-b4a7-14c5f5fff84b	0	0	2026-11-12 19:49:30.161313	1	29	412	{"entry_id":"148","language_id":"2","value":"Indication"}
1083	9a16c28c-da28-4203-8642-dcb5d883a4ba	0	0	2026-11-12 19:49:30.172263	1	29	413	{"entry_id":"149","language_id":"1","value":"Liga\\u00E7\\u00E3o"}
1084	4f6e3fb6-b4a6-465e-8bf1-d10d980f29d1	0	0	2026-11-12 19:49:30.181598	1	29	414	{"entry_id":"149","language_id":"2","value":"Link"}
1085	de137f07-b21a-4894-a7c5-bc261cf17a58	0	0	2026-11-12 19:49:30.194142	1	29	415	{"entry_id":"150","language_id":"1","value":"A\\u00E7\\u00F5es"}
1086	b64feafc-ba6f-499a-a24c-37caee1a5831	0	0	2026-11-12 19:49:30.203292	1	29	416	{"entry_id":"150","language_id":"2","value":"Actions"}
1087	a120121f-394d-47df-a935-fea02aa66c7c	0	0	2026-11-12 19:49:30.216207	1	29	417	{"entry_id":"124","language_id":"1","value":"A\\u00E7\\u00F5es"}
1088	196ccb5f-0d84-4aff-89ab-c737c6204b82	0	0	2026-11-12 19:49:30.22874	1	29	418	{"entry_id":"124","language_id":"2","value":"Actions"}
1089	f24f3aa3-9279-4989-a4e2-f9ea724f0e38	0	0	2026-11-12 19:49:30.237513	1	29	419	{"entry_id":"125","language_id":"1","value":"Utilizadores"}
1090	c816372b-ea11-4ea1-b696-ba93c6872d4b	0	0	2026-11-12 19:49:30.249153	1	29	420	{"entry_id":"125","language_id":"2","value":"Users"}
1091	ac88bc94-840a-4f43-bbb9-d7fa4e49afd1	0	0	2026-11-12 19:49:30.258741	1	29	421	{"entry_id":"126","language_id":"1","value":"Novo"}
1092	01a1e0d0-6fef-40d8-b4ea-7e3c2c7458f1	0	0	2026-11-12 19:49:30.268062	1	29	422	{"entry_id":"126","language_id":"2","value":"New"}
1093	dd66c12a-247a-4033-bf23-1fa34c5e58f3	0	0	2026-11-12 19:49:30.279106	1	29	423	{"entry_id":"127","language_id":"1","value":"Activo"}
1094	9349aa0a-0496-4045-87cd-8f2d2d040ace	0	0	2026-11-12 19:49:30.290162	1	29	424	{"entry_id":"127","language_id":"2","value":"Active"}
1095	6ddcfb48-df07-4f85-9aa6-82b7c839570d	0	0	2026-11-12 19:49:30.302769	1	29	425	{"entry_id":"128","language_id":"1","value":"Nome"}
1096	7d825c73-e1de-4c01-bf93-1ba7941060cf	0	0	2026-11-12 19:49:30.313906	1	29	426	{"entry_id":"128","language_id":"2","value":"Name"}
1097	d92089cd-eda2-42f0-b431-810fb9d8a7d7	0	0	2026-11-12 19:49:30.322904	1	29	427	{"entry_id":"133","language_id":"1","value":"Utilizador"}
1098	6128f2a0-aa79-4122-b64e-a1919e99e54c	0	0	2026-11-12 19:49:30.335366	1	29	428	{"entry_id":"133","language_id":"2","value":"User"}
1099	608c52f6-21b6-4655-9b18-83deb8ec6a9a	0	0	2026-11-12 19:49:30.34671	1	29	429	{"entry_id":"129","language_id":"1","value":"E-mail"}
1100	397b54b0-4de3-4b34-b3aa-486c8dba35c6	0	0	2026-11-12 19:49:30.356983	1	29	430	{"entry_id":"129","language_id":"2","value":"E-mail"}
1101	f2985fc9-4e8d-4303-b6cf-423e2d3cc91a	0	0	2026-11-12 19:49:30.366717	1	29	431	{"entry_id":"130","language_id":"1","value":"Grupo"}
1102	824a02c9-f844-44c0-b937-a7369d9fbcb5	0	0	2026-11-12 19:49:30.3767	1	29	432	{"entry_id":"130","language_id":"2","value":"Group"}
1103	0a7fbf8a-1921-49a6-8695-c69ade86786d	0	0	2026-11-12 19:49:30.388759	1	29	433	{"entry_id":"131","language_id":"1","value":"A\\u00E7\\u00F5es"}
1104	9561e2b2-5ccb-4e93-b22a-540899ae0c7a	0	0	2026-11-12 19:49:30.399643	1	29	434	{"entry_id":"131","language_id":"2","value":"Actions"}
1105	034b1700-981f-43c4-9a96-0f1878a05e3f	0	0	2026-11-12 19:49:30.411891	1	29	435	{"entry_id":"132","language_id":"1","value":"Editar"}
1106	d7bea069-ca4c-4770-ab4e-a6e11317f8e1	0	0	2026-11-12 19:49:30.422621	1	29	436	{"entry_id":"132","language_id":"2","value":"Edit"}
1107	ef72e152-1e82-4b38-86dd-ba4cf6357fc5	0	0	2026-11-12 19:49:30.438106	1	29	437	{"entry_id":"134","language_id":"2","value":"User activated successfully."}
1108	c6d19e8d-ceef-4dfd-81b0-e81b49895c9c	0	0	2026-11-12 19:49:30.449849	1	29	438	{"entry_id":"134","language_id":"1","value":"Utilizador activado com sucesso."}
1109	3a59c198-ba8c-4566-8399-d1775b4d14eb	0	0	2026-11-12 19:49:30.463697	1	29	439	{"entry_id":"136","language_id":"1","value":"Falha ao activar utilizador."}
1110	0ef65160-ad94-4061-8337-42ce272d2c81	0	0	2026-11-12 19:49:30.4717	1	29	440	{"entry_id":"136","language_id":"2","value":"Failed to activate user."}
1111	6d148b4b-f648-48af-84d5-b207b1bbcaf2	0	0	2026-11-12 19:49:30.483661	1	29	441	{"entry_id":"142","language_id":"1","value":""}
1112	51a71a48-6301-4146-9f79-b84203d90aff	0	0	2026-11-12 19:49:30.493862	1	29	442	{"entry_id":"142","language_id":"2","value":""}
1113	c1f78260-fa1c-4214-ab1c-8e8328ea58ed	0	0	2026-11-12 19:49:30.508287	1	29	443	{"entry_id":"143","language_id":"1","value":"Falha ao desactivar utilizador."}
1114	86d2c0f5-39bb-47ba-8b19-876704bb1330	0	0	2026-11-12 19:49:30.517877	1	29	444	{"entry_id":"143","language_id":"2","value":"Failed to deactivate user."}
1115	8ed2cc37-7e94-486b-a0d3-eaa6efaa5708	0	0	2026-11-12 19:49:30.531794	1	29	445	{"entry_id":"141","language_id":"1","value":""}
1116	7853663d-6f38-4ad7-9d4d-6e6a7adc6eb6	0	0	2026-11-12 19:49:30.542415	1	29	446	{"entry_id":"141","language_id":"2","value":""}
1117	0b07dadf-bbf6-46eb-b884-f8b80250be47	0	0	2026-11-12 19:49:30.554256	1	29	447	{"entry_id":"513","language_id":"2","value":"Action deleted successfully."}
1118	28550ad5-2549-4a68-ae69-00b9030c7ae4	0	0	2026-11-12 19:49:30.562088	1	29	448	{"entry_id":"140","language_id":"1","value":"Utilizador desactivado com sucesso."}
1119	5f93c254-7707-47fe-bdb3-8da6d77ce11a	0	0	2026-11-12 19:49:30.574861	1	29	449	{"entry_id":"140","language_id":"2","value":"User deactivated successfully."}
1120	0507ef69-5976-4382-b140-1c69f5c5651b	0	0	2026-11-12 19:49:30.584946	1	29	450	{"entry_id":"137","language_id":"1","value":""}
1121	5dfb2623-ff58-45ca-a1f6-55b5b48e0134	0	0	2026-11-12 19:49:30.597054	1	29	451	{"entry_id":"137","language_id":"2","value":""}
1122	27078254-efd4-4ba1-885f-9fd5d64bf286	0	0	2026-11-12 19:49:30.608824	1	29	452	{"entry_id":"135","language_id":"1","value":""}
1123	1b33a689-f4d3-46ad-888c-129c8a995bfa	0	0	2026-11-12 19:49:30.619189	1	29	453	{"entry_id":"135","language_id":"2","value":""}
1124	bd0588eb-47fd-4fd1-b797-491b5c2866ad	0	0	2026-11-12 19:49:30.630489	1	29	454	{"entry_id":"138","language_id":"1","value":"Falha ao carregar utilizadores."}
1125	9e60c278-ad41-4f8a-8abe-1dacd47c1d9e	0	0	2026-11-12 19:49:30.638471	1	29	455	{"entry_id":"138","language_id":"2","value":"Failed to load users."}
1126	976c567b-a95a-4523-aab5-123d629e4f92	0	0	2026-11-12 19:49:30.647776	1	29	456	{"entry_id":"139","language_id":"1","value":""}
1127	6ff4cf2d-5cca-4c0f-b9b0-5644924c5c0e	0	0	2026-11-12 19:49:30.65941	1	29	457	{"entry_id":"139","language_id":"2","value":""}
1128	39a584b6-d3cc-4991-8be7-092a7eb74c51	0	0	2026-11-12 19:49:30.667696	1	29	458	{"entry_id":"320","language_id":"1","value":"Fechar"}
1129	cc945a3c-01ef-4680-932b-1390fff9078e	0	0	2026-11-12 19:49:30.679719	1	29	459	{"entry_id":"230","language_id":"1","value":"Cancelar"}
1130	9c042f68-7bf3-44b1-8192-9928038e9072	0	0	2026-11-12 19:49:30.691896	1	29	460	{"entry_id":"231","language_id":"2","value":"${label} is mandatory."}
1131	2ffea38e-34de-4f0d-8975-9643b42ad5b8	0	0	2026-11-12 19:49:30.701585	1	29	461	{"entry_id":"231","language_id":"1","value":"${label} \\u00E9 obrigat\\u00E1rio."}
1132	b091cc99-a1b1-4b40-b535-4d245d1a8cbe	0	0	2026-11-12 19:49:30.709379	1	29	462	{"entry_id":"232","language_id":"2","value":"Language successfully saved."}
1133	7a5da500-0a11-4396-a637-97138bb20013	0	0	2026-11-12 19:49:30.722148	1	29	463	{"entry_id":"232","language_id":"1","value":"Idioma salvo com sucesso."}
1134	e7e3103e-fd83-4e56-b8e8-b9544658f1ad	0	0	2026-11-12 19:49:30.732315	1	29	464	{"entry_id":"233","language_id":"2","value":"Failed to save language."}
1135	af08a050-31a3-4f66-9b67-82e111cd1b88	0	0	2026-11-12 19:49:30.744145	1	29	465	{"entry_id":"233","language_id":"1","value":"Falha ao guardar idioma."}
1136	d8fc9888-ab48-464e-be54-5233c5b49c9b	0	0	2026-11-12 19:49:30.753334	1	29	466	{"entry_id":"235","language_id":"2","value":"New Language"}
1137	49a2ff94-cf2f-4a07-8d39-c872b847e7b3	0	0	2026-11-12 19:49:30.76542	1	29	467	{"entry_id":"235","language_id":"1","value":"Novo Idioma"}
1138	34e49585-ee3b-4117-84c8-e0598270896a	0	0	2026-11-12 19:49:30.777074	1	29	468	{"entry_id":"236","language_id":"2","value":"Edit Language"}
1139	341ae635-9833-4c95-be01-2979e4b926e5	0	0	2026-11-12 19:49:30.786137	1	29	469	{"entry_id":"209","language_id":"2","value":"Description"}
1140	ebb934c9-deba-4171-b245-39f544c7c7cf	0	0	2026-11-12 19:49:30.793659	1	29	470	{"entry_id":"213","language_id":"1","value":"A\\u00E7\\u00F5es"}
1141	00e08de5-0d22-4f58-91b0-14b068fee81c	0	0	2026-11-12 19:49:30.807551	1	29	471	{"entry_id":"216","language_id":"1","value":"Falha ao carregar idiomas."}
1142	8b1076cf-cd2d-490b-89c6-81b76f9c9a4c	0	0	2026-11-12 19:49:30.818053	1	29	472	{"entry_id":"220","language_id":"1","value":"Falha ao desactivar idioma."}
1143	851ec6d8-bc8d-4858-be76-2cb687c42c44	0	0	2026-11-12 19:49:30.830885	1	29	473	{"entry_id":"224","language_id":"2","value":"Language activated successfully."}
1144	6edc27d3-1ca8-41c7-9f1e-8a2b72bdb79a	0	0	2026-11-12 19:49:30.844219	1	29	474	{"entry_id":"227","language_id":"2","value":"Code"}
1145	71d378ec-5dc6-4c86-a323-ee83179d4324	0	0	2026-11-12 19:49:30.85579	1	29	475	{"entry_id":"236","language_id":"1","value":"Editar Idioma"}
1146	d0758669-f219-4491-b03b-7789a61df337	0	0	2026-11-12 19:49:30.864359	1	29	476	{"entry_id":"237","language_id":"2","value":"Language successfully edited."}
1147	7e913298-4e5e-4edb-b2ca-b4bb83c7f685	0	0	2026-11-12 19:49:30.879146	1	29	477	{"entry_id":"237","language_id":"1","value":"Idioma editado com sucesso."}
1148	7054d84e-6010-4fb8-a11c-320b83774d7a	0	0	2026-11-12 19:49:30.888547	1	29	478	{"entry_id":"238","language_id":"2","value":"Failed to edit language."}
1149	47beff13-e257-43f4-9e49-c7486d0476c7	0	0	2026-11-12 19:49:30.901133	1	29	479	{"entry_id":"238","language_id":"1","value":"Falha ao editar idioma."}
1150	dcf72312-f8d2-45ac-9660-34604efd590a	0	0	2026-11-12 19:49:30.909424	1	29	480	{"entry_id":"109","language_id":"2","value":"Language deactivated successfully."}
1151	55344525-f55a-475f-832d-34f686be27f2	0	0	2026-11-12 19:49:30.923281	1	29	481	{"entry_id":"221","language_id":"2","value":"Language successfully updated."}
1152	51d4e5f3-e4fa-42f1-9b6d-42bc8ce12e6f	0	0	2026-11-12 19:49:30.934626	1	29	482	{"entry_id":"221","language_id":"1","value":"Idioma atualizado com sucesso."}
1153	59043bac-6b90-4285-9bda-a858941131f5	0	0	2026-11-12 19:49:30.945445	1	29	483	{"entry_id":"239","language_id":"1","value":"Idioma"}
1154	6f85e83a-ce7d-48b7-878d-81072b792ada	0	0	2026-11-12 19:49:30.960693	1	29	484	{"entry_id":"239","language_id":"2","value":"Language"}
1155	664e4077-9d2d-4a64-85bf-2d82dbb4ab81	0	0	2026-11-12 19:49:30.973727	1	29	485	{"entry_id":"240","language_id":"1","value":"Par\\u00E2metro"}
1156	9567c158-60ab-4d5e-bd4f-59667eb235be	0	0	2026-11-12 19:49:30.98386	1	29	486	{"entry_id":"240","language_id":"2","value":"Parameter"}
1157	e589bdb0-5e83-429d-9e4d-5ffdb3062ce6	0	0	2026-11-12 19:49:30.997533	1	29	487	{"entry_id":"241","language_id":"1","value":"Valor"}
1158	1cab68eb-0471-46f1-88a4-bbb53c0fe1fa	0	0	2026-11-12 19:49:31.006585	1	29	488	{"entry_id":"241","language_id":"2","value":"Value"}
1159	b8d7be93-afbd-45d6-9a8e-0d9af6a31c0f	0	0	2026-11-12 19:49:31.017382	1	29	489	{"entry_id":"242","language_id":"1","value":"A\\u00E7\\u00F5es"}
1160	1313637f-e52b-4d3b-8225-8a7eb6671b29	0	0	2026-11-12 19:49:31.023911	1	29	490	{"entry_id":"242","language_id":"2","value":"Actions"}
1161	9aa6cbfc-7991-4402-b74c-677fae0c6a15	0	0	2026-11-12 19:49:31.033676	1	29	491	{"entry_id":"243","language_id":"1","value":"Configura\\u00E7\\u00F5es"}
1162	18df905b-bc50-416a-9cda-d3fe90f3c22b	0	0	2026-11-12 19:49:31.043192	1	29	492	{"entry_id":"243","language_id":"2","value":"Configurations"}
1163	af94e374-0e6d-4248-af81-17ff4ab89f7f	0	0	2026-11-12 19:49:31.053626	1	29	493	{"entry_id":"244","language_id":"1","value":"Nova"}
1164	f374234b-4182-4101-95f1-2416a48d27c0	0	0	2026-11-12 19:49:31.064113	1	29	494	{"entry_id":"244","language_id":"2","value":"New"}
1165	d1dee6ee-2f10-49f7-a478-500aa78c12a5	0	0	2026-11-12 19:49:31.073708	1	29	495	{"entry_id":"234","language_id":"1","value":"Falha ao carregar configura\\u00E7\\u00F5es."}
1166	43999489-be78-4869-901b-1cd010440560	0	0	2026-11-12 19:49:31.085226	1	29	496	{"entry_id":"234","language_id":"2","value":"Failed to load configurations."}
1167	131b119d-de45-4c8d-b0fa-5d3e31721a98	0	0	2026-11-12 19:49:31.092748	1	29	497	{"entry_id":"254","language_id":"1","value":"Editar Configura\\u00E7\\u00E3o"}
1168	db5ec2a1-775c-49f8-9135-7a395e4042c8	0	0	2026-11-12 19:49:31.1048	1	29	498	{"entry_id":"254","language_id":"2","value":"Edit Configuration"}
1169	8d70542d-10db-47c1-b659-99786e81c895	0	0	2026-11-12 19:49:31.112961	1	29	499	{"entry_id":"245","language_id":"1","value":"Par\\u00E2metro"}
1170	94b71ad9-adec-48c5-bff7-862974e83175	0	0	2026-11-12 19:49:31.126178	1	29	500	{"entry_id":"245","language_id":"2","value":"Parameter"}
1171	f7e0c1bb-2edc-432e-8090-55149c7b782b	0	0	2026-11-12 19:49:31.136579	1	29	501	{"entry_id":"246","language_id":"1","value":"Idioma"}
1172	1b5eb92a-99a7-42a1-934d-b8faa2896f31	0	0	2026-11-12 19:49:31.144342	1	29	502	{"entry_id":"246","language_id":"2","value":"language"}
1173	1a3971da-6985-44b0-8a8a-486fb2f0e012	0	0	2026-11-12 19:49:31.151712	1	29	503	{"entry_id":"247","language_id":"1","value":"Valor"}
1174	29bfeb59-0797-49e6-8311-bd8802eea328	0	0	2026-11-12 19:49:31.158486	1	29	504	{"entry_id":"247","language_id":"2","value":"Value"}
1175	beb7d0fd-4659-479e-a5c1-c7a16c521557	0	0	2026-11-12 19:49:31.168098	1	29	505	{"entry_id":"248","language_id":"1","value":"Guardar"}
1176	d5cc94db-52d0-4f50-83d0-252dbd194f43	0	0	2026-11-12 19:49:31.175474	1	29	506	{"entry_id":"335","language_id":"1","value":"Falha ao carregar idiomas."}
1177	bb293b30-625e-47c4-a567-b0659a57b408	0	0	2026-11-12 19:49:31.183058	1	29	507	{"entry_id":"248","language_id":"2","value":"Save"}
1178	907578de-32e1-4bf8-a8f4-0211d3f5eeaf	0	0	2026-11-12 19:49:31.189637	1	29	508	{"entry_id":"249","language_id":"1","value":"Cancelar"}
1179	07055b4c-978d-4605-a587-d0dfcb7ca750	0	0	2026-11-12 19:49:31.200952	1	29	509	{"entry_id":"249","language_id":"2","value":"Cancel"}
1180	e7f99271-b686-4650-a379-2d9abb94434f	0	0	2026-11-12 19:49:31.210738	1	29	510	{"entry_id":"250","language_id":"1","value":"${label} \\u00E9 obrigat\\u00E1rio."}
1181	e0e19ea5-2c1b-4b31-8a0d-e615742c30a7	0	0	2026-11-12 19:49:31.223679	1	29	511	{"entry_id":"250","language_id":"2","value":"${label} is mandatory."}
1182	f7ab9adc-e3d4-4464-81c5-28c0756afcfb	0	0	2026-11-12 19:49:31.232847	1	29	512	{"entry_id":"255","language_id":"1","value":"Configura\\u00E7\\u00E3o registada com sucesso."}
1183	8a3bb7a4-6114-46d1-9ea7-3b30f678357d	0	0	2026-11-12 19:49:31.245176	1	29	513	{"entry_id":"255","language_id":"2","value":"Configuration successfully registered."}
1184	f116cffd-9f9d-438c-97b2-0c2751f58de4	0	0	2026-11-12 19:49:31.255545	1	29	514	{"entry_id":"256","language_id":"1","value":"Falha ao registar configura\\u00E7\\u00E3o."}
1185	a530d967-4bd3-4f2e-8aac-64a4e98e4da7	0	0	2026-11-12 19:49:31.265434	1	29	515	{"entry_id":"256","language_id":"2","value":"Failed to register configuration."}
1186	f4d86d65-7b2b-4dac-bdf2-dfd7ee1cd2d1	0	0	2026-11-12 19:49:31.272553	1	29	516	{"entry_id":"253","language_id":"1","value":"Nova Configura\\u00E7\\u00E3o"}
1187	7d58a067-82b1-4449-9005-3cf3e9693596	0	0	2026-11-12 19:49:31.28463	1	29	517	{"entry_id":"253","language_id":"2","value":"New Configuration"}
1188	9c124f28-7093-469a-bc9c-7bd9413ee20f	0	0	2026-11-12 19:49:31.295028	1	29	518	{"entry_id":"516","language_id":"1","value":"P\\u00E1gina apagada com sucesso."}
1189	0a2058e4-2b0a-465d-b3ac-6c99b921397a	0	0	2026-11-12 19:49:31.306099	1	29	519	{"entry_id":"251","language_id":"1","value":"Configura\\u00E7\\u00E3o editada com sucesso."}
1190	e7a105f8-c70f-4598-9d64-aa831a490d67	0	0	2026-11-12 19:49:31.317887	1	29	520	{"entry_id":"251","language_id":"2","value":"Configuration successfully edited."}
1191	ca0f7ffe-aa99-417b-ae48-0e9342ce77c4	0	0	2026-11-12 19:49:31.329213	1	29	521	{"entry_id":"252","language_id":"1","value":"Falha ao editar configura\\u00E7\\u00E3o."}
1192	dd3792b1-f92d-43ca-b518-763c7da5a6d6	0	0	2026-11-12 19:49:31.340751	1	29	522	{"entry_id":"252","language_id":"2","value":"Failed to edit configuration."}
1193	21abeafc-5315-431b-aaed-e2ec8c3f740b	0	0	2026-11-12 19:49:31.349083	1	29	523	{"entry_id":"257","language_id":"1","value":"Idioma"}
1194	8c694b1d-1a4e-4b56-b44a-dec155980c80	0	0	2026-11-12 19:49:31.364217	1	29	524	{"entry_id":"257","language_id":"2","value":"Language"}
1195	490408f9-578f-4dfc-89ce-1101cbb1ed2c	0	0	2026-11-12 19:49:31.377386	1	29	525	{"entry_id":"258","language_id":"1","value":"Chave"}
1196	883fb252-4f71-4b3d-ad2d-9f96cacce783	0	0	2026-11-12 19:49:31.388389	1	29	526	{"entry_id":"259","language_id":"1","value":"Valor"}
1197	d9fa6b4e-c178-4484-9e15-49e80689da9e	0	0	2026-11-12 19:49:31.393444	1	29	527	{"entry_id":"259","language_id":"2","value":"Value"}
1198	47501821-5d00-493b-9993-c302d3ca35de	0	0	2026-11-12 19:49:31.401885	1	29	528	{"entry_id":"260","language_id":"1","value":"A\\u00E7\\u00F5es"}
1199	665bb5ef-b335-4d65-bb92-2ee3d8cfe516	0	0	2026-11-12 19:49:31.412602	1	29	529	{"entry_id":"328","language_id":"2","value":"Item content updated!"}
1200	440adf7e-d76a-4acf-b8d1-0d67ce7c1736	0	0	2026-11-12 19:49:31.422867	1	29	530	{"entry_id":"285","language_id":"1","value":"Falha ao editar organiza\\u00E7\\u00E3o."}
1201	89487f1f-c6f2-4b81-b1be-b57c5069afd2	0	0	2026-11-12 19:49:31.433363	1	29	531	{"entry_id":"260","language_id":"2","value":"Actions"}
1202	8d2cfe9b-51e0-4229-bfbb-ae5c7e0bcbf9	0	0	2026-11-12 19:49:31.442741	1	29	532	{"entry_id":"261","language_id":"1","value":"Tradu\\u00E7\\u00F5es"}
1203	a5a57661-947f-48c9-a569-68430d32750a	0	0	2026-11-12 19:49:31.451656	1	29	533	{"entry_id":"261","language_id":"2","value":"Translations"}
1204	e677d0d3-ec13-46dd-9176-361b2ee6b76c	0	0	2026-11-12 19:49:31.457586	1	29	534	{"entry_id":"262","language_id":"1","value":"Nova"}
1205	e4d95b11-2fc2-450d-bb27-f74e88982e7f	0	0	2026-11-12 19:49:31.465619	1	29	535	{"entry_id":"262","language_id":"2","value":"New"}
1206	548ac695-3166-46ed-beb1-96af2c3f1015	0	0	2026-11-12 19:49:31.476523	1	29	536	{"entry_id":"263","language_id":"1","value":"Falha ao carregar tradu\\u00E7\\u00F5es."}
1207	d70262f1-c889-4e6d-bfd6-b7f67a20581a	0	0	2026-11-12 19:49:31.48555	1	29	537	{"entry_id":"263","language_id":"2","value":"Failed to load translations."}
1208	f0430e0d-d3b7-4ba7-883b-6ae72f08a34e	0	0	2026-11-12 19:49:31.497603	1	29	538	{"entry_id":"258","language_id":"2","value":"Entry"}
1209	8bc1fb8c-cec2-4811-a84e-dd7baf27e896	0	0	2026-11-12 19:49:31.508002	1	29	539	{"entry_id":"274","language_id":"2","value":"Language"}
1210	773c1041-f54d-426e-9b95-37cc05c68786	0	0	2026-11-12 19:49:31.517897	1	29	540	{"entry_id":"275","language_id":"1","value":"Chave"}
1211	dfc5be5a-ea79-4d8e-8169-631e092dfa77	0	0	2026-11-12 19:49:31.525007	1	29	541	{"entry_id":"275","language_id":"2","value":"Entry"}
1212	c43166bd-1897-4ac9-84ef-3574879bcb50	0	0	2026-11-12 19:49:31.536398	1	29	542	{"entry_id":"264","language_id":"1","value":"Valor"}
1213	d52912c1-c3f7-49e7-ac6b-4b80813e14c8	0	0	2026-11-12 19:49:31.545983	1	29	543	{"entry_id":"264","language_id":"2","value":"Value"}
1214	3c7de980-a6ee-4c1f-b57b-3e6e54f29090	0	0	2026-11-12 19:49:31.559123	1	29	544	{"entry_id":"265","language_id":"1","value":"Guardar"}
1215	7afacff3-3fae-40ee-96e9-898fb9a60c1d	0	0	2026-11-12 19:49:31.570629	1	29	545	{"entry_id":"265","language_id":"2","value":"Save"}
1216	b77547fc-fc2b-4a27-8870-a041d93591c9	0	0	2026-11-12 19:49:31.583087	1	29	546	{"entry_id":"266","language_id":"1","value":"Cancelar"}
1217	1d3c6736-f2ec-4402-b4e6-8245067d309a	0	0	2026-11-12 19:49:31.595577	1	29	547	{"entry_id":"266","language_id":"2","value":"Cancel"}
1218	40c957d1-f89f-440a-9663-affe2f778d91	0	0	2026-11-12 19:49:31.605403	1	29	548	{"entry_id":"267","language_id":"1","value":"${label} \\u00E9 obrigat\\u00F3rio."}
1219	36e1afbb-f625-417a-bb0c-0932c3f97373	0	0	2026-11-12 19:49:31.61489	1	29	549	{"entry_id":"267","language_id":"2","value":"${label} is mandatory."}
1220	381a10c6-c27f-4873-9405-851a9855910c	0	0	2026-11-12 19:49:31.627252	1	29	550	{"entry_id":"268","language_id":"1","value":"Tradu\\u00E7\\u00E3o registado com sucesso."}
1221	8b2b8625-6fd1-4951-bcec-6beb1edb0471	0	0	2026-11-12 19:49:31.636136	1	29	551	{"entry_id":"268","language_id":"2","value":"Translation successfully registered."}
1222	4c79deab-7ad4-4d1d-85a9-593edbf90a70	0	0	2026-11-12 19:49:31.648538	1	29	552	{"entry_id":"269","language_id":"2","value":"Failed to register translation."}
1223	af151d2c-ab7f-47b9-a243-2a2a30cf8569	0	0	2026-11-12 19:49:31.657196	1	29	553	{"entry_id":"270","language_id":"1","value":"Tradu\\u00E7\\u00E3o editado com sucesso."}
1224	84e56052-14d3-4baf-90bc-8a48ed7af9f4	0	0	2026-11-12 19:49:31.668951	1	29	554	{"entry_id":"270","language_id":"2","value":"Translation successfully edited."}
1225	4ee17699-64ee-4765-87fa-5885abad49de	0	0	2026-11-12 19:49:31.67894	1	29	555	{"entry_id":"271","language_id":"1","value":"Falha ao editar tradu\\u00E7\\u00E3o."}
1226	013c908f-947f-4720-86cb-7f7facdbba89	0	0	2026-11-12 19:49:31.692699	1	29	556	{"entry_id":"271","language_id":"2","value":"Failed to edit translation."}
1227	d44651c4-14d2-455e-8879-5028dd8f8c75	0	0	2026-11-12 19:49:31.702501	1	29	557	{"entry_id":"272","language_id":"1","value":"Novo Tradu\\u00E7\\u00E3o"}
1228	ce8536d5-bcf1-4738-9331-4a03d14bbd13	0	0	2026-11-12 19:49:31.717022	1	29	558	{"entry_id":"272","language_id":"2","value":"New Translation"}
1229	a4e2651e-e1fd-4c77-a3e0-605f22aa207b	0	0	2026-11-12 19:49:31.725917	1	29	559	{"entry_id":"273","language_id":"1","value":"Editar Tradu\\u00E7\\u00E3o"}
1230	4d22c349-348a-42d6-84a3-940499f212d0	0	0	2026-11-12 19:49:31.738441	1	29	560	{"entry_id":"273","language_id":"2","value":"Edit Translation"}
1231	f4e50001-eebc-4135-873b-ded81e53f8ce	0	0	2026-11-12 19:49:31.747535	1	29	561	{"entry_id":"276","language_id":"1","value":"Organiza\\u00E7\\u00F5es"}
1232	9e9779ca-c844-42bd-9d38-6e8a11dbeeee	0	0	2026-11-12 19:49:31.763051	1	29	562	{"entry_id":"276","language_id":"2","value":"Organizations"}
1233	fa02b75b-b5dc-4d39-ba2f-09bba8c79e9c	0	0	2026-11-12 19:49:31.775098	1	29	563	{"entry_id":"277","language_id":"1","value":"Nova"}
1234	2a577d78-124b-4955-9bc9-7ae5b42f4e4a	0	0	2026-11-12 19:49:31.786411	1	29	564	{"entry_id":"277","language_id":"2","value":"New"}
1235	680b2b2f-a915-4bfe-bcfb-662553abc01e	0	0	2026-11-12 19:49:31.795835	1	29	565	{"entry_id":"278","language_id":"1","value":"Organiza\\u00E7\\u00F5es"}
1236	0128ab20-edc9-453c-ba90-a2fe8eb9d084	0	0	2026-11-12 19:49:31.809237	1	29	566	{"entry_id":"278","language_id":"2","value":"Organizations"}
1237	c7aa0bfe-83fd-40c9-8677-88de288715be	0	0	2026-11-12 19:49:31.819135	1	29	567	{"entry_id":"279","language_id":"1","value":"Activo"}
1238	fad3409b-8f83-445d-9689-73c0ab732d47	0	0	2026-11-12 19:49:31.830487	1	29	568	{"entry_id":"279","language_id":"2","value":"Active"}
1239	333032f8-03be-4f2f-a7b2-561d90aa4e37	0	0	2026-11-12 19:49:31.842347	1	29	569	{"entry_id":"283","language_id":"1","value":"Nome"}
1240	0b738c09-429c-44d7-8cb4-55d60c460dac	0	0	2026-11-12 19:49:31.853283	1	29	570	{"entry_id":"283","language_id":"2","value":"Name"}
1241	26cf352d-c9ab-4acb-b7df-8e8fd9fa420b	0	0	2026-11-12 19:49:31.862231	1	29	571	{"entry_id":"282","language_id":"1","value":"C\\u00F3digo"}
1242	add3aa29-a590-4543-b132-9c7e0bbd49d4	0	0	2026-11-12 19:49:31.873709	1	29	572	{"entry_id":"282","language_id":"2","value":"Code"}
1243	647652c4-83d1-45cd-9afd-eade84d2ef05	0	0	2026-11-12 19:49:31.884881	1	29	573	{"entry_id":"280","language_id":"1","value":"A\\u00E7\\u00F5es"}
1244	d84edfab-412e-466c-8bcc-ad7289f20df5	0	0	2026-11-12 19:49:31.894389	1	29	574	{"entry_id":"280","language_id":"2","value":"Actions"}
1245	ea239ddf-ac58-4fd9-ad30-68d9d3c72570	0	0	2026-11-12 19:49:31.905469	1	29	575	{"entry_id":"281","language_id":"1","value":"Pai"}
1246	5c1ef3c2-a022-4fa4-a58f-f70878cf5729	0	0	2026-11-12 19:49:31.913922	1	29	576	{"entry_id":"281","language_id":"2","value":"Parent"}
1247	d5ca3bcd-88db-432b-b0f6-ea5442e86207	0	0	2026-11-12 19:49:31.925136	1	29	577	{"entry_id":"269","language_id":"1","value":"Falha ao registar tradu\\u00E7\\u00E3o."}
1248	513545a0-6ade-4467-954e-14be58411921	0	0	2026-11-12 19:49:31.936057	1	29	578	{"entry_id":"284","language_id":"1","value":"Organiza\\u00E7\\u00E3o editada com sucesso."}
1249	79ed89ac-1f1d-4707-9f12-cc8984af6b24	0	0	2026-11-12 19:49:31.945187	1	29	579	{"entry_id":"284","language_id":"2","value":"Organization successfully edited."}
1250	7bc7ba10-16f9-4ed9-89c8-a01584df8f71	0	0	2026-11-12 19:49:31.95879	1	29	580	{"entry_id":"285","language_id":"2","value":"Failed to edit organization."}
1251	76148dbb-ba9d-484e-895e-5956d2a55c89	0	0	2026-11-12 19:49:31.969572	1	29	581	{"entry_id":"287","language_id":"1","value":"Falha ao registar organiza\\u00E7\\u00E3o."}
1252	dcdc069e-c289-40ac-81ce-2306b8e7c335	0	0	2026-11-12 19:49:31.978798	1	29	582	{"entry_id":"336","language_id":"2","value":"Failed to load versions."}
1253	50245d50-426f-4314-b7f4-f0b8816638cf	0	0	2026-11-12 19:49:31.990627	1	29	583	{"entry_id":"287","language_id":"2","value":"Failed to register organization."}
1254	9b26fa8c-7181-4c54-963d-ac59311da73b	0	0	2026-11-12 19:49:32.002544	1	29	584	{"entry_id":"286","language_id":"1","value":"Organiza\\u00E7\\u00E3o registada com sucesso."}
1255	9cdec780-8293-4563-90e5-c49c454fd93e	0	0	2026-11-12 19:49:32.01201	1	29	585	{"entry_id":"286","language_id":"2","value":"Organization successfully registered."}
1256	9ae1cf57-354e-4ea3-ba34-fefa875d8abf	0	0	2026-11-12 19:49:32.022658	1	29	586	{"entry_id":"288","language_id":"1","value":"Nova Organiza\\u00E7\\u00E3o"}
1257	a78189fc-081e-4079-81ad-c337d937f22c	0	0	2026-11-12 19:49:32.030757	1	29	587	{"entry_id":"288","language_id":"2","value":"New Organization"}
1258	ea6f5770-d310-479a-9f7e-ed9f1e52499e	0	0	2026-11-12 19:49:32.043712	1	29	588	{"entry_id":"289","language_id":"1","value":"Editar Organiza\\u00E7\\u00E3o"}
1259	d1e12ad0-61ae-41f5-bcd9-3dfc7ebbae42	0	0	2026-11-12 19:49:32.056862	1	29	589	{"entry_id":"289","language_id":"2","value":"Edit Organization"}
1260	2a061bc8-6f99-4616-8aa7-242a40dbd9b2	0	0	2026-11-12 19:49:32.066516	1	29	590	{"entry_id":"294","language_id":"1","value":"Cancelar"}
1261	6709fd8f-eac7-41ed-a18b-8a5624130f51	0	0	2026-11-12 19:49:32.077158	1	29	591	{"entry_id":"294","language_id":"2","value":"Cancel"}
1262	8ba356ce-d014-44d5-aeed-bddd8b698c8c	0	0	2026-11-12 19:49:32.08969	1	29	592	{"entry_id":"295","language_id":"2","value":"Save"}
1263	03eaec36-1ce8-4199-b7b5-c5197ebc8164	0	0	2026-11-12 19:49:32.09994	1	29	593	{"entry_id":"293","language_id":"1","value":"${label} \\u00E9 obrigat\\u00F3rio."}
1264	2300e7e2-6a48-495a-af1d-a6c8b5e813a0	0	0	2026-11-12 19:49:32.111194	1	29	594	{"entry_id":"293","language_id":"2","value":"${label} is mandatory."}
1265	e2bf6f05-f8e0-420d-b7e2-f6c198018c67	0	0	2026-11-12 19:49:32.125415	1	29	595	{"entry_id":"296","language_id":"1","value":"Activo"}
1266	cbb81c30-4601-4d4b-ba74-88227b654333	0	0	2026-11-12 19:49:32.137152	1	29	596	{"entry_id":"296","language_id":"2","value":"Active"}
1267	fef97270-bdaf-4db0-89ba-96147bb905e1	0	0	2026-11-12 19:49:32.14798	1	29	597	{"entry_id":"292","language_id":"1","value":"Nome"}
1268	f287ed1e-58c6-4c41-a9ed-62a5a73f8469	0	0	2026-11-12 19:49:32.15645	1	29	598	{"entry_id":"292","language_id":"2","value":"Name"}
1269	66ff3f74-cbfc-4e55-a315-1f38bd3a64bb	0	0	2026-11-12 19:49:32.169266	1	29	599	{"entry_id":"320","language_id":"2","value":"Close"}
1270	ba6038d8-d68c-4ab9-99f2-ccda3d377e1f	0	0	2026-11-12 19:49:32.17813	1	29	600	{"entry_id":"321","language_id":"2","value":"Save"}
1271	955ef29f-8218-4c88-9479-01ede8da97c8	0	0	2026-11-12 19:49:32.190699	1	29	601	{"entry_id":"323","language_id":"2","value":"Active"}
1272	776b7eaa-9902-4c09-9ec1-5fee4ae1dc75	0	0	2026-11-12 19:49:32.201103	1	29	602	{"entry_id":"217","language_id":"1","value":"Utilizador"}
1273	b9347d17-97e3-4cc7-9eb7-3cee8a900ab3	0	0	2026-11-12 19:49:32.212515	1	29	603	{"entry_id":"217","language_id":"2","value":"User"}
1274	bb509060-60e3-4394-b321-a4b7c4afd344	0	0	2026-11-12 19:49:32.220618	1	29	604	{"entry_id":"328","language_id":"1","value":"Conte\\u00FAdo do item atualizado!"}
1275	4d1044a0-0adb-422c-9f7b-d48c15078e2f	0	0	2026-11-12 19:49:32.227629	1	29	605	{"entry_id":"327","language_id":"2","value":"Group"}
1276	2d9ff834-7d5e-4c66-9cb5-36dd04767a4b	0	0	2026-11-12 19:49:32.234979	1	29	606	{"entry_id":"290","language_id":"1","value":"C\\u00F3digo"}
1277	4aa30279-f26b-49f2-aefc-19c8399db080	0	0	2026-11-12 19:49:32.242824	1	29	607	{"entry_id":"290","language_id":"2","value":"Code"}
1278	592f1ce1-992e-4a49-89ae-faf7edc4ab33	0	0	2026-11-12 19:49:32.252817	1	29	608	{"entry_id":"321","language_id":"1","value":"Guardar"}
1279	9cc130dc-8a14-487f-a679-7c2d3183de40	0	0	2026-11-12 19:49:32.262851	1	29	609	{"entry_id":"291","language_id":"2","value":"Parent"}
1280	03f87d68-ba83-491f-a94c-91a275d1dca3	0	0	2026-11-12 19:49:32.272028	1	29	610	{"entry_id":"325","language_id":"1","value":"Organiza\\u00E7\\u00E3o"}
1281	509af650-f128-4445-b5bf-93a86f52f87d	0	0	2026-11-12 19:49:32.282058	1	29	611	{"entry_id":"325","language_id":"2","value":"Organization"}
1282	f27d593b-de41-4ae0-a235-76be8090f7b1	0	0	2026-11-12 19:49:32.291492	1	29	612	{"entry_id":"324","language_id":"1","value":"${label} \\u00E9 obrigat\\u00F3rio."}
1283	54a3e91c-518b-455d-beac-4c1908c66f2e	0	0	2026-11-12 19:49:32.303166	1	29	613	{"entry_id":"324","language_id":"2","value":"${label} is mandatory."}
1284	9dd8eaa8-265d-4751-8daf-5b832d69ece8	0	0	2026-11-12 19:49:32.312292	1	29	614	{"entry_id":"330","language_id":"2","value":"The user is already a member of the organization. You can manage your group in the same organization."}
1285	425423a1-4e01-44b6-bd08-96b85555c67a	0	0	2026-11-12 19:49:32.321839	1	29	615	{"entry_id":"330","language_id":"1","value":"O utilizador j\\u00E1 \\u00E9 membro da organiza\\u00E7\\u00E3o. Voc\\u00EA pode gerir o grupo dentro da mesma."}
1286	bb9d132a-7bf5-42c8-9120-e1629f3deea8	0	0	2026-11-12 19:49:32.328335	1	29	616	{"entry_id":"332","language_id":"1","value":"Uma organiza\\u00E7\\u00E3o n\\u00E3o pode ter como pai outra organiza\\u00E7\\u00E3o que est\\u00E1 abaixo da sua hierarquia."}
1287	1dc6fd81-e1e6-417a-9977-59f3a3cbd449	0	0	2026-11-12 19:49:32.338953	1	29	617	{"entry_id":"291","language_id":"1","value":"Pai"}
1288	8d74ead1-d4cf-4689-ae72-d8e9c5d5b6e6	0	0	2026-11-12 19:49:32.346812	1	29	618	{"entry_id":"299","language_id":"1","value":"Falha ao activar organiza\\u00E7\\u00E3o."}
1289	5f52d515-09d5-49bd-97c2-ea366d4225de	0	0	2026-11-12 19:49:32.35763	1	29	619	{"entry_id":"323","language_id":"1","value":"Activo"}
1290	c57fff88-c508-46d3-a0d1-ed0dc2c14766	0	0	2026-11-12 19:49:32.366689	1	29	620	{"entry_id":"299","language_id":"2","value":"Failed to activate organization."}
1291	84978cf1-9426-430b-aaf8-c61495de8ff2	0	0	2026-11-12 19:49:32.377703	1	29	621	{"entry_id":"298","language_id":"1","value":"Organiza\\u00E7\\u00E3o activada com sucesso."}
1292	f78b8b51-80a5-4248-a178-1fd30fda8160	0	0	2026-11-12 19:49:32.388258	1	29	622	{"entry_id":"327","language_id":"1","value":"Grupo"}
1293	c100c338-acaa-401c-8ee4-766f492fa41c	0	0	2026-11-12 19:49:32.394416	1	29	623	{"entry_id":"298","language_id":"2","value":"Organization activated successfully."}
1294	ea182efb-1556-42ad-8912-bc70d5046c4b	0	0	2026-11-12 19:49:32.405497	1	29	624	{"entry_id":"309","language_id":"2","value":"Active"}
1295	df46bd7a-b44a-4502-b0ab-0d908af15288	0	0	2026-11-12 19:49:32.414511	1	29	625	{"entry_id":"300","language_id":"1","value":"Falha ao desactivar organiza\\u00E7\\u00E3o."}
1296	bcf4fd75-18da-4fa9-8b27-15594353ab62	0	0	2026-11-12 19:49:32.427137	1	29	626	{"entry_id":"300","language_id":"2","value":"Failed to deactivate organization."}
1297	b7416f6c-f574-4b9d-8c14-fb19cac40df3	0	0	2026-11-12 19:49:32.43902	1	29	627	{"entry_id":"331","language_id":"1","value":"C\\u00F3digo j\\u00E1 em uso por outra organiza\\u00E7\\u00E3o."}
1298	f959e8f8-812d-4714-8c34-9a22da93e3fd	0	0	2026-11-12 19:49:32.448574	1	29	628	{"entry_id":"297","language_id":"1","value":"Organiza\\u00E7\\u00E3o desactivada com sucesso."}
1299	50c5b75d-c2d6-4fbe-860e-96f3156b401d	0	0	2026-11-12 19:49:32.461926	1	29	629	{"entry_id":"297","language_id":"2","value":"Organization deactivated successfully."}
1300	eedc7ddf-8610-43d1-a9a3-926083bcdbea	0	0	2026-11-12 19:49:32.469683	1	29	630	{"entry_id":"331","language_id":"2","value":"The code is already in use by another organization."}
1301	6b73a05e-d661-464d-b620-7971a70f8e9b	0	0	2026-11-12 19:49:32.480661	1	29	631	{"entry_id":"301","language_id":"1","value":"Membros"}
1302	0ef911de-aa99-43df-b4c6-e4256dd4389a	0	0	2026-11-12 19:49:32.491192	1	29	632	{"entry_id":"301","language_id":"2","value":"Members"}
1303	1a7ba6cc-3c1d-49e3-af1a-15cdeaa32ef9	0	0	2026-11-12 19:49:32.503235	1	29	633	{"entry_id":"302","language_id":"1","value":"Membros"}
1304	9acd133a-33d8-4cc6-aae4-48bcbdbb7156	0	0	2026-11-12 19:49:32.513005	1	29	634	{"entry_id":"332","language_id":"2","value":"An organization cannot have as parent an organization below its hierarchy"}
1305	f8381579-1088-42a9-b957-5c3f4b61ff54	0	0	2026-11-12 19:49:32.526771	1	29	635	{"entry_id":"302","language_id":"2","value":"Members"}
1306	243ba350-9264-464f-b1d9-5eb5eff267de	0	0	2026-11-12 19:49:32.538822	1	29	636	{"entry_id":"303","language_id":"1","value":"Nova"}
1307	9e00d510-f4d1-4baa-bf15-fc03104377a8	0	0	2026-11-12 19:49:32.549176	1	29	637	{"entry_id":"303","language_id":"2","value":"New"}
1308	6e0eaa8e-ae1a-4ab0-8919-6e93e6d1b92b	0	0	2026-11-12 19:49:32.559517	1	29	638	{"entry_id":"305","language_id":"1","value":"Membro activado com sucesso."}
1309	14162cc9-9bb8-4306-bf09-afd55123395e	0	0	2026-11-12 19:49:32.567521	1	29	639	{"entry_id":"305","language_id":"2","value":"Member activated successfully."}
1310	fbbe0d07-0b6d-4d33-94a4-851f67c61874	0	0	2026-11-12 19:49:32.575944	1	29	640	{"entry_id":"304","language_id":"1","value":"Membro desactivado com sucesso."}
1311	b2077271-a609-40df-a538-dbc1f516041c	0	0	2026-11-12 19:49:32.588236	1	29	641	{"entry_id":"304","language_id":"2","value":"Member deactivated successfully."}
1312	2ad7eb8b-2b76-4998-bd8e-e2ba27f530c2	0	0	2026-11-12 19:49:32.599973	1	29	642	{"entry_id":"306","language_id":"1","value":"Falha ao desactivar membro."}
1313	93780759-0086-40bc-98cb-ad95e6c0e034	0	0	2026-11-12 19:49:32.611216	1	29	643	{"entry_id":"306","language_id":"2","value":"Failed to deactivate member."}
1314	3efaa57e-ef66-4e42-bd59-97a967011ff9	0	0	2026-11-12 19:49:32.625463	1	29	644	{"entry_id":"307","language_id":"1","value":"Falha ao activar membro."}
1315	bb451765-0d34-44fe-a358-62d287e1fbac	0	0	2026-11-12 19:49:32.634888	1	29	645	{"entry_id":"307","language_id":"2","value":"Failed to activate member."}
1316	ea054645-acb0-4732-af08-7b580cd11750	0	0	2026-11-12 19:49:32.647223	1	29	646	{"entry_id":"308","language_id":"1","value":"Falha ao carregar membros."}
1317	18a44d05-66eb-4619-b5c1-faab90e50bb0	0	0	2026-11-12 19:49:32.654674	1	29	647	{"entry_id":"310","language_id":"1","value":"Utilizador"}
1318	32aaa6b0-b1a6-4dbc-a1e5-b1f08a4921c0	0	0	2026-11-12 19:49:32.662174	1	29	648	{"entry_id":"310","language_id":"2","value":"User"}
1319	59d56324-9ae4-4b15-80da-4676be42ff6f	0	0	2026-11-12 19:49:32.673044	1	29	649	{"entry_id":"336","language_id":"1","value":"Falha ao carregar vers\\u00F5es."}
1320	4b32ad15-0ec6-4ec0-b656-8e0014c0c5ba	0	0	2026-11-12 19:49:32.683686	1	29	650	{"entry_id":"311","language_id":"1","value":"Organiza\\u00E7\\u00E3o"}
1321	b6f2ad29-e0b2-4d25-bca0-add0470b7f10	0	0	2026-11-12 19:49:32.695236	1	29	651	{"entry_id":"337","language_id":"2","value":"Page cloned successfully."}
1322	4b549a1d-14bf-4988-9c49-fcdf86a9c7d8	0	0	2026-11-12 19:49:32.707414	1	29	652	{"entry_id":"311","language_id":"2","value":"Organization"}
1323	98c04716-04e4-444d-a61b-65f3c88bbb8f	0	0	2026-11-12 19:49:32.717894	1	29	653	{"entry_id":"337","language_id":"1","value":"P\\u00E1gina clonada com sucesso."}
1324	ff6f7eaa-f1f4-44d8-a3d9-2c6e1d43a87f	0	0	2026-11-12 19:49:32.728764	1	29	654	{"entry_id":"312","language_id":"1","value":"Grupo"}
1325	4911ba85-2c81-434e-91ee-1d4b463dd58f	0	0	2026-11-12 19:49:32.739705	1	29	655	{"entry_id":"338","language_id":"2","value":"Failed to clone page."}
1326	f8e9456b-9008-4530-ac55-657251af4d80	0	0	2026-11-12 19:49:32.748606	1	29	656	{"entry_id":"312","language_id":"2","value":"Group"}
1327	709dd0d2-3605-47fb-b696-33813fc8bfc5	0	0	2026-11-12 19:49:32.756569	1	29	657	{"entry_id":"338","language_id":"1","value":"Falha ao clonar p\\u00E1gina."}
1328	e6d3d434-990f-4bac-89f4-ed9675400a29	0	0	2026-11-12 19:49:32.768186	1	29	658	{"entry_id":"309","language_id":"1","value":"Activo"}
1329	285670d2-271a-4b95-acb0-15d44d614b05	0	0	2026-11-12 19:49:32.776074	1	29	659	{"entry_id":"339","language_id":"2","value":"Clone Page"}
1330	d8a39098-ad64-4fa5-bbb3-f246f7963aa8	0	0	2026-11-12 19:49:32.790026	1	29	660	{"entry_id":"313","language_id":"1","value":"A\\u00E7\\u00F5es"}
1331	14fb663c-22fe-44ec-8b89-2fcb32ff9d12	0	0	2026-11-12 19:49:32.800999	1	29	661	{"entry_id":"339","language_id":"1","value":"Clonar P\\u00E1gina"}
1332	6348abf6-9d45-44b0-bbb3-f7958994d05f	0	0	2026-11-12 19:49:32.812521	1	29	662	{"entry_id":"313","language_id":"2","value":"Actions"}
1333	0911ff4c-c15e-4da9-84b8-5bebc996a7dc	0	0	2026-11-12 19:49:32.823135	1	29	663	{"entry_id":"340","language_id":"2","value":"Clone"}
1334	ca20e458-bb48-47ce-aadd-18cea2c04a11	0	0	2026-11-12 19:49:32.831229	1	29	664	{"entry_id":"516","language_id":"2","value":"Page deleted successfully."}
1335	9d342a1a-c947-4719-83de-c8f94ff1b5c4	0	0	2026-11-12 19:49:32.83899	1	29	665	{"entry_id":"314","language_id":"1","value":"Falha ao editar membro!"}
1336	4e2e4d32-577c-4f9d-b0da-f2f75d5938c3	0	0	2026-11-12 19:49:32.852361	1	29	666	{"entry_id":"340","language_id":"1","value":"Clonar"}
1337	8a0d2c66-a557-482c-a59f-64baaccfef89	0	0	2026-11-12 19:49:32.860459	1	29	667	{"entry_id":"314","language_id":"2","value":"Failed to edit member!"}
1338	755e2518-41e7-4eee-8934-7d0cd8722c94	0	0	2026-11-12 19:49:32.874374	1	29	668	{"entry_id":"341","language_id":"2","value":"Please enter the page title."}
1339	d377293f-15dc-4827-8c8a-675c6233a395	0	0	2026-11-12 19:49:32.884478	1	29	669	{"entry_id":"317","language_id":"1","value":"Membro editado com sucesso."}
1340	09a18f37-f114-4687-a05a-d2b1bd58ee7e	0	0	2026-11-12 19:49:32.897402	1	29	670	{"entry_id":"341","language_id":"1","value":"Por favor, insira o t\\u00EDtulo da p\\u00E1gina."}
1341	6f178cd8-00e7-451a-9dad-a63ab924b41f	0	0	2026-11-12 19:49:32.905456	1	29	671	{"entry_id":"317","language_id":"2","value":"Member successfully edited."}
1342	bf9c4dd1-20d3-49d4-8137-1fb1260e0ffa	0	0	2026-11-12 19:49:32.918148	1	29	672	{"entry_id":"342","language_id":"2","value":"Please enter the page link."}
1343	32008810-d80b-4958-a530-f2b31b2d1038	0	0	2026-11-12 19:49:32.92562	1	29	673	{"entry_id":"316","language_id":"1","value":"Falha ao registar membro."}
1344	d5f04714-453f-4972-80b7-7868810a068c	0	0	2026-11-12 19:49:32.937927	1	29	674	{"entry_id":"342","language_id":"1","value":"Por favor, insira o link da p\\u00E1gina."}
1345	374340fe-0fd5-4a45-94de-bae8fb76e594	0	0	2026-11-12 19:49:32.948427	1	29	675	{"entry_id":"316","language_id":"2","value":"Failed to register member."}
1346	6697ccb2-119d-4ed0-b5e3-a60be5e60e38	0	0	2026-11-12 19:49:32.962417	1	29	676	{"entry_id":"374","language_id":"2","value":"Title"}
1347	1f004d6d-c128-48e1-9266-ba00a35f3710	0	0	2026-11-12 19:49:32.973403	1	29	677	{"entry_id":"343","language_id":"2","value":"Language"}
1348	c7ce2a60-b1d1-4f30-bb85-8f5d220e5d76	0	0	2026-11-12 19:49:32.9848	1	29	678	{"entry_id":"374","language_id":"1","value":"T\\u00EDtulo"}
1349	92491f6c-ed98-4257-8296-02a789a40606	0	0	2026-11-12 19:49:32.993985	1	29	679	{"entry_id":"315","language_id":"1","value":"Membro editado com sucesso."}
1350	59792319-d9df-431e-a69f-c7bc4358e4ac	0	0	2026-11-12 19:49:33.008511	1	29	680	{"entry_id":"375","language_id":"2","value":"Edit Title"}
1351	822c2729-7955-4f3f-ac0c-b19330895537	0	0	2026-11-12 19:49:33.019293	1	29	681	{"entry_id":"343","language_id":"1","value":"Idioma"}
1352	552e990c-6b77-49b5-9819-f26645f3b563	0	0	2026-11-12 19:49:33.030765	1	29	682	{"entry_id":"315","language_id":"2","value":"Member successfully registered."}
1353	8cce234d-8d8f-45ac-9b3a-306a31ed8f7c	0	0	2026-11-12 19:49:33.043961	1	29	683	{"entry_id":"344","language_id":"2","value":"Select the language of the new page"}
1354	e39b6548-4488-4ebf-8627-752918f2b8f5	0	0	2026-11-12 19:49:33.052747	1	29	684	{"entry_id":"318","language_id":"1","value":"Novo Membro"}
1355	9cf78e11-18fb-4881-b84b-f1993e867624	0	0	2026-11-12 19:49:33.061942	1	29	685	{"entry_id":"344","language_id":"1","value":"Selecione o idioma da nova p\\u00E1gina"}
1356	0a99ec0a-63fa-4dac-b4ef-029ff349184f	0	0	2026-11-12 19:49:33.071515	1	29	686	{"entry_id":"318","language_id":"2","value":"New Member"}
1357	8d2f4e28-06bf-4f83-903f-9bff8877489f	0	0	2026-11-12 19:49:33.079183	1	29	687	{"entry_id":"345","language_id":"2","value":"Select a language"}
1358	e185383d-7845-4610-a187-144ad5aef18a	0	0	2026-11-12 19:49:33.089797	1	29	688	{"entry_id":"319","language_id":"1","value":"Editar Membro"}
1359	8818ad57-8d3d-4d45-9904-12b23750452d	0	0	2026-11-12 19:49:33.098563	1	29	689	{"entry_id":"345","language_id":"1","value":"Selecione um idioma"}
1360	95924ec4-832d-4ad3-a90a-53e7338003f3	0	0	2026-11-12 19:49:33.107692	1	29	690	{"entry_id":"333","language_id":"1","value":"Tipo"}
1361	ceacdf95-54c4-47e3-815f-0e683a49ad14	0	0	2026-11-12 19:49:33.115038	1	29	691	{"entry_id":"346","language_id":"2","value":"Version"}
1362	472b6005-08f4-47cf-8374-c9ab43ef9bc5	0	0	2026-11-12 19:49:33.124262	1	29	692	{"entry_id":"333","language_id":"2","value":"Type"}
1363	b826eb7d-bcce-4b31-8f8f-0c087cfd5c0e	0	0	2026-11-12 19:49:33.132399	1	29	693	{"entry_id":"346","language_id":"1","value":"Vers\\u00E3o"}
1364	4c6ba4b2-034c-4313-b7d9-906781b43d08	0	0	2026-11-12 19:49:33.141608	1	29	694	{"entry_id":"334","language_id":"1","value":"Imagem"}
1365	d0d276a3-86a1-413c-bb3d-661b7db6695c	0	0	2026-11-12 19:49:33.150319	1	29	695	{"entry_id":"347","language_id":"2","value":"Select the version of the page to be cloned"}
1366	4db932f9-4077-4a20-9adf-f708936d765e	0	0	2026-11-12 19:49:33.158992	1	29	696	{"entry_id":"334","language_id":"2","value":"Image"}
1367	f0b99f5e-10a6-4a28-8f27-569396e619c7	0	0	2026-11-12 19:49:33.166112	1	29	697	{"entry_id":"347","language_id":"1","value":"Selecione a vers\\u00E3o da p\\u00E1gina a ser clonada"}
1368	70a7de67-b77c-4dc0-8ce9-f1a3c6ee877b	0	0	2026-11-12 19:49:33.176263	1	29	698	{"entry_id":"348","language_id":"2","value":"Select a version"}
1369	f64c401c-61db-4a50-a483-d9ded59786cb	0	0	2026-11-12 19:49:33.186748	1	29	699	{"entry_id":"348","language_id":"1","value":"Selecione uma vers\\u00E3o"}
1370	f35539de-49d7-4abe-b14e-4f4aa5cfe87f	0	0	2026-11-12 19:49:33.195032	1	29	700	{"entry_id":"349","language_id":"2","value":"Published"}
1371	ec1139d9-69fb-4c93-8952-cfe160919d6f	0	0	2026-11-12 19:49:33.207117	1	29	701	{"entry_id":"349","language_id":"1","value":"Publicada"}
1372	186f47e2-ddbb-44b0-aa86-76363e2b3524	0	0	2026-11-12 19:49:33.216321	1	29	702	{"entry_id":"350","language_id":"2","value":"Current"}
1373	0019961a-2aa0-41b0-8445-bbe2cdc2b063	0	0	2026-11-12 19:49:33.227362	1	29	703	{"entry_id":"350","language_id":"1","value":"Atual"}
1374	ed9e7f0c-a363-4f20-bc85-507e2e38a26f	0	0	2026-11-12 19:49:33.238325	1	29	704	{"entry_id":"351","language_id":"2","value":"Published"}
1375	b570f3ba-fef8-41c6-a34c-f43e4265000d	0	0	2026-11-12 19:49:33.249869	1	29	705	{"entry_id":"351","language_id":"1","value":"Publicada"}
1376	ee68ae06-4d50-4675-8cbf-b40d944f9e4c	0	0	2026-11-12 19:49:33.257761	1	29	706	{"entry_id":"352","language_id":"2","value":"This field is mandatory."}
1377	bcbb057a-de8a-405a-bac5-2f284003cf51	0	0	2026-11-12 19:49:33.268466	1	29	707	{"entry_id":"352","language_id":"1","value":"Este campo \\u00E9 de preenchimento obrigat\\u00F3rio."}
1378	1119468e-10dd-464e-8531-da21b6f47504	0	0	2026-11-12 19:49:33.278613	1	29	708	{"entry_id":"354","language_id":"2","value":"Page created successfully."}
1379	2a7cb46c-6108-48de-915d-3e53ad1c3e5e	0	0	2026-11-12 19:49:33.287971	1	29	709	{"entry_id":"354","language_id":"1","value":"P\\u00E1gina criada com sucesso."}
1380	096b8351-a78c-4967-85a8-aa8d3e201156	0	0	2026-11-12 19:49:33.297762	1	29	710	{"entry_id":"355","language_id":"2","value":"Page updated successfully."}
1381	f2793d7a-8c60-47ab-91ef-7e39b718a232	0	0	2026-11-12 19:49:33.30569	1	29	711	{"entry_id":"355","language_id":"1","value":"P\\u00E1gina atualizada com sucesso."}
1382	3cecfe7f-4304-43d9-91cb-f9dce074d92d	0	0	2026-11-12 19:49:33.316733	1	29	712	{"entry_id":"356","language_id":"2","value":"Failed to create page."}
1383	2e05f3f8-8f1d-43d3-b694-a34755bca806	0	0	2026-11-12 19:49:33.325007	1	29	713	{"entry_id":"356","language_id":"1","value":"Falha ao criar p\\u00E1gina."}
1384	577dcca8-3bc9-46ae-9575-a61ffe45d03d	0	0	2026-11-12 19:49:33.334662	1	29	714	{"entry_id":"357","language_id":"2","value":"Failed to update page."}
1385	f5f3f403-4fd2-4475-b4d7-be1a2d139ae5	0	0	2026-11-12 19:49:33.343861	1	29	715	{"entry_id":"357","language_id":"1","value":"Falha ao atualizar p\\u00E1gina."}
1386	a078175c-fd00-4281-9016-41ff85a776ae	0	0	2026-11-12 19:49:33.354591	1	29	716	{"entry_id":"358","language_id":"2","value":"New structure order saved successfully."}
1387	accf265e-6a1a-4163-a3da-e2ef88eba7cc	0	0	2026-11-12 19:49:33.367279	1	29	717	{"entry_id":"358","language_id":"1","value":"Nova ordem de estruturas salva com sucesso."}
1388	fcdf91dc-8970-4483-886c-8fd670937a94	0	0	2026-11-12 19:49:33.378428	1	29	718	{"entry_id":"359","language_id":"2","value":"Failed to save new structure order."}
1389	8ca780be-0fc6-4d99-8e27-8e81b6f7c4ac	0	0	2026-11-12 19:49:33.39179	1	29	719	{"entry_id":"359","language_id":"1","value":"Falha ao salvar nova ordem de estruturas."}
1390	5895994d-0872-4c2f-9eab-b8ca731c3e8b	0	0	2026-11-12 19:49:33.403568	1	29	720	{"entry_id":"360","language_id":"2","value":"Please enter the page title."}
1391	29ff8f29-0a44-4aef-8f18-ca364d244a4f	0	0	2026-11-12 19:49:33.41437	1	29	721	{"entry_id":"360","language_id":"1","value":"Por favor, insira o t\\u00EDtulo da p\\u00E1gina."}
1392	8d4072aa-04cf-48b6-84c8-e137850bfdb4	0	0	2026-11-12 19:49:33.421952	1	29	722	{"entry_id":"361","language_id":"2","value":"Please select a template."}
1393	0bd64fbf-2d12-468e-9438-54759837fae1	0	0	2026-11-12 19:49:33.433989	1	29	723	{"entry_id":"361","language_id":"1","value":"Por favor, selecione um template."}
1394	2fc89509-14d3-4a65-b0d7-e4e00dc38e07	0	0	2026-11-12 19:49:33.441958	1	29	724	{"entry_id":"362","language_id":"2","value":"Please enter the page link."}
1395	a33bfd30-2868-4b63-96e3-ff07daf51690	0	0	2026-11-12 19:49:33.453463	1	29	725	{"entry_id":"362","language_id":"1","value":"Por favor, insira o link da p\\u00E1gina."}
1396	7722b0e8-ea08-4f2e-a7a0-44aa61d83af0	0	0	2026-11-12 19:49:33.462445	1	29	726	{"entry_id":"363","language_id":"2","value":"The homepage link cannot be changed."}
1397	b4b1701e-cc4c-47db-9d4a-a21985f463ed	0	0	2026-11-12 19:49:33.472579	1	29	727	{"entry_id":"363","language_id":"1","value":"O link da p\\u00E1gina inicial n\\u00E3o pode ser alterado."}
1398	0d7c0257-6843-459b-ae98-6ced781fa7b5	0	0	2026-11-12 19:49:33.483075	1	29	728	{"entry_id":"364","language_id":"2","value":"Select the parent page of this page"}
1399	38320818-e6a3-49cd-b455-7ad0ee3e2497	0	0	2026-11-12 19:49:33.490222	1	29	729	{"entry_id":"364","language_id":"1","value":"Selecione a p\\u00E1gina parente desta p\\u00E1gina"}
1400	04fa4a4b-5931-49a5-8f62-9e5b1c5e2b10	0	0	2026-11-12 19:49:33.501438	1	29	730	{"entry_id":"365","language_id":"2","value":"Select a parent page"}
1401	19554dd2-530f-4a9e-98e0-8434e5bb9d49	0	0	2026-11-12 19:49:33.509468	1	29	731	{"entry_id":"365","language_id":"1","value":"Selecione uma p\\u00E1gina pai"}
1402	a5d896be-1549-412b-895d-1f9d73ae4c77	0	0	2026-11-12 19:49:33.517233	1	29	732	{"entry_id":"366","language_id":"1","value":"Vers\\u00F5es da P\\u00E1gina"}
1403	6df2b0ca-6ab9-4b61-8cf0-7f3fa67b2f01	0	0	2026-11-12 19:49:33.527206	1	29	733	{"entry_id":"367","language_id":"2","value":"Current"}
1404	79c9641e-dff8-4ca5-88cc-b515599b195b	0	0	2026-11-12 19:49:33.534761	1	29	734	{"entry_id":"367","language_id":"1","value":"Atual"}
1405	b391b65a-b5f3-464e-8398-2047fead9a4b	0	0	2026-11-12 19:49:33.54527	1	29	735	{"entry_id":"368","language_id":"2","value":"Published"}
1406	1eb250a4-4dce-459b-89d5-e92096178390	0	0	2026-11-12 19:49:33.553227	1	29	736	{"entry_id":"368","language_id":"1","value":"Publicada"}
1407	8a651e45-a303-49c2-8739-93b7e37f27f0	0	0	2026-11-12 19:49:33.563628	1	29	737	{"entry_id":"369","language_id":"2","value":"Do you want to remove this version?"}
1408	1f5fcded-6a6b-451e-afdb-510a2a769292	0	0	2026-11-12 19:49:33.571602	1	29	738	{"entry_id":"369","language_id":"1","value":"Deseja remover esta vers\\u00E3o?"}
1409	341075c6-9184-477b-b11e-01891b1a8a49	0	0	2026-11-12 19:49:33.581014	1	29	739	{"entry_id":"513","language_id":"1","value":"A\\u00E7\\u00E3o apagada com sucesso."}
1410	12b351ef-b14e-4822-9383-109aeb77124b	0	0	2026-11-12 19:49:33.588693	1	29	740	{"entry_id":"370","language_id":"2","value":"Yes"}
1411	c9aa6164-0669-45b0-bdc7-46c1c2207f37	0	0	2026-11-12 19:49:33.599468	1	29	741	{"entry_id":"370","language_id":"1","value":"Sim"}
1412	3ea68604-759b-47bf-8f09-f261c80b841d	0	0	2026-11-12 19:49:33.607003	1	29	742	{"entry_id":"371","language_id":"2","value":"No"}
1413	b5fd954e-65a7-46da-af1d-d6169fa49f50	0	0	2026-11-12 19:49:33.617788	1	29	743	{"entry_id":"371","language_id":"1","value":"N\\u00E3o"}
1414	2abf9e13-b500-4933-bb41-6dac7de1bdc0	0	0	2026-11-12 19:49:33.625711	1	29	744	{"entry_id":"372","language_id":"2","value":"Load More"}
1415	e0c723c0-0838-43e4-b7dd-4925c4b41e2d	0	0	2026-11-12 19:49:33.637071	1	29	745	{"entry_id":"372","language_id":"1","value":"Carregar Mais"}
1416	5d5d3475-2c2f-431c-932f-5a912af983a7	0	0	2026-11-12 19:49:33.646404	1	29	746	{"entry_id":"373","language_id":"2","value":"Clone page"}
1417	0495c231-eb97-430b-bf28-c09cafe3dc1d	0	0	2026-11-12 19:49:33.654972	1	29	747	{"entry_id":"373","language_id":"1","value":"Clonar p\\u00E1gina"}
1418	ecdedb66-2f1a-4a2e-a8b5-561b160de31a	0	0	2026-11-12 19:49:33.665225	1	29	748	{"entry_id":"376","language_id":"1","value":"Conte\\u00FAdo"}
1419	9ad313d2-2810-4bde-9d5b-fadae26ad600	0	0	2026-11-12 19:49:33.673073	1	29	749	{"entry_id":"377","language_id":"2","value":"Edit Content"}
1420	09e437ed-f4b5-42cf-844a-864914b78e8b	0	0	2026-11-12 19:49:33.684457	1	29	750	{"entry_id":"377","language_id":"1","value":"Editar Conte\\u00FAdo"}
1421	8c2a08f9-574d-4d0c-aebc-be83a5112a10	0	0	2026-11-12 19:49:33.692993	1	29	751	{"entry_id":"378","language_id":"2","value":"Mode:"}
1422	e419c31d-e151-48d0-b7df-fbffd9ab39e5	0	0	2026-11-12 19:49:33.705572	1	29	752	{"entry_id":"378","language_id":"1","value":"Modo:"}
1423	a4eb5f93-0d62-4041-b15c-7c0fa644e9b5	0	0	2026-11-12 19:49:33.714689	1	29	753	{"entry_id":"379","language_id":"2","value":"Code"}
1424	1c4546a9-c202-418c-9221-3ee1f343f7b9	0	0	2026-11-12 19:49:33.725315	1	29	754	{"entry_id":"379","language_id":"1","value":"C\\u00F3digo"}
1425	7d12a098-1f05-46de-a653-533843ccfa6e	0	0	2026-11-12 19:49:33.734197	1	29	755	{"entry_id":"380","language_id":"2","value":"Visual"}
1426	18c12121-c76d-4b57-b22e-fe463bd8220f	0	0	2026-11-12 19:49:33.746073	1	29	756	{"entry_id":"380","language_id":"1","value":"Visual"}
1427	f27bdf69-4a7a-49a9-bf23-431dd510cbc6	0	0	2026-11-12 19:49:33.758182	1	29	757	{"entry_id":"381","language_id":"2","value":"Actions"}
1428	d75639f0-218a-434d-8da1-72b7fe000b04	0	0	2026-11-12 19:49:33.769243	1	29	758	{"entry_id":"381","language_id":"1","value":"A\\u00E7\\u00F5es"}
1429	e6c74794-3cd0-45cd-9dd5-a1a5401426ff	0	0	2026-11-12 19:49:33.781528	1	29	759	{"entry_id":"382","language_id":"2","value":"Add"}
1430	cbe1a88e-baec-4810-a3bb-e1997ad8976c	0	0	2026-11-12 19:49:33.793553	1	29	760	{"entry_id":"382","language_id":"1","value":"Adicionar"}
1431	d395078a-7427-4b03-bf1f-72b9269f9cc9	0	0	2026-11-12 19:49:33.806693	1	29	761	{"entry_id":"383","language_id":"2","value":"Section"}
1432	28e00672-1352-435d-b783-57e22f8b9c29	0	0	2026-11-12 19:49:33.821713	1	29	762	{"entry_id":"383","language_id":"1","value":"Sec\\u00E7\\u00E3o"}
1433	9dcc29c0-022a-46a5-8064-5406674b6baa	0	0	2026-11-12 19:49:33.834931	1	29	763	{"entry_id":"384","language_id":"2","value":"UID"}
1434	913a23ae-19ea-4a64-ab8e-d24b996c0ffd	0	0	2026-11-12 19:49:33.848521	1	29	764	{"entry_id":"384","language_id":"1","value":"UID"}
1435	66ed3ea6-d9fb-415e-97d6-7197ed33546b	0	0	2026-11-12 19:49:33.862785	1	29	765	{"entry_id":"385","language_id":"2","value":"Edit Title"}
1436	d5dc029f-299f-46c7-9c8d-449e75921a4c	0	0	2026-11-12 19:49:33.875286	1	29	766	{"entry_id":"385","language_id":"1","value":"Editar T\\u00EDtulo"}
1437	56d89d83-a633-412e-a353-5250ff013dde	0	0	2026-11-12 19:49:33.888105	1	29	767	{"entry_id":"386","language_id":"2","value":"Invert background color:"}
1438	a956eb19-9744-4396-b87e-251942550499	0	0	2026-11-12 19:49:33.896535	1	29	768	{"entry_id":"386","language_id":"1","value":"Inverter cor de fundo:"}
1439	62439034-2d31-4722-8f62-7e87f7b0b44b	0	0	2026-11-12 19:49:33.907938	1	29	769	{"entry_id":"387","language_id":"2","value":"Save"}
1440	a7a8978b-9cf7-4dc8-bd80-83da1c9b6af0	0	0	2026-11-12 19:49:33.917641	1	29	770	{"entry_id":"387","language_id":"1","value":"Salvar"}
1441	8896dd80-0dcc-4e12-a6eb-2516b0726286	0	0	2026-11-12 19:49:33.929701	1	29	771	{"entry_id":"388","language_id":"2","value":"Cancel"}
1442	2079b2a6-5d8c-461f-a547-8498fa802d1f	0	0	2026-11-12 19:49:33.940859	1	29	772	{"entry_id":"388","language_id":"1","value":"Cancelar"}
1443	137a3f61-170f-4891-9e07-80df759bded8	0	0	2026-11-12 19:49:33.950929	1	29	773	{"entry_id":"389","language_id":"2","value":"Edit Content"}
1444	dc222261-465b-4192-8bc6-ca1d4930b757	0	0	2026-11-12 19:49:33.95843	1	29	774	{"entry_id":"389","language_id":"1","value":"Editar Conte\\u00FAdo"}
1445	7ce28fc7-5404-4f9d-b2d6-7862fa59caf1	0	0	2026-11-12 19:49:33.970768	1	29	775	{"entry_id":"390","language_id":"2","value":"Item title updated!"}
1446	ae1dee2b-437a-4674-ad22-33e1e27835a8	0	0	2026-11-12 19:49:33.981984	1	29	776	{"entry_id":"390","language_id":"1","value":"T\\u00EDtulo do item atualizado!"}
1447	8c143eb6-9c92-4253-95b5-108e7ac8cbc7	0	0	2026-11-12 19:49:33.994613	1	29	777	{"entry_id":"391","language_id":"2","value":"Item content updated!"}
1448	dbb6d211-1c54-4768-808d-5bff4088c5d9	0	0	2026-11-12 19:49:34.002889	1	29	778	{"entry_id":"391","language_id":"1","value":"Conte\\u00FAdo do item atualizado!"}
1449	088d36c8-9a46-4894-837b-3ebf73753c41	0	0	2026-11-12 19:49:34.013758	1	29	779	{"entry_id":"392","language_id":"2","value":"Title"}
1450	80d22480-9f3f-47de-9046-5a50dd5f8a4a	0	0	2026-11-12 19:49:34.020761	1	29	780	{"entry_id":"392","language_id":"1","value":"T\\u00EDtulo"}
1451	1b2c3dd3-1de1-4097-86fa-3fb6fff2d816	0	0	2026-11-12 19:49:34.028119	1	29	781	{"entry_id":"393","language_id":"2","value":"Edit Title"}
1452	451b83e4-0e41-4122-92a7-64727c303d3b	0	0	2026-11-12 19:49:34.040152	1	29	782	{"entry_id":"393","language_id":"1","value":"Editar T\\u00EDtulo"}
1453	a04d1b87-1316-45e6-bde6-a0a852a148ed	0	0	2026-11-12 19:49:34.048902	1	29	783	{"entry_id":"394","language_id":"2","value":"Content"}
1454	efada66c-a034-4a10-a078-44527babfa7a	0	0	2026-11-12 19:49:34.061783	1	29	784	{"entry_id":"394","language_id":"1","value":"Conte\\u00FAdo"}
1455	d5c95619-5efd-4e90-87fa-1bf1d43cba15	0	0	2026-11-12 19:49:34.07139	1	29	785	{"entry_id":"395","language_id":"2","value":"Edit Content"}
1456	9be41911-7904-40b0-9c5e-82427089052e	0	0	2026-11-12 19:49:34.082199	1	29	786	{"entry_id":"395","language_id":"1","value":"Editar Conte\\u00FAdo"}
1457	5759d1a4-e54d-470e-a5de-793ce3bcfa3f	0	0	2026-11-12 19:49:34.089463	1	29	787	{"entry_id":"396","language_id":"2","value":"Mode:"}
1458	9e9ff513-2e70-43c0-8cf4-26de788c6db7	0	0	2026-11-12 19:49:34.102596	1	29	788	{"entry_id":"396","language_id":"1","value":"Modo:"}
1459	05168fb3-70ec-411a-9405-afec00ea187c	0	0	2026-11-12 19:49:34.113093	1	29	789	{"entry_id":"397","language_id":"2","value":"Code"}
1460	aa7ddb8b-b023-4f28-ad80-c8b9833ef80d	0	0	2026-11-12 19:49:34.126059	1	29	790	{"entry_id":"397","language_id":"1","value":"C\\u00F3digo"}
1461	9b7e8a4a-3f68-4c9a-bcb9-fa175a1403c1	0	0	2026-11-12 19:49:34.139837	1	29	791	{"entry_id":"398","language_id":"2","value":"Visual"}
1462	fc6286cd-a0db-4b65-8e03-a06f261f40b5	0	0	2026-11-12 19:49:34.153041	1	29	792	{"entry_id":"398","language_id":"1","value":"Visual"}
1463	44ba7f37-fdec-4245-8130-a8ca8a706da7	0	0	2026-11-12 19:49:34.161672	1	29	793	{"entry_id":"399","language_id":"2","value":"Link"}
1464	9b20c823-4830-49f6-9398-9af0a932887d	0	0	2026-11-12 19:49:34.174679	1	29	794	{"entry_id":"399","language_id":"1","value":"Link"}
1465	804da5a8-ed2c-48bc-b86b-058747623c5b	0	0	2026-11-12 19:49:34.185438	1	29	795	{"entry_id":"400","language_id":"2","value":"Section"}
1466	7fbd4099-8b50-4fef-a387-751e5f4f45aa	0	0	2026-11-12 19:49:34.196775	1	29	796	{"entry_id":"400","language_id":"1","value":"Sec\\u00E7\\u00E3o"}
1467	c8874b19-3f9f-41a2-accb-acfca99a2bb0	0	0	2026-11-12 19:49:34.206132	1	29	797	{"entry_id":"401","language_id":"2","value":"UID"}
1468	651127e4-abbd-4bfc-9d59-896031a07905	0	0	2026-11-12 19:49:34.218771	1	29	798	{"entry_id":"401","language_id":"1","value":"UID"}
1469	823b9f76-5704-43cd-b38b-c8990cfd46f1	0	0	2026-11-12 19:49:34.233344	1	29	799	{"entry_id":"402","language_id":"2","value":"Edit Title"}
1470	34c89b5b-9a9f-4cbc-8076-5d4f3b518f52	0	0	2026-11-12 19:49:34.247759	1	29	800	{"entry_id":"402","language_id":"1","value":"Editar T\\u00EDtulo"}
1471	5020eb13-5351-4c51-8d41-2d9e1cca2a9d	0	0	2026-11-12 19:49:34.257524	1	29	801	{"entry_id":"403","language_id":"2","value":"Invert background color:"}
1472	ba070508-a87f-496c-ae58-a56208d4efd2	0	0	2026-11-12 19:49:34.273806	1	29	802	{"entry_id":"403","language_id":"1","value":"Inverter cor de fundo:"}
1473	e5f057c1-cf8c-4bb5-9255-b5d58216c932	0	0	2026-11-12 19:49:34.284154	1	29	803	{"entry_id":"404","language_id":"2","value":"Save"}
1474	3f8da9fb-f7b8-4fd1-88f5-4faf8e2d1b7b	0	0	2026-11-12 19:49:34.299632	1	29	804	{"entry_id":"404","language_id":"1","value":"Salvar"}
1475	31e64aea-35ac-4fad-9434-341484ba30f4	0	0	2026-11-12 19:49:34.3164	1	29	805	{"entry_id":"405","language_id":"2","value":"Cancel"}
1476	c4a68ae1-cdae-4461-8392-b991eafbcb1d	0	0	2026-11-12 19:49:34.328527	1	29	806	{"entry_id":"405","language_id":"1","value":"Cancelar"}
1477	8cbec218-ba15-4e96-9066-90b65a9a6f7e	0	0	2026-11-12 19:49:34.339644	1	29	807	{"entry_id":"406","language_id":"2","value":"Edit Content"}
1478	542a9ac7-2f02-434e-9cf8-6ce299711415	0	0	2026-11-12 19:49:34.351934	1	29	808	{"entry_id":"406","language_id":"1","value":"Editar Conte\\u00FAdo"}
1479	c2e528e4-c0f5-406a-a688-fda7c083c1f2	0	0	2026-11-12 19:49:34.363941	1	29	809	{"entry_id":"407","language_id":"2","value":"Apply"}
1480	6929bc9e-04b5-4b18-bab7-42f80a782649	0	0	2026-11-12 19:49:34.374991	1	29	810	{"entry_id":"407","language_id":"1","value":"Aplicar"}
1481	124b70d1-22d7-4191-ad98-7ec1090034ab	0	0	2026-11-12 19:49:34.385813	1	29	811	{"entry_id":"408","language_id":"2","value":"Title"}
1482	f0c37b8e-3562-4447-a750-b73add64071b	0	0	2026-11-12 19:49:34.398346	1	29	812	{"entry_id":"408","language_id":"1","value":"T\\u00EDtulo"}
1483	4ac48788-6f11-426d-b1bc-8ac5c7b85e65	0	0	2026-11-12 19:49:34.412799	1	29	813	{"entry_id":"409","language_id":"2","value":"Edit Title"}
1484	23d5cb95-84ac-4262-a261-f50577964f57	0	0	2026-11-12 19:49:34.423751	1	29	814	{"entry_id":"409","language_id":"1","value":"Editar T\\u00EDtulo"}
1485	8156663e-381a-4793-bbe8-53d84ea35687	0	0	2026-11-12 19:49:34.436861	1	29	815	{"entry_id":"410","language_id":"2","value":"Content"}
1486	c9f7aa1f-d74c-45af-ba6c-7eb362452c30	0	0	2026-11-12 19:49:34.445548	1	29	816	{"entry_id":"410","language_id":"1","value":"Conte\\u00FAdo"}
1487	ffba8ea4-4b8f-4b52-b1b1-510cba603915	0	0	2026-11-12 19:49:34.46	1	29	817	{"entry_id":"411","language_id":"2","value":"Edit Content"}
1488	e1a843f1-c3f8-4745-b72f-e9823e96bf80	0	0	2026-11-12 19:49:34.470616	1	29	818	{"entry_id":"411","language_id":"1","value":"Editar Conte\\u00FAdo"}
1489	2bf49f9f-532b-43a7-8041-844efc610a5f	0	0	2026-11-12 19:49:34.48609	1	29	819	{"entry_id":"412","language_id":"2","value":"Mode: "}
1490	f748c73c-6980-4f12-a487-cbb299c7e25e	0	0	2026-11-12 19:49:34.496719	1	29	820	{"entry_id":"412","language_id":"1","value":"Modo: "}
1491	07eba09f-1dfc-442f-b736-7559276b7798	0	0	2026-11-12 19:49:34.508789	1	29	821	{"entry_id":"413","language_id":"2","value":"Code"}
1492	42b93b39-ad9c-4187-b395-445569e822e0	0	0	2026-11-12 19:49:34.521149	1	29	822	{"entry_id":"413","language_id":"1","value":"C\\u00F3digo"}
1493	70cfeb6e-9ef6-49d4-845a-640fd2717071	0	0	2026-11-12 19:49:34.532966	1	29	823	{"entry_id":"414","language_id":"2","value":"Visual"}
1494	15b291f6-e5c1-4ca1-bf1f-8edc0d181b0b	0	0	2026-11-12 19:49:34.542738	1	29	824	{"entry_id":"414","language_id":"1","value":"Visual"}
1495	285013a7-5429-4897-ad61-2df9135b0449	0	0	2026-11-12 19:49:34.553277	1	29	825	{"entry_id":"415","language_id":"2","value":"Order"}
1496	f2286d92-6b8b-48e3-b944-605090c36907	0	0	2026-11-12 19:49:34.566175	1	29	826	{"entry_id":"415","language_id":"1","value":"Ordem"}
1497	8c414945-bfa2-4523-bb7e-606ee2bf69b2	0	0	2026-11-12 19:49:34.579859	1	29	827	{"entry_id":"416","language_id":"2","value":"Edit Title"}
1498	a9f2a28b-aeb8-4965-b9cf-d72c03fc585d	0	0	2026-11-12 19:49:34.589783	1	29	828	{"entry_id":"416","language_id":"1","value":"Editar T\\u00EDtulo"}
1499	65ef136f-6cb7-46f9-84cf-27e1b6cbbc7b	0	0	2026-11-12 19:49:34.598942	1	29	829	{"entry_id":"417","language_id":"2","value":"Invert background color:"}
1500	6030a5fe-cad2-453b-9f2e-a1d77f1489d7	0	0	2026-11-12 19:49:34.611204	1	29	830	{"entry_id":"417","language_id":"1","value":"Inverter cor de fundo:"}
1501	c2d9e26a-4bc5-47d9-a514-aa8987191b20	0	0	2026-11-12 19:49:34.621024	1	29	831	{"entry_id":"418","language_id":"2","value":"Save"}
1502	b841c655-ca47-4cd9-8881-0ef897b42c02	0	0	2026-11-12 19:49:34.635852	1	29	832	{"entry_id":"418","language_id":"1","value":"Salvar"}
1503	cb8e8780-f920-4a49-b261-084fc38528b2	0	0	2026-11-12 19:49:34.648749	1	29	833	{"entry_id":"419","language_id":"2","value":"Cancel"}
1504	a3e2c00f-26df-4c80-82a3-3c83c609043e	0	0	2026-11-12 19:49:34.664946	1	29	834	{"entry_id":"419","language_id":"1","value":"Cancelar"}
1505	ea7db65e-abab-4a34-a17d-66d1383305f5	0	0	2026-11-12 19:49:34.67609	1	29	835	{"entry_id":"421","language_id":"2","value":"Edit Content"}
1506	f66ee690-f2f7-4c24-a28f-fb629a802e33	0	0	2026-11-12 19:49:34.688536	1	29	836	{"entry_id":"421","language_id":"1","value":"Editar Conte\\u00FAdo"}
1507	dc139406-c665-4783-b314-98cd9ba33d3f	0	0	2026-11-12 19:49:34.696351	1	29	837	{"entry_id":"422","language_id":"2","value":"Hide AI"}
1508	aadb7930-0ca1-4abe-a8f1-d9982e51aa33	0	0	2026-11-12 19:49:34.706217	1	29	838	{"entry_id":"422","language_id":"1","value":"Esconder AI"}
1509	1ba0e188-ac14-48ad-ba7d-cff07db171f3	0	0	2026-11-12 19:49:34.721534	1	29	839	{"entry_id":"423","language_id":"2","value":"AI Assistant"}
1510	da9624c5-23c9-4dca-9b1f-4cd5a33f6b59	0	0	2026-11-12 19:49:34.735103	1	29	840	{"entry_id":"423","language_id":"1","value":"Assistente AI"}
1511	356987d8-5258-42b5-b912-6e9aaf634023	0	0	2026-11-12 19:49:34.748737	1	29	841	{"entry_id":"424","language_id":"2","value":"Instructions for the AI:"}
1512	5d5828bd-bf1c-49bc-9da0-ded6eb898fc3	0	0	2026-11-12 19:49:34.758719	1	29	842	{"entry_id":"424","language_id":"1","value":"Instru\\u00E7\\u00F5es para a IA:"}
1513	81326be4-1bc5-4989-8fb1-990b72fc6e0d	0	0	2026-11-12 19:49:34.7716	1	29	843	{"entry_id":"425","language_id":"2","value":"Describe what you want the AI to generate or modify in the content..."}
1514	078fc797-76f6-4581-b543-79216260190c	0	0	2026-11-12 19:49:34.785415	1	29	844	{"entry_id":"425","language_id":"1","value":"Descreva o que voc\\u00EA deseja que a IA gere ou modifique no conte\\u00FAdo..."}
1515	e54fd495-792a-47ad-b8cd-e293a83ac2d1	0	0	2026-11-12 19:49:34.79616	1	29	845	{"entry_id":"426","language_id":"2","value":"Generate"}
1516	3c6484a7-a753-4ab0-b126-a8a9d51fec33	0	0	2026-11-12 19:49:34.808755	1	29	846	{"entry_id":"426","language_id":"1","value":"Gerar"}
1517	ce68131e-4bce-4d79-80b2-a78069de0451	0	0	2026-11-12 19:49:34.820465	1	29	847	{"entry_id":"427","language_id":"2","value":"Please enter instructions for the AI"}
1518	b3073ab2-f938-4fb2-9586-55c724057255	0	0	2026-11-12 19:49:34.832188	1	29	848	{"entry_id":"427","language_id":"1","value":"Por favor, insira instru\\u00E7\\u00F5es para a IA"}
1519	fa0257fd-73aa-4456-9c22-11fc63855c38	0	0	2026-11-12 19:49:34.842764	1	29	849	{"entry_id":"428","language_id":"2","value":"Content generated successfully"}
1520	1af6d0fc-1ee8-480f-96ef-b049eda234c1	0	0	2026-11-12 19:49:34.854794	1	29	850	{"entry_id":"428","language_id":"1","value":"Conte\\u00FAdo gerado com sucesso"}
1521	ccf9cb99-aff9-4029-bd3d-e8721594b49a	0	0	2026-11-12 19:49:34.863823	1	29	851	{"entry_id":"429","language_id":"2","value":"Failed to generate the content with the AI assistant. Please try again later."}
1522	789921a2-9dc6-4302-b8b4-15ca5ad8e434	0	0	2026-11-12 19:49:34.87647	1	29	852	{"entry_id":"429","language_id":"1","value":"Falha ao gerar o conte\\u00FAdo com o assistente de IA. Tente novamente mais tarde."}
1523	01e9c0e1-a4c7-429d-a7a6-874a9d50ead8	0	0	2026-11-12 19:49:34.885536	1	29	853	{"entry_id":"430","language_id":"2","value":"Title updated!"}
1524	d0a37548-2f69-475d-a0e7-39baca9c1a12	0	0	2026-11-12 19:49:34.892231	1	29	854	{"entry_id":"430","language_id":"1","value":"T\\u00EDtulo atualizado!"}
1525	86dafb73-fb78-4784-be06-5d8bd6f91600	0	0	2026-11-12 19:49:34.899841	1	29	855	{"entry_id":"431","language_id":"2","value":"Content updated!"}
1526	8e03072f-afa7-4b51-ae9a-04a920ea443e	0	0	2026-11-12 19:49:34.90929	1	29	856	{"entry_id":"431","language_id":"1","value":"Conte\\u00FAdo atualizado!"}
1527	f3697a9c-1284-4c0d-8d99-a5c65bc8e4fe	0	0	2026-11-12 19:49:34.921909	1	29	857	{"entry_id":"432","language_id":"2","value":"Type"}
1528	3b4a206d-adf2-4641-9ca8-5bc941884fa5	0	0	2026-11-12 19:49:34.931682	1	29	858	{"entry_id":"432","language_id":"1","value":"Tipo"}
1529	4bfa4dbd-33fc-446e-8a09-70c2a8d69780	0	0	2026-11-12 19:49:34.946369	1	29	859	{"entry_id":"433","language_id":"2","value":"Actions"}
1530	5459ef61-2fd5-4a44-82c4-2532c2037ac3	0	0	2026-11-12 19:49:34.95821	1	29	860	{"entry_id":"433","language_id":"1","value":"A\\u00E7\\u00F5es"}
1531	e35a955f-e7cb-4862-9371-49373e2d043e	0	0	2026-11-12 19:49:34.968943	1	29	861	{"entry_id":"434","language_id":"2","value":"Add"}
1532	62144aca-615d-4040-8cc7-345528707939	0	0	2026-11-12 19:49:34.98168	1	29	862	{"entry_id":"434","language_id":"1","value":"Adicionar"}
1533	e94da7ae-edf5-4fdc-8010-fe963678003b	0	0	2026-11-12 19:49:34.990373	1	29	863	{"entry_id":"435","language_id":"2","value":"Type"}
1534	a95af840-e59f-4cae-8ef1-201f1c6de608	0	0	2026-11-12 19:49:35.000989	1	29	864	{"entry_id":"435","language_id":"1","value":"Tipo"}
1535	eb9d3712-3fe1-47d4-a6b0-ba4250e6e0bd	0	0	2026-11-12 19:49:35.010876	1	29	865	{"entry_id":"436","language_id":"2","value":"Actions"}
1536	20081e70-23b8-406b-b2fa-3864f5056252	0	0	2026-11-12 19:49:35.020237	1	29	866	{"entry_id":"436","language_id":"1","value":"A\\u00E7\\u00F5es"}
1537	f1083a52-a425-4931-8b02-2722c15f081a	0	0	2026-11-12 19:49:35.032349	1	29	867	{"entry_id":"437","language_id":"2","value":"Add"}
1538	2b001117-e572-40eb-bcb6-3c07f9aa5236	0	0	2026-11-12 19:49:35.043597	1	29	868	{"entry_id":"437","language_id":"1","value":"Adicionar"}
1539	7c0425e9-dc1f-4f23-b6b6-8de374c1ddf5	0	0	2026-11-12 19:49:35.05174	1	29	869	{"entry_id":"438","language_id":"2","value":"Type"}
1540	556e606b-ca16-422f-8974-df65c17fd501	0	0	2026-11-12 19:49:35.064307	1	29	870	{"entry_id":"438","language_id":"1","value":"Tipo"}
1541	3c2ab23e-d1a5-4ebd-bbb4-9f1d87cde10f	0	0	2026-11-12 19:49:35.074448	1	29	871	{"entry_id":"439","language_id":"2","value":"Actions"}
1542	7b9e4d73-b79f-4ddc-b188-e018713fdc11	0	0	2026-11-12 19:49:35.086146	1	29	872	{"entry_id":"439","language_id":"1","value":"A\\u00E7\\u00F5es"}
1543	7f2d2767-f4bd-4614-a23b-4a059d2f4765	0	0	2026-11-12 19:49:35.097263	1	29	873	{"entry_id":"440","language_id":"2","value":"Add"}
1544	1c4613ce-f49b-4a26-a776-29adecaedb13	0	0	2026-11-12 19:49:35.109651	1	29	874	{"entry_id":"440","language_id":"1","value":"Adicionar"}
1545	4f603a78-68fe-45e6-8ff7-4057823e8792	0	0	2026-11-12 19:49:35.123774	1	29	875	{"entry_id":"441","language_id":"2","value":"Type"}
1546	8c19d2a9-43ec-4c29-bfd4-66f7f164c2af	0	0	2026-11-12 19:49:35.132063	1	29	876	{"entry_id":"441","language_id":"1","value":"Tipo"}
1547	8237d2d9-a47d-44e5-8bdb-3b720f6d731b	0	0	2026-11-12 19:49:35.140423	1	29	877	{"entry_id":"442","language_id":"2","value":"Actions"}
1548	8902ed83-0089-419a-9006-b39e38c06f12	0	0	2026-11-12 19:49:35.14828	1	29	878	{"entry_id":"442","language_id":"1","value":"A\\u00E7\\u00F5es"}
1549	884dcc69-ab9f-4f44-87d4-682f1c2e1b75	0	0	2026-11-12 19:49:35.156465	1	29	879	{"entry_id":"443","language_id":"2","value":"Add"}
1550	3733c598-1db7-45d4-b8df-d766632d695b	0	0	2026-11-12 19:49:35.168043	1	29	880	{"entry_id":"443","language_id":"1","value":"Adicionar"}
1551	a2c55a32-8109-42e7-843d-73aae0c7bdc5	0	0	2026-11-12 19:49:35.17838	1	29	881	{"entry_id":"444","language_id":"2","value":"New Item"}
1552	7993ffed-d5a4-477b-ab29-cdbddf091bad	0	0	2026-11-12 19:49:35.188927	1	29	882	{"entry_id":"444","language_id":"1","value":"Novo Item"}
1553	d01d1229-4bae-4a3f-839a-1801b17dadb0	0	0	2026-11-12 19:49:35.200581	1	29	883	{"entry_id":"445","language_id":"2","value":"Failed to load languages."}
1554	6d979060-31a8-456d-816b-8a5ed9d01885	0	0	2026-11-12 19:49:35.209984	1	29	884	{"entry_id":"445","language_id":"1","value":"Falha ao carregar idiomas."}
1555	ecb5e2ed-7a98-40c8-a402-ad71561a65d6	0	0	2026-11-12 19:49:35.222606	1	29	885	{"entry_id":"446","language_id":"2","value":"Upload"}
1556	2e866598-bba8-4051-9d8d-469827c7cbf2	0	0	2026-11-12 19:49:35.231254	1	29	886	{"entry_id":"446","language_id":"1","value":"Upload"}
1557	43f54039-145b-48e4-80a4-dba4223d2e20	0	0	2026-11-12 19:49:35.243083	1	29	887	{"entry_id":"447","language_id":"2","value":"Parameter"}
1558	e681dc7c-8b29-4a15-9a61-03181c40f77f	0	0	2026-11-12 19:49:35.255193	1	29	888	{"entry_id":"447","language_id":"1","value":"Par\\u00E2metro"}
1559	7db5d7c7-d13a-42fe-9981-1e9fa318c2ed	0	0	2026-11-12 19:49:35.265638	1	29	889	{"entry_id":"511","language_id":"2","value":"Create entry"}
1560	0950f024-58ca-47d9-b1ce-ddb77a73335c	0	0	2026-11-12 19:49:35.276924	1	29	890	{"entry_id":"448","language_id":"2","value":"This field is mandatory."}
1561	18da7d6f-2446-4340-82de-8f6841d5cc88	0	0	2026-11-12 19:49:35.287662	1	29	891	{"entry_id":"519","language_id":"1","value":"Falha ao apagar a p\\u00E1gina."}
1562	c7bc0213-8ea1-473e-8d86-529e72483425	0	0	2026-11-12 19:49:35.29571	1	29	892	{"entry_id":"448","language_id":"1","value":"Este campo \\u00E9 de preenchimento obrigat\\u00F3rio."}
1563	3e4d6d4a-9004-47ab-a2c0-932a86a7ba71	0	0	2026-11-12 19:49:35.303337	1	29	893	{"entry_id":"449","language_id":"2","value":"Select a parameter"}
1564	30ecebb3-2c23-43b1-a78e-4406a870a516	0	0	2026-11-12 19:49:35.31457	1	29	894	{"entry_id":"449","language_id":"1","value":"Selecione um par\\u00E2metro"}
1565	ac0aefd6-435c-41a7-a330-c7d30b17a3ac	0	0	2026-11-12 19:49:35.322976	1	29	895	{"entry_id":"450","language_id":"2","value":"Failed to load parameters."}
1566	868e92ef-0cc8-4b5f-906e-3927115c0529	0	0	2026-11-12 19:49:35.334225	1	29	896	{"entry_id":"450","language_id":"1","value":"Falha ao carregar par\\u00E2metros."}
1567	deeeb9a2-836b-41d5-aa22-56931eadc8ed	0	0	2026-11-12 19:49:35.34249	1	29	897	{"entry_id":"451","language_id":"2","value":"Please fill in code and description."}
1568	4accba8a-9a6a-428d-8b87-f88f7f76fbe3	0	0	2026-11-12 19:49:35.353864	1	29	898	{"entry_id":"451","language_id":"1","value":"Preencha c\\u00F3digo e descri\\u00E7\\u00E3o."}
1569	fd3abdab-5c24-4b44-8f13-4b1c6ebed08f	0	0	2026-11-12 19:49:35.361775	1	29	899	{"entry_id":"452","language_id":"2","value":"Failed to create parameter."}
1570	6d914495-eff1-44f0-9dcc-d6ec0b52679c	0	0	2026-11-12 19:49:35.373109	1	29	900	{"entry_id":"452","language_id":"1","value":"Falha ao criar par\\u00E2metro."}
1571	94a868aa-7cb2-4a86-ad25-e0578c635c1c	0	0	2026-11-12 19:49:35.381738	1	29	901	{"entry_id":"453","language_id":"2","value":"Parameter updated successfully."}
1572	7f1783fb-31ac-4611-928a-493e2abe50b9	0	0	2026-11-12 19:49:35.392533	1	29	902	{"entry_id":"453","language_id":"1","value":"Sucesso ao atualizar par\\u00E2metro."}
1573	ff260b4a-aae9-4de4-9064-8bf46ce4c391	0	0	2026-11-12 19:49:35.403084	1	29	903	{"entry_id":"454","language_id":"2","value":"Failed to update parameter."}
1574	acc27b00-0be2-4fde-a510-a93d58bd3626	0	0	2026-11-12 19:49:35.410948	1	29	904	{"entry_id":"454","language_id":"1","value":"Falha ao atualizar par\\u00E2metro."}
1575	970d61e8-508e-49f1-8079-19b57fe15053	0	0	2026-11-12 19:49:35.422598	1	29	905	{"entry_id":"455","language_id":"2","value":"Parameter deleted."}
1576	3a42b173-4463-471c-9cb3-884e565ce5c4	0	0	2026-11-12 19:49:35.430613	1	29	906	{"entry_id":"455","language_id":"1","value":"Par\\u00E2metro apagado."}
1577	59114d85-6ecd-4660-8651-dfcc9b5ac5d5	0	0	2026-11-12 19:49:35.442082	1	29	907	{"entry_id":"456","language_id":"2","value":"Failed to delete parameter."}
1578	88e21624-aeb7-4b02-9582-68c30292aeae	0	0	2026-11-12 19:49:35.452436	1	29	908	{"entry_id":"456","language_id":"1","value":"Falha ao apagar par\\u00E2metro."}
1579	89e4bc0b-e908-470c-b72a-5a6634fb497d	0	0	2026-11-12 19:49:35.461512	1	29	909	{"entry_id":"457","language_id":"2","value":"No parameter found."}
1580	4eb5990f-371e-4093-ac93-87da62e72896	0	0	2026-11-12 19:49:35.472794	1	29	910	{"entry_id":"457","language_id":"1","value":"Nenhum par\\u00E2metro encontrado."}
1581	816af3db-5fca-484f-a4e8-5e0affa777dc	0	0	2026-11-12 19:49:35.485833	1	29	911	{"entry_id":"458","language_id":"2","value":"Code"}
1582	9862b2e2-4d3a-482c-b044-54ed238d6833	0	0	2026-11-12 19:49:35.496072	1	29	912	{"entry_id":"458","language_id":"1","value":"C\\u00F3digo"}
1583	9f022f5b-2a59-4aed-8ff6-8265ad759288	0	0	2026-11-12 19:49:35.50935	1	29	913	{"entry_id":"459","language_id":"2","value":"Description"}
1584	0946e468-e832-454e-9798-b13dc4adab9d	0	0	2026-11-12 19:49:35.519231	1	29	914	{"entry_id":"459","language_id":"1","value":"Descri\\u00E7\\u00E3o"}
1585	19c7f55f-f8f9-4a1d-a498-510ef2c606a7	0	0	2026-11-12 19:49:35.529353	1	29	915	{"entry_id":"460","language_id":"2","value":"Delete this parameter?"}
1586	a127eceb-53d8-4905-8766-4a40ed67a068	0	0	2026-11-12 19:49:35.536534	1	29	916	{"entry_id":"460","language_id":"1","value":"Apagar este par\\u00E2metro?"}
1587	35f421a3-3681-42d8-901a-111b2bcb3d0e	0	0	2026-11-12 19:49:35.548779	1	29	917	{"entry_id":"461","language_id":"2","value":"Save"}
1588	da1fec57-0076-4f74-b118-c5d19c6507b0	0	0	2026-11-12 19:49:35.558239	1	29	918	{"entry_id":"461","language_id":"1","value":"Salvar"}
1589	d5bcc0b3-9611-4307-a407-70d0d1edb9d9	0	0	2026-11-12 19:49:35.569742	1	29	919	{"entry_id":"462","language_id":"2","value":"Cancel"}
1590	b8217ad9-6896-43ea-aa6c-c63cc2e94ac5	0	0	2026-11-12 19:49:35.578011	1	29	920	{"entry_id":"462","language_id":"1","value":"Cancelar"}
1591	1744b3f7-c94a-44d7-8e89-982c53b8db3b	0	0	2026-11-12 19:49:35.588446	1	29	921	{"entry_id":"463","language_id":"2","value":"Create parameter"}
1592	961591c7-89a7-4169-8b7a-5b77934d99c4	0	0	2026-11-12 19:49:35.596274	1	29	922	{"entry_id":"463","language_id":"1","value":"Criar par\\u00E2metro"}
1593	4cf46410-04e5-40c4-ae19-23c7c5c6124b	0	0	2026-11-12 19:49:35.607178	1	29	923	{"entry_id":"464","language_id":"2","value":"New parameter"}
1594	c09c5863-c04a-47d4-b415-b23400136c45	0	0	2026-11-12 19:49:35.61741	1	29	924	{"entry_id":"464","language_id":"1","value":"Novo par\\u00E2metro"}
1595	bb3d00ee-2dbe-4e36-9f2c-cbf1f6b4b8bf	0	0	2026-11-12 19:49:35.62915	1	29	925	{"entry_id":"465","language_id":"2","value":"Failed to load actions."}
1596	df3a21f0-0044-486e-9eb7-5e9528ee2966	0	0	2026-11-12 19:49:35.640001	1	29	926	{"entry_id":"465","language_id":"1","value":"Falha ao carregar as a\\u00E7\\u00F5es."}
1597	15f88b30-3a17-47f3-967a-62d11526e0f6	0	0	2026-11-12 19:49:35.647539	1	29	927	{"entry_id":"466","language_id":"2","value":"Active"}
1598	7e3dfa52-fe75-4ce6-be5a-7a9d97224011	0	0	2026-11-12 19:49:35.65787	1	29	928	{"entry_id":"466","language_id":"1","value":"Activo"}
1599	4737f310-c164-45c2-a1da-5534aa93ed0a	0	0	2026-11-12 19:49:35.667473	1	29	929	{"entry_id":"467","language_id":"2","value":"Inactive"}
1600	11ba247f-ec81-4987-8bc0-b4ed80216bfe	0	0	2026-11-12 19:49:35.676111	1	29	930	{"entry_id":"467","language_id":"1","value":"Inactivo"}
1601	0ea8d638-a152-4cda-8fe2-6376942d49e2	0	0	2026-11-12 19:49:35.68588	1	29	931	{"entry_id":"468","language_id":"2","value":"Parameter"}
1602	e9337090-8da1-4aa6-b2f3-f3faaade997f	0	0	2026-11-12 19:49:35.694634	1	29	932	{"entry_id":"468","language_id":"1","value":"Par\\u00E2metro"}
1603	ab006020-3d8f-443d-8f30-b4d86bd10ab2	0	0	2026-11-12 19:49:35.704954	1	29	933	{"entry_id":"420","language_id":"2","value":"Image"}
1604	b992e98e-beef-4cdd-b77f-6f61e8170bb4	0	0	2026-11-12 19:49:35.712754	1	29	934	{"entry_id":"420","language_id":"1","value":"Imagem"}
1605	7480d377-1660-4f7f-9207-621931ab21ae	0	0	2026-11-12 19:49:35.723612	1	29	935	{"entry_id":"469","language_id":"2","value":"Edit"}
1606	4d7ddd60-68e3-44b2-bdea-43a0a3478899	0	0	2026-11-12 19:49:35.731548	1	29	936	{"entry_id":"469","language_id":"1","value":"Editar"}
1607	3438e1ba-05e9-4699-bd17-476d350b39cf	0	0	2026-11-12 19:49:35.741679	1	29	937	{"entry_id":"471","language_id":"2","value":"Format HTML"}
1608	42354687-341b-4411-8654-dff2a58becdf	0	0	2026-11-12 19:49:35.752438	1	29	938	{"entry_id":"471","language_id":"1","value":"Formatar HTML"}
1609	c0414329-fdb0-4cc1-a19a-b47951a0c08e	0	0	2026-11-12 19:49:35.761914	1	29	939	{"entry_id":"473","language_id":"2","value":"Shift+Alt+F to format"}
1610	4e8ca731-840e-4bd7-a6de-850a7ddf81db	0	0	2026-11-12 19:49:35.772484	1	29	940	{"entry_id":"473","language_id":"1","value":"Shift+Alt+F para formatar"}
1611	f2b134c7-2c4b-44f3-aeba-38735cf5558d	0	0	2026-11-12 19:49:35.781534	1	29	941	{"entry_id":"474","language_id":"2","value":"Action deactivated successfully."}
1612	c97589f5-3dad-4a6b-a848-87a998dec0fa	0	0	2026-11-12 19:49:35.791311	1	29	942	{"entry_id":"474","language_id":"1","value":"A\\u00E7\\u00E3o desativada com sucesso."}
1613	70577e11-05b2-4050-b016-33a6eb32e62e	0	0	2026-11-12 19:49:35.801039	1	29	943	{"entry_id":"475","language_id":"2","value":"Action activated successfully."}
1614	e5cdaea1-9973-479c-a669-6049d71de94c	0	0	2026-11-12 19:49:35.810077	1	29	944	{"entry_id":"475","language_id":"1","value":"A\\u00E7\\u00E3o ativada com sucesso."}
1615	badc47a0-491b-4f9c-8c9b-fdc876715a8b	0	0	2026-11-12 19:49:35.82071	1	29	945	{"entry_id":"476","language_id":"2","value":"Failed to deactivate action."}
1616	662a6be4-01a7-4777-a55d-eff04157f080	0	0	2026-11-12 19:49:35.830358	1	29	946	{"entry_id":"476","language_id":"1","value":"Falha ao desativar a a\\u00E7\\u00E3o."}
1617	386f7959-9e30-4401-bba6-a74974910354	0	0	2026-11-12 19:49:35.84137	1	29	947	{"entry_id":"477","language_id":"2","value":"Failed to activate action."}
1618	dfb59dd6-1bdd-49e4-96fd-58c4ece179c4	0	0	2026-11-12 19:49:35.85138	1	29	948	{"entry_id":"477","language_id":"1","value":"Falha ao ativar a a\\u00E7\\u00E3o."}
1619	9f8aa582-dab6-40b1-83ab-25acaf128e31	0	0	2026-11-12 19:49:35.861428	1	29	949	{"entry_id":"478","language_id":"2","value":"New Item"}
1620	b6a99c82-c1dd-4abb-8e1e-862c5b1d678c	0	0	2026-11-12 19:49:35.872226	1	29	950	{"entry_id":"478","language_id":"1","value":"Novo Item"}
1621	f42463a9-1515-466d-bbf0-025b71e55251	0	0	2026-11-12 19:49:35.881484	1	29	951	{"entry_id":"58","language_id":"2","value":"Order"}
1622	986f9787-0f7e-4ffd-bf3e-047d6cdffbb0	0	0	2026-11-12 19:49:35.89493	1	29	952	{"entry_id":"58","language_id":"1","value":"Ordem"}
1623	2ed879aa-f633-4624-99c1-68ccb3fda09f	0	0	2026-11-12 19:49:35.905043	1	29	953	{"entry_id":"479","language_id":"2","value":"Automatic (last position)"}
1624	6252199b-51d7-4593-843f-a95032e5eede	0	0	2026-11-12 19:49:35.917289	1	29	954	{"entry_id":"479","language_id":"1","value":"Autom\\u00E1tico (\\u00FAltima posi\\u00E7\\u00E3o)"}
1625	5cfb4a96-d880-4efa-9de3-f46f07052977	0	0	2026-11-12 19:49:35.929584	1	29	955	{"entry_id":"480","language_id":"2","value":"Leave blank for the page to always appear after the last one at the same menu level."}
1626	4cc80813-8bc8-404f-a59d-66dd1a54fe56	0	0	2026-11-12 19:49:35.937928	1	29	956	{"entry_id":"480","language_id":"1","value":"Deixa em branco para a p\\u00E1gina entrar sempre a seguir \\u00E0 \\u00FAltima do mesmo n\\u00EDvel de menu."}
1627	f1404166-f8b5-4206-bf48-1297073cdf31	0	0	2026-11-12 19:49:35.951675	1	29	957	{"entry_id":"165","language_id":"2","value":"Synchronize"}
1628	fd407ec1-0457-47ab-ad55-7cedb9a06532	0	0	2026-11-12 19:49:35.961258	1	29	958	{"entry_id":"165","language_id":"1","value":"Sincronizar"}
1629	fe46e858-3815-4ede-b930-a14c5345040b	0	0	2026-11-12 19:49:35.97436	1	29	959	{"entry_id":"481","language_id":"2","value":"Select a parameter"}
1630	904e1ef0-eedc-47be-986e-5cb81228da74	0	0	2026-11-12 19:49:35.984075	1	29	960	{"entry_id":"481","language_id":"1","value":"Selecione um par\\u00E2metro"}
1631	85e9c1c8-0405-4f3c-9a48-8cef87e122fb	0	0	2026-11-12 19:49:35.997528	1	29	961	{"entry_id":"482","language_id":"2","value":"Please fill in code, description, and type."}
1632	ce29aee6-b8bd-490c-83e6-c7edc34e20bd	0	0	2026-11-12 19:49:36.008665	1	29	962	{"entry_id":"482","language_id":"1","value":"Preencha c\\u00F3digo, descri\\u00E7\\u00E3o e tipo."}
1633	67de3135-3bc2-4e70-9060-e99c1c4ac313	0	0	2026-11-12 19:49:36.017784	1	29	963	{"entry_id":"483","language_id":"2","value":"Failed to create parameter."}
1634	05568fbe-274e-4400-bea4-5d7b9c720e92	0	0	2026-11-12 19:49:36.026922	1	29	964	{"entry_id":"483","language_id":"1","value":"Falha ao criar par\\u00E2metro."}
1635	04d4061e-81a2-4509-b734-6929b7c1b77c	0	0	2026-11-12 19:49:36.037541	1	29	965	{"entry_id":"484","language_id":"2","value":"Parameter updated successfully."}
1636	446aedf4-59b4-41cd-8d98-a24821496192	0	0	2026-11-12 19:49:36.047177	1	29	966	{"entry_id":"484","language_id":"1","value":"Sucesso ao atualizar par\\u00E2metro."}
1637	a060b977-916c-4385-9657-c9008e325f6c	0	0	2026-11-12 19:49:36.056411	1	29	967	{"entry_id":"485","language_id":"2","value":"Failed to update parameter."}
1638	ebbeca27-12dd-496c-8304-d0f54876f3f4	0	0	2026-11-12 19:49:36.066096	1	29	968	{"entry_id":"515","language_id":"2","value":"Failed to delete the action."}
1639	6e0ca425-35bb-4f97-8100-2c1416b9d78c	0	0	2026-11-12 19:49:36.075024	1	29	969	{"entry_id":"485","language_id":"1","value":"Falha ao atualizar par\\u00E2metro."}
1640	ade9f7e1-5260-4a54-b398-5214cd9f710e	0	0	2026-11-12 19:49:36.086016	1	29	970	{"entry_id":"515","language_id":"1","value":"Falha ao apagar a a\\u00E7\\u00E3o."}
1641	4b53ec37-1d5f-4bf2-b587-df3496e12466	0	0	2026-11-12 19:49:36.094778	1	29	971	{"entry_id":"486","language_id":"2","value":"Parameter deleted."}
1642	4e1c2540-757b-4375-8d37-5f44492018dd	0	0	2026-11-12 19:49:36.103057	1	29	972	{"entry_id":"517","language_id":"2","value":"Delete this configuration?"}
1643	7ccfe0ac-347e-46e5-9a10-4f3ecc061002	0	0	2026-11-12 19:49:36.110897	1	29	973	{"entry_id":"486","language_id":"1","value":"Par\\u00E2metro apagado."}
1644	daa3a62a-12c6-4d55-bbb0-cbfb7213f10a	0	0	2026-11-12 19:49:36.117429	1	29	974	{"entry_id":"517","language_id":"1","value":"Apagar esta configura\\u00E7\\u00E3o?"}
1645	16ca5251-a19a-4a6c-8356-4eab4a6fc467	0	0	2026-11-12 19:49:36.12598	1	29	975	{"entry_id":"487","language_id":"2","value":"Failed to delete parameter."}
1646	f85bf1c2-7f9c-40b0-b048-2b54a0ceae17	0	0	2026-11-12 19:49:36.135257	1	29	976	{"entry_id":"518","language_id":"2","value":"Configuration deleted successfully."}
1647	ef8b54ee-bb64-4a4d-9fb1-9bef484636ff	0	0	2026-11-12 19:49:36.142386	1	29	977	{"entry_id":"487","language_id":"1","value":"Falha ao apagar par\\u00E2metro."}
1648	fb245bdd-136e-4a5f-97eb-e16683261bc2	0	0	2026-11-12 19:49:36.148126	1	29	978	{"entry_id":"518","language_id":"1","value":"Configura\\u00E7\\u00E3o apagada com sucesso."}
1649	ad86467c-737f-4e8c-b125-e9e0159af25a	0	0	2026-11-12 19:49:36.15544	1	29	979	{"entry_id":"488","language_id":"2","value":"No parameter found."}
1650	4efae757-b0aa-4f6b-8e05-0c8332e28e06	0	0	2026-11-12 19:49:36.167305	1	29	980	{"entry_id":"520","language_id":"2","value":"Failed to delete the configuration."}
1651	3fc2f2fd-d8db-4002-81ec-117ef39b47de	0	0	2026-11-12 19:49:36.177806	1	29	981	{"entry_id":"488","language_id":"1","value":"Nenhum par\\u00E2metro encontrado."}
1652	4d783fe8-435a-48b3-b388-26adff7a6de0	0	0	2026-11-12 19:49:36.190483	1	29	982	{"entry_id":"520","language_id":"1","value":"Falha ao apagar a configura\\u00E7\\u00E3o."}
1653	f28a37be-9d65-4889-baf4-b973b3f2fe8b	0	0	2026-11-12 19:49:36.201104	1	29	983	{"entry_id":"489","language_id":"2","value":"Code"}
1654	53476990-6752-4d11-ad88-619ba939cad6	0	0	2026-11-12 19:49:36.210878	1	29	984	{"entry_id":"521","language_id":"2","value":"Delete this translation record?"}
1655	0aa7cdb6-832a-440f-b86c-868d7405b0e8	0	0	2026-11-12 19:49:36.222487	1	29	985	{"entry_id":"489","language_id":"1","value":"C\\u00F3digo"}
1656	9f6e15ee-6d2d-436d-a3c1-845282f36fa2	0	0	2026-11-12 19:49:36.23116	1	29	986	{"entry_id":"521","language_id":"1","value":"Apagar este registo do tradu\\u00E7\\u00E3o?"}
1657	010f04cc-b8f8-47e9-907e-9141d6bfeae6	0	0	2026-11-12 19:49:36.242194	1	29	987	{"entry_id":"490","language_id":"2","value":"Description"}
1658	a93b36be-d14a-448c-a8a6-b9a6ffac5fd2	0	0	2026-11-12 19:49:36.251042	1	29	988	{"entry_id":"523","language_id":"2","value":"Record deleted successfully."}
1659	01530572-e60b-4bb0-a8d3-f95f436e9dba	0	0	2026-11-12 19:49:36.258292	1	29	989	{"entry_id":"490","language_id":"1","value":"Descri\\u00E7\\u00E3o"}
1660	fbd3172f-c102-4587-89fd-439730abce91	0	0	2026-11-12 19:49:36.265222	1	29	990	{"entry_id":"523","language_id":"1","value":"Registo apagado com sucesso."}
1661	60aeb8ad-9d39-4dc7-917e-60e1fc5eaf29	0	0	2026-11-12 19:49:36.272455	1	29	991	{"entry_id":"491","language_id":"2","value":"Select"}
1662	4d5de7ee-c8c7-4cc1-a56f-438beec8bc0a	0	0	2026-11-12 19:49:36.283796	1	29	992	{"entry_id":"525","language_id":"2","value":"Failed to delete the record."}
1663	d456f02f-8f4e-478c-b7f5-f1727a0d5e34	0	0	2026-11-12 19:49:36.293194	1	29	993	{"entry_id":"491","language_id":"1","value":"Selecione"}
1664	bb375c20-4131-4247-8ad0-44f26c5790b1	0	0	2026-11-12 19:49:36.303584	1	29	994	{"entry_id":"525","language_id":"1","value":"Falha ao apagar o registo."}
1665	b30a4640-ac8c-455d-9481-dc251cdb3e6a	0	0	2026-11-12 19:49:36.31421	1	29	995	{"entry_id":"492","language_id":"2","value":"Select a type"}
1666	811f9f3e-e628-4a3f-baa7-91b497c1853c	0	0	2026-11-12 19:49:36.324695	1	29	996	{"entry_id":"492","language_id":"1","value":"Selecione um tipo"}
1667	884c7eda-2205-4f83-b0d8-9a6ca193b69f	0	0	2026-11-12 19:49:36.336604	1	29	997	{"entry_id":"493","language_id":"2","value":"Delete this parameter?"}
1668	acc326b6-0bce-48f9-8417-66c307a5255d	0	0	2026-11-12 19:49:36.350079	1	29	998	{"entry_id":"493","language_id":"1","value":"Apagar este par\\u00E2metro?"}
1669	d00d81f2-155f-490c-8c6c-28130c49b3e8	0	0	2026-11-12 19:49:36.357895	1	29	999	{"entry_id":"494","language_id":"2","value":"Save"}
1670	00ed1e06-58f8-4e5c-b471-8c5a456b1c0f	0	0	2026-11-12 19:49:36.370936	1	29	1000	{"entry_id":"494","language_id":"1","value":"Salvar"}
1671	463d59c2-cddd-43e6-9d76-19bf5773b4c4	0	0	2026-11-12 19:49:36.380888	1	29	1001	{"entry_id":"495","language_id":"2","value":"Cancel"}
1672	f8c14c30-d482-4875-b6f7-17c2a5caccab	0	0	2026-11-12 19:49:36.394255	1	29	1002	{"entry_id":"495","language_id":"1","value":"Cancelar"}
1673	779a6cfb-833c-4ca5-aea1-273e958121ac	0	0	2026-11-12 19:49:36.408195	1	29	1003	{"entry_id":"496","language_id":"2","value":"Create parameter"}
1674	42fc2af1-04ef-43bd-b90e-7125be788096	0	0	2026-11-12 19:49:36.417825	1	29	1004	{"entry_id":"496","language_id":"1","value":"Criar par\\u00E2metro"}
1675	af4064b1-2c05-4f8c-9156-57fef07c269f	0	0	2026-11-12 19:49:36.426581	1	29	1005	{"entry_id":"497","language_id":"2","value":"New parameter"}
1676	2b879118-32cb-4b95-aa2a-94bbb756a69d	0	0	2026-11-12 19:49:36.434259	1	29	1006	{"entry_id":"497","language_id":"1","value":"Novo par\\u00E2metro"}
1677	ca6b38a6-ed01-448f-891c-03f43b0b6ace	0	0	2026-11-12 19:49:36.444402	1	29	1007	{"entry_id":"498","language_id":"2","value":"Select an entry"}
1678	95819931-a967-4fad-8d2f-3d01f101751e	0	0	2026-11-12 19:49:36.454865	1	29	1008	{"entry_id":"498","language_id":"1","value":"Selecione uma entrada"}
1679	971a9468-fa3e-4cd3-a49c-089ed8497c79	0	0	2026-11-12 19:49:36.467511	1	29	1009	{"entry_id":"499","language_id":"2","value":"Please fill in code and description."}
1733	e087e0ce-a52d-4c67-b1b0-ffc20a82b29a	0	0	2026-11-12 19:49:37.055603	1	29	1063	{"entry_id":"537","language_id":"2","value":"Type"}
1680	87cb8ab5-51de-4ad1-9347-383ef4850ac1	0	0	2026-11-12 19:49:36.476111	1	29	1010	{"entry_id":"499","language_id":"1","value":"Preencha c\\u00F3digo e descri\\u00E7\\u00E3o."}
1681	86269d9d-9f25-4e45-aa5a-a912b22df8f6	0	0	2026-11-12 19:49:36.487633	1	29	1011	{"entry_id":"500","language_id":"2","value":"Failed to create entry."}
1682	1b0a29cb-afef-48a2-bce9-75bd377a32ea	0	0	2026-11-12 19:49:36.496495	1	29	1012	{"entry_id":"500","language_id":"1","value":"Falha ao criar entrada."}
1683	e5de0291-090c-4f0a-b70c-959d702f8080	0	0	2026-11-12 19:49:36.545337	1	29	1013	{"entry_id":"501","language_id":"2","value":"Entry updated successfully."}
1684	4727e53f-5f8e-45f3-9e10-2e6efe1cf2d5	0	0	2026-11-12 19:49:36.558496	1	29	1014	{"entry_id":"501","language_id":"1","value":"Sucesso ao atualizar entrada."}
1685	5ff4d1d4-a329-4f05-b70e-4d7b54663a2a	0	0	2026-11-12 19:49:36.567416	1	29	1015	{"entry_id":"502","language_id":"2","value":"Failed to update entry."}
1686	1b791af4-f213-47ff-931f-608d15816c7e	0	0	2026-11-12 19:49:36.580001	1	29	1016	{"entry_id":"502","language_id":"1","value":"Falha ao atualizar entrada."}
1687	1ad1daf1-6fe9-45bf-bef9-ff7a6a9a7c26	0	0	2026-11-12 19:49:36.600445	1	29	1017	{"entry_id":"503","language_id":"2","value":"Entry deleted."}
1688	a1ae77b8-7de6-4de3-8947-8fa011c240b3	0	0	2026-11-12 19:49:36.608562	1	29	1018	{"entry_id":"503","language_id":"1","value":"Entrada apagada."}
1689	a85416f1-e840-4997-8409-7e01fe981692	0	0	2026-11-12 19:49:36.62105	1	29	1019	{"entry_id":"504","language_id":"2","value":"Failed to delete entry."}
1690	6157f63f-d394-4dc6-95b0-10474c5ba79d	0	0	2026-11-12 19:49:36.630419	1	29	1020	{"entry_id":"504","language_id":"1","value":"Falha ao apagar entrada."}
1691	0a5876df-4606-4c11-ae77-9e745b4426fa	0	0	2026-11-12 19:49:36.642078	1	29	1021	{"entry_id":"505","language_id":"2","value":"No entry found."}
1692	23afc31e-b6c3-46ae-947a-97585ab78b8d	0	0	2026-11-12 19:49:36.652597	1	29	1022	{"entry_id":"505","language_id":"1","value":"Nenhuma entrada encontrada."}
1693	7de687d9-a3fc-48ff-9dee-2e3c9419bb59	0	0	2026-11-12 19:49:36.663427	1	29	1023	{"entry_id":"506","language_id":"2","value":"Code"}
1694	64abbc2e-cf5a-4c9a-8172-6f826708e621	0	0	2026-11-12 19:49:36.673914	1	29	1024	{"entry_id":"506","language_id":"1","value":"C\\u00F3digo"}
1695	96bc6a42-3e9f-488b-9dbe-d771be55d41c	0	0	2026-11-12 19:49:36.684137	1	29	1025	{"entry_id":"507","language_id":"2","value":"Description"}
1696	b269af38-c5ab-4291-bab1-2bebc3187fb6	0	0	2026-11-12 19:49:36.692082	1	29	1026	{"entry_id":"507","language_id":"1","value":"Descri\\u00E7\\u00E3o"}
1697	fa864c8f-da0d-4649-af32-8103d632a0dc	0	0	2026-11-12 19:49:36.701738	1	29	1027	{"entry_id":"508","language_id":"2","value":"Delete this entry?"}
1698	3a9e2415-eedb-4292-8938-67db3ee5bff2	0	0	2026-11-12 19:49:36.711432	1	29	1028	{"entry_id":"508","language_id":"1","value":"Apagar esta entrada?"}
1699	16a60168-3802-4edb-8c53-48a466bfc2d7	0	0	2026-11-12 19:49:36.721374	1	29	1029	{"entry_id":"509","language_id":"2","value":"Save"}
1700	ccce8309-4b06-47aa-88da-e87d04d0a34a	0	0	2026-11-12 19:49:36.731184	1	29	1030	{"entry_id":"509","language_id":"1","value":"Salvar"}
1701	564fd936-aeb5-403d-8fbc-2d0065118a10	0	0	2026-11-12 19:49:36.741255	1	29	1031	{"entry_id":"510","language_id":"2","value":"Cancel"}
1702	c520a87c-5088-4ba7-9ead-2607fd36d9e9	0	0	2026-11-12 19:49:36.749153	1	29	1032	{"entry_id":"510","language_id":"1","value":"Cancelar"}
1703	28c46f5a-c6f1-4e5d-9b86-a6b3a8f68c99	0	0	2026-11-12 19:49:36.760803	1	29	1033	{"entry_id":"511","language_id":"1","value":"Criar entrada"}
1704	14e83bd5-b4c2-490f-894b-df1ff4db836d	0	0	2026-11-12 19:49:36.772468	1	29	1034	{"entry_id":"519","language_id":"2","value":"Failed to delete the page."}
1705	e1b8fb0e-34ab-4502-b015-0b546c09d53e	0	0	2026-11-12 19:49:36.782513	1	29	1035	{"entry_id":"512","language_id":"2","value":"New entry"}
1706	c68cca4d-f5c1-4d60-87f6-5f8ab34a13f2	0	0	2026-11-12 19:49:36.793656	1	29	1036	{"entry_id":"512","language_id":"1","value":"Nova entrada"}
1707	6ff17d04-2c38-4cda-b006-285839f90290	0	0	2026-11-12 19:49:36.804034	1	29	1037	{"entry_id":"522","language_id":"2","value":"Delete this page?"}
1708	7320f5f8-561f-4cc2-aa84-877e56767fc0	0	0	2026-11-12 19:49:36.813575	1	29	1038	{"entry_id":"522","language_id":"1","value":"Apagar esta p\\u00E1gina?"}
1709	6656035c-2e13-4b7e-9856-76712203daea	0	0	2026-11-12 19:49:36.821544	1	29	1039	{"entry_id":"524","language_id":"1","value":"Alterar para Claro"}
1710	cd967377-c9c8-48be-a917-16fd528cf47a	0	0	2026-11-12 19:49:36.832971	1	29	1040	{"entry_id":"524","language_id":"2","value":"Switch to Light Mode"}
1711	2aa18e27-82b6-40c7-82ec-13253abcdf3e	0	0	2026-11-12 19:49:36.843065	1	29	1041	{"entry_id":"526","language_id":"1","value":"Alterar para Escuro"}
1712	7ebd35a4-27d6-4d73-bc4d-cf8f2efe8509	0	0	2026-11-12 19:49:36.850564	1	29	1042	{"entry_id":"526","language_id":"2","value":"Switch to Dark Mode"}
1713	237e5bb7-67f4-493b-9d17-6fd15cdb7c1e	0	0	2026-11-12 19:49:36.859245	1	29	1043	{"entry_id":"527","language_id":"2","value":"Failed to load organizations."}
1714	6e160b0a-974f-4c73-90a7-185ac51471ef	0	0	2026-11-12 19:49:36.869166	1	29	1044	{"entry_id":"527","language_id":"1","value":"Falha ao carregar organiza\\u00E7\\u00F5es."}
1715	8bd1727c-f5d6-4d38-8e7c-6317073e683f	0	0	2026-11-12 19:49:36.879069	1	29	1045	{"entry_id":"528","language_id":"2","value":"Please enter the menu title."}
1716	9e4f28da-b965-43d2-b168-77953021a19b	0	0	2026-11-12 19:49:36.887869	1	29	1046	{"entry_id":"528","language_id":"1","value":"Por favor, insira o t\\u00EDtulo do menu."}
1717	076c8331-6b0c-435b-8465-8f3754537072	0	0	2026-11-12 19:49:36.897682	1	29	1047	{"entry_id":"529","language_id":"2","value":"Failed to edit page."}
1718	d97e89b3-6ea2-4bed-98ee-c6a2c675227a	0	0	2026-11-12 19:49:36.904864	1	29	1048	{"entry_id":"529","language_id":"1","value":"Falha ao editar p\\u00E1gina."}
1719	ef459ca5-3d3f-49dc-a70e-679eca209b82	0	0	2026-11-12 19:49:36.914613	1	29	1049	{"entry_id":"530","language_id":"2","value":"Page successfully edited."}
1720	20d20889-e630-4226-b0e7-fdd9f8ea6397	0	0	2026-11-12 19:49:36.92237	1	29	1050	{"entry_id":"530","language_id":"1","value":"P\\u00E1gina editada com sucesso."}
1721	79b62b45-dfb3-48f0-86bb-6340d7f8ac9a	0	0	2026-11-12 19:49:36.933231	1	29	1051	{"entry_id":"531","language_id":"2","value":"Failed to save page."}
1722	92f2118f-2409-4fcb-8eb7-3f55ebe0536f	0	0	2026-11-12 19:49:36.941594	1	29	1052	{"entry_id":"531","language_id":"1","value":"Falha ao guardar p\\u00E1gina."}
1723	b6b4e3ac-2267-444d-a735-a499f066cf81	0	0	2026-11-12 19:49:36.953722	1	29	1053	{"entry_id":"532","language_id":"2","value":"Page successfully saved."}
1724	eb64afc4-b9ba-498a-9612-b033e837355d	0	0	2026-11-12 19:49:36.962315	1	29	1054	{"entry_id":"532","language_id":"1","value":"P\\u00E1gina guardada com sucesso."}
1725	25293573-b9a3-4c0e-b053-3364f3ae5dd9	0	0	2026-11-12 19:49:36.974728	1	29	1055	{"entry_id":"533","language_id":"2","value":"Failed to activate page."}
1726	d207bfde-ea08-4a43-abe4-19d4595ae988	0	0	2026-11-12 19:49:36.985771	1	29	1056	{"entry_id":"533","language_id":"1","value":"Falha ao ativar p\\u00E1gina."}
1727	ec2e94a5-2eaf-4462-a954-d9727aa7fc67	0	0	2026-11-12 19:49:36.994796	1	29	1057	{"entry_id":"534","language_id":"2","value":"Page activated successfully."}
1728	c3af099a-eb03-4376-b3e7-ed983e71ef48	0	0	2026-11-12 19:49:37.006727	1	29	1058	{"entry_id":"534","language_id":"1","value":"P\\u00E1gina ativada com sucesso."}
1729	a8cfea40-a661-4035-b463-6ecc0f0c5889	0	0	2026-11-12 19:49:37.014477	1	29	1059	{"entry_id":"535","language_id":"2","value":"Failed to deactivate page."}
1730	ae288163-3100-46d7-aed8-1ac631275648	0	0	2026-11-12 19:49:37.025961	1	29	1060	{"entry_id":"535","language_id":"1","value":"Falha ao desativar p\\u00E1gina."}
1731	f670a828-44c7-407c-89db-4699947158a2	0	0	2026-11-12 19:49:37.035562	1	29	1061	{"entry_id":"536","language_id":"2","value":"Page deactivated successfully."}
1732	00495a88-5446-4e05-8937-68d8a73477db	0	0	2026-11-12 19:49:37.04496	1	29	1062	{"entry_id":"536","language_id":"1","value":"P\\u00E1gina desativada com sucesso."}
1734	6f6c0faa-76a7-4049-820a-8afed26d4e0a	0	0	2026-11-12 19:49:37.067011	1	29	1064	{"entry_id":"537","language_id":"1","value":"Tipo"}
1735	0394ba09-ba56-4086-b0c8-6ca95026be96	0	0	2026-11-12 19:49:37.07657	1	29	1065	{"entry_id":"538","language_id":"2","value":"Scroll down"}
1736	a581e92a-9b2d-423c-ac5d-dbcbc84e02ae	0	0	2026-11-12 19:49:37.086764	1	29	1066	{"entry_id":"538","language_id":"1","value":"Des\\u00E7a"}
1737	d374ce23-5a9d-48da-bb5a-81a01152761e	0	0	2026-11-12 19:49:37.095583	1	29	1067	{"entry_id":"539","language_id":"2","value":"Switch to Dark Mode"}
1738	37fc3cbc-7d5a-40f2-b9bf-a5fb26625fc6	0	0	2026-11-12 19:49:37.10797	1	29	1068	{"entry_id":"539","language_id":"1","value":"Alterar para Escuro"}
1739	99f107b0-e55f-48ca-83ca-3e15b529371d	0	0	2026-11-12 19:49:37.117059	1	29	1069	{"entry_id":"540","language_id":"2","value":"Switch to Light Mode"}
1740	6a30fb8e-c751-46ae-83ef-5efb18731c70	0	0	2026-11-12 19:49:37.128738	1	29	1070	{"entry_id":"540","language_id":"1","value":"Alterar para Claro"}
1741	b5e0110a-cc0a-4d33-b9f2-a8760a0f2483	0	0	2026-11-12 19:49:37.139975	1	29	1071	{"entry_id":"308","language_id":"2","value":"Failed to load members."}
1742	6e7bea59-333f-414c-809b-034f81fa2c9f	0	0	2026-11-12 19:49:37.148082	1	29	1072	{"entry_id":"80","language_id":"2","value":"User already exists."}
1743	074f6f94-3908-4bd1-808d-7f89a901b593	0	0	2026-11-12 19:49:37.155328	1	29	1073	{"entry_id":"33","language_id":"1","value":"Registar com seus dados."}
1744	d1b86e3d-59b6-4d5e-b492-2e17765a43f3	0	0	2026-11-12 19:49:37.166325	1	29	1074	{"entry_id":"33","language_id":"2","value":"Register with your details."}
1745	9e006b33-fb74-4062-bba1-e040a8bfbd07	0	0	2026-11-12 19:49:37.176843	1	29	1075	{"entry_id":"541","language_id":"2","value":"Delete this organization?"}
1746	eec0bb0a-aa38-4251-8cc9-225005add394	0	0	2026-11-12 19:49:37.185482	1	29	1076	{"entry_id":"541","language_id":"1","value":"Apagar esta organiza\\u00E7\\u00E3o?"}
1747	6ed8eb38-e79f-4a4c-9e91-535f3ea5dc77	0	0	2026-11-12 19:49:37.197467	1	29	1077	{"entry_id":"542","language_id":"2","value":"Edit"}
1748	1c06ab30-68e0-43bd-86d3-608e217723b1	0	0	2026-11-12 19:49:37.205293	1	29	1078	{"entry_id":"542","language_id":"1","value":"Editar"}
1749	adf4ec70-6446-431a-9d31-3038e3e450db	0	0	2026-11-12 19:49:37.217246	1	29	1079	{"entry_id":"543","language_id":"2","value":"Delete"}
1750	b99e8f81-2043-45c3-ae7c-ca9cbf220a08	0	0	2026-11-12 19:49:37.226622	1	29	1080	{"entry_id":"543","language_id":"1","value":"Apagar"}
1751	66b9660c-445a-4fc1-9d1c-e3d31031b87e	0	0	2026-11-12 19:49:37.238676	1	29	1081	{"entry_id":"544","language_id":"2","value":"Organization deleted successfully."}
1752	44286ed6-8c80-411e-9afe-6fef3741b135	0	0	2026-11-12 19:49:37.247905	1	29	1082	{"entry_id":"544","language_id":"1","value":"Organiza\\u00E7\\u00E3o apagada com sucesso."}
1753	4c08a45b-98c7-4308-8359-74080ef451d3	0	0	2026-11-12 19:49:37.256897	1	29	1083	{"entry_id":"545","language_id":"2","value":"Failed to delete the organization."}
1754	a846bc76-cdca-4ab6-8066-9947420b1533	0	0	2026-11-12 19:49:37.266846	1	29	1084	{"entry_id":"545","language_id":"1","value":"Falha ao apagar a organiza\\u00E7\\u00E3o."}
1755	0797c238-df63-41f5-a6be-949ab1804a94	0	0	2026-11-12 19:49:37.276079	1	29	1085	{"entry_id":"546","language_id":"2","value":"Delete this user?"}
1756	ab049818-9aa2-4651-ba08-b0b3034257da	0	0	2026-11-12 19:49:37.28698	1	29	1086	{"entry_id":"546","language_id":"1","value":"Apagar este utilizador?"}
1757	cefa1da8-8c4d-4724-8e06-be6ce808870c	0	0	2026-11-12 19:49:37.296074	1	29	1087	{"entry_id":"547","language_id":"2","value":"Delete"}
1758	8cb71af5-478f-4b7b-a497-f5e8cd24ca76	0	0	2026-11-12 19:49:37.307256	1	29	1088	{"entry_id":"547","language_id":"1","value":"Apagar"}
1759	e491b73a-b19d-4c41-b487-dfb554814598	0	0	2026-11-12 19:49:37.317112	1	29	1089	{"entry_id":"548","language_id":"2","value":"User deleted successfully."}
1760	82eee267-3274-43e2-bf76-a65b4d7f6791	0	0	2026-11-12 19:49:37.328467	1	29	1090	{"entry_id":"548","language_id":"1","value":"Utilizador apagado com sucesso."}
1761	8c76f103-11fa-44e8-becf-3eb4a70678d1	0	0	2026-11-12 19:49:37.339829	1	29	1091	{"entry_id":"549","language_id":"2","value":"Failed to delete the user."}
1762	ab728556-3ea1-4bce-93c1-ce75967003ad	0	0	2026-11-12 19:49:37.348822	1	29	1092	{"entry_id":"549","language_id":"1","value":"Falha ao apagar o utilizador."}
1763	24aa3316-e966-4c72-80ce-e9c319d1f7eb	0	0	2026-11-12 19:49:37.357831	1	29	1093	{"entry_id":"550","language_id":"2","value":"Delete this member?"}
1764	3c7970ef-72c6-47ef-bbf2-a0623c52ee31	0	0	2026-11-12 19:49:37.367647	1	29	1094	{"entry_id":"550","language_id":"1","value":"Apagar este membro?"}
1765	126405bf-666d-4d1e-a63d-0820da9f7887	0	0	2026-11-12 19:49:37.375682	1	29	1095	{"entry_id":"551","language_id":"2","value":"Delete"}
1766	83d5a827-40bf-4975-bcf1-9ad120672dd8	0	0	2026-11-12 19:49:37.384807	1	29	1096	{"entry_id":"551","language_id":"1","value":"Apagar"}
1767	8c9375c3-96cb-4524-b04c-1c69e1aea77f	0	0	2026-11-12 19:49:37.391463	1	29	1097	{"entry_id":"552","language_id":"2","value":"Member deleted successfully."}
1768	15424990-19d1-47ac-a328-46f6ada6e6af	0	0	2026-11-12 19:49:37.401097	1	29	1098	{"entry_id":"552","language_id":"1","value":"Membro apagado com sucesso."}
1769	4d67dd70-57c4-4754-9a65-1ab9c4bed913	0	0	2026-11-12 19:49:37.406384	1	29	1099	{"entry_id":"553","language_id":"2","value":"Failed to delete the member."}
1770	ec003095-2b6a-4f12-824a-095503542e26	0	0	2026-11-12 19:49:37.413613	1	29	1100	{"entry_id":"553","language_id":"1","value":"Falha ao apagar o membro."}
1771	c8acf744-c9a1-4761-9bd2-2b36ac7ab09a	0	0	2026-11-12 19:49:37.421403	1	29	1101	{"entry_id":"554","language_id":"2","value":"Undo"}
1772	8b8a6bbc-b463-471a-93d5-3cd84a8c74e7	0	0	2026-11-12 19:49:37.427187	1	29	1102	{"entry_id":"554","language_id":"1","value":"Desfazer"}
1773	1ba3cd84-4501-4fca-8cc2-95198bbdb2ee	0	0	2026-11-12 19:49:37.437513	1	29	1103	{"entry_id":"555","language_id":"2","value":"Redo"}
1774	01b98c3b-4948-4343-845f-3bfb206379f0	0	0	2026-11-12 19:49:37.444466	1	29	1104	{"entry_id":"555","language_id":"1","value":"Refazer"}
1775	cc698320-aa1d-4e54-b29a-18a3969fefd6	0	0	2026-11-12 19:49:37.454729	1	29	1105	{"entry_id":"556","language_id":"2","value":"Styles"}
1776	fa02cfbe-10c9-411e-90f2-79e9db81cc1d	0	0	2026-11-12 19:49:37.462047	1	29	1106	{"entry_id":"556","language_id":"1","value":"Estilos"}
1777	ebd1013a-143b-462a-b424-70acaff7e527	0	0	2026-11-12 19:49:37.473362	1	29	1107	{"entry_id":"557","language_id":"2","value":"Font"}
1778	909f34b4-e0ef-4112-82b7-7d1de84f056b	0	0	2026-11-12 19:49:37.481113	1	29	1108	{"entry_id":"557","language_id":"1","value":"Fonte"}
1779	1116569d-df77-4dad-beea-2fd3ff9cfcf6	0	0	2026-11-12 19:49:37.490903	1	29	1109	{"entry_id":"558","language_id":"2","value":"Decrease font size"}
1780	c6433c82-09ed-4482-9b0c-9b20b4b7e7ff	0	0	2026-11-12 19:49:37.499939	1	29	1110	{"entry_id":"558","language_id":"1","value":"Diminuir tamanho da fonte"}
1781	560ce565-b3bc-447a-9564-935b8eec3dab	0	0	2026-11-12 19:49:37.510185	1	29	1111	{"entry_id":"559","language_id":"2","value":"Increase font size"}
1782	128b7cb4-1983-4732-9d5d-c4b22b7937a4	0	0	2026-11-12 19:49:37.519977	1	29	1112	{"entry_id":"559","language_id":"1","value":"Aumentar tamanho da fonte"}
1783	86a9a267-069b-41af-ac3a-fd0b53df2754	0	0	2026-11-12 19:49:37.531364	1	29	1113	{"entry_id":"560","language_id":"2","value":"Bold"}
1784	41627b7a-58d3-43b4-a2bd-dfad1932e417	0	0	2026-11-12 19:49:37.542962	1	29	1114	{"entry_id":"560","language_id":"1","value":"Negrito"}
1785	7d6b7683-f4e7-44f0-b685-ac806ed75001	0	0	2026-11-12 19:49:37.554878	1	29	1115	{"entry_id":"561","language_id":"2","value":"Italic"}
1786	594af85e-fc65-4ccd-a23f-d09ddf266bd3	0	0	2026-11-12 19:49:37.567896	1	29	1116	{"entry_id":"561","language_id":"1","value":"It\\u00E1lico"}
1787	216568db-a62a-48bc-831c-9696493f8ee0	0	0	2026-11-12 19:49:37.580595	1	29	1117	{"entry_id":"562","language_id":"2","value":"Underline"}
1788	6f270481-288b-4c00-afd8-d9525f0bf40c	0	0	2026-11-12 19:49:37.589017	1	29	1118	{"entry_id":"562","language_id":"1","value":"Sublinhado"}
1789	5a1e5672-7359-4070-98b0-c03f8d623880	0	0	2026-11-12 19:49:37.602484	1	29	1119	{"entry_id":"563","language_id":"2","value":"Insert Link"}
1790	d8fb043b-283a-499f-b653-4d546cb6e4a2	0	0	2026-11-12 19:49:37.612237	1	29	1120	{"entry_id":"563","language_id":"1","value":"Inserir Link"}
1791	7258cc9c-9525-44ee-a941-bc6cfad7417c	0	0	2026-11-12 19:49:37.625534	1	29	1121	{"entry_id":"564","language_id":"2","value":"HTML Mode"}
1792	1ac10784-7d8f-4f63-8b85-1bf6ff2a57f7	0	0	2026-11-12 19:49:37.637314	1	29	1122	{"entry_id":"564","language_id":"1","value":"Modo HTML"}
1793	4b4ed65b-404d-40c5-a9ec-b2d8f0d6c80c	0	0	2026-11-12 19:49:37.651919	1	29	1123	{"entry_id":"565","language_id":"2","value":"Left Align"}
1794	75570b4d-104f-4e35-8092-545a9385160a	0	0	2026-11-12 19:49:37.661911	1	29	1124	{"entry_id":"565","language_id":"1","value":"Alinhar \\u00E0 Esquerda"}
1795	3c8c0d4d-3f02-43e2-a143-d1409d11be9c	0	0	2026-11-12 19:49:37.670158	1	29	1125	{"entry_id":"566","language_id":"2","value":"Center Align"}
1796	5ab8e69e-fc67-4b7e-90cf-cc6f4bd27541	0	0	2026-11-12 19:49:37.680483	1	29	1126	{"entry_id":"566","language_id":"1","value":"Alinhar ao Centro"}
1797	ad6755ad-78b3-4787-ad5f-19cb7c1e3406	0	0	2026-11-12 19:49:37.688712	1	29	1127	{"entry_id":"567","language_id":"2","value":"Right Align"}
1798	b5ca753b-bd23-4ebf-81f9-9519aca02636	0	0	2026-11-12 19:49:37.701767	1	29	1128	{"entry_id":"567","language_id":"1","value":"Alinhar \\u00E0 Direita"}
1799	5506730c-e3f0-4cb9-95b4-471601a5f1d7	0	0	2026-11-12 19:49:37.709281	1	29	1129	{"entry_id":"568","language_id":"2","value":"Insert Image"}
1800	57983a0d-72b4-4d50-860e-9ad0f5bd2454	0	0	2026-11-12 19:49:37.720383	1	29	1130	{"entry_id":"568","language_id":"1","value":"Inserir Imagem"}
1801	735f65ec-cd82-487b-a043-2b590abb87b5	0	0	2026-11-12 19:49:37.728295	1	29	1131	{"entry_id":"569","language_id":"2","value":"Upload Image"}
1802	a5f39bce-d994-4882-a8f5-d8b057c2d7c5	0	0	2026-11-12 19:49:37.739941	1	29	1132	{"entry_id":"569","language_id":"1","value":"Upload de Imagem"}
1803	5de69db7-eb88-4954-9fb3-332edaff07a2	0	0	2026-11-12 19:49:37.748872	1	29	1133	{"entry_id":"570","language_id":"2","value":"Image URL"}
1804	14678f92-8c71-4c55-b9c8-57e848787286	0	0	2026-11-12 19:49:37.758954	1	29	1134	{"entry_id":"570","language_id":"1","value":"URL da Imagem"}
1805	cab78321-d2c6-4128-9612-8f7a3f93f317	0	0	2026-11-12 19:49:37.768496	1	29	1135	{"entry_id":"571","language_id":"2","value":"Insert Columns"}
1806	f1ab5292-82a8-4d4b-bff1-3571b759a3fe	0	0	2026-11-12 19:49:37.77759	1	29	1136	{"entry_id":"571","language_id":"1","value":"Inserir Colunas"}
1807	3b575d3f-6ed5-46ec-9c02-a1c08c6181c4	0	0	2026-11-12 19:49:37.784894	1	29	1137	{"entry_id":"572","language_id":"2","value":"Select the Columns Layout"}
1808	03a74dce-7a41-432e-ae82-810489e32512	0	0	2026-11-12 19:49:37.794226	1	29	1138	{"entry_id":"572","language_id":"1","value":"Selecione o Layout das Colunas"}
1809	1589ec28-f091-4b5c-9a93-1d772319559b	0	0	2026-11-12 19:49:37.803953	1	29	1139	{"entry_id":"573","language_id":"2","value":"Image"}
1810	dd9b843c-b7f9-425f-ba2c-69fcb3c52cdb	0	0	2026-11-12 19:49:37.815003	1	29	1140	{"entry_id":"573","language_id":"1","value":"Imagem"}
1811	5b68a5da-cce1-4dea-931e-01e59f0edab6	0	0	2026-11-12 19:49:37.822729	1	29	1141	{"entry_id":"574","language_id":"2","value":"Image Title"}
1812	cdb56a47-4ccb-4572-b915-8251c2e3a2f7	0	0	2026-11-12 19:49:37.833701	1	29	1142	{"entry_id":"574","language_id":"1","value":"T\\u00EDtulo da Imagem"}
1813	a2e5a7b6-559a-4516-9371-c3dcc73944bd	0	0	2026-11-12 19:49:37.841656	1	29	1143	{"entry_id":"575","language_id":"2","value":"Alt Text"}
1814	9bb0f256-f541-4cb0-8c26-dd2d12adfeda	0	0	2026-11-12 19:49:37.852062	1	29	1144	{"entry_id":"575","language_id":"1","value":"T\\u00EDtulo Alt"}
1815	5cc4dff2-4fbd-4089-940c-62d73958ecbf	0	0	2026-11-12 19:49:37.861859	1	29	1145	{"entry_id":"576","language_id":"2","value":"New Section"}
1816	64bd7746-c30b-427c-b0e5-6f4095bd7154	0	0	2026-11-12 19:49:37.873583	1	29	1146	{"entry_id":"576","language_id":"1","value":"Nova se\\u00E7\\u00E3o"}
1817	075e8e57-33be-4f63-a490-e02bb57721ba	0	0	2026-11-12 19:49:37.883002	1	29	1147	{"entry_id":"577","language_id":"2","value":"Organizations"}
1818	235dc3e7-e132-4af5-aabb-1545d1454a64	0	0	2026-11-12 19:49:37.889565	1	29	1148	{"entry_id":"577","language_id":"1","value":"Organiza\\u00E7\\u00F5es"}
1819	c2344ddc-a4a2-4cb2-8dea-32ced3a026c4	0	0	2026-11-12 19:49:37.899185	1	29	1149	{"entry_id":"578","language_id":"2","value":"Edit"}
1820	1522a1d9-e488-4be9-8cf2-37cf8263c1f1	0	0	2026-11-12 19:49:37.90508	1	29	1150	{"entry_id":"578","language_id":"1","value":"Editar"}
1821	4fdf631d-d0ea-47a1-91db-1726a5b7b02a	0	0	2026-11-12 19:49:37.9128	1	29	1151	{"entry_id":"579","language_id":"2","value":"Edit"}
1822	50852675-9f85-47b5-9fcd-0841998ebce3	0	0	2026-11-12 19:49:37.921138	1	29	1152	{"entry_id":"579","language_id":"1","value":"Editar"}
1823	320e10ca-f4a7-42b5-8361-9172d5e2b920	0	0	2026-11-12 19:49:37.929365	1	29	1153	{"entry_id":"580","language_id":"2","value":"Delete"}
1824	c8d91d1e-3cd7-41bd-a22e-2b9f07c838a1	0	0	2026-11-12 19:49:37.937587	1	29	1154	{"entry_id":"580","language_id":"1","value":"Apagar"}
1825	f061bc5e-0da0-490d-a45c-3a23c3017e6d	0	0	2026-11-12 19:49:37.946363	1	29	1155	{"entry_id":"581","language_id":"2","value":"Edit"}
1826	33cac3ea-076f-4ff4-bcd4-3c73cece743c	0	0	2026-11-12 19:49:37.956594	1	29	1156	{"entry_id":"581","language_id":"1","value":"Editar"}
1827	e186c3da-7444-4e11-9e29-ca8994ab2718	0	0	2026-11-12 19:49:37.96619	1	29	1157	{"entry_id":"582","language_id":"2","value":"Delete"}
1828	6308cbeb-896e-41f4-8154-6b309d336d56	0	0	2026-11-12 19:49:37.975351	1	29	1158	{"entry_id":"582","language_id":"1","value":"Apagar"}
1829	1d41f20b-1d42-4bd4-8e1e-e1668ccb0b6a	0	0	2026-11-12 19:49:37.987077	1	29	1159	{"entry_id":"583","language_id":"2","value":"Edit"}
1830	ebd515e4-5fb8-4343-8586-49237f6a7427	0	0	2026-11-12 19:49:37.99598	1	29	1160	{"entry_id":"583","language_id":"1","value":"Editar"}
1831	014abd37-7c1d-4993-b38f-85a0aae4dece	0	0	2026-11-12 19:49:38.007459	1	29	1161	{"entry_id":"584","language_id":"2","value":"User Organizations"}
1832	b401a786-c678-4fc7-8204-1e70ca2de0fe	0	0	2026-11-12 19:49:38.015951	1	29	1162	{"entry_id":"584","language_id":"1","value":"Organiza\\u00E7\\u00F5es do Utilizador"}
1833	6d28c59f-6014-4ac9-8cfc-dc1b3219840c	0	0	2026-11-12 19:49:38.027289	1	29	1163	{"entry_id":"585","language_id":"2","value":"Organization Members"}
1834	4114479c-3c77-4a37-a015-a4acdaa00e2b	0	0	2026-11-12 19:49:38.038933	1	29	1164	{"entry_id":"585","language_id":"1","value":"Membros da Organiza\\u00E7\\u00E3o"}
1835	8c93def4-08f7-47e8-ba5d-367fa33b3c7b	0	0	2026-11-12 19:49:38.04796	1	29	1165	{"entry_id":"586","language_id":"2","value":"Members"}
1836	ad03e654-ff97-4c11-a5d0-235418703512	0	0	2026-11-12 19:49:38.058205	1	29	1166	{"entry_id":"586","language_id":"1","value":"Membros"}
1837	6490bcfc-da0e-488e-8354-cb348722d921	0	0	2026-11-12 19:49:38.068799	1	29	1167	{"entry_id":"587","language_id":"2","value":"Action successfully edited."}
1838	8f78b30e-79fb-4cd6-a679-cdb80cd70705	0	0	2026-11-12 19:49:38.07677	1	29	1168	{"entry_id":"587","language_id":"1","value":"A\\u00E7\\u00E3o editada com sucesso."}
1839	c8af48be-8273-4c72-af6e-f899a93345b4	0	0	2026-11-12 19:49:38.087159	1	29	1169	{"entry_id":"588","language_id":"2","value":"Action successfully saved."}
1840	ed0fea9e-89f9-4894-8df4-1f01055f4c52	0	0	2026-11-12 19:49:38.093977	1	29	1170	{"entry_id":"588","language_id":"1","value":"A\\u00E7\\u00E3o guardada com sucesso."}
1841	482ab662-efe8-4999-9047-3bd521ee15bf	0	0	2026-11-12 19:49:38.105865	1	29	1171	{"entry_id":"589","language_id":"2","value":"Failed to edit action."}
1842	583e9ec8-e3d9-4731-a3b0-947d7a3e2040	0	0	2026-11-12 19:49:38.114751	1	29	1172	{"entry_id":"589","language_id":"1","value":"Falha ao editar a\\u00E7\\u00E3o."}
1843	d6444844-ac0d-4c1a-8d25-932e7bda3e58	0	0	2026-11-12 19:49:38.124659	1	29	1173	{"entry_id":"590","language_id":"2","value":"Failed to save action."}
1844	536aa8f7-f8dc-4725-894c-06c4e4d7b2ac	0	0	2026-11-12 19:49:38.133809	1	29	1174	{"entry_id":"590","language_id":"1","value":"Falha ao guardar a\\u00E7\\u00E3o."}
1845	58880966-9ddf-4017-87cb-0aa908cde709	0	0	2026-11-12 19:49:38.142037	1	29	1175	{"entry_id":"591","language_id":"2","value":"Failed to load pages."}
1846	0c6b1b34-a65b-4ddb-b8c6-596755893be9	0	0	2026-11-12 19:49:38.151933	1	29	1176	{"entry_id":"591","language_id":"1","value":"Falha ao carregar as p\\u00E1ginas."}
1847	07c45288-ff9b-4aee-a3ca-f0cb5611524e	0	0	2026-11-12 19:49:38.160314	1	29	1177	{"entry_id":"592","language_id":"2","value":"New"}
1848	51d42599-eb80-4d41-8ee4-78973997f90e	0	0	2026-11-12 19:49:38.17116	1	29	1178	{"entry_id":"592","language_id":"1","value":"Nova"}
1849	4dea98dd-c130-4c95-a548-20a891bfe912	0	0	2026-11-12 19:49:38.180271	1	29	1179	{"entry_id":"593","language_id":"2","value":"New"}
1850	37319cd3-cf40-49f3-b432-081a0f53504f	0	0	2026-11-12 19:49:38.191135	1	29	1180	{"entry_id":"593","language_id":"1","value":"Nova"}
1851	a92bc605-bdc5-4b98-a218-87aad821ed20	0	0	2026-11-12 19:49:38.201555	1	29	1181	{"entry_id":"594","language_id":"2","value":"Organization"}
1852	f6e95c05-6e4e-412f-a768-369a05e8a601	0	0	2026-11-12 19:49:38.209776	1	29	1182	{"entry_id":"594","language_id":"1","value":"Organiza\\u00E7\\u00E3o"}
1853	4fa615e5-e961-46e4-acd1-1588a5d5db89	0	0	2026-11-12 19:49:38.218967	1	29	1183	{"entry_id":"595","language_id":"2","value":"An organization cannot have as parent an organization below its hierarchy"}
1854	c13e8909-762b-4846-a3a7-77fd73c79f53	0	0	2026-11-12 19:49:38.22977	1	29	1184	{"entry_id":"595","language_id":"1","value":"Uma organiza\\u00E7\\u00E3o n\\u00E3o pode ter como pai outra organiza\\u00E7\\u00E3o que est\\u00E1 abaixo da sua hierarquia."}
1855	cfeaf897-9f30-4438-87f1-a8cf8af1f0e4	0	0	2026-11-12 19:49:38.238558	1	29	1185	{"entry_id":"596","language_id":"1","value":"N\\u00E3o \\u00E9 poss\\u00EDvel apagar esta entrada pois ela est\\u00E1 sendo usada em uma ou mais tradu\\u00E7\\u00F5es."}
1856	13326ec8-e9ed-4fe8-a82d-731e8c99013d	0	0	2026-11-12 19:49:38.247726	1	29	1186	{"entry_id":"596","language_id":"2","value":"The entry cannot be removed because it is being used by one or more translations."}
1857	a97b4994-b14c-4023-9120-2047540a1b2e	0	0	2026-11-12 19:49:38.255138	1	29	1187	{"entry_id":"597","language_id":"1","value":"N\\u00E3o \\u00E9 poss\\u00EDvel apagar esta a\\u00E7\\u00E3o pois ela est\\u00E1 sendo usada por uma ou mais p\\u00E1ginas."}
1858	8972c162-916f-428c-8d66-25a51b082e98	0	0	2026-11-12 19:49:38.264383	1	29	1188	{"entry_id":"597","language_id":"2","value":"The action cannot be removed because it is being used by one or more pages."}
1859	426e7fc6-3eb0-4101-b4ff-07302f361901	0	0	2026-11-12 19:49:38.275949	1	29	1189	{"entry_id":"598","language_id":"1","value":"N\\u00E3o \\u00E9 poss\\u00EDvel apagar este par\\u00E2metro pois ele est\\u00E1 sendo usado por uma ou mais configura\\u00E7\\u00F5es."}
1860	5292ca62-94b7-43aa-a051-fa497d80f3f0	0	0	2026-11-12 19:49:38.284073	1	29	1190	{"entry_id":"598","language_id":"2","value":"The parameter cannot be removed because it is being used by one or more configurations."}
1861	c2519d1d-e55d-4b02-82d8-92b7092bda89	0	0	2026-11-12 19:49:38.296364	1	29	1191	{"entry_id":"599","language_id":"1","value":"N\\u00E3o \\u00E9 poss\\u00EDvel apagar este par\\u00E2metro pois ele est\\u00E1 sendo usado por uma ou mais a\\u00E7\\u00F5es."}
1862	b2422b5f-922f-4307-8a9d-72cd9155ed76	0	0	2026-11-12 19:49:38.304617	1	29	1192	{"entry_id":"599","language_id":"2","value":"The parameter cannot be removed because it is being used by one or more actions."}
1863	b9caf836-12cb-4180-a513-a17a2cc204fb	0	0	2026-11-12 19:49:38.314431	1	29	1193	{"entry_id":"600","language_id":"1","value":"A a\\u00E7\\u00E3o n\\u00E3o foi encontrada."}
1864	4a5d822c-032f-4270-8f0d-c36c9e8d40a9	0	0	2026-11-12 19:49:38.321553	1	29	1194	{"entry_id":"600","language_id":"2","value":"The action was not found."}
1865	1a15f5f9-ca3f-4c7f-95fd-7d3d41c1a871	0	0	2026-11-12 19:49:38.33043	1	29	1195	{"entry_id":"601","language_id":"1","value":"N\\u00E3o \\u00E9 poss\\u00EDvel remover o pr\\u00F3prio utilizador."}
1866	c09b6f1e-267c-4526-b260-173bdc02352a	0	0	2026-11-12 19:49:38.341262	1	29	1196	{"entry_id":"601","language_id":"2","value":"Users cannot delete themselves."}
1867	ce52086c-1749-46a7-90ad-d0f0e5225a57	0	0	2026-11-12 19:49:38.349545	1	29	1197	{"entry_id":"602","language_id":"1","value":"O c\\u00F3digo j\\u00E1 est\\u00E1 em uso por outra organiza\\u00E7\\u00E3o."}
1868	2859fb12-8c2c-41a6-bb1b-4a1ce0474f51	0	0	2026-11-12 19:49:38.360743	1	29	1198	{"entry_id":"602","language_id":"2","value":"The code is already in use by another organization."}
1869	348fe60f-ab3c-40b7-968f-cfe507afefa3	0	0	2026-11-12 19:49:38.37039	1	29	1199	{"entry_id":"603","language_id":"1","value":"O c\\u00F3digo \\u00E9 obrigat\\u00F3rio."}
1870	fe21f42b-1b64-4451-979e-e62c8ae19c41	0	0	2026-11-12 19:49:38.381097	1	29	1200	{"entry_id":"603","language_id":"2","value":"The code is required."}
1871	60d25dc9-1f40-483f-b232-adf78e47e4f6	0	0	2026-11-12 19:49:38.388997	1	29	1201	{"entry_id":"604","language_id":"1","value":"A configura\\u00E7\\u00E3o n\\u00E3o foi encontrada."}
1872	62368659-77e6-43da-812d-584a74a9a767	0	0	2026-11-12 19:49:38.400312	1	29	1202	{"entry_id":"604","language_id":"2","value":"The configuration was not found."}
1873	8a8aec93-330a-4f7d-8a5f-c2b42fe06967	0	0	2026-11-12 19:49:38.411465	1	29	1203	{"entry_id":"605","language_id":"1","value":"A descri\\u00E7\\u00E3o \\u00E9 obrigat\\u00F3ria."}
1874	c0bc05b8-7d5e-41ef-a92e-c18ad56989c6	0	0	2026-11-12 19:49:38.421058	1	29	1204	{"entry_id":"605","language_id":"2","value":"The description is required."}
1875	8723e0f6-779c-4696-b818-0f652ce01e55	0	0	2026-11-12 19:49:38.432931	1	29	1205	{"entry_id":"606","language_id":"1","value":"J\\u00E1 existe uma entrada de tradu\\u00E7\\u00E3o com este c\\u00F3digo."}
1876	60d06f47-0685-4ad8-a347-b901572f8509	0	0	2026-11-12 19:49:38.444599	1	29	1206	{"entry_id":"606","language_id":"2","value":"A translation entry with this code already exists."}
1877	cb4c94fc-45c8-492e-a308-74b4f79269cb	0	0	2026-11-12 19:49:38.454246	1	29	1207	{"entry_id":"607","language_id":"1","value":"A entrada de tradu\\u00E7\\u00E3o n\\u00E3o foi encontrada."}
1878	eb46c884-c9f8-4269-b3ec-ded8d695cf0f	0	0	2026-11-12 19:49:38.461712	1	29	1208	{"entry_id":"607","language_id":"2","value":"The translation entry was not found."}
1879	c3afa0c5-a965-46fe-bf9c-dc532e05bc05	0	0	2026-11-12 19:49:38.473546	1	29	1209	{"entry_id":"608","language_id":"1","value":"O grupo n\\u00E3o foi encontrado."}
1880	24a47fc2-97e6-48cf-b4ed-3818e1c98178	0	0	2026-11-12 19:49:38.483267	1	29	1210	{"entry_id":"608","language_id":"2","value":"The group was not found."}
1881	b98ce1a8-26ca-4557-b39c-46f8d1f812fd	0	0	2026-11-12 19:49:38.495857	1	29	1211	{"entry_id":"609","language_id":"1","value":"Uma organiza\\u00E7\\u00E3o n\\u00E3o pode ter como org\\u00E7\\u00E3o pai uma organiza\\u00E7\\u00E3o abaixo da sua hierarquia."}
1882	fa6f864e-a2c7-44fe-85d8-c7eb2342b182	0	0	2026-11-12 19:49:38.506248	1	29	1212	{"entry_id":"609","language_id":"2","value":"An organization cannot have as parent an organization below its hierarchy."}
1883	c565a243-881c-49e7-9763-cb626351a205	0	0	2026-11-12 19:49:38.514198	1	29	1213	{"entry_id":"610","language_id":"1","value":"A valida\\u00E7\\u00E3o Altcha falhou."}
1884	8843579b-944c-4738-8673-181a01727521	0	0	2026-11-12 19:49:38.526474	1	29	1214	{"entry_id":"610","language_id":"2","value":"The Altcha validation failed."}
1885	f8aebf3c-c7cb-4f56-bdc1-d6b8dfc8780c	0	0	2026-11-12 19:49:38.537384	1	29	1215	{"entry_id":"611","language_id":"1","value":"Os dados do provedor de autentica\\u00E7\\u00E3o s\\u00E3o inv\\u00E1lidos."}
1886	4ea3bfd7-11de-47d3-ba4e-f63525f5c879	0	0	2026-11-12 19:49:38.549938	1	29	1216	{"entry_id":"611","language_id":"2","value":"The authentication provider data is invalid."}
1887	4981d54a-2ec5-4de3-892f-075f22efcf6e	0	0	2026-11-12 19:49:38.559073	1	29	1217	{"entry_id":"612","language_id":"1","value":"Utilizador inv\\u00E1lido."}
1888	5b86d58a-a17f-4d15-a222-b387a2d48bf6	0	0	2026-11-12 19:49:38.571178	1	29	1218	{"entry_id":"612","language_id":"2","value":"Invalid user."}
1889	4ed50e35-06dd-4aae-a180-5c25c5ea5f56	0	0	2026-11-12 19:49:38.580153	1	29	1219	{"entry_id":"613","language_id":"1","value":"O c\\u00F3digo do idioma \\u00E9 obrigat\\u00F3rio."}
1890	217f6533-e76c-42fd-a77b-a1d4c073ec24	0	0	2026-11-12 19:49:38.592959	1	29	1220	{"entry_id":"613","language_id":"2","value":"The language code is required."}
1891	34d1d0db-1f38-4877-90e1-1da4aec2e361	0	0	2026-11-12 19:49:38.603979	1	29	1221	{"entry_id":"614","language_id":"1","value":"J\\u00E1 existe um idioma com este c\\u00F3digo ou localidade."}
1892	b829c08b-54dc-49b5-bfd0-8bcc4f490964	0	0	2026-11-12 19:49:38.616446	1	29	1222	{"entry_id":"614","language_id":"2","value":"A language with this code or locale already exists."}
1893	d9f072e5-241a-4c08-8540-e3458621fdfa	0	0	2026-11-12 19:49:38.624038	1	29	1223	{"entry_id":"615","language_id":"1","value":"O idioma n\\u00E3o foi encontrado."}
1894	39ff864f-b498-40fa-b135-c9ea76935f78	0	0	2026-11-12 19:49:38.633909	1	29	1224	{"entry_id":"615","language_id":"2","value":"The language was not found."}
1895	0d1d6c0f-da5b-4eef-9e51-afeeb2388fd7	0	0	2026-11-12 19:49:38.645281	1	29	1225	{"entry_id":"616","language_id":"1","value":"O link \\u00E9 obrigat\\u00F3rio."}
1896	edb54c81-5de3-48b9-b604-899cf9e1dafe	0	0	2026-11-12 19:49:38.653466	1	29	1226	{"entry_id":"616","language_id":"2","value":"The link is required."}
1897	26b2a7bb-e1d1-46cb-94d0-b300d848cbaa	0	0	2026-11-12 19:49:38.663823	1	29	1227	{"entry_id":"617","language_id":"1","value":"O membro n\\u00E3o foi encontrado."}
1898	1275bda1-387e-4da6-9777-432406ed4564	0	0	2026-11-12 19:49:38.671874	1	29	1228	{"entry_id":"617","language_id":"2","value":"The member was not found."}
1899	3460ffd3-eb76-49e3-9131-f629fdd8e1c4	0	0	2026-11-12 19:49:38.681417	1	29	1229	{"entry_id":"618","language_id":"1","value":"A associa\\u00E7\\u00E3o n\\u00E3o foi encontrada."}
1900	71d0f89a-9c3f-4c21-b930-ad9f4b1c1cf3	0	0	2026-11-12 19:49:38.693413	1	29	1230	{"entry_id":"618","language_id":"2","value":"The membership was not found."}
1901	3aeee91f-d122-4c11-88bd-3e927a86d519	0	0	2026-11-12 19:49:38.701601	1	29	1231	{"entry_id":"619","language_id":"1","value":"Falha ao processar o pedido com o servi\\u00E7o de IA."}
1902	75d6e71d-1f77-4002-82de-70cf5452119e	0	0	2026-11-12 19:49:38.713773	1	29	1232	{"entry_id":"619","language_id":"2","value":"Failed to process the request with the AI service."}
1903	786046a4-e6c2-4890-9289-812d4472463d	0	0	2026-11-12 19:49:38.724023	1	29	1233	{"entry_id":"620","language_id":"1","value":"A organiza\\u00E7\\u00E3o n\\u00E3o pode ser removida porque tem membros."}
1904	3db38d17-e2d2-44d3-92cf-12d7dbd6fbfa	0	0	2026-11-12 19:49:38.733972	1	29	1234	{"entry_id":"620","language_id":"2","value":"The organization cannot be removed because it has members."}
1905	7c3d9f5c-5647-4b2b-aa66-0dc341b6644d	0	0	2026-11-12 19:49:38.741017	1	29	1235	{"entry_id":"622","language_id":"1","value":"A organiza\\u00E7\\u00E3o n\\u00E3o foi encontrada."}
1906	570cfb6e-13b8-4fff-ab44-21fce4d173c3	0	0	2026-11-12 19:49:38.752439	1	29	1236	{"entry_id":"622","language_id":"2","value":"The organization was not found."}
1907	98cfc078-7f91-489a-908c-b1844a0f161d	0	0	2026-11-12 19:49:38.761416	1	29	1237	{"entry_id":"623","language_id":"1","value":"A p\\u00E1gina tem uma vers\\u00E3o inv\\u00E1lida."}
1908	ffefd8de-e5e2-4042-a18a-6e1a6f4a13e4	0	0	2026-11-12 19:49:38.770766	1	29	1238	{"entry_id":"623","language_id":"2","value":"The page has an invalid version."}
1909	c624224d-3579-41ac-bf67-848513c86a64	0	0	2026-11-12 19:49:38.781277	1	29	1239	{"entry_id":"624","language_id":"1","value":"A p\\u00E1gina tem subp\\u00E1ginas, n\\u00E3o \\u00E9 poss\\u00EDvel remov\\u00EA-la."}
1910	012538e6-76bc-4fcc-956d-8933318ec7f1	0	0	2026-11-12 19:49:38.79041	1	29	1240	{"entry_id":"624","language_id":"2","value":"The page has children, it cannot be removed."}
1911	f01a7094-0ac3-452a-93d8-c8f3b25d2830	0	0	2026-11-12 19:49:38.802349	1	29	1241	{"entry_id":"625","language_id":"1","value":"A p\\u00E1gina n\\u00E3o tem uma vers\\u00E3o anterior."}
1912	5e7c47bc-6b35-4319-92c9-87e4dd04d4e9	0	0	2026-11-12 19:49:38.810226	1	29	1242	{"entry_id":"625","language_id":"2","value":"The page has no previous version."}
1913	ed10c0ee-7f52-4d5f-bb45-6678dbec39f2	0	0	2026-11-12 19:49:38.821742	1	29	1243	{"entry_id":"626","language_id":"1","value":"A p\\u00E1gina n\\u00E3o tem uma vers\\u00E3o publicada."}
1914	2e7c41fb-cbd4-4065-b5da-5ef7aa186c2a	0	0	2026-11-12 19:49:38.833744	1	29	1244	{"entry_id":"626","language_id":"2","value":"The page has no published version."}
1915	528119a6-e8c2-4c1f-9cf8-7d3421b050e9	0	0	2026-11-12 19:49:38.846883	1	29	1245	{"entry_id":"627","language_id":"1","value":"J\\u00E1 existe uma p\\u00E1gina com este link."}
1916	1646471d-8760-4873-9152-3d5894d33d20	0	0	2026-11-12 19:49:38.857588	1	29	1246	{"entry_id":"627","language_id":"2","value":"A page with this link already exists."}
1917	f1859ad6-8f69-4e8a-9faa-b44d6fefa9c5	0	0	2026-11-12 19:49:38.867141	1	29	1247	{"entry_id":"628","language_id":"1","value":"O t\\u00EDtulo de menu da p\\u00E1gina \\u00E9 obrigat\\u00F3rio."}
1918	bbe3c123-f083-4e7c-b44b-5ed75416617a	0	0	2026-11-12 19:49:38.87889	1	29	1248	{"entry_id":"628","language_id":"2","value":"The page menu title is required."}
1919	a185cea1-90fc-4082-942d-225330954428	0	0	2026-11-12 19:49:38.891031	1	29	1249	{"entry_id":"629","language_id":"1","value":"A p\\u00E1gina n\\u00E3o foi encontrada."}
1920	f675caeb-b1ec-4835-b88a-668dfb50ad53	0	0	2026-11-12 19:49:38.901429	1	29	1250	{"entry_id":"629","language_id":"2","value":"The page was not found."}
1921	6f912f3a-7359-4351-b97a-7f9950f96743	0	0	2026-11-12 19:49:38.911996	1	29	1251	{"entry_id":"630","language_id":"1","value":"A vers\\u00E3o da p\\u00E1gina n\\u00E3o foi encontrada."}
1922	56f44c06-f475-40c6-b437-da9117c3c1c7	0	0	2026-11-12 19:49:38.923008	1	29	1252	{"entry_id":"630","language_id":"2","value":"The page version was not found."}
1923	a46f7a27-b04f-438b-aaee-204f0cea4e95	0	0	2026-11-12 19:49:38.932306	1	29	1253	{"entry_id":"631","language_id":"1","value":"O UID da vers\\u00E3o da p\\u00E1gina \\u00E9 obrigat\\u00F3rio."}
1924	eb70bce3-6eef-4c95-b4b1-ed813d860982	0	0	2026-11-12 19:49:38.942989	1	29	1254	{"entry_id":"631","language_id":"2","value":"The page version UID is required."}
1925	23072705-e50d-4b14-b41a-33d6464c8c86	0	0	2026-11-12 19:49:38.95552	1	29	1255	{"entry_id":"632","language_id":"1","value":"J\\u00E1 existe um par\\u00E2metro com este c\\u00F3digo."}
1926	5d2f4f8c-d1b0-4804-a541-9de9a3e6cadf	0	0	2026-11-12 19:49:38.966038	1	29	1256	{"entry_id":"632","language_id":"2","value":"A parameter with this code already exists."}
1927	8adac104-a4ef-4ff6-ad9e-eb12b5160fcb	0	0	2026-11-12 19:49:38.976253	1	29	1257	{"entry_id":"633","language_id":"1","value":"O par\\u00E2metro n\\u00E3o foi encontrado."}
1928	dd35054a-e013-492d-a81f-d8005068a443	0	0	2026-11-12 19:49:38.985567	1	29	1258	{"entry_id":"633","language_id":"2","value":"The parameter was not found."}
1929	4fb82531-e99a-4065-a019-1e6870627ecd	0	0	2026-11-12 19:49:38.99514	1	29	1259	{"entry_id":"634","language_id":"1","value":"O tipo de par\\u00E2metro n\\u00E3o foi encontrado."}
1930	1bbf049e-e02d-4bb3-b334-468d4e631031	0	0	2026-11-12 19:49:39.004413	1	29	1260	{"entry_id":"634","language_id":"2","value":"The parameter type was not found."}
1931	a5bb00e2-936b-4439-b89d-5835b1974fc4	0	0	2026-11-12 19:49:39.015959	1	29	1261	{"entry_id":"635","language_id":"1","value":"A organiza\\u00E7\\u00E3o pai n\\u00E3o foi encontrada."}
1932	bef5cfe9-8661-441f-8745-87c6c1e52d82	0	0	2026-11-12 19:49:39.026411	1	29	1262	{"entry_id":"635","language_id":"2","value":"The parent organization was not found."}
1933	0331a47c-66cc-4d5e-8cd2-8b86ab1f0c58	0	0	2026-11-12 19:49:39.03496	1	29	1263	{"entry_id":"636","language_id":"1","value":"Este perfil j\\u00E1 \\u00E9 membro desta organiza\\u00E7\\u00E3o."}
1934	fe5c8acb-f775-4918-9799-48ad2ae4f112	0	0	2026-11-12 19:49:39.04193	1	29	1264	{"entry_id":"636","language_id":"2","value":"This profile is already a member of this organization."}
1935	ba96efbd-e4c2-4775-97d8-d363e47edcf6	0	0	2026-11-12 19:49:39.053083	1	29	1265	{"entry_id":"637","language_id":"1","value":"O perfil n\\u00E3o foi encontrado."}
1936	49b190ba-1f60-4b08-a87a-d39f92ae0a71	0	0	2026-11-12 19:49:39.06048	1	29	1266	{"entry_id":"637","language_id":"2","value":"The profile was not found."}
1937	abab8e35-3f20-4275-8518-111eee6c2eda	0	0	2026-11-12 19:49:39.070195	1	29	1267	{"entry_id":"638","language_id":"1","value":"O prompt \\u00E9 obrigat\\u00F3rio."}
1938	8fb4e6ec-22ba-4aaa-b467-38e4ab06c74a	0	0	2026-11-12 19:49:39.080725	1	29	1268	{"entry_id":"638","language_id":"2","value":"The prompt is required."}
1939	77a02d26-f07c-4f17-9e8d-5b1381c350fb	0	0	2026-11-12 19:49:39.089571	1	29	1269	{"entry_id":"639","language_id":"1","value":"O campo publicado \\u00E9 obrigat\\u00F3rio."}
1940	b510342c-e5e0-4dd6-bee0-e94ec8a4560f	0	0	2026-11-12 19:49:39.098501	1	29	1270	{"entry_id":"639","language_id":"2","value":"The published field is required."}
1941	c8e058a3-ef78-4b51-a2fc-6cf62151c974	0	0	2026-11-12 19:49:39.105083	1	29	1271	{"entry_id":"640","language_id":"1","value":"A valida\\u00E7\\u00E3o do reCAPTCHA falhou."}
1942	e0146ccc-308b-4b1d-af6a-91682ee03476	0	0	2026-11-12 19:49:39.116211	1	29	1272	{"entry_id":"640","language_id":"2","value":"The reCAPTCHA validation failed."}
1943	15764cad-38cf-456a-90a8-814c31ceba4f	0	0	2026-11-12 19:49:39.125027	1	29	1273	{"entry_id":"641","language_id":"1","value":"A p\\u00E1gina de origem n\\u00E3o foi encontrada."}
1944	a919fba5-61d2-49ab-833b-d0be5ad42fad	0	0	2026-11-12 19:49:39.135448	1	29	1274	{"entry_id":"641","language_id":"2","value":"The source page was not found."}
1945	0d936b00-132e-406a-b9e7-f21d6c7918de	0	0	2026-11-12 19:49:39.144634	1	29	1275	{"entry_id":"642","language_id":"1","value":"O t\\u00EDtulo \\u00E9 obrigat\\u00F3rio."}
1946	a7ec0a91-b035-4f27-b0ad-80ce735b291f	0	0	2026-11-12 19:49:39.155284	1	29	1276	{"entry_id":"642","language_id":"2","value":"The title is required."}
1947	ea87c3e7-d1f8-4b59-be48-cd0b1a9cc64f	0	0	2026-11-12 19:49:39.164207	1	29	1277	{"entry_id":"643","language_id":"1","value":"A tradu\\u00E7\\u00E3o n\\u00E3o foi encontrada."}
1948	8bf7f9ca-008e-4227-80a8-60ca4c1da2ae	0	0	2026-11-12 19:49:39.175849	1	29	1278	{"entry_id":"643","language_id":"2","value":"The translation was not found."}
1949	032594f1-eda0-4b58-8dd1-3b0e5fd649b2	0	0	2026-11-12 19:49:39.185563	1	29	1279	{"entry_id":"644","language_id":"1","value":"O c\\u00F3digo do tipo \\u00E9 obrigat\\u00F3rio."}
1950	0743092d-42c8-499c-9ef8-6002f0a779c0	0	0	2026-11-12 19:49:39.196006	1	29	1280	{"entry_id":"644","language_id":"2","value":"The type code is required."}
1951	c3aa49c6-a267-4937-acf8-3884e23700ce	0	0	2026-11-12 19:49:39.20402	1	29	1281	{"entry_id":"645","language_id":"1","value":"O UID \\u00E9 obrigat\\u00F3rio."}
1952	fc786302-040b-434d-83e2-b6ab3491ad66	0	0	2026-11-12 19:49:39.213383	1	29	1282	{"entry_id":"645","language_id":"2","value":"The UID is required."}
1953	f1f1b796-bf4f-49ce-ab77-d24ff3b5f1dd	0	0	2026-11-12 19:49:39.225903	1	29	1283	{"entry_id":"646","language_id":"1","value":"J\\u00E1 existe um utilizador com este nome de utilizador ou e-mail."}
1954	058deada-1b4b-4e57-ae44-edb186fb5caa	0	0	2026-11-12 19:49:39.233841	1	29	1284	{"entry_id":"646","language_id":"2","value":"A user with this username or email already exists."}
1955	e1a8160f-78ef-432c-8be1-6ed68df89cbc	0	0	2026-11-12 19:49:39.245839	1	29	1285	{"entry_id":"647","language_id":"1","value":"N\\u00E3o \\u00E9 poss\\u00EDvel remover o utilizador, pois pertence a mais do que uma organiza\\u00E7\\u00E3o."}
1956	bbd40f66-ce1a-4211-b096-e8b0b7abf19e	0	0	2026-11-12 19:49:39.256257	1	29	1286	{"entry_id":"647","language_id":"2","value":"Cannot remove the user because they belong to more than one organization."}
1957	3e86612e-ad3b-4cd0-b252-a1a0754e6f33	0	0	2026-11-12 19:49:39.268304	1	29	1287	{"entry_id":"648","language_id":"1","value":"O utilizador precisa de pertencer a pelo menos uma organiza\\u00E7\\u00E3o."}
1958	7ce342cc-971e-45e4-b7d7-db1832170ace	0	0	2026-11-12 19:49:39.274713	1	29	1288	{"entry_id":"648","language_id":"2","value":"The user needs to belong to at least one organization."}
1959	9b24a00c-26ea-4738-a144-45eb9851a654	0	0	2026-11-12 19:49:39.282344	1	29	1289	{"entry_id":"649","language_id":"1","value":"O utilizador n\\u00E3o est\\u00E1 ativo."}
1960	64436bae-b9cc-4b3d-b30b-395854628765	0	0	2026-11-12 19:49:39.295706	1	29	1290	{"entry_id":"649","language_id":"2","value":"The user is not active."}
1961	8b33e181-b2b7-4bb3-908a-978b4d9b8778	0	0	2026-11-12 19:49:39.305244	1	29	1291	{"entry_id":"650","language_id":"1","value":"O utilizador n\\u00E3o foi encontrado."}
1962	d6b3f507-aaab-494d-bf59-60ff98f14e48	0	0	2026-11-12 19:49:39.316801	1	29	1292	{"entry_id":"650","language_id":"2","value":"The user was not found."}
1963	e4d8c2ae-0746-4333-9223-3767d8048b5c	0	0	2026-11-12 19:49:39.32425	1	29	1293	{"entry_id":"651","language_id":"1","value":"Utilizador n\\u00E3o autorizado."}
1964	0c3138e6-fc49-4578-b374-f2fba1fdc310	0	0	2026-11-12 19:49:39.336325	1	29	1294	{"entry_id":"651","language_id":"2","value":"User unauthorized."}
1965	a93cc501-9263-4566-8aa0-41a38b86b196	0	0	2026-11-12 19:49:39.344153	1	29	1295	{"entry_id":"652","language_id":"1","value":"J\\u00E1 existe um utilizador registado com este e-mail."}
1966	7e2b89eb-d591-47c1-8b5e-7846e17d675e	0	0	2026-11-12 19:49:39.353841	1	29	1296	{"entry_id":"652","language_id":"2","value":"A user with this email already exists."}
1967	8b91120b-b46e-4b1c-81bd-ea136c1d9199	0	0	2026-11-12 19:49:39.363962	1	29	1297	{"entry_id":"653","language_id":"1","value":"J\\u00E1 existe um utilizador com este nome de utilizador."}
1968	97fcf557-fa60-41bc-b08f-275a90808063	0	0	2026-11-12 19:49:39.371434	1	29	1298	{"entry_id":"653","language_id":"2","value":"A user with this username already exists."}
1969	a07bf365-c80e-467e-906d-b292659fed8d	0	0	2026-11-12 19:49:39.380473	1	29	1299	{"entry_id":"654","language_id":"1","value":"Voc\\u00EA recebeu um novo pedido de contacto em cluarwebsite.com"}
1970	348a1325-0844-476b-844b-4337c08eb3a0	0	0	2026-11-12 19:49:39.389216	1	29	1300	{"entry_id":"654","language_id":"2","value":"You received a new contact request on cluarwebsite.com"}
1971	fac3ca4f-4dff-4a8f-aab7-72d5b4650a82	0	0	2026-11-12 19:49:39.40063	1	29	1301	{"entry_id":"655","language_id":"2","value":"Organizations"}
1972	0b675895-2dd8-4769-abab-48c745f06c20	0	0	2026-11-12 19:49:39.408018	1	29	1302	{"entry_id":"655","language_id":"1","value":"Organiza\\u00E7\\u00F5es"}
1973	0b53d0b7-732c-4287-b12f-e1ea38f43fcd	0	0	2026-11-12 19:49:39.417802	1	29	1303	{"entry_id":"656","language_id":"2","value":"Page Organizations"}
1974	bb973971-ed07-4445-96e1-82463e086be7	0	0	2026-11-12 19:49:39.425113	1	29	1304	{"entry_id":"656","language_id":"1","value":"Organiza\\u00E7\\u00F5es da P\\u00E1gina"}
1975	f71a10d6-572f-4a76-8bc8-73889e054cec	0	0	2026-11-12 19:49:39.435841	1	29	1305	{"entry_id":"657","language_id":"2","value":"The page was reassigned to your organization."}
1976	989e3b4c-2c62-4979-93b8-ab3ab08ce4d2	0	0	2026-11-12 19:49:39.444968	1	29	1306	{"entry_id":"657","language_id":"1","value":"A p\\u00E1gina foi reatribu\\u00EDda \\u00E0 sua organiza\\u00E7\\u00E3o."}
1977	be23d8b5-6dda-4703-adca-ed6ae753af08	0	0	2026-11-12 19:49:39.45281	1	29	1307	{"entry_id":"621","language_id":"2","value":"The organization cannot be removed because it has pages."}
1978	9f69a329-a73d-4ff2-9ef9-f35a76c1286e	0	0	2026-11-12 19:49:39.461784	1	29	1308	{"entry_id":"621","language_id":"1","value":"A organiza\\u00E7\\u00E3o n\\u00E3o pode ser removida porque tem p\\u00E1ginas."}
1979	ae6130f8-d8d5-4ce4-aa5d-64e86c5f150d	0	0	2026-11-12 19:49:39.469365	1	29	1309	{"entry_id":"322","language_id":"2","value":"Close"}
1980	c30c2ddf-db68-4f1e-a4ca-4100df9ea05c	0	0	2026-11-12 19:49:39.478985	1	29	1310	{"entry_id":"322","language_id":"1","value":"Fechar"}
1981	86c52856-0238-4ec3-a7da-1bc91d4fcb4e	0	0	2026-11-12 19:49:39.510587	1	27	1	{"created_at":"2026-11-12 19:49:39","page_id":"1","profile_id":"1","status_id":"1","version":"1"}
1982	e47e89d0-61d1-46ba-8ffd-20300e17165a	0	0	2026-11-12 19:49:39.527075	1	27	2	{"created_at":"2026-11-12 19:49:39","page_id":"2","profile_id":"1","status_id":"1","version":"1"}
1983	6451e5b5-5289-4beb-951b-7c08c1750f83	0	0	2026-11-12 19:49:39.556325	1	13	1	{"content":"<p>See the official documentation online at:<\\/p><ul><li><a href=\\"https://github.com/netuno-org/cluar/blob/main/docs/README.md\\" target=\\"_blank\\">Official Documentation on GitHub<\\/a><\\/li><\\/ul><p>The offline version is in the <b>docs<\\/b> folder at the root of this project, that's where you'll find the initial README.<\\/p>","content_invert_background":"false","edit_mode":"","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"0","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"2","sorter":"1","style":"","title":"<p><span style=\\"font-size: 32px; font-family: inherit;\\">Documentation<\\/span><\\/p>","title_invert_background":"false","type":"Default"}
1984	3b78fc22-fc22-4cb3-9fd0-6327db7ce364	0	0	2026-11-12 19:49:39.571629	1	13	2	{"content":"<p>All technologies used here are free and open.<\\/p><p>Collaborate by suggesting improvements or reporting problems in <a href=\\"https://github.com/netuno-org/cluar/issues\\" target=\\"_blank\\">issues<\\/a>.<\\/p><p>To help the community post your questions and difficulties in the <a href=\\"https://forum.netuno.org/\\" target=\\"_blank\\">forum<\\/a>.&nbsp;<br><\\/p><p>Visit <a href=\\"https://www.netuno.org/\\" target=\\"_blank\\">Netuno<\\/a>'s website and follow us on social media and join our Discord server, the links are in the footer.<\\/p>","content_invert_background":"false","edit_mode":"","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"0","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"2","sorter":"2","style":"","title":"<p><span style=\\"font-size: 32px; font-family: inherit;\\">Open Source & Community<\\/span><\\/p>","title_invert_background":"false","type":"Default"}
1985	5f4829e8-58da-42fc-8e8d-e3afa553983b	0	0	2026-11-12 19:49:39.584397	1	13	3	{"content":"<p>Veja a documenta\\u00E7\\u00E3o oficial online em:<\\/p><ul><li><a href=\\"https://github.com/netuno-org/cluar/blob/main/docs/README-pt_PT.md\\" target=\\"_blank\\">Documenta\\u00E7\\u00E3o Oficial no GitHub<\\/a><\\/li><\\/ul><p>A vers\\u00E3o offline est\\u00E1 na pasta <b>docs<\\/b> que est\\u00E1 na raiz deste projeto, a\\u00ED \\u00E9 onde vai encontrar o README inicial.<\\/p>","content_invert_background":"false","edit_mode":"","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"0","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"1","sorter":"1","style":"","title":"<p><span style=\\"font-size: 32px; font-family: inherit;\\">Documenta\\u00E7\\u00E3o<\\/span><\\/p>","title_invert_background":"false","type":"Default"}
1986	28cad3d1-1f56-4489-9e1e-4dbc6b4dd212	0	0	2026-11-12 19:49:39.594974	1	13	4	{"content":"<p>Todas as tecnologias utilizadas aqui s\\u00E3o livres e abertas.<\\/p><p>Colabore sugerindo melhorias ou reportando problemas em&nbsp;<a href=\\"https://github.com/netuno-org/cluar/issues\\" target=\\"_blank\\">issues<\\/a>.<\\/p><p>Para ajudar a comunidade publique as tuas d\\u00FAvidas e dificuldades no <a href=\\"https://forum.netuno.org/\\" target=\\"_blank\\">forum<\\/a>.&nbsp;<br><\\/p><p>Visite o site do <a href=\\"https://www.netuno.org/\\" target=\\"_blank\\">Netuno<\\/a>&nbsp;e siga-nos nas redes sociais e participe no nosso servidor do Discord, os links est\\u00E3o no rodap\\u00E9.<\\/p>","content_invert_background":"false","edit_mode":"","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"0","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"1","sorter":"2","style":"","title":"<p><span style=\\"font-size: 32px; font-family: inherit;\\">C\\u00F3digo Aberto & Comunidade<\\/span><\\/p>","title_invert_background":"false","type":"Default"}
1987	2f825a5c-7c01-4dd4-b118-8440a940af0e	0	0	2026-11-12 19:49:39.940837	1	11	1	{"content":"<p><span style=\\"color: rgb(255, 255, 255); background-color: rgba(0, 0, 0, 0); font-size: 22px; font-family: inherit;\\">Aqui \\u00E9 onde voc\\u00EA lan\\u00E7a websites em uma outra dimens\\u00E3o.<\\/span><\\/p>","content_invert_background":"false","edit_mode":"","html_content":"","icon":"","image":"default-banner-background-rE58kEAs.jpg","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"1","position_x":"","position_y":"","sorter":"0","style":"","title":"<p><span style=\\"color: rgb(255, 255, 255); background-color: rgba(255, 255, 255, 0); font-size: 50px; font-family: inherit;\\">Prestes a Voar<\\/span><\\/p>","title_invert_background":"false","type":"Default"}
1988	abaea52c-a0da-4efc-9250-cb77fda1182d	0	0	2026-11-12 19:49:40.049197	1	11	2	{"content":"<p><span style=\\"color: rgb(255, 255, 255); background-color: rgba(0, 0, 0, 0); font-size: 22px; font-family: Arial;\\">Here is where you launch websites into another dimension.<\\/span><\\/p>","content_invert_background":"false","edit_mode":"","html_content":"","icon":"","image":"default-banner-background-7Sdi5LUU.jpg","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"2","position_x":"","position_y":"","sorter":"0","style":"","title":"<p><span style=\\"color: rgb(255, 255, 255); background-color: rgba(255, 255, 255, 0); font-size: 50px; font-family: Arial;\\">Ready to Fly<\\/span><\\/p>","title_invert_background":"false","type":"Default"}
1989	d10bcd01-00a6-48ef-b5a1-1b165239fa5a	0	0	2026-11-12 19:49:40.075913	1	5	1	{"code":"boolean","name":"Booleano"}
1990	fcf70abf-044d-48eb-973c-4b891bafca84	0	0	2026-11-12 19:49:40.08502	1	5	2	{"code":"number","name":"N\\u00FAmero"}
1991	38124242-709a-495b-a9cd-98b0abba1a93	0	0	2026-11-12 19:49:40.097643	1	5	3	{"code":"image","name":"Imagem"}
1992	182d4b3d-a031-451b-8365-b249fb6014ae	0	0	2026-11-12 19:49:40.108265	1	5	4	{"code":"color","name":"Cor"}
1993	27a6b0f6-f319-4534-bd98-0f482ef3da25	0	0	2026-11-12 19:49:40.11582	1	5	5	{"code":"text","name":"Texto"}
1994	4d2989a0-b566-4db6-8c19-4b0c43704be2	0	0	2026-11-12 19:49:40.121986	1	5	6	{"code":"html","name":"HTML"}
1995	b087cac8-c774-468d-990b-33b758ad8c8b	0	0	2026-11-12 19:49:40.151254	1	4	1	{"code":"footer-address","configuration_parameter_type_id":"5","description":"Rodap\\u00E9 - Endere\\u00E7o"}
1996	e2b2203c-bbf1-451f-843a-a3f2c2d058e9	0	0	2026-11-12 19:49:40.165829	1	4	2	{"code":"footer-email","configuration_parameter_type_id":"5","description":"Rodap\\u00E9 - E-mail"}
1997	2e6d6575-f9aa-4b91-a63a-78febb66c844	0	0	2026-11-12 19:49:40.175189	1	4	3	{"code":"footer-phone","configuration_parameter_type_id":"5","description":"Rodap\\u00E9 - Telefone"}
1998	043e8b31-7a99-440f-af52-cb1420644ae8	0	0	2026-11-12 19:49:40.185525	1	4	4	{"code":"map-latitude","configuration_parameter_type_id":"5","description":"Mapa - Latitude"}
1999	ec331b42-a308-4321-b61a-95523c7875bf	0	0	2026-11-12 19:49:40.192562	1	4	5	{"code":"map-longitude","configuration_parameter_type_id":"5","description":"Mapa - Longitude"}
2000	f11db668-13b7-461e-96e0-855800e43117	0	0	2026-11-12 19:49:40.204124	1	4	6	{"code":"contact-notification-recipient","configuration_parameter_type_id":"5","description":"Destinat\\u00E1rio da notifica\\u00E7\\u00E3o de contacto"}
2001	8857fef6-2eb4-416a-8a84-1cd1eeb70b09	0	0	2026-11-12 19:49:40.215601	1	4	7	{"code":"primary-color","configuration_parameter_type_id":"4","description":"Cor Prim\\u00E1ria"}
2002	74482a5f-b713-4150-81ff-3cd5ceaa8796	0	0	2026-11-12 19:49:40.229066	1	4	8	{"code":"background-color-light","configuration_parameter_type_id":"4","description":"Background Light"}
2003	2f50a50b-3e52-4f67-a198-cc51fffdf11e	0	0	2026-11-12 19:49:40.238099	1	4	9	{"code":"background-color-dark","configuration_parameter_type_id":"4","description":"Background Dark"}
2004	e8bee2cb-9add-4142-81bb-8de8a873db39	0	0	2026-11-12 19:49:40.249088	1	4	10	{"code":"logo","configuration_parameter_type_id":"3","description":"Logo"}
2005	410283ad-535a-4693-a7a6-25f319d2ec44	0	0	2026-11-12 19:49:40.257907	1	4	11	{"code":"text-font-base","configuration_parameter_type_id":"2","description":"Tamanho geral do texto"}
2006	ef31fec4-495f-40c8-8da8-e603d9b7eb92	0	0	2026-11-12 19:49:40.267003	1	4	12	{"code":"theme-switch","configuration_parameter_type_id":"1","description":"Habilitar switch de tema"}
2007	f21f68f6-9311-4f1d-8925-f051f00dbaa4	0	0	2026-11-12 19:49:40.274295	1	4	13	{"code":"favicon","configuration_parameter_type_id":"3","description":"Favicon (PNG)"}
2008	f9090653-f36b-430e-94d4-576af8e4d7cb	0	0	2026-11-12 19:49:40.285327	1	4	14	{"code":"title","configuration_parameter_type_id":"5","description":"T\\u00EDtulo do Website"}
2009	82dfe0e2-645d-42ec-93a4-ec9f8a7b0333	0	0	2026-11-12 19:49:40.311861	1	3	1	{"language_id":"0","parameter_id":"4","value":"38.7038342","value_img":""}
2010	481fe842-dad9-4176-8016-01215f78d5e2	0	0	2026-11-12 19:49:40.321951	1	3	2	{"language_id":"0","parameter_id":"5","value":"-8.9698548","value_img":""}
2011	66875158-299d-478d-9e55-e358402bc629	0	0	2026-11-12 19:49:40.33119	1	3	3	{"language_id":"1","parameter_id":"2","value":"meu@e-mail.org","value_img":""}
2012	2da8bf8e-df9f-4d14-a4c3-23e2d539981a	0	0	2026-11-12 19:49:40.342367	1	3	4	{"language_id":"2","parameter_id":"2","value":"my@e-mail.org","value_img":""}
2013	67203422-0f1b-49ab-a8d4-c48dc991df4a	0	0	2026-11-12 19:49:40.350756	1	3	5	{"language_id":"0","parameter_id":"1","value":"Netuno.org, Cluar CMS\\r\\nOpen Source","value_img":""}
2014	32423d33-3351-48f7-8b03-5710fff442cb	0	0	2026-11-12 19:49:40.361513	1	3	6	{"language_id":"0","parameter_id":"3","value":"99999 9999","value_img":""}
2015	ff9477ff-6287-49ce-a9d1-c9416f21edec	0	0	2026-11-12 19:49:40.368277	1	3	7	{"language_id":"0","parameter_id":"7","value":"#ff6e1a","value_img":""}
2016	7f3ff1e6-58c6-48f9-b55d-f97c2b6e077b	0	0	2026-11-12 19:49:40.376202	1	3	8	{"language_id":"0","parameter_id":"9","value":"#141414","value_img":""}
2017	ae221aa0-c876-4e2b-b0e4-11ad635bc7c8	2	2	2026-11-12 21:10:57.332716	1	27	3	{"created_at":"2026-11-12 21:10:57","page_id":"1","profile_id":"1","status_id":"2","version":"2"}
2018	bf0c99dc-43a8-4102-bb64-e3cc33953823	2	2	2026-11-12 21:10:57.889727	1	11	3	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"3","position_x":"","position_y":"","sorter":"10","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">banner<\\/span>","title_invert_background":"false","type":"Hero"}
2019	2ad3cc7d-34b7-46db-9e3d-d0988d10c8d2	2	2	2026-11-12 21:11:00.494087	2	27	1	{"created_at":"2026-11-12 19:49:39","page_id":"1","profile_id":"1","status_id":"2","version":"1"}
2020	9809ffcf-e60b-4d49-ad95-80d67874ef9b	2	2	2026-11-12 21:11:00.63262	2	27	3	{"created_at":"2026-11-12 21:10:57","page_id":"1","profile_id":"1","status_id":"1","version":"2"}
2021	6b51e07a-5008-4fbd-99f3-fd8d0ed043c7	2	2	2026-11-12 21:43:21.337096	1	27	4	{"created_at":"2026-11-12 21:43:21","page_id":"1","profile_id":"1","status_id":"2","version":"3"}
2022	89241201-436e-4d77-89ba-d70c778aca39	2	2	2026-11-12 21:43:21.46577	1	11	4	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"4","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2023	c2fc323b-200c-4003-bdc2-80f472eac441	2	2	2026-11-12 21:43:23.583051	2	27	3	{"created_at":"2026-11-12 21:10:57","page_id":"1","profile_id":"1","status_id":"2","version":"2"}
2024	58afa3d2-0efd-4d6d-bf1a-53d1a2df8607	2	2	2026-11-12 21:43:23.669092	2	27	4	{"created_at":"2026-11-12 21:43:21","page_id":"1","profile_id":"1","status_id":"1","version":"3"}
2025	872c6f94-99c1-4244-a36f-b4f8c9a3e0ca	2	2	2026-11-12 21:44:44.486698	1	27	5	{"created_at":"2026-11-12 21:44:44","page_id":"1","profile_id":"1","status_id":"2","version":"4"}
2026	0e480f5f-a419-418e-a8e5-0f4553a41372	2	2	2026-11-12 21:44:44.5886	1	11	5	{"content":"Desenhe o formul\\u00E1rio \\u2014 o Netuno gera a tabela na base de dados, o CRUD e as permiss\\u00F5es. Depois escreve o servi\\u00E7o em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"5","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2027	a7671c6c-98cb-4184-b42e-a3f27bbcd912	2	2	2026-11-12 21:44:44.664675	1	11	6	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"5","position_x":"","position_y":"","sorter":"20","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2028	9c281377-0361-4d55-b84d-a69b252fd6d0	2	2	2026-11-12 21:44:46.274306	2	27	4	{"created_at":"2026-11-12 21:43:21","page_id":"1","profile_id":"1","status_id":"2","version":"3"}
2029	b6de28b0-a6be-4d11-a013-31d4f5151b3b	2	2	2026-11-12 21:44:46.351799	2	27	5	{"created_at":"2026-11-12 21:44:44","page_id":"1","profile_id":"1","status_id":"1","version":"4"}
2030	66c658c0-3afc-450e-8c94-ea84033edb1c	2	2	2026-11-12 22:19:53.207232	1	27	6	{"created_at":"2026-11-12 22:19:53","page_id":"1","profile_id":"1","status_id":"2","version":"5"}
2031	a85cc9e6-c474-4c2d-bafa-74d0ee5cec63	2	2	2026-11-12 22:19:53.296186	1	11	7	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"6","position_x":"","position_y":"","sorter":"20","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2032	7a063876-7849-46ac-b955-d6441e3572c0	2	2	2026-11-12 22:19:55.280172	2	27	5	{"created_at":"2026-11-12 21:44:44","page_id":"1","profile_id":"1","status_id":"2","version":"4"}
2033	4e49a36b-f5d9-4b81-a656-58cfecd33828	2	2	2026-11-12 22:19:55.357037	2	27	6	{"created_at":"2026-11-12 22:19:53","page_id":"1","profile_id":"1","status_id":"1","version":"5"}
2034	749b4c0a-0769-4474-b237-480f63756703	2	2	2026-11-13 19:43:58.656345	1	27	7	{"created_at":"2026-11-13 19:43:58","page_id":"1","profile_id":"1","status_id":"2","version":"6"}
2035	3c110662-fb8a-48b4-a461-e141f59f6503	2	2	2026-11-13 19:43:59.182871	1	11	8	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"7","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2038	1b1e131e-276e-4017-a6f4-7adb6a617d28	2	2	2026-11-13 19:44:02.424338	2	27	6	{"created_at":"2026-11-12 22:19:53","page_id":"1","profile_id":"1","status_id":"2","version":"5"}
2036	df0f953c-c199-47fe-85c9-6bafa6ce77e8	2	2	2026-11-13 19:43:59.334377	1	17	1	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"7","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2037	4cf29365-8807-4774-acfd-95b3724524a5	2	2	2026-11-13 19:43:59.432842	1	19	1	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"1","sorter":"","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2039	4c209d4f-f19f-47a0-b632-3f666934ef99	2	2	2026-11-13 19:44:02.586865	2	27	7	{"created_at":"2026-11-13 19:43:58","page_id":"1","profile_id":"1","status_id":"1","version":"6"}
2040	58cd959b-35d3-48b8-9e2b-7fee9ce99ac4	2	2	2026-11-13 19:55:46.593315	1	27	8	{"created_at":"2026-11-13 19:55:46","page_id":"1","profile_id":"1","status_id":"2","version":"7"}
2041	f6a3099e-1e44-47cc-89aa-4f0a2e038cb7	2	2	2026-11-13 19:55:46.753844	1	11	9	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"8","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2042	e1b8a7d5-32e7-4deb-9bbb-8c629cd6c0fa	2	2	2026-11-13 19:55:46.858962	1	17	2	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"8","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2043	b8a76fb3-c1b4-4910-a813-cea205978a37	2	2	2026-11-13 19:55:46.947781	1	19	2	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"2","sorter":"0","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2044	3151e35d-0e20-41f6-973e-7d34a705461b	2	2	2026-11-13 19:55:46.965357	1	17	3	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"8","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"MadeWith"}
2045	b67f99f8-272d-4522-bfdf-73561cac5418	2	2	2026-11-13 19:55:47.041473	1	19	3	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"3","sorter":"","title":"<span>Feito Com<\\/span>","title_invert_background":"false"}
2046	76417792-4c0a-4ed1-8f7d-f1bbdd19dfb0	2	2	2026-11-13 19:55:49.89946	2	27	7	{"created_at":"2026-11-13 19:43:58","page_id":"1","profile_id":"1","status_id":"2","version":"6"}
2047	362b13ae-e216-4551-a82f-a2d31db1837d	2	2	2026-11-13 19:55:49.997459	2	27	8	{"created_at":"2026-11-13 19:55:46","page_id":"1","profile_id":"1","status_id":"1","version":"7"}
2048	6764ed23-5c78-46e1-abac-ff4e02f9d51f	2	2	2026-11-13 20:06:39.294129	1	27	9	{"created_at":"2026-11-13 20:06:39","page_id":"1","profile_id":"1","status_id":"2","version":"8"}
2049	46b643d9-a6c7-4438-a275-c81b36c77242	2	2	2026-11-13 20:06:39.547762	1	11	10	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"9","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2050	7549908f-3ed3-48f2-bc20-844a0d01b490	2	2	2026-11-13 20:06:39.659855	1	17	4	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"9","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2051	fae26eb6-2e5c-4835-9e79-bc17f4c0752d	2	2	2026-11-13 20:06:39.759678	1	19	4	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"4","sorter":"0","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2052	881b41fa-95e4-49a9-a3ef-9a0e2f521179	2	2	2026-11-13 20:06:39.783943	1	17	5	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"9","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"MadeWith"}
2053	d6c9e82a-f1ce-4f95-bdb7-be4c765a2fc2	2	2	2026-11-13 20:06:39.85603	1	19	5	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"5","sorter":"0","title":"<span>Feito Com<\\/span>","title_invert_background":"false"}
2054	4583c7b6-3ec2-4713-ab89-8073954c6b2f	2	2	2026-11-13 20:06:39.875164	1	17	6	{"content":"<p dir=\\"auto\\"><span data-lexical-text=\\"true\\">COMO FUNCIONA<\\/span><\\/p>","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"9","sorter":"40","style":"","title":"Quatro camadas, um s\\u00F3 servidor","title_invert_background":"false","type":"PillarsCard"}
2055	73249be6-176b-4bd3-a7c8-fd04a9fa0de1	2	2	2026-11-13 20:06:39.955212	1	19	6	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"6","sorter":"","title":"","title_invert_background":"false"}
2056	181073ec-a415-47c8-babc-0f6e575dad28	2	2	2026-11-13 20:06:41.984401	2	27	8	{"created_at":"2026-11-13 19:55:46","page_id":"1","profile_id":"1","status_id":"2","version":"7"}
2057	b4608ada-d230-4906-ba30-afb37ca27320	2	2	2026-11-13 20:06:42.087074	2	27	9	{"created_at":"2026-11-13 20:06:39","page_id":"1","profile_id":"1","status_id":"1","version":"8"}
2058	13c58195-8556-4171-8641-09bd26849d27	2	2	2026-11-13 20:10:09.727997	1	27	10	{"created_at":"2026-11-13 20:10:09","page_id":"1","profile_id":"1","status_id":"2","version":"9"}
2059	3431616e-bb31-4465-b56e-6e396cf8f980	2	2	2026-11-13 20:10:09.851276	1	11	11	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"10","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2060	4345555a-70f8-40f6-8843-7b499c0e27ac	2	2	2026-11-13 20:10:09.938573	1	17	7	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"10","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2061	cfb0394f-598b-4088-9cef-730adc553fbe	2	2	2026-11-13 20:10:10.000966	1	19	7	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"7","sorter":"0","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2095	b3c3fd67-3f26-4dea-889d-5819f0da966a	2	2	2026-11-13 20:30:32.52838	2	27	12	{"created_at":"2026-11-13 20:30:29","page_id":"1","profile_id":"1","status_id":"1","version":"11"}
2108	6bddcbd8-d089-45ac-bb93-2046f904dc4e	2	2	2026-11-13 20:37:05.141976	2	27	13	{"created_at":"2026-11-13 20:37:02","page_id":"1","profile_id":"1","status_id":"1","version":"12"}
2062	081d266e-ef77-44c6-8c90-013e9946aeff	2	2	2026-11-13 20:10:10.014176	1	17	8	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"10","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"MadeWith"}
2063	e30d0991-5b7e-41d8-9b84-52626e0aea87	2	2	2026-11-13 20:10:10.080328	1	19	8	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"8","sorter":"0","title":"<span>Feito Com<\\/span>","title_invert_background":"false"}
2064	be3911f3-8d3b-44d8-a395-260a4a91727a	2	2	2026-11-13 20:10:10.096768	1	17	9	{"content":"<p dir=\\"auto\\"><span data-lexical-text=\\"true\\">COMO FUNCIONA<\\/span><\\/p>","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"10","sorter":"40","style":"","title":"Quatro camadas, um s\\u00F3 servidor","title_invert_background":"false","type":"PillarsCard"}
2065	d7884b1a-d634-4d8c-9c87-ccbaf9f6eec6	2	2	2026-11-13 20:10:10.158712	1	19	9	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"9","sorter":"0","title":"","title_invert_background":"false"}
2066	11f746be-e625-4230-bf03-75a69fac3b7e	2	2	2026-11-13 20:10:10.176375	1	13	5	{"content":"<p dir=\\"auto\\"><span data-lexical-text=\\"true\\">Guias, refer\\u00EAncia de API e cursos em v\\u00EDdeo em doc.netuno.org e dev.netuno.org. Espreite antes de sair daqui.<\\/span><\\/p>","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"10","sorter":"50","style":"","title":"Documenta\\u00E7\\u00E3o","title_invert_background":"false","type":"DocsPanel"}
2067	7aa361d6-4707-4729-8adf-999ca8f06487	2	2	2026-11-13 20:10:11.582557	2	27	9	{"created_at":"2026-11-13 20:06:39","page_id":"1","profile_id":"1","status_id":"2","version":"8"}
2068	0dd7ac2e-5dfb-4eba-bfd8-49f269477e66	2	2	2026-11-13 20:10:11.650388	2	27	10	{"created_at":"2026-11-13 20:10:09","page_id":"1","profile_id":"1","status_id":"1","version":"9"}
2069	0f578103-7e40-41b3-9d91-33ba31f1836a	2	2	2026-11-13 20:16:48.595205	1	2	1	{"code":"doc-panel","description":"Painel - Documenta\\u00E7\\u00E3o"}
2070	e6aaf485-d5fc-4d52-a1d0-82fe89cf8b77	2	2	2026-11-13 20:17:43.236491	1	1	1	{"content":"Documenta\\u00E7\\u00E3o","image":"","indication":"Documenta\\u00E7\\u00E3o","language_id":"1","link":"https://doc.netuno.org/","parameter_id":"1","title":"Documenta\\u00E7\\u00E3o"}
2071	12a867cd-b7b2-4892-a2f8-300bdc98ba66	2	2	2026-11-13 20:18:59.412157	1	27	11	{"created_at":"2026-11-13 20:18:59","page_id":"1","profile_id":"1","status_id":"2","version":"10"}
2072	c4e1a5c8-128b-4909-b367-a9947d9b6fe0	2	2	2026-11-13 20:18:59.549408	1	11	12	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"11","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2073	a5a5e081-8297-4429-8fef-fa0906fc546c	2	2	2026-11-13 20:18:59.645092	1	17	10	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"11","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2074	ca76a9b6-5a57-4581-a9e9-08b26741c370	2	2	2026-11-13 20:18:59.717923	1	19	10	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"10","sorter":"0","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2075	d4a77490-5cb4-488e-adeb-f8753c2a791b	2	2	2026-11-13 20:18:59.734418	1	17	11	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"11","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"MadeWith"}
2076	b2c9565d-f4d1-44a3-9e82-12bd36e855bd	2	2	2026-11-13 20:18:59.802572	1	19	11	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"11","sorter":"0","title":"<span>Feito Com<\\/span>","title_invert_background":"false"}
2077	7412eb0a-8944-40b5-b434-ba286d491956	2	2	2026-11-13 20:18:59.819441	1	17	12	{"content":"<p dir=\\"auto\\"><span data-lexical-text=\\"true\\">COMO FUNCIONA<\\/span><\\/p>","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"11","sorter":"40","style":"","title":"Quatro camadas, um s\\u00F3 servidor","title_invert_background":"false","type":"PillarsCard"}
2078	399abc32-5d97-4db0-975a-85a17f958931	2	2	2026-11-13 20:18:59.891406	1	19	12	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"12","sorter":"0","title":"","title_invert_background":"false"}
2079	f5d6468a-4ae2-4357-b150-5d27c4116ca8	2	2	2026-11-13 20:18:59.910815	1	13	6	{"content":"<p dir=\\"auto\\"><span data-lexical-text=\\"true\\">Guias, refer\\u00EAncia de API e cursos em v\\u00EDdeo em doc.netuno.org e dev.netuno.org. Espreite antes de sair daqui.<\\/span><\\/p>","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"11","sorter":"50","style":"","title":"Documenta\\u00E7\\u00E3o","title_invert_background":"false","type":"DocsPanel"}
2080	813c6041-a0ae-4372-a8c7-7dcc42de51da	2	2	2026-11-13 20:18:59.982633	1	14	1	{"action_id":"1","page_content_id":"6","sorter":"10"}
2081	d71b340d-2875-4d78-b986-00dd92f7d888	2	2	2026-11-13 20:19:01.545329	2	27	10	{"created_at":"2026-11-13 20:10:09","page_id":"1","profile_id":"1","status_id":"2","version":"9"}
2082	a9ca5ea7-9b5d-49b5-b8fd-5e232dfea493	2	2	2026-11-13 20:19:01.640271	2	27	11	{"created_at":"2026-11-13 20:18:59","page_id":"1","profile_id":"1","status_id":"1","version":"10"}
2083	de31b5e5-9412-448c-92bc-94b09cf4b45e	2	2	2026-11-13 20:30:29.677978	1	27	12	{"created_at":"2026-11-13 20:30:29","page_id":"1","profile_id":"1","status_id":"2","version":"11"}
2084	ee30e89c-a0be-44c9-a46e-8d973af20686	2	2	2026-11-13 20:30:29.862601	1	11	13	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"12","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2094	75fd87e9-e450-4f9a-a062-ed7d3bacfb35	2	2	2026-11-13 20:30:32.441445	2	27	11	{"created_at":"2026-11-13 20:18:59","page_id":"1","profile_id":"1","status_id":"2","version":"10"}
2085	6be19283-f9b9-413e-993c-ba0a99e92a83	2	2	2026-11-13 20:30:29.959606	1	17	13	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"12","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2086	ee0d7eb7-5d1a-48dd-86df-7ef7a67418b0	2	2	2026-11-13 20:30:30.05017	1	19	13	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"13","sorter":"0","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2087	6cf53e86-19dd-44ba-ace8-737515c42155	2	2	2026-11-13 20:30:30.070849	1	17	14	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"12","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"MadeWith"}
2088	f4ef9dc7-0f3c-412b-a33b-6a962b26629e	2	2	2026-11-13 20:30:30.151718	1	19	14	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"14","sorter":"0","title":"<span>Feito Com<\\/span>","title_invert_background":"false"}
2089	ce1b915f-ad59-4e2f-be7d-2a8440bfc969	2	2	2026-11-13 20:30:30.170425	1	17	15	{"content":"<p dir=\\"auto\\"><span data-lexical-text=\\"true\\">COMO FUNCIONA<\\/span><\\/p>","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"12","sorter":"40","style":"","title":"Quatro camadas, um s\\u00F3 servidor","title_invert_background":"false","type":"PillarsCard"}
2090	f6647652-f0e2-40b4-a008-73403bdfdf4f	2	2	2026-11-13 20:30:30.247412	1	19	15	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"15","sorter":"0","title":"","title_invert_background":"false"}
2091	b60ed050-347a-4ca7-bce0-10e8decdcad2	2	2	2026-11-13 20:30:30.268755	1	13	7	{"content":"<p dir=\\"auto\\"><span data-lexical-text=\\"true\\">Guias, refer\\u00EAncia de API e cursos em v\\u00EDdeo em doc.netuno.org e dev.netuno.org. Espreite antes de sair daqui.<\\/span><\\/p>","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"12","sorter":"50","style":"","title":"Documenta\\u00E7\\u00E3o","title_invert_background":"false","type":"DocsPanel"}
2092	9f067e40-d1f1-4619-8069-f38a1fafb919	2	2	2026-11-13 20:30:30.338338	1	14	2	{"action_id":"1","page_content_id":"7","sorter":"10"}
2093	2e1c36e1-31d8-4bc0-8137-3c81ba2a3362	2	2	2026-11-13 20:30:30.358087	1	13	8	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"12","sorter":"60","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">content<\\/span>","title_invert_background":"false","type":"OrbitCta"}
2096	8545d2c8-43ea-49d0-b20c-30af5c1fa7f5	2	2	2026-11-13 20:37:02.837489	1	27	13	{"created_at":"2026-11-13 20:37:02","page_id":"1","profile_id":"1","status_id":"2","version":"12"}
2097	e28d8f32-831c-4da7-8138-bdff7b01ffa9	2	2	2026-11-13 20:37:02.929664	1	11	14	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"13","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.72 0.15 226);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2098	33999593-7ef9-4a08-8387-45312adc51c9	2	2	2026-11-13 20:37:03.001668	1	17	16	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"13","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2099	9858a5b0-2640-4216-acc5-1868569ec430	2	2	2026-11-13 20:37:03.064459	1	19	16	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"16","sorter":"0","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2100	b1fa7d42-8ab5-4a69-8d10-89318bc5649d	2	2	2026-11-13 20:37:03.082141	1	17	17	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"13","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"MadeWith"}
2101	9ee02609-5acb-45b3-bf29-571772d34aab	2	2	2026-11-13 20:37:03.146587	1	19	17	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"17","sorter":"0","title":"<span>Feito Com<\\/span>","title_invert_background":"false"}
2102	702c0a8d-677f-4d86-ab7f-3d434d67e009	2	2	2026-11-13 20:37:03.161943	1	17	18	{"content":"<p dir=\\"auto\\"><span data-lexical-text=\\"true\\">COMO FUNCIONA<\\/span><\\/p>","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"13","sorter":"40","style":"","title":"Quatro camadas, um s\\u00F3 servidor","title_invert_background":"false","type":"PillarsCard"}
2103	1a880490-2b24-4a49-aebe-3545b76d4736	2	2	2026-11-13 20:37:03.217816	1	19	18	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"18","sorter":"0","title":"","title_invert_background":"false"}
2104	ed6985ca-d3ea-4fa5-8cc5-0503221ce3a4	2	2	2026-11-13 20:37:03.234791	1	13	9	{"content":"<p dir=\\"auto\\"><span data-lexical-text=\\"true\\">Guias, refer\\u00EAncia de API e cursos em v\\u00EDdeo em doc.netuno.org e dev.netuno.org. Espreite antes de sair daqui.<\\/span><\\/p>","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"13","sorter":"50","style":"","title":"Documenta\\u00E7\\u00E3o","title_invert_background":"false","type":"DocsPanel"}
2105	d74f8d66-5022-4b89-aa7e-0e4289f6ad0c	2	2	2026-11-13 20:37:03.30958	1	14	3	{"action_id":"1","page_content_id":"9","sorter":"10"}
2106	9552247d-39e5-49a2-9bcc-502be20cb453	2	2	2026-11-13 20:37:03.325911	1	13	10	{"content":"<p dir=\\"auto\\"><span data-lexical-text=\\"true\\">C\\u00F3digo no GitHub, d\\u00FAvidas no Discord, discuss\\u00F5es no f\\u00F3rum. A comunidade responde e n\\u00E3o custa nada.<\\/span><\\/p>","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"13","sorter":"60","style":"","title":"Entre em \\u00F3rbita","title_invert_background":"false","type":"OrbitCta"}
2107	a12400c1-7671-487a-b20c-e61a850c98f9	2	2	2026-11-13 20:37:05.028265	2	27	12	{"created_at":"2026-11-13 20:30:29","page_id":"1","profile_id":"1","status_id":"2","version":"11"}
2109	c72dd05b-f147-402c-9c31-2872ec97ad20	2	2	2026-11-16 19:38:52.109261	1	30	658	{"code":"button-orbit-github","description":"Bot\\u00E3o Orbita - GitHub"}
2110	281f7c98-296a-4032-952a-ecce3c27c269	2	2	2026-11-16 19:39:14.749309	1	29	1311	{"entry_id":"658","language_id":"1","value":"GitHub"}
2111	74971e34-d8fa-47fb-a642-9baa76ad2be0	2	2	2026-11-16 19:41:04.269345	1	10	3	{"description":"","keywords":"","language_id":"1","link":"/ecossistemas","menu":"true","menu_title":"Ecossistema","navigable":"true","organization_id":"0","parent_id":"0","social_description":"","social_image":"","sorter":"10","status_id":"1","template":"Default","title":"Ecossistemas"}
2112	e3f734f4-2207-4dd7-adfe-c037591d8bf1	2	2	2026-11-16 19:41:04.333128	1	27	14	{"created_at":"2026-11-16 19:41:04","page_id":"3","profile_id":"1","status_id":"1","version":"1"}
2113	a5ecb56b-86c3-4e9d-a564-19950e3f484a	2	2	2026-11-16 19:41:04.560046	1	20	3	{"organization_id":"1","page_id":"3"}
2114	10f27fb1-22d2-4383-9795-22934e30dee7	2	2	2026-11-16 19:41:41.576679	3	10	3	{"action_id":"0","avatar":"","code":"","configuration_parameter_type_id":"0","content":"","content_invert_background":"false","created_at":"","default":"false","description":"","edit_mode":"","email":"","entry_id":"0","file":"","horizontal_gap":"","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","indication":"","keywords":"","language_id":"1","lg":"","link":"/ecossistemas","locale":"","md":"","menu":"true","menu_title":"Ecossistema","message":"","metadata":"","moment":"","name":"","navigable":"true","organization_id":"0","page_banner_id":"0","page_content_id":"0","page_functionality_id":"0","page_id":"0","page_listing_id":"0","page_row_col_id":"0","page_row_id":"0","page_slider_id":"0","page_slider_item_id":"0","page_version_id":"0","parameter_id":"0","parent_id":"0","position_x":"","position_y":"","profile_id":"0","profile_user_id":"0","recovery_key":"","recovery_limit":"","sm":"","social_description":"","social_image":"","sorter":"10","span":"","status_id":"1","style":"","subject":"","template":"Default","title":"Ecossistemas","title_invert_background":"false","type":"","user_group_id":"0","value":"","value_img":"","version":"","vertical_gap":"","xl":"","xs":"","xxl":"","xxxl":""}
2115	e6f2bf14-5f26-4a43-9ad7-57a6afd08844	2	2	2026-11-16 19:41:47.833683	3	10	1	{"action_id":"0","avatar":"","code":"","configuration_parameter_type_id":"0","content":"","content_invert_background":"false","created_at":"","default":"false","description":"","edit_mode":"","email":"","entry_id":"0","file":"","horizontal_gap":"","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","indication":"","keywords":"","language_id":"1","lg":"","link":"/","locale":"","md":"","menu":"true","menu_title":"In\\u00EDcio","message":"","metadata":"","moment":"","name":"","navigable":"true","organization_id":"0","page_banner_id":"0","page_content_id":"0","page_functionality_id":"0","page_id":"0","page_listing_id":"0","page_row_col_id":"0","page_row_id":"0","page_slider_id":"0","page_slider_item_id":"0","page_version_id":"0","parameter_id":"0","parent_id":"0","position_x":"","position_y":"","profile_id":"0","profile_user_id":"0","recovery_key":"","recovery_limit":"","sm":"","social_description":"","social_image":"","sorter":"10","span":"","status_id":"1","style":"","subject":"","template":"Default","title":"P\\u00E1gina Inicial","title_invert_background":"false","type":"","user_group_id":"0","value":"","value_img":"","version":"","vertical_gap":"","xl":"","xs":"","xxl":"","xxxl":""}
2116	b35bdb96-71e9-47c7-85f8-34e67cc76247	2	2	2026-11-16 19:42:26.695352	1	10	4	{"description":"","keywords":"","language_id":"1","link":"/ecossistema","menu":"true","menu_title":"Ecossistema","navigable":"true","organization_id":"0","parent_id":"0","social_description":"","social_image":"","sorter":"10","status_id":"1","template":"Default","title":"Ecossistema"}
2117	9d99dade-effd-4742-95ee-e69cba03d139	2	2	2026-11-16 19:42:26.74186	1	27	15	{"created_at":"2026-11-16 19:42:26","page_id":"4","profile_id":"1","status_id":"1","version":"1"}
2118	6c92e24e-0cfe-4384-b890-8eab995b608e	2	2	2026-11-16 19:42:26.874004	1	20	4	{"organization_id":"1","page_id":"4"}
2119	3f1d43b2-388a-4b64-a366-cb9abe5bf9b1	2	2	2026-11-16 19:43:32.254682	1	10	5	{"description":"","keywords":"","language_id":"1","link":"/","menu":"true","menu_title":"Inicio","navigable":"true","organization_id":"0","parent_id":"0","social_description":"","social_image":"","sorter":"20.0","status_id":"1","template":"Default","title":"Inicio"}
2120	3bb5d9e9-26ef-43d5-81ac-0c90ba4dc7c1	2	2	2026-11-16 19:43:32.307134	1	27	16	{"created_at":"2026-11-16 19:43:32","page_id":"5","profile_id":"1","status_id":"1","version":"1"}
2121	f04b21aa-4c2d-4d52-87d8-6533a2b6f83b	2	2	2026-11-16 19:43:32.428546	1	20	5	{"organization_id":"1","page_id":"5"}
2122	a851101c-4ddf-42ea-84bb-03c323cd7c9c	2	2	2026-11-16 19:46:39.999783	1	27	17	{"created_at":"2026-11-16 19:46:39","page_id":"5","profile_id":"1","status_id":"2","version":"2"}
2123	b4b13430-820a-495f-b270-df266fb1cf3b	2	2	2026-11-16 19:46:40.127771	1	11	15	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"17","position_x":"","position_y":"","sorter":"10","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">banner<\\/span>","title_invert_background":"false","type":"Hero"}
2124	e140b888-1c13-465b-883c-5f4da67914b7	2	2	2026-11-16 19:46:42.282306	2	27	16	{"created_at":"2026-11-16 19:43:32","page_id":"5","profile_id":"1","status_id":"2","version":"1"}
2125	4df282ad-832c-443d-b136-93bcf47cedc1	2	2	2026-11-16 19:46:42.368105	2	27	17	{"created_at":"2026-11-16 19:46:39","page_id":"5","profile_id":"1","status_id":"1","version":"2"}
2126	c98d0d9f-b318-4aea-ac95-de3e06add080	2	2	2026-11-16 19:47:14.449755	2	10	5	{"description":"","keywords":"","language_id":"1","link":"/","menu":"false","menu_title":"Inicio","navigable":"true","organization_id":"0","parent_id":"0","social_description":"","social_image":"","sorter":"20","status_id":"1","template":"Default","title":"Inicio"}
2127	1757b943-c0dc-42d3-9ef0-399c00d30726	2	2	2026-11-16 19:50:09.921574	1	27	18	{"created_at":"2026-11-16 19:50:09","page_id":"5","profile_id":"1","status_id":"2","version":"3"}
2128	263137ca-882c-4223-81c0-5407bd5d3ae6	2	2	2026-11-16 19:50:10.016777	1	11	16	{"content":"Desenhe o formul\\u00E1rio \\u2014 o Netuno gera a tabela na base de dados, o CRUD e as permiss\\u00F5es. Depois escreve o servi\\u00E7o em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"18","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.82 0.14 205);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2129	ff719d09-c23b-4a17-bbd5-8f4538038071	2	2	2026-11-16 19:50:12.724321	2	27	17	{"created_at":"2026-11-16 19:46:39","page_id":"5","profile_id":"1","status_id":"2","version":"2"}
2130	4841edea-46b4-4d74-9a79-d61903af58c5	2	2	2026-11-16 19:50:12.794728	2	27	18	{"created_at":"2026-11-16 19:50:09","page_id":"5","profile_id":"1","status_id":"1","version":"3"}
2131	3c8a72d0-fad2-4b78-b0f0-373e6733dad8	2	2	2026-11-16 19:52:17.562052	1	27	19	{"created_at":"2026-11-16 19:52:17","page_id":"5","profile_id":"1","status_id":"2","version":"4"}
2139	e29e1254-f79f-4161-88e5-15ef72c6fcd5	2	2	2026-11-16 19:54:25.907223	1	27	20	{"created_at":"2026-11-16 19:54:25","page_id":"5","profile_id":"1","status_id":"2","version":"5"}
2147	4b1e476d-5c1b-4e41-ba13-444d11394e80	2	2	2026-11-16 19:54:27.977656	2	27	19	{"created_at":"2026-11-16 19:52:17","page_id":"5","profile_id":"1","status_id":"2","version":"4"}
2132	bbdf2765-299d-4b96-90f6-f89cd2aa7dcf	2	2	2026-11-16 19:52:17.646674	1	11	17	{"content":"Desenhe o formul\\u00E1rio \\u2014 o Netuno gera a tabela na base de dados, o CRUD e as permiss\\u00F5es. Depois escreve o servi\\u00E7o em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"19","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.82 0.14 205);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2133	0efdc197-edea-43dc-be1f-49fa34ead676	2	2	2026-11-16 19:52:17.70574	1	17	19	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"19","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2134	08c568a7-9d0f-4148-883e-5622799d4b13	2	2	2026-11-16 19:52:17.764781	1	19	19	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"19","sorter":"","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2135	22501c49-551d-42d0-953c-9cc794e4e917	2	2	2026-11-16 19:52:17.783466	1	17	20	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"19","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"MadeWith"}
2136	9aa453b9-9e7e-4cfe-b1c4-741e00bdcacf	2	2	2026-11-16 19:52:17.874156	1	19	20	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"20","sorter":"","title":"<span>Feito Com<\\/span>","title_invert_background":"false"}
2137	8276d6af-68e9-4f94-90d0-d7e611c212ab	2	2	2026-11-16 19:52:20.091912	2	27	18	{"created_at":"2026-11-16 19:50:09","page_id":"5","profile_id":"1","status_id":"2","version":"3"}
2138	e6c7e4dd-4998-42ea-91e0-414a46b0a75e	2	2	2026-11-16 19:52:20.174826	2	27	19	{"created_at":"2026-11-16 19:52:17","page_id":"5","profile_id":"1","status_id":"1","version":"4"}
2140	3c4dda17-88a6-4064-862e-b478911129db	2	2	2026-11-16 19:54:25.989036	1	11	18	{"content":"Desenhe o formul\\u00E1rio \\u2014 o Netuno gera a tabela na base de dados, o CRUD e as permiss\\u00F5es. Depois escreve o servi\\u00E7o em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"20","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.82 0.14 205);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2141	e630e98e-b5f6-4d1d-8069-548dc219f7f0	2	2	2026-11-16 19:54:26.050646	1	17	21	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"20","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2142	3d5acbaf-aaa4-4a80-9e46-24379df5e79c	2	2	2026-11-16 19:54:26.106198	1	19	21	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"21","sorter":"0","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2143	756cd6e6-4d37-41b5-a9da-78932f0cd402	2	2	2026-11-16 19:54:26.123012	1	17	22	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"20","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"MadeWith"}
2144	3549f974-bf66-4c18-a777-667a2bbe224f	2	2	2026-11-16 19:54:26.196767	1	19	22	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"22","sorter":"0","title":"<span>Feito Com<\\/span>","title_invert_background":"false"}
2145	7bb9f7f7-c868-43d0-8c2e-554bbf8092a5	2	2	2026-11-16 19:54:26.214084	1	17	23	{"content":"COMO FUNCIONA","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"20","sorter":"40","style":"","title":"Quatro camadas, um s\\u00F3 servidor","title_invert_background":"false","type":"PillarsCard"}
2146	7ff08efe-ff22-40e7-b398-f4e7f06df9ed	2	2	2026-11-16 19:54:26.275143	1	19	23	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"23","sorter":"","title":"<span>Pillares<\\/span>","title_invert_background":"false"}
2148	33f2f5b0-b835-4991-8737-c14f80f07842	2	2	2026-11-16 19:54:28.075568	2	27	20	{"created_at":"2026-11-16 19:54:25","page_id":"5","profile_id":"1","status_id":"1","version":"5"}
2149	20dc7cdf-4131-447e-8b08-516b1ef1b573	2	2	2026-11-16 19:58:10.735121	1	27	21	{"created_at":"2026-11-16 19:58:10","page_id":"5","profile_id":"1","status_id":"2","version":"6"}
2150	2d0dcdd7-d370-4e58-93ef-d6e48ee84c1a	2	2	2026-11-16 19:58:10.814275	1	11	19	{"content":"Desenhe o formul\\u00E1rio \\u2014 o Netuno gera a tabela na base de dados, o CRUD e as permiss\\u00F5es. Depois escreve o servi\\u00E7o em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"21","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.82 0.14 205);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2151	76be0681-69e3-4422-a173-8e5a4b944e4a	2	2	2026-11-16 19:58:10.870837	1	17	24	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"21","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2152	88a5a7ce-7f97-49fe-8cd1-3cf29bd9c9a3	2	2	2026-11-16 19:58:10.925215	1	19	24	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"24","sorter":"0","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2153	d25a1fe5-fc6c-4984-bad8-46ef891fd921	2	2	2026-11-16 19:58:10.938013	1	17	25	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"21","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"MadeWith"}
2154	74cc6130-4cf7-4828-ad75-7bf70fedad52	2	2	2026-11-16 19:58:11.011184	1	19	25	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"25","sorter":"0","title":"<span>Feito Com<\\/span>","title_invert_background":"false"}
2155	1e3aaaf0-1247-4a66-8b6d-49f9d96f1917	2	2	2026-11-16 19:58:11.024553	1	17	26	{"content":"COMO FUNCIONA","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"21","sorter":"40","style":"","title":"Quatro camadas, um s\\u00F3 servidor","title_invert_background":"false","type":"PillarsCard"}
2156	96a8004a-9cde-4434-8d15-3fe6394c96b2	2	2	2026-11-16 19:58:11.079658	1	19	26	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"26","sorter":"0","title":"<span>Pillares<\\/span>","title_invert_background":"false"}
2157	70bef7d5-0bc6-464f-a63a-daf5ceee93bb	2	2	2026-11-16 19:58:11.097396	1	13	11	{"content":"Guias, refer\\u00EAncia de API e cursos em v\\u00EDdeo em doc.netuno.org e dev.netuno.org. Espreite antes de sair daqui.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"21","sorter":"50","style":"","title":"Documenta\\u00E7\\u00E3o","title_invert_background":"false","type":"DocsPanel"}
2158	a9f61646-36a5-4c9e-a568-fb3bd6552b12	2	2	2026-11-16 19:58:11.151677	1	13	12	{"content":"C\\u00F3digo no GitHub, d\\u00FAvidas no Discord, discuss\\u00F5es no f\\u00F3rum. A comunidade responde e n\\u00E3o custa nada.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"21","sorter":"60","style":"","title":"Entre em \\u00F3rbita","title_invert_background":"false","type":"OrbitCta"}
2159	3f71bb7d-b65c-42c2-9a6b-9ea501dfe47f	2	2	2026-11-16 19:58:13.255106	2	27	20	{"created_at":"2026-11-16 19:54:25","page_id":"5","profile_id":"1","status_id":"2","version":"5"}
2160	4df402f8-1377-467c-8fc4-605f212b889a	2	2	2026-11-16 19:58:13.328852	2	27	21	{"created_at":"2026-11-16 19:58:10","page_id":"5","profile_id":"1","status_id":"1","version":"6"}
2161	68388c1e-927b-4ee4-b0b1-e2779c50d9ae	2	2	2026-11-16 20:01:01.849475	1	27	22	{"created_at":"2026-11-16 20:01:01","page_id":"4","profile_id":"1","status_id":"2","version":"2"}
2162	add952f8-9996-4f2e-9dee-8726429269cb	2	2	2026-11-16 20:01:01.92364	1	13	13	{"content":"Aplica\\u00E7\\u00F5es oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"22","sorter":"10","style":"","title":"O que n\\u00F3s constru\\u00EDmos com o <span style=\\"color: oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Ecosystem"}
2163	dbfc7c77-7c4e-42ce-ac53-f5189af97c1f	2	2	2026-11-16 20:01:04.962915	2	27	15	{"created_at":"2026-11-16 19:42:26","page_id":"4","profile_id":"1","status_id":"2","version":"1"}
2164	1504c99a-4c02-4336-a356-003e05c5b704	2	2	2026-11-16 20:01:05.0339	2	27	22	{"created_at":"2026-11-16 20:01:01","page_id":"4","profile_id":"1","status_id":"1","version":"2"}
2165	1153a281-9b26-4c75-b8be-58fe57321df6	2	2	2026-11-16 20:14:46.743486	1	27	23	{"created_at":"2026-11-16 20:14:46","page_id":"4","profile_id":"1","status_id":"2","version":"3"}
2166	bca80331-4df3-4a11-a636-83ed265eb50b	2	2	2026-11-16 20:14:46.816522	1	13	14	{"content":"Aplica\\u00E7\\u00F5es oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"23","sorter":"10","style":"","title":"O que n\\u00F3s constru\\u00EDmos com o <span style=\\"color: oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Ecosystem"}
2167	21f788b0-122e-4e8d-9e08-bf594920a0cd	2	2	2026-11-16 20:14:46.862146	1	13	15	{"content":"CMS multil\\u00EDngue constru\\u00EDdo sobre o Netuno. \\u00C9 o motor deste website \\u2014 e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma \\u00E9 a plataforma a servir-se a si mesma.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"23","sorter":"20","style":"","title":"CLUAR","title_invert_background":"false","type":"CluarFeature"}
2168	fa8abf97-7a99-4c72-8ab6-d009138039c0	2	2	2026-11-16 20:14:48.297946	2	27	22	{"created_at":"2026-11-16 20:01:01","page_id":"4","profile_id":"1","status_id":"2","version":"2"}
2169	9278f2fe-1598-4d11-b87c-28b3e7a5f4e3	2	2	2026-11-16 20:14:48.372251	2	27	23	{"created_at":"2026-11-16 20:14:46","page_id":"4","profile_id":"1","status_id":"1","version":"3"}
2170	e5c7962d-38af-4124-b115-48e7d75ffd7b	2	2	2026-11-16 20:20:29.683176	1	27	24	{"created_at":"2026-11-16 20:20:29","page_id":"4","profile_id":"1","status_id":"2","version":"4"}
2171	e632a4cb-5ec9-4651-8c9a-a9130c34aedd	2	2	2026-11-16 20:20:29.755995	1	13	16	{"content":"Aplica\\u00E7\\u00F5es oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"24","sorter":"10","style":"","title":"O que n\\u00F3s constru\\u00EDmos com o <span style=\\"color: oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Ecosystem"}
2172	f411be76-f67e-48c5-b37b-9bc9c08d1cf0	2	2	2026-11-16 20:20:29.808452	1	13	17	{"content":"CMS multil\\u00EDngue constru\\u00EDdo sobre o Netuno. \\u00C9 o motor deste website \\u2014 e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma \\u00E9 a plataforma a servir-se a si mesma.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"24","sorter":"20","style":"","title":"CLUAR","title_invert_background":"false","type":"CluarFeature"}
2173	2744097f-d51f-4973-9b79-3e6cefabee54	2	2	2026-11-16 20:20:29.862011	1	17	27	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"24","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"ToolCard"}
2174	8cb22b71-07cd-4458-8fae-87ecaaf79d87	2	2	2026-11-16 20:20:30.057005	1	19	27	{"content":"Autentica\\u00E7\\u00E3o e gest\\u00E3o de sess\\u00E3o para frontends React sobre servi\\u00E7os Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"image-0aqWP0X4.jpg","image_alt":"","image_title":"","link":"","page_listing_id":"27","sorter":"","title":"<span>ReAuthKit<\\/span><p><br><\\/p>","title_invert_background":"false"}
2175	05216b40-cdd5-4bd7-88ac-0af3e0e75727	2	2	2026-11-16 20:20:30.12374	1	19	28	{"content":"Cria, instala e publica projetos a partir do terminal, com migra\\u00E7\\u00F5es inclu\\u00EDdas.","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"image-llIEL8Gh.jpg","image_alt":"","image_title":"","link":"","page_listing_id":"27","sorter":"","title":"<span>Netuno CLI<\\/span><p><br><\\/p>","title_invert_background":"false"}
2176	97922b31-bd9c-4100-9bc5-bf1ebd68ebba	2	2	2026-11-16 20:20:30.165438	1	19	29	{"content":"Ambiente e exemplos usados pela equipa para testar novas capacidades do n\\u00FAcleo.","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"image-nFOLfys4.jpg","image_alt":"","image_title":"","link":"","page_listing_id":"27","sorter":"","title":"<span>Netuno DEV<\\/span><p><br><\\/p>","title_invert_background":"false"}
2177	654bdc9f-19a4-4be5-8b4a-df18b3a99439	2	2	2026-11-16 20:20:31.895473	2	27	23	{"created_at":"2026-11-16 20:14:46","page_id":"4","profile_id":"1","status_id":"2","version":"3"}
2178	a7ddfd23-c416-41b6-9836-47cb04e04777	2	2	2026-11-16 20:20:31.954806	2	27	24	{"created_at":"2026-11-16 20:20:29","page_id":"4","profile_id":"1","status_id":"1","version":"4"}
2179	526b4b36-dbc5-4570-81c6-01001606c1ca	1	1	2026-11-16 20:21:37.064349	2	19	27	{"content":"Autentica\\u00E7\\u00E3o e gest\\u00E3o de sess\\u00E3o para frontends React sobre servi\\u00E7os Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"image-0aqWP0X4.jpg","image_alt":"","image_title":"","link":"","page_listing_id":"27","sorter":"0","title":"ReAuthKit","title_invert_background":"false"}
2180	0831babf-5cd0-4597-8678-f26daeff63d7	1	1	2026-11-16 20:21:58.558782	2	19	29	{"content":"Ambiente e exemplos usados pela equipa para testar novas capacidades do n\\u00FAcleo.","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"image-nFOLfys4.jpg","image_alt":"","image_title":"","link":"","page_listing_id":"27","sorter":"0","title":"Netuno DEV","title_invert_background":"false"}
2181	2efcf01e-bb18-484e-91e3-283b29b090fb	1	1	2026-11-16 20:22:19.485865	2	19	28	{"content":"Cria, instala e publica projetos a partir do terminal, com migra\\u00E7\\u00F5es inclu\\u00EDdas.","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"image-llIEL8Gh.jpg","image_alt":"","image_title":"","link":"","page_listing_id":"27","sorter":"0","title":"Netuno CLI","title_invert_background":"false"}
2211	cdb4596f-28a0-4896-a23f-3c6104c3af6e	2	2	2026-11-17 19:42:40.333455	1	30	662	{"code":"features-step-2-body","description":"Caracteristicas Etapa 2 - Descri\\u00E7\\u00E3o"}
2223	37136d9d-4312-4f56-b431-719e41a8c71f	2	2	2026-11-17 19:52:10.775499	1	30	668	{"code":"features-step-5-body","description":"Caracteristicas Etapa 5 - Descri\\u00E7\\u00E3o"}
2182	c2eac9b0-def4-4ba9-b6cf-c4ca5cd69cf0	2	2	2026-11-16 20:29:27.173101	1	10	6	{"description":"","keywords":"","language_id":"1","link":"/funcionalidades","menu":"true","menu_title":"Funcionalidades","navigable":"true","organization_id":"0","parent_id":"0","social_description":"","social_image":"","sorter":"20","status_id":"1","template":"Default","title":"Funcionalidades"}
2183	be2ed065-8719-4600-9de2-0726cbf9b0b1	2	2	2026-11-16 20:29:27.230295	1	27	25	{"created_at":"2026-11-16 20:29:27","page_id":"6","profile_id":"1","status_id":"1","version":"1"}
2184	ee8d8c2e-9f95-43fa-8df9-de8a5471932a	2	2	2026-11-16 20:29:27.374989	1	20	6	{"organization_id":"1","page_id":"6"}
2185	8978d369-2704-4ac2-bfaa-b0ac363441ab	2	2	2026-11-16 20:38:07.354755	1	27	26	{"created_at":"2026-11-16 20:38:07","page_id":"6","profile_id":"1","status_id":"2","version":"2"}
2186	da8430b1-46fc-4529-a0ce-407049e74ae5	2	2	2026-11-16 20:38:07.538305	1	13	18	{"content":"FUNCIONALIDADES","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"26","sorter":"10","style":"","title":"Do formul\\u00E1rio ao servi\\u00E7o em produ\\u00E7\\u00E3o, sem sair do <span style=\\"color:oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Features"}
2187	60c6ac36-1e71-4805-b088-d325f08bb6e2	2	2	2026-11-16 20:38:09.189333	2	27	25	{"created_at":"2026-11-16 20:29:27","page_id":"6","profile_id":"1","status_id":"2","version":"1"}
2188	0634dc83-0dc5-4ac1-872a-2b8566050d75	2	2	2026-11-16 20:38:09.280153	2	27	26	{"created_at":"2026-11-16 20:38:07","page_id":"6","profile_id":"1","status_id":"1","version":"2"}
2189	cc7fb6e3-88d6-4929-96c2-8e2559e6388b	2	2	2026-11-16 20:43:00.397129	1	27	27	{"created_at":"2026-11-16 20:43:00","page_id":"6","profile_id":"1","status_id":"2","version":"3"}
2190	4d9eb777-94f4-48d9-8612-392c6cf57d6e	2	2	2026-11-16 20:43:00.494232	1	13	19	{"content":"FUNCIONALIDADES","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"27","sorter":"10","style":"","title":"Do formul\\u00E1rio ao servi\\u00E7o em produ\\u00E7\\u00E3o, sem sair do <span style=\\"color:oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Features"}
2191	0f4cba82-f0ad-480e-84b5-cce42ee4690d	2	2	2026-11-16 20:43:00.573986	1	17	28	{"content":"Escreva cada servi\\u00E7o na linguagem que a equipa j\\u00E1 domina \\u2014 e misture-as no mesmo projeto.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"27","sorter":"20","style":"","title":"Poliglota no servidor","title_invert_background":"false","type":"Polyglot"}
2192	b21c33d4-5b07-4ccc-a111-97bba5dcad75	2	2	2026-11-16 20:43:00.634804	1	19	30	{"content":"Escreva cada servi\\u00E7o na linguagem que a equipa j\\u00E1 domina \\u2014 e misture-as no mesmo projeto.","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"28","sorter":"","title":"<span>Poliglota no servidor<\\/span>","title_invert_background":"false"}
2193	b9fa1585-34aa-4adb-afb8-be3be7352d5e	2	2	2026-11-16 20:43:03.291687	2	27	26	{"created_at":"2026-11-16 20:38:07","page_id":"6","profile_id":"1","status_id":"2","version":"2"}
2194	45d2cc5a-adac-4499-b7a1-fa46ea1876eb	2	2	2026-11-16 20:43:03.359192	2	27	27	{"created_at":"2026-11-16 20:43:00","page_id":"6","profile_id":"1","status_id":"1","version":"3"}
2195	92685a2a-17d7-452e-87e4-b9658deeb8e0	2	2	2026-11-16 20:47:10.576855	1	27	28	{"created_at":"2026-11-16 20:47:10","page_id":"6","profile_id":"1","status_id":"2","version":"4"}
2196	91a440fb-e450-4528-be3b-cdb0d2336f01	2	2	2026-11-16 20:47:10.674721	1	13	20	{"content":"FUNCIONALIDADES","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"28","sorter":"10","style":"","title":"Do formul\\u00E1rio ao servi\\u00E7o em produ\\u00E7\\u00E3o, sem sair do <span style=\\"color:oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Features"}
2197	1334b328-f2ca-40ff-8b65-018093ee8801	2	2	2026-11-16 20:47:10.72982	1	17	29	{"content":"Escreva cada servi\\u00E7o na linguagem que a equipa j\\u00E1 domina \\u2014 e misture-as no mesmo projeto.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"28","sorter":"20","style":"","title":"Poliglota no servidor","title_invert_background":"false","type":"Polyglot"}
2198	c0a206ff-f7f7-4988-b326-9710fe9333b4	2	2	2026-11-16 20:47:10.780411	1	19	31	{"content":"Escreva cada servi\\u00E7o na linguagem que a equipa j\\u00E1 domina \\u2014 e misture-as no mesmo projeto.","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"29","sorter":"0","title":"<span>Poliglota no servidor<\\/span>","title_invert_background":"false"}
2199	ae78e153-1c37-4241-882d-d75ceaf3f992	2	2	2026-11-16 20:47:10.794328	1	13	21	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"28","sorter":"30","style":"","title":"Tudo o que vem na caixa","title_invert_background":"false","type":"OrbitVisual"}
2200	b5783f1d-359c-4697-8ead-b8ed953e1f78	2	2	2026-11-16 20:47:12.212553	2	27	27	{"created_at":"2026-11-16 20:43:00","page_id":"6","profile_id":"1","status_id":"2","version":"3"}
2201	b880d875-37cc-4c83-9127-e58d5cdbb0c7	2	2	2026-11-16 20:47:12.306906	2	27	28	{"created_at":"2026-11-16 20:47:10","page_id":"6","profile_id":"1","status_id":"1","version":"4"}
2202	beeab74b-5b42-42ef-831c-b973b81335c2	2	2	2026-11-16 20:49:08.653107	1	10	7	{"description":"","keywords":"","language_id":"1","link":"https://doc.netuno.org/","menu":"true","menu_title":"Documenta\\u00E7\\u00E3o","navigable":"true","organization_id":"0","parent_id":"0","social_description":"","social_image":"","sorter":"30","status_id":"1","template":"Default","title":"Documeta\\u00E7\\u00E3o"}
2203	6447282b-ca7c-463b-bfe0-844dc2695039	2	2	2026-11-16 20:49:08.683444	1	27	29	{"created_at":"2026-11-16 20:49:08","page_id":"7","profile_id":"1","status_id":"1","version":"1"}
2204	3da00b72-c9eb-4413-be04-00c79906d8fe	2	2	2026-11-16 20:49:08.781326	1	20	7	{"organization_id":"1","page_id":"7"}
2205	d3009eb7-d962-4a87-bca7-c37d3f134a15	2	2	2026-11-17 19:38:48.36801	1	30	659	{"code":"features-step-1-title","description":"Caracteristicas Etapa 1 - Titulo"}
2206	093c2a30-7178-4d2c-837a-2cc4781b1484	2	2	2026-11-17 19:39:01.807922	1	29	1312	{"entry_id":"659","language_id":"1","value":"Formul\\u00E1rios e campos"}
2207	b227067a-f75e-4202-94c6-3992057d86e7	2	2	2026-11-17 19:40:23.530519	1	30	660	{"code":"features-step-1-body","description":"Caracteristicas Etapa 1 - Descri\\u00E7\\u00E3o"}
2208	a12667b9-963d-4312-93e8-ac39755fc2ce	2	2	2026-11-17 19:40:38.598604	1	29	1313	{"entry_id":"660","language_id":"1","value":"Desenha o formul\\u00E1rio; o Netuno cria a tabela, o CRUD e as permiss\\u00F5es por utilizador e grupo."}
2209	df10085d-5e12-41c5-a67e-276dfc6c37aa	2	2	2026-11-17 19:41:38.652958	1	30	661	{"code":"features-step-2-title","description":"Caracteristicas Etapa 2 - Titulo"}
2210	0c7e86ad-efe8-4b2d-9e44-6395512f70d0	2	2	2026-11-17 19:41:53.87991	1	29	1314	{"entry_id":"661","language_id":"1","value":"Servi\\u00E7os poliglotas"}
2212	37df8ba3-8edc-4c27-a826-32679ed2b7db	2	2	2026-11-17 19:42:55.148351	1	29	1315	{"entry_id":"662","language_id":"1","value":"Um ficheiro por endpoint, na linguagem que preferir. Guarda e corre \\u2014 sem compilar, sem reiniciar."}
2213	ec58e205-cd5c-415e-ba20-983607760ffd	2	2	2026-11-17 19:46:08.089181	1	30	663	{"code":"features-step-3-title","description":"Caracteristicas Etapa 3 - Titulo"}
2214	1a156358-ab1b-4a90-b6e1-030fac844b29	2	2	2026-11-17 19:46:23.39917	1	29	1316	{"entry_id":"663","language_id":"1","value":"Frontend integrado"}
2215	617167a9-ddfc-403f-9e9f-39cf646cf379	2	2	2026-11-17 19:47:14.299468	1	30	664	{"code":"features-step-3-body","description":"Caracteristicas Etapa 3 - Descri\\u00E7\\u00E3o"}
2218	5c68506b-9cc4-42f4-8017-1658b955d301	2	2	2026-11-17 19:48:32.795349	1	29	1318	{"entry_id":"665","language_id":"1","value":"Integra\\u00E7\\u00F5es"}
2219	4599a12d-0074-4b1e-ac56-6868ae0005cd	2	2	2026-11-17 19:49:58.914548	1	30	666	{"code":"features-step-4-body","description":"Caracteristicas Etapa 4 - Descri\\u00E7\\u00E3o"}
2220	83128b9f-d4e3-40d9-a322-7feceed69da9	2	2	2026-11-17 19:50:18.303099	1	29	1319	{"entry_id":"666","language_id":"1","value":"Firebase, REST, SOAP, Excel, Mail, SMS e PDF dispon\\u00EDveis como bibliotecas do servidor."}
2221	26a05bd1-4f48-4649-b6aa-6efde09717af	2	2	2026-11-17 19:51:07.96997	1	30	667	{"code":"features-step-5-titulo","description":"Caracteristicas Etapa 5 - Titulo"}
2222	f7bfbd6f-9606-48f5-adb9-88e223f9eb3c	2	2	2026-11-17 19:51:24.563187	1	29	1320	{"entry_id":"667","language_id":"1","value":"Consola e erros"}
2224	939a4b75-c179-4b26-a87a-08003ccbd8cd	2	2	2026-11-17 19:52:24.810317	1	29	1321	{"entry_id":"668","language_id":"1","value":"Servidor e UI na mesma consola, com os erros de runtime apanhados onde acontecem."}
2225	53ec63ef-f474-44c1-a12c-26d8ece187ad	2	2	2026-11-17 19:54:04.966965	2	30	667	{"code":"features-step-5-titulo","description":"Caracteristicas Etapa 5 - Titulo"}
2216	9fef8efa-a7a0-47a0-ba57-181999152a85	2	2	2026-11-17 19:47:27.5224	1	29	1317	{"entry_id":"664","language_id":"1","value":"React, Webpack e Sass/Less j\\u00E1 ligados, com Ant Design pronto a usar."}
2217	a2e45c2b-6620-413c-a3c3-a8fdb582bd1d	2	2	2026-11-17 19:48:17.290293	1	30	665	{"code":"features-step-4-title","description":"Caracteristicas Etapa 4 - Titulo"}
2226	b9db095b-7499-4c31-88f4-97f9cabfb4ef	2	2	2026-11-17 19:55:09.375228	2	30	667	{"code":"features-step-5-title","description":"Caracteristicas Etapa 5 - Titulo"}
2227	148d6bb5-e468-4f1f-a2fb-ba569a1ea549	2	2	2026-11-17 19:57:30.519045	2	30	659	{"code":"features-step-1-title","description":"Funcionalidades Etapa 1 - Titulo"}
2231	2e9678bc-f09d-4ddc-9920-c87eefbc467b	2	2	2026-11-17 19:58:20.039048	2	30	663	{"code":"features-step-3-title","description":"Funcionalidades Etapa 3 - Titulo"}
2232	e7825a71-62f3-4b94-a3a7-e333d0ad2938	2	2	2026-11-17 19:58:26.557977	2	30	664	{"code":"features-step-3-body","description":"Funcionalidades Etapa 3 - Descri\\u00E7\\u00E3o"}
2235	c010d97f-53ec-481d-92b4-4f71c4a7fab1	2	2	2026-11-17 19:58:48.114446	2	30	668	{"code":"features-step-5-body","description":"Funcionalidades Etapa 5 - Descri\\u00E7\\u00E3o"}
2236	5a579ce4-ece8-4b02-9464-14948b8a4724	2	2	2026-11-17 19:58:55.746906	2	30	667	{"code":"features-step-5-title","description":"Funcionalidades Etapa 5 - Titulo"}
2237	728befc1-4a6d-4595-93ce-d5bdd7e04dfe	2	2	2026-11-17 20:00:00.40038	1	30	669	{"code":"features-hint","description":"Funcionalidades - Dica"}
2228	1f72b495-36dd-4369-83db-1e429c4fed92	2	2	2026-11-17 19:57:42.330394	2	30	660	{"code":"features-step-1-body","description":"Funcionalidades Etapa 1 - Descri\\u00E7\\u00E3o"}
2229	562112ef-8ce8-4224-a6eb-2f9413d8bc9f	2	2	2026-11-17 19:57:52.650063	2	30	661	{"code":"features-step-2-title","description":"Funcionalidades Etapa 2 - Titulo"}
2230	754dfa59-7d80-4e31-81cc-20542ac49dbf	2	2	2026-11-17 19:58:05.919888	2	30	662	{"code":"features-step-2-body","description":"Funcionalidades Etapa 2 - Descri\\u00E7\\u00E3o"}
2233	c6188666-bce3-45a5-bf63-929a8b3703f8	2	2	2026-11-17 19:58:34.809648	2	30	665	{"code":"features-step-4-title","description":"Funcionalidades Etapa 4 - Titulo"}
2234	da22dcb2-8b19-46fe-912c-307ef8287be3	2	2	2026-11-17 19:58:41.593489	2	30	666	{"code":"features-step-4-body","description":"Funcionalidades Etapa 4 - Descri\\u00E7\\u00E3o"}
2238	0937d748-ed61-4562-9523-46c05d414ef4	2	2	2026-11-17 20:00:24.600992	1	29	1322	{"entry_id":"669","language_id":"1","value":"o mockup acompanha o scroll \\u2014 clique num passo para saltar"}
2239	40c64205-d617-4752-a809-c4255fc5553f	2	2	2026-11-17 20:01:50.016591	1	30	670	{"code":"features-step-1-cap","description":"Funcionalidades Etapa 1 - Capa"}
2240	3db1b558-041f-4f87-855e-7c0e052bdfc7	2	2	2026-11-17 20:02:21.187009	1	29	1323	{"entry_id":"670","language_id":"1","value":"backoffice"}
2241	82b17a91-04c0-4ba7-b883-baf0c5ce538e	2	2	2026-11-17 20:03:16.88871	1	30	671	{"code":"features-step-2-cap","description":"Funcionalidades Etapa 2 - Capa"}
2242	775d2b9e-cfba-4095-ab02-d380a1d0989b	2	2	2026-11-17 20:03:32.471917	1	29	1324	{"entry_id":"671","language_id":"1","value":"servico/pedidos.kt"}
2243	270fc27d-13b7-4d22-923d-4b6260ddce90	2	2	2026-11-17 20:04:52.195094	1	30	672	{"code":"features-step-3-cap","description":"Funcionalidades Etapa 3 - Capa"}
2244	25f7b9dd-c813-4a32-9a7c-ba81178e7943	2	2	2026-11-17 20:05:12.736669	1	29	1325	{"entry_id":"672","language_id":"1","value":"app/src \\u00B7 build a correr"}
2245	406836e1-a2d6-42c6-bf0a-99f057e05b2a	2	2	2026-11-17 20:06:29.585663	1	30	673	{"code":"features-step-4-cap","description":"Funcionalidades Etapa 4 - Capa"}
2246	4289cf84-858a-4dcd-ade1-bf179ba02f28	2	2	2026-11-17 20:06:50.492981	1	29	1326	{"entry_id":"673","language_id":"1","value":"integra\\u00E7\\u00E3o \\u00B7 exportar Excel"}
2247	39d6cefe-7e9c-4990-8740-34165aaae1b1	2	2	2026-11-17 20:07:47.511712	1	30	674	{"code":"features-step-5-cap","description":"Funcionalidades Etapa 5 - Capa"}
2248	855800a7-1ed2-4068-b03e-e5f46a31fd98	2	2	2026-11-17 20:08:06.583263	1	29	1327	{"entry_id":"674","language_id":"1","value":"consola \\u00B7 runtime"}
2249	f4cff5eb-c072-43d7-8a6e-b12ced3534b4	2	2	2026-11-17 20:10:52.145877	1	30	675	{"code":"features-step-1-kicker","description":"Funcionalidades Etapa 1 - Elemento"}
2250	c4ae9448-6fb3-432b-ada3-9bae6ebe1e6b	2	2	2026-11-17 20:11:10.589508	1	29	1328	{"entry_id":"675","language_id":"1","value":"GERA\\u00C7\\u00C3O AUTOM\\u00C1TICA"}
2251	0e0d5091-0945-4678-8e45-87895de9024d	2	2	2026-11-17 20:12:03.92138	1	30	676	{"code":"features-step-2-kicker","description":"Funcionalidades Etapa 2 - Elemento"}
2252	54d32dcc-4ab1-414f-bf8d-8aaa1cbe36e5	2	2	2026-11-17 20:12:20.266687	1	29	1329	{"entry_id":"676","language_id":"1","value":"REST EM TEMPO REAL"}
2253	a9a9191d-39d8-45b5-827d-df608637f269	2	2	2026-11-17 20:16:00.405193	1	30	677	{"code":"features-step-3-kicker","description":"Funcionalidades Etapa 3 - Elemento"}
2254	2f301f74-7b3b-4e6b-bd6e-c1c26973ddc0	2	2	2026-11-17 20:16:22.119055	1	29	1330	{"entry_id":"677","language_id":"1","value":"PRONTO A USAR"}
2255	473273a5-ae21-4067-8467-2a2dcb0766a3	2	2	2026-11-17 20:19:03.413671	1	30	678	{"code":"features-step-4-kicker","description":"Funcionalidades Etapa 4 - Elemento"}
2256	984a5b5c-afbe-45ca-8cbe-37f8599b720f	2	2	2026-11-17 20:19:18.261922	1	29	1331	{"entry_id":"678","language_id":"1","value":"OUT-OF-THE-BOX"}
2257	34c1480f-04f9-436d-9199-2374795b4a20	2	2	2026-11-17 20:20:11.450781	1	30	679	{"code":"features-step-5-kicker","description":"Funcionalidades Etapa 5 - Elemento"}
2258	5db10de3-febf-40aa-b483-b9488485288a	2	2	2026-11-17 20:20:31.411545	1	29	1332	{"entry_id":"679","language_id":"1","value":"OBSERVABILIDADE"}
2259	81f33e59-acdd-4ba4-a689-638d951c455c	2	2	2026-11-17 20:22:52.002254	1	30	680	{"code":"features-step-1-caption","description":"Funcionalidades Etapa 1 - Legenda"}
2260	0b432ac8-7719-4546-bf93-ca087d0791fd	2	2	2026-11-17 20:23:12.244928	1	29	1333	{"entry_id":"680","language_id":"1","value":"O campo que acaba de adicionar j\\u00E1 existe na base de dados e no backoffice."}
2261	a6a597d5-de3b-458d-921b-1a54df810218	2	2	2026-11-17 20:23:59.75779	1	30	681	{"code":"features-step-2-caption","description":"Funcionalidades Etapa 2 - Legenda"}
2262	ae46cdb8-6058-4183-9fc0-3a1fbeadd437	2	2	2026-11-17 20:24:17.717544	1	29	1334	{"entry_id":"681","language_id":"1","value":"JavaScript, Kotlin, Groovy, Python, Ruby ou Java no mesmo projeto."}
2263	0d6272f5-370b-46c1-b3dc-d1b6fffcc024	2	2	2026-11-17 20:25:00.202992	1	30	682	{"code":"features-step-3-caption","description":"Funcionalidades Etapa 3 - Legenda"}
2264	56c2877f-3935-40e0-a4c6-ab3763cf2078	2	2	2026-11-17 20:25:17.446404	1	29	1335	{"entry_id":"682","language_id":"1","value":"Sem configurar bundlers: o projeto arranca com o frontend ligado ao backend."}
2265	3756d6cb-680b-40f2-bace-eaba7b88a2f7	2	2	2026-11-17 20:26:01.20467	1	30	683	{"code":"features-step-4-caption","description":"Funcionalidades Etapa 4 - Legenda"}
2266	f68b7754-c79b-4bf9-9b0b-477eaa384ef9	2	2	2026-11-17 20:26:17.477987	1	29	1336	{"entry_id":"683","language_id":"1","value":"Tr\\u00EAs linhas para gerar um PDF ou enviar um SMS."}
2267	1f6ec27f-b55d-469c-a3ce-aa4668d992b4	2	2	2026-11-17 20:27:12.589107	1	30	684	{"code":"features-step-5-caption","description":"Funcionalidades Etapa 5 - Legenda"}
2268	ed39381d-13ad-4b71-b0e2-107bdc071130	2	2	2026-11-17 20:27:27.562403	1	29	1337	{"entry_id":"684","language_id":"1","value":"V\\u00EA o pedido, a query e o erro sem sair do browser."}
2269	b34931a7-dd33-45fd-80d9-147eda858efa	2	2	2026-11-17 20:29:42.095575	1	30	685	{"code":"polyglot-doc-link","description":"Poliglota Documeta\\u00E7\\u00E3o - Link"}
2270	8ecdd74d-f5b8-4a89-ad98-6b01e4cb4ce2	2	2	2026-11-17 20:30:05.471868	1	29	1338	{"entry_id":"685","language_id":"1","value":"Documenta\\u00E7\\u00E3o do poliglota"}
2271	038258aa-54e0-406b-aaeb-8ca3129fb4c1	2	2	2026-11-17 20:32:22.87118	1	30	686	{"code":"orbit-visual-data-bases","description":"\\u00D3rbita Visual - Base de Dados"}
2272	d9771803-0cc6-4862-80c1-07c5ff6d3adc	2	2	2026-11-17 20:32:35.120815	1	29	1339	{"entry_id":"686","language_id":"1","value":"BASES DE DADOS"}
2273	c9cd952a-3ee6-4b37-9dfd-4da0f879ccea	2	2	2026-11-17 20:33:35.280431	1	30	687	{"code":"orbit-visual-languages","description":"\\u00D3rbita Visual - Linguagens"}
2274	433b8129-53ad-47e3-8063-66d094c2e679	2	2	2026-11-17 20:33:39.949774	1	29	1340	{"entry_id":"687","language_id":"1","value":"LINGUAGENS"}
2275	17b535a3-d345-4557-8a00-04501239e21b	2	2	2026-11-17 20:34:50.64517	1	30	688	{"code":"orbit-visual-integrations","description":"\\u00D3rbita Visual - Integra\\u00E7\\u00F5es"}
2276	0166165a-5e9b-4f8a-a9d1-34aa122f56b1	2	2	2026-11-17 20:34:55.902474	1	29	1341	{"entry_id":"688","language_id":"1","value":"INTEGRA\\u00C7\\u00D5ES"}
2277	b568633f-a333-4b8e-8e6c-ab9611391bd9	2	2	2026-11-17 20:35:54.493077	1	30	689	{"code":"orbit-visual-frontend","description":"\\u00D3rbita Visual - Frontend"}
2278	30f7ca9d-2934-40c3-a0d7-73843a6c0e25	2	2	2026-11-17 20:35:58.714042	1	29	1342	{"entry_id":"689","language_id":"1","value":"FRONTEND"}
2279	82d13d55-52a6-420c-873f-8279346c69e6	2	2	2026-11-17 21:04:42.569929	1	30	690	{"code":"cluar-badge","description":"Cluar - Badge"}
2280	0c8b5baf-dce2-4030-95d4-3e392bb0c375	2	2	2026-11-17 21:04:50.366851	1	29	1343	{"entry_id":"690","language_id":"1","value":"CMS"}
2281	a48efcee-8587-4e93-908f-953caf2e5a85	2	2	2026-11-17 21:15:49.17591	1	30	691	{"code":"cluar-features-content-editor","description":"Cluar Recursos - Editor de Conte\\u00FAdos"}
2282	646ecc05-8a50-4688-9fa7-f6a4f332f544	2	2	2026-11-17 21:16:49.986016	1	29	1344	{"entry_id":"691","language_id":"1","value":"CLUAR - editor de conte\\u00FAdo"}
2283	29044aa5-4def-41e2-a081-cffa8cd8022c	2	2	2026-11-17 21:17:31.931717	2	30	691	{"code":"cluar-feature-content-editor","description":"Cluar Recursos - Editor de Conte\\u00FAdos"}
2284	08b706e1-40c2-40de-96ea-a858e0f2f262	2	2	2026-11-18 20:28:13.231407	1	2	2	{"code":"button-hero-action","description":"Bot\\u00E3o Principal - Instala\\u00E7\\u00E3o"}
2285	97d2d9a4-004d-4eae-95a6-905319499eff	2	2	2026-11-18 20:29:03.984048	1	1	2	{"content":"Instalar em 2 minutos","image":"","indication":"Instalar em 2 minutos","language_id":"1","link":"https://doc.netuno.org/docs/get-started/installation/","parameter_id":"2","title":"Instalar em 2 minutos"}
2286	4e49ff55-9399-4a97-83b4-a6bf724999a8	2	2	2026-11-18 20:30:31.531084	1	2	3	{"code":"button-hero-action-doc","description":"Bot\\u00E3o Principal - Ver Documenta\\u00E7\\u00E3o"}
2287	341a95cc-0a45-4359-b289-ea60110f213c	2	2	2026-11-18 20:31:12.49432	1	1	3	{"content":"Ver documenta\\u00E7\\u00E3o","image":"","indication":"Ver documenta\\u00E7\\u00E3o","language_id":"1","link":"https://doc.netuno.org/","parameter_id":"3","title":"Ver documenta\\u00E7\\u00E3o"}
2288	7f63443f-03cc-4181-b1b4-c056fc1418a7	2	2	2026-11-18 20:31:55.880591	1	27	30	{"created_at":"2026-11-18 20:31:55","page_id":"5","profile_id":"1","status_id":"2","version":"7"}
2289	a025cb7e-6e3c-4389-9389-31f725bc3b07	2	2	2026-11-18 20:31:56.06305	1	11	20	{"content":"Desenhe o formul\\u00E1rio \\u2014 o Netuno gera a tabela na base de dados, o CRUD e as permiss\\u00F5es. Depois escreve o servi\\u00E7o em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"30","position_x":"","position_y":"","sorter":"10","style":"","title":"Crie <span style=\\"color: oklch(0.82 0.14 205);\\">aplica\\u00E7\\u00F5es \\u00E1geis<\\/span>, adaptadas \\u00E0 sua l\\u00F3gica de neg\\u00F3cio","title_invert_background":"false","type":"Hero"}
2290	8f28d578-557a-4618-8b86-1ea27aa54264	2	2	2026-11-18 20:31:56.178017	1	12	1	{"action_id":"2","page_banner_id":"20","sorter":"10"}
2291	3135f14b-7ef7-4a50-8fc4-e7148e5d3a9a	2	2	2026-11-18 20:31:56.199747	1	12	2	{"action_id":"3","page_banner_id":"20","sorter":"20"}
2292	3d169958-5469-4e01-8a89-0cd7dbc2a1d5	2	2	2026-11-18 20:31:56.229157	1	17	30	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"30","sorter":"20","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"Reveal"}
2293	d30535c6-7b35-4b8c-aeb0-7ccb20b3a4f2	2	2	2026-11-18 20:31:56.331302	1	19	32	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"30","sorter":"0","title":"<span>Reveal<\\/span>","title_invert_background":"false"}
2294	1e2b13ab-3fdf-4e90-815a-1c93a59fe8f4	2	2	2026-11-18 20:31:56.40781	1	17	31	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"30","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"MadeWith"}
2295	7ca750f0-7cd8-44f5-8712-9def6b9c437f	2	2	2026-11-18 20:31:56.507437	1	19	33	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"31","sorter":"0","title":"<span>Feito Com<\\/span>","title_invert_background":"false"}
2296	c4070b9a-e42f-49fd-9c8e-18294e56fe17	2	2	2026-11-18 20:31:56.52258	1	17	32	{"content":"COMO FUNCIONA","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"30","sorter":"40","style":"","title":"Quatro camadas, um s\\u00F3 servidor","title_invert_background":"false","type":"PillarsCard"}
2297	bed18578-1cf2-4c06-9072-de3f9dd5ae11	2	2	2026-11-18 20:31:56.60474	1	19	34	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","image":"","image_alt":"","image_title":"","link":"","page_listing_id":"32","sorter":"0","title":"<span>Pillares<\\/span>","title_invert_background":"false"}
2298	11eaa9c1-9ad1-4321-8065-bde5b47f8a2e	2	2	2026-11-18 20:31:56.621266	1	13	22	{"content":"Guias, refer\\u00EAncia de API e cursos em v\\u00EDdeo em doc.netuno.org e dev.netuno.org. Espreite antes de sair daqui.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"30","sorter":"50","style":"","title":"Documenta\\u00E7\\u00E3o","title_invert_background":"false","type":"DocsPanel"}
2299	0c88fea2-d120-408a-a271-6dbc856ed1ae	2	2	2026-11-18 20:31:56.692707	1	13	23	{"content":"C\\u00F3digo no GitHub, d\\u00FAvidas no Discord, discuss\\u00F5es no f\\u00F3rum. A comunidade responde e n\\u00E3o custa nada.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"30","sorter":"60","style":"","title":"Entre em \\u00F3rbita","title_invert_background":"false","type":"OrbitCta"}
2300	ea448655-d573-43f2-ba89-6cbdbeb5b875	2	2	2026-11-18 20:31:58.942988	2	27	21	{"created_at":"2026-11-16 19:58:10","page_id":"5","profile_id":"1","status_id":"2","version":"6"}
2301	98b069dd-f066-4db3-8506-1b33b1c2fc7e	2	2	2026-11-18 20:31:59.059921	2	27	30	{"created_at":"2026-11-18 20:31:55","page_id":"5","profile_id":"1","status_id":"1","version":"7"}
2302	f4e68dfa-6c52-4c99-9bba-b94f53530996	2	2	2026-11-18 20:42:22.380285	1	2	4	{"code":"doc-panel-documentation","description":"Panel Doc - Documenta\\u00E7\\u00E3o"}
2303	b5beaeb1-ec5b-4db3-9afc-eec8e2b46fb8	2	2	2026-11-18 20:43:04.082687	1	30	692	{"code":"doc-panel-documentation","description":"Painel Doc - Documenta\\u00E7\\u00E3o"}
2304	f6b3519d-c33d-4ea2-a232-6e0d8f890de9	2	2	2026-11-18 20:43:15.005009	1	29	1345	{"entry_id":"692","language_id":"1","value":"Documenta\\u00E7\\u00E3o"}
2305	904e5d01-93a0-4376-a7c9-0d85de151286	2	2	2026-11-18 21:19:27.768919	1	30	693	{"code":"doc-panel-youtube","description":"Panel Doc - YouTube"}
2306	342cd730-2639-405e-b051-fbee4220ffa5	2	2	2026-11-18 21:19:37.239379	1	29	1346	{"entry_id":"693","language_id":"1","value":"YouTube"}
2307	30ac159f-dc45-464b-bd65-0e0c8e067959	2	2	2026-11-23 19:40:38.184384	1	30	694	{"code":"low-code-polyglot","description":"Low code e poliglota"}
2308	6480f2a6-7790-46c7-a379-a69a22cc7b37	2	2	2026-11-23 19:41:34.696669	2	30	694	{"code":"low-code-polyglot","description":"Low code e poliglota"}
2309	cd09c222-abc1-4646-a59d-8820f122ec70	2	2	2026-11-23 19:41:55.182725	1	29	1347	{"entry_id":"694","language_id":"1","value":"Low code e poliglota"}
2310	883195ec-6123-4162-bda4-2a050f13d98d	2	2	2026-11-23 19:44:51.187043	1	30	695	{"code":"hero-open-source","description":"Bot\\u00E3o Hero - Open source"}
2311	211e82a0-0191-4a33-a6ad-3b05c517e506	2	2	2026-11-23 19:45:02.146982	1	29	1348	{"entry_id":"695","language_id":"1","value":"OPEN SOURCE"}
2312	b8bdaa45-b2a4-4a47-bcdd-11296c0d94d7	2	2	2026-11-23 20:03:15.219228	1	30	696	{"code":"ecosystem-title","description":"Titulo - Ecossistema"}
2313	e2413c92-3fc6-4ab5-912f-cfd91e598fed	2	2	2026-11-23 20:03:28.212569	1	29	1349	{"entry_id":"696","language_id":"1","value":"ECOSSISTEMA"}
2314	b66b53db-d882-4bc4-a8f2-d5a82855a0bd	2	2	2026-11-23 20:30:11.782534	1	30	697	{"code":"pillars-forms-fields","description":"Pilares - Formul\\u00E1rios e Campos"}
2315	5551a56e-4fe5-456a-8508-466ad4b01477	2	2	2026-11-23 20:30:23.461934	1	29	1350	{"entry_id":"697","language_id":"1","value":"Formul\\u00E1rios e campos"}
2316	8ff27d91-fc45-449d-9e44-a25ac482f187	2	2	2026-11-23 20:31:39.544941	1	30	698	{"code":"pillars-forms-body","description":"Pilares - Formul\\u00E1rio - Descri\\u00E7\\u00E3o"}
2317	f74ec9e1-9c26-4c9a-9319-02768a0f9e98	2	2	2026-11-23 20:31:54.352391	1	29	1351	{"entry_id":"698","language_id":"1","value":"O formul\\u00E1rio define o modelo: tabelas, CRUD e permiss\\u00F5es por utilizador e grupo geradas automaticamente."}
2318	975913d3-021b-4c0d-8437-cb44dcc06779	2	2	2026-11-23 20:33:15.955886	1	30	699	{"code":"pillars-forms-more","description":"Pilares - Formul\\u00E1rios - Mais"}
2319	b045571c-476c-4075-8030-eeeb9e3b6dc9	2	2	2026-11-23 20:33:32.39621	1	29	1352	{"entry_id":"699","language_id":"1","value":"Ver como o CRUD \\u00E9 gerado"}
2320	dd60504f-597c-4e22-b1db-685f1e2c9198	2	2	2026-11-23 20:34:42.002694	1	30	700	{"code":"pillars-frontend-title","description":"Pilares - Frontend - Titulo"}
2321	8a556703-455e-434b-9845-060dcab9a4da	2	2	2026-11-23 20:34:56.053709	1	29	1353	{"entry_id":"700","language_id":"1","value":"Frontend poderoso"}
2322	144df17b-08e6-419c-885f-fe1dd6ed235c	2	2	2026-11-23 20:35:46.482754	1	30	701	{"code":"pillars-frontend-body","description":"Pilares - Frontend - Descri\\u00E7\\u00E3o"}
2323	741f8c48-1e40-4292-b0ce-579cfcbef864	2	2	2026-11-23 20:36:03.598549	1	29	1354	{"entry_id":"701","language_id":"1","value":"React, Webpack e Sass/Less ligados de origem, com Ant Design inclu\\u00EDdo."}
2324	c17b48e6-a65a-47e2-9e4d-27217fe539d4	2	2	2026-11-23 20:37:07.264849	1	30	702	{"code":"pillars-frontend-more","description":"Pilares - Frontend - Mais"}
2325	5ec8a9be-82ab-4ee2-b7db-05a6ec63b58a	2	2	2026-11-23 20:37:24.300303	1	29	1355	{"entry_id":"702","language_id":"1","value":"Ver estrutura do projeto"}
2326	41a38d99-5426-473a-a7be-38e461a40034	2	2	2026-11-23 20:42:13.380056	1	30	703	{"code":"pillars-rest-title","description":"Pilares - Rest - Titulo"}
2327	e130e3e1-f390-45dd-a8fc-6bc19e32ec51	2	2	2026-11-23 20:42:27.058318	1	29	1356	{"entry_id":"703","language_id":"1","value":"REST poliglota"}
2328	57f5abb8-d289-4bab-a866-f178b59cc8c1	2	2	2026-11-23 20:43:06.083197	1	30	704	{"code":"pillars-rest-body","description":"Pilares - Rest - Descri\\u00E7\\u00E3o"}
2329	0950235e-5a2d-4941-a0cd-e8ae65bafc1d	2	2	2026-11-23 20:43:18.204758	1	29	1357	{"entry_id":"704","language_id":"1","value":"Servi\\u00E7os em seis linguagens, recarregados em tempo real sem reiniciar o servidor."}
2330	2adbf73e-d971-418f-b061-98807ba58f5b	2	2	2026-11-23 20:44:06.951448	1	30	705	{"code":"pillars-rest-more","description":"Pilares - Rest - Mais"}
2331	07ec4eb8-8055-4edd-9474-8bfda3c2b73b	2	2	2026-11-23 20:44:23.200183	1	29	1358	{"entry_id":"705","language_id":"1","value":"Ver documenta\\u00E7\\u00E3o poliglota"}
2332	4bb75ee5-7083-4a6b-8401-c5e57a0ff5e1	2	2	2026-11-23 20:46:41.515614	1	30	706	{"code":"pillars-integrate-title","description":"Pilares - Integra\\u00E7\\u00E3o - Titulo"}
2333	9fc385ba-3fb3-48a8-9f1b-02a32ab2fb83	2	2	2026-11-23 20:46:56.271425	1	29	1359	{"entry_id":"706","language_id":"1","value":"Integre com o mundo"}
2334	853c8e5d-3487-4f7d-900c-d8dfd732961c	2	2	2026-11-23 20:47:44.467552	1	30	707	{"code":"pillars-integrate-body","description":"Pilares - Integra\\u00E7\\u00E3o - Descri\\u00E7\\u00E3o"}
2335	dc991aab-4451-46cc-ac20-690efcf47ae5	2	2	2026-11-23 20:48:14.228225	1	29	1360	{"entry_id":"707","language_id":"1","value":"Firebase, REST, SOAP, Excel, Mail, SMS e PDF prontos a chamar."}
2336	69a0b6f4-9730-4316-bcb2-94952c2a92b6	2	2	2026-11-23 20:49:09.956116	1	30	708	{"code":"pillars-integrate-more","description":"Pilares - Integra\\u00E7\\u00E3o - Mais"}
2337	3d0b23dc-fa9a-4b23-93e6-61816582cf55	2	2	2026-11-23 20:49:23.416453	1	29	1361	{"entry_id":"708","language_id":"1","value":"Ver bibliotecas "}
2338	285fca25-9ccf-479a-8769-6a8d1e1de84b	2	2	2026-11-24 19:14:59.313016	1	30	709	{"code":"count-label-languages","description":"Count Label - Linguagens"}
2339	0b7eb282-3247-4e51-afe6-09cb64d489b2	2	2	2026-11-24 19:15:53.64648	1	29	1362	{"entry_id":"709","language_id":"1","value":"Linguagens do servidor"}
2340	dbabb275-36e9-49a4-b0e2-0f187ddbebf4	2	2	2026-11-24 19:18:25.379247	1	30	710	{"code":"count-label-databases","description":"Count Label - Base de Dados"}
2341	f324cd78-5c04-4e8b-bef6-20b231f3a275	2	2	2026-11-24 19:18:54.773824	1	29	1363	{"entry_id":"710","language_id":"1","value":"Bases de dados suportadas"}
2342	fd5c2afb-2016-4142-9be1-4cb20bb99736	2	2	2026-11-24 19:23:41.575427	1	30	711	{"code":"stat-card-title","description":"Stat Card - Titulo"}
2343	f22b5f9c-e837-4aef-9f8a-49f1ad5b313f	2	2	2026-11-24 19:23:59.724151	1	29	1364	{"entry_id":"711","language_id":"1","value":"Menos custo de desenvolvimento"}
2344	a76eca2b-2aee-4db7-bdff-0b46c6aaea2a	2	2	2026-11-24 19:26:20.535516	1	30	712	{"code":"stat-card-body","description":"Stat Card - Descri\\u00E7\\u00E3o"}
2345	ee5993b0-a42d-4fd5-ba1f-e4d47d481db0	2	2	2026-11-24 19:26:38.871533	1	29	1365	{"entry_id":"712","language_id":"1","value":"Medido em projetos de clientes."}
2346	a4fd18d3-3981-41e5-a914-a70d4c0b9dc2	2	2	2026-11-24 19:30:11.031934	1	30	713	{"code":"stat-card-label","description":"Stat Card - Label"}
2347	bfc81be1-e6dc-41be-9134-e3f9a1da6f46	2	2	2026-11-24 19:30:32.073075	1	29	1366	{"entry_id":"713","language_id":"1","value":"Mais r\\u00E1pido a criar backoffice"}
2348	374dd88c-3434-4ec9-a848-7a7b4375e95e	2	2	2026-11-24 19:31:11.462698	1	30	714	{"code":"stat-card-note","description":"Stat Card - Note"}
2349	125f1665-f3e1-45e8-8c70-19b02d37adce	2	2	2026-11-24 19:31:40.471973	1	29	1367	{"entry_id":"714","language_id":"1","value":"Do formul\\u00E1rio ao CRUD completo."}
2350	b87553a8-c1b1-4e82-9a01-c5daefd554d8	2	2	2026-11-27 19:34:38.620429	1	27	31	{"created_at":"2026-11-27 19:34:38","page_id":"4","profile_id":"1","status_id":"2","version":"5"}
2351	f1c6b249-01fc-49fa-bd3e-f25f11fc45c9	2	2	2026-11-27 19:34:39.136215	1	13	24	{"content":"Aplica\\u00E7\\u00F5es oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"31","sorter":"10","style":"","title":"O que n\\u00F3s constru\\u00EDmos com o <span style=\\"color: oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Ecosystem"}
2352	0f833f58-bf1b-4cfd-b6c4-248b3084a297	2	2	2026-11-27 19:34:39.249986	1	13	25	{"content":"CMS multil\\u00EDngue constru\\u00EDdo sobre o Netuno. \\u00C9 o motor deste website \\u2014 e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma \\u00E9 a plataforma a servir-se a si mesma.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"31","sorter":"20","style":"","title":"CLUAR","title_invert_background":"false","type":"CluarFeature"}
2353	8c3032f5-3494-46c5-b4b2-f35d64dd65a7	2	2	2026-11-27 19:34:39.366051	1	17	33	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"31","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"ToolCard"}
2354	b9fa12d8-b44d-4966-a781-9cfc2ac9d57f	2	2	2026-11-27 19:34:39.5997	1	19	35	{"content":"Autentica\\u00E7\\u00E3o e gest\\u00E3o de sess\\u00E3o para frontends React sobre servi\\u00E7os Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-Cyt1OzYc.jpg","image_alt":"","image_title":"","link":"https://github.com/netuno-org/reauthkit","page_listing_id":"33","sorter":"0","title":"ReAuthKit","title_invert_background":"false"}
2355	0f5462e7-26cb-4131-b518-6c11e128165a	2	2	2026-11-27 19:34:39.65362	1	19	36	{"content":"Ambiente e exemplos usados pela equipa para testar novas capacidades do n\\u00FAcleo.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-jrGmV0R2.jpg","image_alt":"","image_title":"","link":"","page_listing_id":"33","sorter":"0","title":"Netuno DEV","title_invert_background":"false"}
2356	a5e3a72c-8fd6-4bd0-a8e7-02a38f5fc60d	2	2	2026-11-27 19:34:39.698738	1	19	37	{"content":"Cria, instala e publica projetos a partir do terminal, com migra\\u00E7\\u00F5es inclu\\u00EDdas.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-TkJN6Bxb.jpg","image_alt":"","image_title":"","link":"","page_listing_id":"33","sorter":"0","title":"Netuno CLI","title_invert_background":"false"}
2357	f1386d4a-d615-4bcb-a64c-db6a389e1205	2	2	2026-11-27 19:34:41.879572	2	27	24	{"created_at":"2026-11-16 20:20:29","page_id":"4","profile_id":"1","status_id":"2","version":"4"}
2358	94fa0d08-6ded-4595-8436-0e6bc6adb3f2	2	2	2026-11-27 19:34:42.028517	2	27	31	{"created_at":"2026-11-27 19:34:38","page_id":"4","profile_id":"1","status_id":"1","version":"5"}
2359	4ccab745-8af0-4610-a817-91c61669c84c	2	2	2026-11-27 20:06:40.383629	1	30	715	{"code":"button-tool-card","description":"Bot\\u00E3o Tool Card - Saiba Mais"}
2360	8ef119ac-e12b-4d40-990e-a9ae9e17c933	2	2	2026-11-27 20:06:48.941096	1	29	1368	{"entry_id":"715","language_id":"1","value":"Saiba mais"}
2361	16ff0691-7a6a-4e40-8886-40ad721d78eb	2	2	2026-11-27 20:10:29.12928	1	27	32	{"created_at":"2026-11-27 20:10:29","page_id":"4","profile_id":"1","status_id":"2","version":"6"}
2362	c3dbbeac-91fd-4d9a-96fd-bcb96865426f	2	2	2026-11-27 20:10:29.298831	1	13	26	{"content":"Aplica\\u00E7\\u00F5es oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"32","sorter":"10","style":"","title":"O que n\\u00F3s constru\\u00EDmos com o <span style=\\"color: oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Ecosystem"}
2363	bd41c0de-7107-418d-bc9b-940076b312fa	2	2	2026-11-27 20:10:29.407437	1	13	27	{"content":"CMS multil\\u00EDngue constru\\u00EDdo sobre o Netuno. \\u00C9 o motor deste website \\u2014 e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma \\u00E9 a plataforma a servir-se a si mesma.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"32","sorter":"20","style":"","title":"CLUAR","title_invert_background":"false","type":"CluarFeature"}
2364	c092c3fe-2d98-4492-a8ef-f7a6c8138f3f	2	2	2026-11-27 20:10:29.48642	1	17	34	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"32","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"ToolCard"}
2365	9584e210-87e9-4ea8-b7a7-fa45362fbceb	2	2	2026-11-27 20:10:29.628543	1	19	38	{"content":"Autentica\\u00E7\\u00E3o e gest\\u00E3o de sess\\u00E3o para frontends React sobre servi\\u00E7os Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-7OQOH8vS.jpg","image_alt":"","image_title":"","link":"https://github.com/netuno-org/reauthkit","page_listing_id":"34","sorter":"0","title":"ReAuthKit","title_invert_background":"false"}
2366	53dfb057-3ffa-49fb-8bdc-5a8467e17d5f	2	2	2026-11-27 20:10:32.772859	2	27	31	{"created_at":"2026-11-27 19:34:38","page_id":"4","profile_id":"1","status_id":"2","version":"5"}
2367	5c8e8b4e-e26d-4bf4-a7ed-185fce2f0479	2	2	2026-11-27 20:10:32.879051	2	27	32	{"created_at":"2026-11-27 20:10:29","page_id":"4","profile_id":"1","status_id":"1","version":"6"}
2368	34e894e7-5064-4e06-9bde-6bf0ca55d85d	2	2	2026-11-27 20:15:43.234584	1	27	33	{"created_at":"2026-11-27 20:15:43","page_id":"4","profile_id":"1","status_id":"2","version":"7"}
2369	ff45a11b-344e-4534-bf93-1f9f9d1bea9f	2	2	2026-11-27 20:15:43.440934	1	13	28	{"content":"Aplica\\u00E7\\u00F5es oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"33","sorter":"10","style":"","title":"O que n\\u00F3s constru\\u00EDmos com o <span style=\\"color: oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Ecosystem"}
2370	6af87383-5157-43ee-abed-17529fd09e76	2	2	2026-11-27 20:15:43.564374	1	13	29	{"content":"CMS multil\\u00EDngue constru\\u00EDdo sobre o Netuno. \\u00C9 o motor deste website \\u2014 e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma \\u00E9 a plataforma a servir-se a si mesma.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"33","sorter":"20","style":"","title":"CLUAR","title_invert_background":"false","type":"CluarFeature"}
2371	ff24fdc5-5a3a-415d-b032-dc6366f8a5d1	2	2	2026-11-27 20:15:43.662725	1	17	35	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"33","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"ToolCard"}
2372	2a38bfa8-ed4c-4bba-b1b5-2f9a8ae4c217	2	2	2026-11-27 20:15:43.821222	1	19	39	{"content":"Autentica\\u00E7\\u00E3o e gest\\u00E3o de sess\\u00E3o para frontends React sobre servi\\u00E7os Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-e82PRHEI.jpg","image_alt":"","image_title":"","link":"https://github.com/netuno-org/reauthkit","page_listing_id":"35","sorter":"0","title":"ReAuthKit","title_invert_background":"false"}
2373	2d347710-716f-4f5a-9c1a-a42cc121a5a4	2	2	2026-11-27 20:15:43.840738	1	19	40	{"content":"CMS - Uma solu\\u00E7\\u00E3o pronta para uso para gerenciamento de conte\\u00FAdo e site multil\\u00EDngue usando o Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","link":"https://github.com/netuno-org/cluar","page_listing_id":"35","sorter":"","title":"<span>Cluar<\\/span>","title_invert_background":"false"}
2374	9732b6a9-2c15-4dec-b0aa-ab7d8946949f	2	2	2026-11-27 20:15:46.7718	2	27	32	{"created_at":"2026-11-27 20:10:29","page_id":"4","profile_id":"1","status_id":"2","version":"6"}
2375	e961c771-f738-4fcf-815b-2b4d7b7c2f3e	2	2	2026-11-27 20:15:46.89041	2	27	33	{"created_at":"2026-11-27 20:15:43","page_id":"4","profile_id":"1","status_id":"1","version":"7"}
2376	b74f6bf8-210d-4129-b105-cb9369bddfe6	2	2	2026-11-27 20:23:30.165785	1	27	34	{"created_at":"2026-11-27 20:23:30","page_id":"4","profile_id":"1","status_id":"2","version":"8"}
2377	58a07676-4708-4c4c-a59c-6d91ca21dd82	2	2	2026-11-27 20:23:30.315771	1	13	30	{"content":"Aplica\\u00E7\\u00F5es oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"34","sorter":"10","style":"","title":"O que n\\u00F3s constru\\u00EDmos com o <span style=\\"color: oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Ecosystem"}
2378	cbdd3d51-8cc2-4a5f-af70-39701db14c07	2	2	2026-11-27 20:23:30.393175	1	13	31	{"content":"CMS multil\\u00EDngue constru\\u00EDdo sobre o Netuno. \\u00C9 o motor deste website \\u2014 e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma \\u00E9 a plataforma a servir-se a si mesma.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"34","sorter":"20","style":"","title":"CLUAR","title_invert_background":"false","type":"CluarFeature"}
2379	7cc90712-b6ec-4108-ba1e-acf51b7e88c1	2	2	2026-11-27 20:23:30.460954	1	17	36	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"34","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"ToolCard"}
2380	8773cbc7-f6de-4a67-a271-d461f39b3066	2	2	2026-11-27 20:23:30.595814	1	19	41	{"content":"Autentica\\u00E7\\u00E3o e gest\\u00E3o de sess\\u00E3o para frontends React sobre servi\\u00E7os Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-BrUBsZ4V.jpg","image_alt":"","image_title":"","link":"https://github.com/netuno-org/reauthkit","page_listing_id":"36","sorter":"0","title":"ReAuthKit","title_invert_background":"false"}
2381	b2b59199-48b4-462a-b0cc-2db8a6d8d885	2	2	2026-11-27 20:23:30.611848	1	19	42	{"content":"Uma solu\\u00E7\\u00E3o pronta para uso para gerenciamento de conte\\u00FAdo e site multil\\u00EDngue usando o Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","link":"https://github.com/netuno-org/cluar","page_listing_id":"36","sorter":"0","title":"<span>Cluar<\\/span>","title_invert_background":"false"}
2382	f0879c47-16f4-4eaf-b56e-9a5a8b0084dd	2	2	2026-11-27 20:23:30.625137	1	19	43	{"content":"Todos os recursos principais do Netuno, como CLI e Web Server.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","link":"https://github.com/netuno-org/platform","page_listing_id":"36","sorter":"","title":"<span>Platform<\\/span>","title_invert_background":"false"}
2383	762211dd-45a6-4e23-8143-ea26a236f2e5	2	2	2026-11-27 20:23:31.901042	2	27	33	{"created_at":"2026-11-27 20:15:43","page_id":"4","profile_id":"1","status_id":"2","version":"7"}
2384	095a5039-81f7-4018-962a-54da6ce34fc9	2	2	2026-11-27 20:23:31.980403	2	27	34	{"created_at":"2026-11-27 20:23:30","page_id":"4","profile_id":"1","status_id":"1","version":"8"}
2385	f96bfced-068f-4579-8812-d9e4940b91c0	2	2	2026-11-27 20:27:44.822787	1	27	35	{"created_at":"2026-11-27 20:27:44","page_id":"4","profile_id":"1","status_id":"2","version":"9"}
2386	f768de4a-2f49-467f-9199-a1ed0e4f9241	2	2	2026-11-27 20:27:44.901923	1	13	32	{"content":"Aplica\\u00E7\\u00F5es oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"35","sorter":"10","style":"","title":"O que n\\u00F3s constru\\u00EDmos com o <span style=\\"color: oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Ecosystem"}
2387	a311a5dd-db96-4d13-bcb0-5115e7e7aecf	2	2	2026-11-27 20:27:44.975748	1	13	33	{"content":"CMS multil\\u00EDngue constru\\u00EDdo sobre o Netuno. \\u00C9 o motor deste website \\u2014 e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma \\u00E9 a plataforma a servir-se a si mesma.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"35","sorter":"20","style":"","title":"CLUAR","title_invert_background":"false","type":"CluarFeature"}
2388	b5632c33-7da8-4e1f-b760-473905b1e3fb	2	2	2026-11-27 20:27:45.036738	1	17	37	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"35","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"ToolCard"}
2389	1a5550aa-d5c3-4364-8ac0-d7988d9185f2	2	2	2026-11-27 20:27:45.122278	1	19	44	{"content":"Autentica\\u00E7\\u00E3o e gest\\u00E3o de sess\\u00E3o para frontends React sobre servi\\u00E7os Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-BHDofYqC.jpg","image_alt":"","image_title":"","link":"https://github.com/netuno-org/reauthkit","page_listing_id":"37","sorter":"0","title":"ReAuthKit","title_invert_background":"false"}
2390	386fa104-f518-4f99-8fdf-3622ac5d9597	2	2	2026-11-27 20:27:45.135517	1	19	45	{"content":"Uma solu\\u00E7\\u00E3o pronta para uso para gerenciamento de conte\\u00FAdo e site multil\\u00EDngue usando o Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","link":"https://github.com/netuno-org/cluar","page_listing_id":"37","sorter":"0","title":"<span>Cluar<\\/span>","title_invert_background":"false"}
2391	4986f20c-ea0a-4a76-a47c-f9d74231eb07	2	2	2026-11-27 20:27:45.233162	1	19	46	{"content":"Todos os recursos principais do Netuno, como CLI e Web Server.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-096CJf6H.png","image_alt":"","image_title":"","link":"https://github.com/netuno-org/platform","page_listing_id":"37","sorter":"0","title":"<span>Platform<\\/span>","title_invert_background":"false"}
2392	7d9ce4fb-1410-408b-a3d5-b1d0ead83266	2	2	2026-11-27 20:27:46.595058	2	27	34	{"created_at":"2026-11-27 20:23:30","page_id":"4","profile_id":"1","status_id":"2","version":"8"}
2393	d9b3091c-84e9-40ff-8c7f-85345f9276c6	2	2	2026-11-27 20:27:46.681872	2	27	35	{"created_at":"2026-11-27 20:27:44","page_id":"4","profile_id":"1","status_id":"1","version":"9"}
2394	e4179e1d-3f82-4038-9f80-7ab746ed8e8c	2	2	2026-11-27 20:40:12.078483	1	27	36	{"created_at":"2026-11-27 20:40:12","page_id":"4","profile_id":"1","status_id":"2","version":"10"}
2395	9a6be838-b7e6-4b8a-bd64-18371cc1662a	2	2	2026-11-27 20:40:12.231262	1	13	34	{"content":"Aplica\\u00E7\\u00F5es oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"36","sorter":"10","style":"","title":"O que n\\u00F3s constru\\u00EDmos com o <span style=\\"color: oklch(0.82 0.14 205);\\">Netuno<\\/span>","title_invert_background":"false","type":"Ecosystem"}
2396	e338690d-0c40-4002-9be7-363cf51a4832	2	2	2026-11-27 20:40:12.338716	1	13	35	{"content":"CMS multil\\u00EDngue constru\\u00EDdo sobre o Netuno. \\u00C9 o motor deste website \\u2014 e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma \\u00E9 a plataforma a servir-se a si mesma.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_max_width":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"36","sorter":"20","style":"","title":"CLUAR","title_invert_background":"false","type":"CluarFeature"}
2397	e4705be7-5279-4a59-b527-351d38a88002	2	2	2026-11-27 20:40:12.41037	1	17	38	{"content":"","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"","image_alt":"","image_title":"","metadata":"","page_row_col_id":"0","page_version_id":"36","sorter":"30","style":"","title":"<span style=\\"font-size: 40px; font-family: inherit;\\">listing<\\/span>","title_invert_background":"false","type":"ToolCard"}
2398	f7191431-408d-455f-aa0c-34938aa8a90e	2	2	2026-11-27 20:40:12.552438	1	19	47	{"content":"Autentica\\u00E7\\u00E3o e gest\\u00E3o de sess\\u00E3o para frontends React sobre servi\\u00E7os Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-Wkrf9s1M.jpg","image_alt":"","image_title":"","link":"https://github.com/netuno-org/reauthkit","page_listing_id":"38","sorter":"0","title":"ReAuthKit","title_invert_background":"false"}
2399	c0531593-db60-4886-96fa-ee564d39524c	2	2	2026-11-27 20:40:12.650019	1	19	48	{"content":"Uma solu\\u00E7\\u00E3o pronta para uso para gerenciamento de conte\\u00FAdo e site multil\\u00EDngue usando o Netuno.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-DmJfsjuS.png","image_alt":"","image_title":"","link":"https://github.com/netuno-org/cluar","page_listing_id":"38","sorter":"0","title":"<span>Cluar<\\/span>","title_invert_background":"false"}
2400	a2f5055c-1032-4cdc-a153-77fb20d0eba0	2	2	2026-11-27 20:40:12.71418	1	19	49	{"content":"Todos os recursos principais do Netuno, como CLI e Web Server.","content_invert_background":"false","edit_mode":"visual","html_content":"","icon":"","image":"image-a6DDXsWY.png","image_alt":"","image_title":"","link":"https://github.com/netuno-org/platform","page_listing_id":"38","sorter":"0","title":"<span>Platform<\\/span>","title_invert_background":"false"}
2401	15753bad-638a-4047-a3ac-eee0c6db1773	2	2	2026-11-27 20:40:13.954612	2	27	35	{"created_at":"2026-11-27 20:27:44","page_id":"4","profile_id":"1","status_id":"2","version":"9"}
2402	96393d12-f4e4-4179-a12f-10c343226f53	2	2	2026-11-27 20:40:14.022485	2	27	36	{"created_at":"2026-11-27 20:40:12","page_id":"4","profile_id":"1","status_id":"1","version":"10"}
2403	e6f404ac-bcc5-4f12-913e-e0b35029f3a7	2	2	2026-12-08 21:14:57.650453	1	30	716	{"code":"cluar-button-repository","description":"Cluar Bot\\u00E3o - Reposit\\u00F3rio"}
2404	40e9ddb8-e7a5-4dbe-9128-c4f4c33fbf59	2	2	2026-12-08 21:15:07.53199	1	29	1369	{"entry_id":"716","language_id":"1","value":"Reposit\\u00F3rio"}
2405	831c220b-651b-4459-94a8-03844cc15b52	2	2	2026-12-08 21:23:41.995469	1	30	717	{"code":"cluar-button-documentation","description":"Cluar Bot\\u00E3o - Documenta\\u00E7\\u00E3o"}
2406	3f519e3c-6bf8-4ac8-8b8b-cc1d289c5619	2	2	2026-12-08 21:23:54.589937	1	29	1370	{"entry_id":"717","language_id":"1","value":"Documenta\\u00E7\\u00E3o"}
\.


--
-- Data for Name: netuno_query_history; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_query_history (id, uid, db, moment, command, count, "time") FROM stdin;
\.


--
-- Data for Name: netuno_query_stored; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_query_stored (id, uid, name, moment, command) FROM stdin;
\.


--
-- Data for Name: netuno_statistic_average; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_statistic_average (id, uid, type_id, average_type_id, moment, average) FROM stdin;
\.


--
-- Data for Name: netuno_statistic_average_type; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_statistic_average_type (id, uid, code) FROM stdin;
\.


--
-- Data for Name: netuno_statistic_moment; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_statistic_moment (id, uid, type_id, moment, count) FROM stdin;
\.


--
-- Data for Name: netuno_statistic_type; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_statistic_type (id, uid, code) FROM stdin;
\.


--
-- Data for Name: netuno_table; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_table (id, uid, name, title, description, user_id, group_id, js, report, show_id, control_active, control_user, control_group, export_xls, export_xml, export_json, export_id, export_uid, export_lastchange, big, parent_id, reorder, report_behaviour, firebase) FROM stdin;
7	a9d53c5e-4d74-4616-8d5e-244f719cc5b8	language	Idioma		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	0	0	0	
8	76ac8ff7-a150-407e-ade3-7833d1a88b2f	organization	Organização		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	0	0	0	
9	42e25aad-4ae5-441a-be9b-037e4fd2aa58	organization_profile	Membros		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	8	0	0	
10	e6c40643-e58a-40aa-b430-7a003ec65246	page	Página		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	0	0	0	
11	eb21fa84-140c-4d57-9c27-115d15a8862d	page_banner	Estandarte		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	10	0	0	
12	25b3d049-5020-404c-b275-ddd94d45854d	page_banner_action	Ação		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	11	0	0	
13	a7a8d35e-6969-4198-b91e-060d4caaa2b0	page_content	Conteúdo		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	10	0	0	
14	407e5448-e290-4f69-92cf-704ac2def08c	page_content_action	Ação		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	13	0	0	
15	228801a5-e190-4241-bc76-5d65ceb9ecf7	page_functionality	Funcionalidade		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	10	0	0	
16	922ab68a-614d-4956-bc9b-f9c6ddd749fb	page_functionality_action	Ação		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	15	0	0	
17	f51ed428-b975-4ea7-9033-34276ae59053	page_listing	Listagem		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	10	0	0	
18	78db6c3b-f817-4fdf-a807-6af84cd16266	page_listing_action	Ação		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	17	0	0	
19	fcd6e4d2-019d-469a-8b7e-d61008a7574c	page_listing_item	Item		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	17	0	0	
20	066d3951-a734-460a-aa7e-4ed924c184d6	page_organization	Organização		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	10	0	0	
21	8bbd156a-379f-4b63-b8e8-117038408a83	page_row	Linha		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	10	0	0	
22	fab59910-6b85-4f9b-8350-1cfcfeb57c66	page_row_col	Coluna		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	21	0	0	
23	12919622-37d7-4bf2-be3c-ee4cf878af99	page_slider	Slider		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	10	0	0	
24	03392c6c-e598-4423-a4e7-f0466197fac0	page_slider_item	Item		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	23	0	0	
25	f8fd8613-16c4-4e84-aa8d-8097e93ef333	page_slider_item_action	Ação		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	24	0	0	
26	814c194a-1d3a-4ea4-9855-bbad176f2c36	page_status	Estado		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	10	0	0	
27	a3471b99-3c20-4da0-92b5-a935eb5bfec7	page_version	Versão		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	10	0	0	
28	607cc695-f3c9-4e00-98be-1d8ccfb37560	profile	Perfil		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	0	0	0	
29	d2cfcdaf-b308-4e99-bfc1-b1a5df0b3090	translation	Tradução		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	0	0	0	
30	44450cdb-eece-4485-9fc7-0a38da700beb	translation_entry	Entrada		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	29	0	0	
31	9afc2cfe-bf73-4652-9455-58729ef5e966	user_group	Grupo		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	0	0	0	
1	e431bb06-50f4-4618-abf8-c7a608a9101d	action	Ação		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	0	0	0	
2	750e970f-ec2d-40d9-943b-f51e2fef1ee2	action_parameter	Parâmetro		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	1	0	0	
3	67c60baf-b667-4341-9f41-7e5039f14b13	configuration	Configuração		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	0	0	0	
4	5617ebed-9f41-4a31-a118-e616768b7465	configuration_parameter	Parâmetro		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	3	0	0	
5	b45998c8-c422-4954-a373-9addf17f41d0	configuration_parameter_type	Tipo		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	4	0	0	
6	80fe7d91-d01c-4275-abf6-4b2814d5eb33	contact	Contacto		0	0	\N	f	t	t	f	f	t	t	t	f	t	f	f	0	0	0	
\.


--
-- Data for Name: netuno_user; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_user (id, uid, name, nonce, nonce_generator, group_id, "user", pass, active, no_pass, report, code, mail, config, extra) FROM stdin;
1	9c5b30a7-263e-4df7-9699-e480c559d083	Developer			1	dev	ef260e9aa3c673af240d17a2660480361a8e081d1ffeca2a5ed0e3219fc18567	t	f					
2	3c49834b-bd52-4e18-a51b-3fe2b98e2515	Administrator			2	admin	8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918	t	f					
\.


--
-- Data for Name: netuno_user_rule; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.netuno_user_rule (id, uid, user_id, table_id, active, rule_read, rule_write, rule_delete) FROM stdin;
\.


--
-- Data for Name: organization; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.organization (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, code, name, parent_id) FROM stdin;
1	e27a232e-ba5b-4397-b17c-ff458c42a442	0	0	2026-11-12 19:49:12.109719	0	t	f	base	Base	0
\.


--
-- Data for Name: organization_profile; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.organization_profile (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, organization_id, profile_id, user_group_id) FROM stdin;
1	30cfec8a-d792-4d3a-91ea-db3e98584778	0	0	2026-11-12 19:49:12.147982	0	t	f	1	1	1
\.


--
-- Data for Name: page; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, description, keywords, language_id, link, menu, menu_title, navigable, organization_id, parent_id, social_description, social_image, sorter, status_id, template, title) FROM stdin;
2	5002a742-e092-4c0b-8536-546bd1319c7f	0	0	2026-11-12 19:49:12.340563	0	t	f	Description		2	/	t	Home	t	0	0			10	1	Default	Home
4	5a30a8e5-dc6d-417a-bdbe-b81c5ad5538f	2	2	2026-11-16 19:42:26.692415	2	t	f			1	/ecossistema	t	Ecossistema	t	0	0			10	1	Default	Ecossistema
5	68d34645-faa9-4dd2-bccf-f2079d53c237	2	2	2026-11-16 19:47:14.428654	2	t	f			1	/	f	Inicio	t	0	0			20	1	Default	Inicio
6	08f15749-6988-496f-96f6-2fbd29ba3c85	2	2	2026-11-16 20:29:27.169565	2	t	f			1	/funcionalidades	t	Funcionalidades	t	0	0			20	1	Default	Funcionalidades
7	c94449d5-b4f1-45de-8155-ee53837c6b20	2	2	2026-11-16 20:49:08.651174	2	t	f			1	https://doc.netuno.org/	t	Documentação	t	0	0			30	1	Default	Documetação
\.


--
-- Data for Name: page_banner; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_banner (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, content, content_invert_background, edit_mode, html_content, icon, image, image_alt, image_title, metadata, page_row_col_id, page_version_id, position_x, position_y, sorter, style, title, title_invert_background, type) FROM stdin;
2	518c4657-750d-4c2f-9f6c-568c5d7a7f2e	0	0	2026-11-12 19:49:40.045852	0	t	f	<p><span style="color: rgb(255, 255, 255); background-color: rgba(0, 0, 0, 0); font-size: 22px; font-family: Arial;">Here is where you launch websites into another dimension.</span></p>	f				default-banner-background-7Sdi5LUU.jpg				0	2			0		<p><span style="color: rgb(255, 255, 255); background-color: rgba(255, 255, 255, 0); font-size: 50px; font-family: Arial;">Ready to Fly</span></p>	f	Default
15	220f41bb-a726-4d3d-bd77-9ce7b13c7cb6	2	2	2026-11-16 19:46:40.125182	2	t	f		f	visual							0	17			10		<span style="font-size: 40px; font-family: inherit;">banner</span>	f	Hero
16	b43ebd62-4b8d-4792-850a-25a249e206ab	2	2	2026-11-16 19:50:10.013085	2	t	f	Desenhe o formulário — o Netuno gera a tabela na base de dados, o CRUD e as permissões. Depois escreve o serviço em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.	f	visual							0	18			10		Crie <span style="color: oklch(0.82 0.14 205);">aplicações ágeis</span>, adaptadas à sua lógica de negócio	f	Hero
17	f0233e7c-3751-4883-9052-c9708bfe6f1a	2	2	2026-11-16 19:52:17.644423	2	t	f	Desenhe o formulário — o Netuno gera a tabela na base de dados, o CRUD e as permissões. Depois escreve o serviço em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.	f	visual							0	19			10		Crie <span style="color: oklch(0.82 0.14 205);">aplicações ágeis</span>, adaptadas à sua lógica de negócio	f	Hero
18	a8433979-93c6-4f15-ad57-057d8de60d99	2	2	2026-11-16 19:54:25.986702	2	t	f	Desenhe o formulário — o Netuno gera a tabela na base de dados, o CRUD e as permissões. Depois escreve o serviço em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.	f	visual							0	20			10		Crie <span style="color: oklch(0.82 0.14 205);">aplicações ágeis</span>, adaptadas à sua lógica de negócio	f	Hero
19	6a8c9963-57ff-4650-ab6b-8d5849dcfe73	2	2	2026-11-16 19:58:10.812271	2	t	f	Desenhe o formulário — o Netuno gera a tabela na base de dados, o CRUD e as permissões. Depois escreve o serviço em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.	f	visual							0	21			10		Crie <span style="color: oklch(0.82 0.14 205);">aplicações ágeis</span>, adaptadas à sua lógica de negócio	f	Hero
20	5af3b83c-37b2-488f-9f7d-c6143c115cd3	2	2	2026-11-18 20:31:56.057632	2	t	f	Desenhe o formulário — o Netuno gera a tabela na base de dados, o CRUD e as permissões. Depois escreve o serviço em JavaScript, Kotlin, Python, Groovy, Ruby ou Java, sem reiniciar nada.	f	visual							0	30			10		Crie <span style="color: oklch(0.82 0.14 205);">aplicações ágeis</span>, adaptadas à sua lógica de negócio	f	Hero
\.


--
-- Data for Name: page_banner_action; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_banner_action (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, action_id, page_banner_id, sorter) FROM stdin;
1	36d89a0f-7d00-4f85-9788-e5cc71eac962	2	2	2026-11-18 20:31:56.174122	2	t	f	2	20	10
2	e3950890-337c-4c76-b6e6-5bfc6879330a	2	2	2026-11-18 20:31:56.196577	2	t	f	3	20	20
\.


--
-- Data for Name: page_content; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_content (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, content, content_invert_background, edit_mode, html_content, icon, image, image_alt, image_max_width, image_title, metadata, page_row_col_id, page_version_id, sorter, style, title, title_invert_background, type) FROM stdin;
1	2fbe0c27-d47a-4d08-9ad8-162728abdf06	0	0	2026-11-12 19:49:39.555387	0	t	f	<p>See the official documentation online at:</p><ul><li><a href="https://github.com/netuno-org/cluar/blob/main/docs/README.md" target="_blank">Official Documentation on GitHub</a></li></ul><p>The offline version is in the <b>docs</b> folder at the root of this project, that's where you'll find the initial README.</p>	f						0			0	2	1		<p><span style="font-size: 32px; font-family: inherit;">Documentation</span></p>	f	Default
2	becfe247-791c-449c-9d43-df72414c74bb	0	0	2026-11-12 19:49:39.570392	0	t	f	<p>All technologies used here are free and open.</p><p>Collaborate by suggesting improvements or reporting problems in <a href="https://github.com/netuno-org/cluar/issues" target="_blank">issues</a>.</p><p>To help the community post your questions and difficulties in the <a href="https://forum.netuno.org/" target="_blank">forum</a>.&nbsp;<br></p><p>Visit <a href="https://www.netuno.org/" target="_blank">Netuno</a>'s website and follow us on social media and join our Discord server, the links are in the footer.</p>	f						0			0	2	2		<p><span style="font-size: 32px; font-family: inherit;">Open Source & Community</span></p>	f	Default
11	4cb24a2d-d0f3-466a-8133-9395b135141f	2	2	2026-11-16 19:58:11.095418	2	t	f	Guias, referência de API e cursos em vídeo em doc.netuno.org e dev.netuno.org. Espreite antes de sair daqui.	f	visual					0			0	21	50		Documentação	f	DocsPanel
12	e146a732-7ed4-4f3e-9e56-44d4a34d259f	2	2	2026-11-16 19:58:11.149824	2	t	f	Código no GitHub, dúvidas no Discord, discussões no fórum. A comunidade responde e não custa nada.	f	visual					0			0	21	60		Entre em órbita	f	OrbitCta
13	77827f14-fe5c-469f-b84e-6ece5ca401e7	2	2	2026-11-16 20:01:01.921622	2	t	f	Aplicações oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.	f	visual					0			0	22	10		O que nós construímos com o <span style="color: oklch(0.82 0.14 205);">Netuno</span>	f	Ecosystem
14	1af8d269-016d-4c7c-bc41-df551dc88522	2	2	2026-11-16 20:14:46.814703	2	t	f	Aplicações oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.	f	visual					0			0	23	10		O que nós construímos com o <span style="color: oklch(0.82 0.14 205);">Netuno</span>	f	Ecosystem
15	89fb903c-300e-43c5-9837-6ab42e2050f4	2	2	2026-11-16 20:14:46.860583	2	t	f	CMS multilíngue construído sobre o Netuno. É o motor deste website — e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma é a plataforma a servir-se a si mesma.	f	visual					0			0	23	20		CLUAR	f	CluarFeature
16	1e1cee3b-1dc7-44a4-ac1d-9fe8e7c74af5	2	2	2026-11-16 20:20:29.75359	2	t	f	Aplicações oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.	f	visual					0			0	24	10		O que nós construímos com o <span style="color: oklch(0.82 0.14 205);">Netuno</span>	f	Ecosystem
17	a2756fcc-cd22-48bb-89ab-abea85e3b2fd	2	2	2026-11-16 20:20:29.806177	2	t	f	CMS multilíngue construído sobre o Netuno. É o motor deste website — e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma é a plataforma a servir-se a si mesma.	f	visual					0			0	24	20		CLUAR	f	CluarFeature
18	2ff4612f-932c-42ec-bbe0-f0e44bb2723a	2	2	2026-11-16 20:38:07.533991	2	t	f	FUNCIONALIDADES	f	visual					0			0	26	10		Do formulário ao serviço em produção, sem sair do <span style="color:oklch(0.82 0.14 205);">Netuno</span>	f	Features
19	77c539a7-b4b8-4f43-8efc-5e03350fe6b7	2	2	2026-11-16 20:43:00.491432	2	t	f	FUNCIONALIDADES	f	visual					0			0	27	10		Do formulário ao serviço em produção, sem sair do <span style="color:oklch(0.82 0.14 205);">Netuno</span>	f	Features
20	bda2c054-0db5-4a11-b7ce-bce5d13de6dc	2	2	2026-11-16 20:47:10.672876	2	t	f	FUNCIONALIDADES	f	visual					0			0	28	10		Do formulário ao serviço em produção, sem sair do <span style="color:oklch(0.82 0.14 205);">Netuno</span>	f	Features
21	4d0d40a4-f88a-4479-a37c-633c257a0ada	2	2	2026-11-16 20:47:10.792122	2	t	f		f	visual					0			0	28	30		Tudo o que vem na caixa	f	OrbitVisual
22	5da9d12e-2526-4bab-b774-c1bf7d95b962	2	2	2026-11-18 20:31:56.619524	2	t	f	Guias, referência de API e cursos em vídeo em doc.netuno.org e dev.netuno.org. Espreite antes de sair daqui.	f	visual					0			0	30	50		Documentação	f	DocsPanel
23	ccbac84b-f4c1-4ad5-bbf1-0d7af4a96ab3	2	2	2026-11-18 20:31:56.689859	2	t	f	Código no GitHub, dúvidas no Discord, discussões no fórum. A comunidade responde e não custa nada.	f	visual					0			0	30	60		Entre em órbita	f	OrbitCta
24	40142c2f-a333-4657-a233-33dcb36e97c4	2	2	2026-11-27 19:34:39.132369	2	t	f	Aplicações oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.	f	visual					0			0	31	10		O que nós construímos com o <span style="color: oklch(0.82 0.14 205);">Netuno</span>	f	Ecosystem
25	2beae20d-906f-4985-a547-9396e6fa97b9	2	2	2026-11-27 19:34:39.244174	2	t	f	CMS multilíngue construído sobre o Netuno. É o motor deste website — e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma é a plataforma a servir-se a si mesma.	f	visual					0			0	31	20		CLUAR	f	CluarFeature
26	ebc978aa-1bb9-412c-ad6e-0e678bc148ae	2	2	2026-11-27 20:10:29.294066	2	t	f	Aplicações oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.	f	visual					0			0	32	10		O que nós construímos com o <span style="color: oklch(0.82 0.14 205);">Netuno</span>	f	Ecosystem
27	b9f72f57-e0fc-4329-aaec-e7ba40fd8363	2	2	2026-11-27 20:10:29.404504	2	t	f	CMS multilíngue construído sobre o Netuno. É o motor deste website — e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma é a plataforma a servir-se a si mesma.	f	visual					0			0	32	20		CLUAR	f	CluarFeature
28	187123f7-47c3-49d1-b496-fe051be9a89b	2	2	2026-11-27 20:15:43.436621	2	t	f	Aplicações oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.	f	visual					0			0	33	10		O que nós construímos com o <span style="color: oklch(0.82 0.14 205);">Netuno</span>	f	Ecosystem
29	dc3c7d48-07e3-4ae1-98b0-55973d53ff31	2	2	2026-11-27 20:15:43.560421	2	t	f	CMS multilíngue construído sobre o Netuno. É o motor deste website — e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma é a plataforma a servir-se a si mesma.	f	visual					0			0	33	20		CLUAR	f	CluarFeature
30	60441383-a517-42c4-bea2-beb4cb753149	2	2	2026-11-27 20:23:30.313686	2	t	f	Aplicações oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.	f	visual					0			0	34	10		O que nós construímos com o <span style="color: oklch(0.82 0.14 205);">Netuno</span>	f	Ecosystem
31	6dd74cc9-2490-444a-9288-a9145b0d928f	2	2	2026-11-27 20:23:30.390213	2	t	f	CMS multilíngue construído sobre o Netuno. É o motor deste website — e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma é a plataforma a servir-se a si mesma.	f	visual					0			0	34	20		CLUAR	f	CluarFeature
32	6f73d65f-ef87-4bd8-a184-e37da98d1637	2	2	2026-11-27 20:27:44.899289	2	t	f	Aplicações oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.	f	visual					0			0	35	10		O que nós construímos com o <span style="color: oklch(0.82 0.14 205);">Netuno</span>	f	Ecosystem
33	38afa4c0-ae2a-49a9-a754-97f9067482c0	2	2	2026-11-27 20:27:44.972457	2	t	f	CMS multilíngue construído sobre o Netuno. É o motor deste website — e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma é a plataforma a servir-se a si mesma.	f	visual					0			0	35	20		CLUAR	f	CluarFeature
34	7cfef2a2-4d0b-4234-9546-3595accd8c67	2	2	2026-11-27 20:40:12.226566	2	t	f	Aplicações oficiais mantidas pela equipa e pela comunidade. Este site corre em cima de uma delas.	f	visual					0			0	36	10		O que nós construímos com o <span style="color: oklch(0.82 0.14 205);">Netuno</span>	f	Ecosystem
35	3b034a87-c38b-46ef-842f-07c7bab1960a	2	2	2026-11-27 20:40:12.335859	2	t	f	CMS multilíngue construído sobre o Netuno. É o motor deste website — e de projetos reais como LusoPanarcos e Sitana. A melhor prova de conceito da plataforma é a plataforma a servir-se a si mesma.	f	visual					0			0	36	20		CLUAR	f	CluarFeature
\.


--
-- Data for Name: page_content_action; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_content_action (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, action_id, page_content_id, sorter) FROM stdin;
1	252c3dbd-4514-49c3-bcdf-8dfb52e7d9da	2	2	2026-11-13 20:18:59.980049	2	t	f	1	6	10
2	0a69287a-b774-4ef9-8a85-f7470cf81b12	2	2	2026-11-13 20:30:30.335975	2	t	f	1	7	10
3	7cb4608b-a21d-468b-b344-7c64af536d3f	2	2	2026-11-13 20:37:03.307261	2	t	f	1	9	10
\.


--
-- Data for Name: page_functionality; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_functionality (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, content, content_invert_background, edit_mode, html_content, icon, image, metadata, page_row_col_id, page_version_id, sorter, style, title, title_invert_background, type) FROM stdin;
\.


--
-- Data for Name: page_functionality_action; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_functionality_action (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, action_id, page_functionality_id, sorter) FROM stdin;
\.


--
-- Data for Name: page_listing; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_listing (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, content, content_invert_background, edit_mode, html_content, icon, image, image_alt, image_title, metadata, page_row_col_id, page_version_id, sorter, style, title, title_invert_background, type) FROM stdin;
34	38eba30d-db2d-4165-9b7b-425a0a8dbd70	2	2	2026-11-27 20:10:29.483065	2	t	f		f	visual							0	32	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	ToolCard
35	2824d73d-cb45-42b1-91a8-472eda46e440	2	2	2026-11-27 20:15:43.659753	2	t	f		f	visual							0	33	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	ToolCard
36	f8dce3c6-5809-4a49-b653-d444090760e2	2	2	2026-11-27 20:23:30.458579	2	t	f		f	visual							0	34	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	ToolCard
37	598e0b65-76d9-491c-adfc-88e79fdf70ef	2	2	2026-11-27 20:27:45.034472	2	t	f		f	visual							0	35	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	ToolCard
38	3d985090-7be3-49bd-86c7-37c557eabcd3	2	2	2026-11-27 20:40:12.407872	2	t	f		f	visual							0	36	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	ToolCard
19	ec54fdaf-c1a0-4255-8180-b07e1a7a25fd	2	2	2026-11-16 19:52:17.70319	2	t	f		f	visual							0	19	20		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	Reveal
20	d063d5b1-ebbb-4a19-8400-3f13282b8fa9	2	2	2026-11-16 19:52:17.780823	2	t	f		f	visual							0	19	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	MadeWith
21	8bf0e30f-f1b8-4b49-8e61-48b820c459ad	2	2	2026-11-16 19:54:26.048278	2	t	f		f	visual							0	20	20		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	Reveal
22	04885557-0051-4f69-8fe2-89a1faf163a7	2	2	2026-11-16 19:54:26.120711	2	t	f		f	visual							0	20	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	MadeWith
23	511faa89-7ac6-4dcd-9d60-b2415ebac9bf	2	2	2026-11-16 19:54:26.211693	2	t	f	COMO FUNCIONA	f	visual							0	20	40		Quatro camadas, um só servidor	f	PillarsCard
24	4192ebdd-a9f1-455b-bd92-059084256668	2	2	2026-11-16 19:58:10.868705	2	t	f		f	visual							0	21	20		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	Reveal
25	09fae1a8-0471-4fa4-ba74-67631b30715f	2	2	2026-11-16 19:58:10.9363	2	t	f		f	visual							0	21	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	MadeWith
26	deb8805b-3ff0-4547-80e0-cd8e9e8aefb6	2	2	2026-11-16 19:58:11.022511	2	t	f	COMO FUNCIONA	f	visual							0	21	40		Quatro camadas, um só servidor	f	PillarsCard
27	54051510-2de0-4328-8b97-58dc2a4ffa2a	2	2	2026-11-16 20:20:29.860556	2	t	f		f	visual							0	24	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	ToolCard
28	fb7a7ed2-8ca4-41a3-ab42-830b80148f6f	2	2	2026-11-16 20:43:00.570825	2	t	f	Escreva cada serviço na linguagem que a equipa já domina — e misture-as no mesmo projeto.	f	visual							0	27	20		Poliglota no servidor	f	Polyglot
29	f5fc248e-8d81-4828-857e-d338b2a3be21	2	2	2026-11-16 20:47:10.728087	2	t	f	Escreva cada serviço na linguagem que a equipa já domina — e misture-as no mesmo projeto.	f	visual							0	28	20		Poliglota no servidor	f	Polyglot
30	bc249c81-68b9-45ca-8330-2e403ffee039	2	2	2026-11-18 20:31:56.224433	2	t	f		f	visual							0	30	20		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	Reveal
31	56b6ea79-6160-489a-88b3-c295072beb7c	2	2	2026-11-18 20:31:56.405051	2	t	f		f	visual							0	30	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	MadeWith
32	224460aa-243a-4cf4-be18-cdf0245bb65e	2	2	2026-11-18 20:31:56.520865	2	t	f	COMO FUNCIONA	f	visual							0	30	40		Quatro camadas, um só servidor	f	PillarsCard
33	73f195d1-e2cb-451f-8153-596e0f92d95e	2	2	2026-11-27 19:34:39.36293	2	t	f		f	visual							0	31	30		<span style="font-size: 40px; font-family: inherit;">listing</span>	f	ToolCard
\.


--
-- Data for Name: page_listing_action; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_listing_action (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, action_id, page_listing_id, sorter) FROM stdin;
\.


--
-- Data for Name: page_listing_item; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_listing_item (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, content, content_invert_background, edit_mode, html_content, image, image_alt, image_title, link, page_listing_id, sorter, title, title_invert_background, icon) FROM stdin;
31	3b77ea42-2e77-436a-86f5-3b7a1c8dd584	2	2	2026-11-16 20:47:10.778413	2	t	f	Escreva cada serviço na linguagem que a equipa já domina — e misture-as no mesmo projeto.	f	visual						29	0	<span>Poliglota no servidor</span>	f	
32	63772244-1e78-4ec5-bf84-fccc6a6dd86f	2	2	2026-11-18 20:31:56.329213	2	t	f		f	visual						30	0	<span>Reveal</span>	f	
33	5960d438-34e2-4412-afbd-364da182852b	2	2	2026-11-18 20:31:56.504862	2	t	f		f	visual						31	0	<span>Feito Com</span>	f	
34	11596e30-1242-4f6c-acea-25f112aecdc7	2	2	2026-11-18 20:31:56.603033	2	t	f		f	visual						32	0	<span>Pillares</span>	f	
35	bdbd6cee-8c14-4f78-90a5-1dc382c46326	2	2	2026-11-27 19:34:39.597369	2	t	f	Autenticação e gestão de sessão para frontends React sobre serviços Netuno.	f	visual		image-Cyt1OzYc.jpg			https://github.com/netuno-org/reauthkit	33	0	ReAuthKit	f	
36	23527773-1149-43ac-955e-02c8a563e554	2	2	2026-11-27 19:34:39.651104	2	t	f	Ambiente e exemplos usados pela equipa para testar novas capacidades do núcleo.	f	visual		image-jrGmV0R2.jpg				33	0	Netuno DEV	f	
37	e2e108d1-c8ea-436c-915b-1a8cbe1fa5f0	2	2	2026-11-27 19:34:39.696221	2	t	f	Cria, instala e publica projetos a partir do terminal, com migrações incluídas.	f	visual		image-TkJN6Bxb.jpg				33	0	Netuno CLI	f	
38	ca681143-1217-4e31-8775-7d9f170dcc12	2	2	2026-11-27 20:10:29.625695	2	t	f	Autenticação e gestão de sessão para frontends React sobre serviços Netuno.	f	visual		image-7OQOH8vS.jpg			https://github.com/netuno-org/reauthkit	34	0	ReAuthKit	f	
39	540e700c-4f7c-4691-b16c-b9959b1ef453	2	2	2026-11-27 20:15:43.818537	2	t	f	Autenticação e gestão de sessão para frontends React sobre serviços Netuno.	f	visual		image-e82PRHEI.jpg			https://github.com/netuno-org/reauthkit	35	0	ReAuthKit	f	
40	b57b4f1b-1558-4f95-8f32-e46b2846885e	2	2	2026-11-27 20:15:43.838086	2	t	f	CMS - Uma solução pronta para uso para gerenciamento de conteúdo e site multilíngue usando o Netuno.	f	visual					https://github.com/netuno-org/cluar	35	0	<span>Cluar</span>	f	
41	0d82b6a3-0054-448d-a2c8-4891657df471	2	2	2026-11-27 20:23:30.593379	2	t	f	Autenticação e gestão de sessão para frontends React sobre serviços Netuno.	f	visual		image-BrUBsZ4V.jpg			https://github.com/netuno-org/reauthkit	36	0	ReAuthKit	f	
42	cac94183-2a3d-494a-99f2-cb328a13f9e5	2	2	2026-11-27 20:23:30.609986	2	t	f	Uma solução pronta para uso para gerenciamento de conteúdo e site multilíngue usando o Netuno.	f	visual					https://github.com/netuno-org/cluar	36	0	<span>Cluar</span>	f	
43	6f6edf26-a47e-42bc-8185-d1aa9a81a859	2	2	2026-11-27 20:23:30.62301	2	t	f	Todos os recursos principais do Netuno, como CLI e Web Server.	f	visual					https://github.com/netuno-org/platform	36	0	<span>Platform</span>	f	
44	6934f6f1-7c31-4abe-b6b7-ec87a66d7136	2	2	2026-11-27 20:27:45.120372	2	t	f	Autenticação e gestão de sessão para frontends React sobre serviços Netuno.	f	visual		image-BHDofYqC.jpg			https://github.com/netuno-org/reauthkit	37	0	ReAuthKit	f	
45	962ca65d-ee52-4f2d-b572-a798e4bb374d	2	2	2026-11-27 20:27:45.133199	2	t	f	Uma solução pronta para uso para gerenciamento de conteúdo e site multilíngue usando o Netuno.	f	visual					https://github.com/netuno-org/cluar	37	0	<span>Cluar</span>	f	
46	59141465-74f2-48dc-a601-4f9d47f8cc8a	2	2	2026-11-27 20:27:45.231339	2	t	f	Todos os recursos principais do Netuno, como CLI e Web Server.	f	visual		image-096CJf6H.png			https://github.com/netuno-org/platform	37	0	<span>Platform</span>	f	
47	dfac7547-400e-4ded-989d-8f564cc41e38	2	2	2026-11-27 20:40:12.549909	2	t	f	Autenticação e gestão de sessão para frontends React sobre serviços Netuno.	f	visual		image-Wkrf9s1M.jpg			https://github.com/netuno-org/reauthkit	38	0	ReAuthKit	f	
48	a239cd72-05dc-4461-9e31-82a91815c91b	2	2	2026-11-27 20:40:12.647332	2	t	f	Uma solução pronta para uso para gerenciamento de conteúdo e site multilíngue usando o Netuno.	f	visual		image-DmJfsjuS.png			https://github.com/netuno-org/cluar	38	0	<span>Cluar</span>	f	
19	d92e8d98-1741-4b06-b887-544aabcc22f3	2	2	2026-11-16 19:52:17.762116	2	t	f		f	visual						19	0	<span>Reveal</span>	f	
49	b54fd38c-fe17-4b77-a406-5441fa021c36	2	2	2026-11-27 20:40:12.712369	2	t	f	Todos os recursos principais do Netuno, como CLI e Web Server.	f	visual		image-a6DDXsWY.png			https://github.com/netuno-org/platform	38	0	<span>Platform</span>	f	
20	07d076e3-7ada-4fd2-807e-de54dc488176	2	2	2026-11-16 19:52:17.872131	2	t	f		f	visual						20	0	<span>Feito Com</span>	f	
21	344fd552-1bc8-405f-910e-03444e16d527	2	2	2026-11-16 19:54:26.104417	2	t	f		f	visual						21	0	<span>Reveal</span>	f	
22	6c58583b-25b5-4ce8-ad92-e8d426d22ad0	2	2	2026-11-16 19:54:26.194701	2	t	f		f	visual						22	0	<span>Feito Com</span>	f	
23	6e4c3def-dedd-4897-ba80-58a7be3a7ecd	2	2	2026-11-16 19:54:26.273482	2	t	f		f	visual						23	0	<span>Pillares</span>	f	
24	82c3dca0-dc96-4898-88bc-3ceacbd0c8fd	2	2	2026-11-16 19:58:10.923201	2	t	f		f	visual						24	0	<span>Reveal</span>	f	
25	26f586ba-6307-4341-baa4-9143cbf38d93	2	2	2026-11-16 19:58:11.009523	2	t	f		f	visual						25	0	<span>Feito Com</span>	f	
26	f3176b5d-980e-4a25-b264-ad5972589e04	2	2	2026-11-16 19:58:11.077934	2	t	f		f	visual						26	0	<span>Pillares</span>	f	
27	7136da21-4f24-4d25-b22a-c2533bf26d46	1	1	2026-11-16 20:21:37.063207	1	t	f	Autenticação e gestão de sessão para frontends React sobre serviços Netuno.	f	visual		image-0aqWP0X4.jpg				27	0	ReAuthKit	f	
29	59229495-8803-4e10-9dab-fee574967767	1	1	2026-11-16 20:21:58.555351	1	t	f	Ambiente e exemplos usados pela equipa para testar novas capacidades do núcleo.	f	visual		image-nFOLfys4.jpg				27	0	Netuno DEV	f	
28	36e6c70c-8fe8-486e-84a1-9ff542303887	1	1	2026-11-16 20:22:19.482529	1	t	f	Cria, instala e publica projetos a partir do terminal, com migrações incluídas.	f	visual		image-llIEL8Gh.jpg				27	0	Netuno CLI	f	
30	60772ee0-7827-40e2-848d-a98d09ee5265	2	2	2026-11-16 20:43:00.633021	2	t	f	Escreva cada serviço na linguagem que a equipa já domina — e misture-as no mesmo projeto.	f	visual						28	0	<span>Poliglota no servidor</span>	f	
\.


--
-- Data for Name: page_organization; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_organization (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, organization_id, page_id) FROM stdin;
2	77e3d232-7d6a-44b4-885e-d67a4dc689a2	0	0	2026-11-12 19:49:12.398099	0	t	f	1	2
4	b65bb47f-9543-4cc3-a9fc-0c1f66f739a3	2	2	2026-11-16 19:42:26.871784	2	t	f	1	4
5	c8645bea-085f-45a3-96c3-58a269800f47	2	2	2026-11-16 19:43:32.426455	2	t	f	1	5
6	bb5b0822-5569-4455-bdd6-5b8432ada454	2	2	2026-11-16 20:29:27.372565	2	t	f	1	6
7	b24f4ae9-8536-43c8-91c2-00d373013db5	2	2	2026-11-16 20:49:08.779139	2	t	f	1	7
\.


--
-- Data for Name: page_row; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_row (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, content, horizontal_gap, icon, metadata, page_row_col_id, page_version_id, sorter, style, title, type, vertical_gap) FROM stdin;
\.


--
-- Data for Name: page_row_col; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_row_col (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, lg, md, page_row_id, sm, span, title, xl, xs, xxl, xxxl) FROM stdin;
\.


--
-- Data for Name: page_slider; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_slider (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, content, content_invert_background, edit_mode, html_content, icon, image, image_alt, image_title, metadata, page_row_col_id, page_version_id, sorter, style, title, title_invert_background, type) FROM stdin;
\.


--
-- Data for Name: page_slider_item; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_slider_item (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, content, content_invert_background, edit_mode, html_content, image, image_alt, image_title, page_slider_id, sorter, title, title_invert_background) FROM stdin;
\.


--
-- Data for Name: page_slider_item_action; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_slider_item_action (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, action_id, page_slider_item_id, sorter) FROM stdin;
\.


--
-- Data for Name: page_status; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_status (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, code, description) FROM stdin;
1	e24a0cdf-c860-48f2-b597-689f165fd110	0	0	2026-11-12 19:49:12.245704	0	t	f	published	Publicada
2	b0389f50-4dc3-4be1-ad1e-070573a3f999	0	0	2026-11-12 19:49:12.264659	0	t	f	draft	Rascunho
\.


--
-- Data for Name: page_version; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.page_version (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, created_at, page_id, profile_id, status_id, version) FROM stdin;
16	8a6001f3-4951-4287-bf14-7840ffade542	2	2	2026-11-16 19:46:42.276843	2	t	f	2026-11-16 19:43:32	5	1	2	1
2	eb14d6ee-db83-434c-879e-20e0825cff21	0	0	2026-11-12 19:49:39.525307	0	t	f	2026-11-12 19:49:39	2	1	1	1
17	b926785a-a8c6-4371-a84a-257dd51d2dcc	2	2	2026-11-16 19:50:12.719753	2	t	f	2026-11-16 19:46:39	5	1	2	2
18	2176cebf-bb22-4275-831e-9833f2506517	2	2	2026-11-16 19:52:20.087313	2	t	f	2026-11-16 19:50:09	5	1	2	3
19	d39f4308-25a0-45d3-afb3-c5446269e13b	2	2	2026-11-16 19:54:27.97424	2	t	f	2026-11-16 19:52:17	5	1	2	4
20	b5a79b9a-327f-478d-b9fd-c09d850294ee	2	2	2026-11-16 19:58:13.252948	2	t	f	2026-11-16 19:54:25	5	1	2	5
15	0b3d719e-c331-4d48-9868-9efd1ed95cee	2	2	2026-11-16 20:01:04.959153	2	t	f	2026-11-16 19:42:26	4	1	2	1
22	9634bf0e-be71-4edd-9c1d-b5c6ebfb24a4	2	2	2026-11-16 20:14:48.293216	2	t	f	2026-11-16 20:01:01	4	1	2	2
23	c40b9cb8-e88d-4d83-9998-39dd8c728ddb	2	2	2026-11-16 20:20:31.890901	2	t	f	2026-11-16 20:14:46	4	1	2	3
25	b859a022-7b5c-45ed-80b3-268f31fd2d9d	2	2	2026-11-16 20:38:09.184654	2	t	f	2026-11-16 20:29:27	6	1	2	1
26	4d8be452-92fe-45aa-ad51-079ca845c525	2	2	2026-11-16 20:43:03.287596	2	t	f	2026-11-16 20:38:07	6	1	2	2
27	2bf189f3-9a2b-4f5e-a83e-376516ed7bdf	2	2	2026-11-16 20:47:12.208119	2	t	f	2026-11-16 20:43:00	6	1	2	3
28	73bf47d2-87a0-4e91-a371-aa80239bbc78	2	2	2026-11-16 20:47:12.304313	2	t	f	2026-11-16 20:47:10	6	1	1	4
29	ac8249bf-ef05-444b-a329-b8d8bb2b4508	2	2	2026-11-16 20:49:08.6816	2	t	f	2026-11-16 20:49:08	7	1	1	1
21	016a1999-baca-4d3a-82c7-516f0a756c0f	2	2	2026-11-18 20:31:58.938234	2	t	f	2026-11-16 19:58:10	5	1	2	6
30	61176438-e0d0-4241-9d2a-760795fdf9ce	2	2	2026-11-18 20:31:59.055819	2	t	f	2026-11-18 20:31:55	5	1	1	7
24	915d4136-4bf7-4136-8e74-629e50565fa3	2	2	2026-11-27 19:34:41.876177	2	t	f	2026-11-16 20:20:29	4	1	2	4
31	32c9d6c4-f150-4fc1-b299-73b2cdc59893	2	2	2026-11-27 20:10:32.768248	2	t	f	2026-11-27 19:34:38	4	1	2	5
32	6eefb1d8-f469-450e-844f-164e05a7afb2	2	2	2026-11-27 20:15:46.766938	2	t	f	2026-11-27 20:10:29	4	1	2	6
33	02d8fa68-c094-4882-a304-0a592e897833	2	2	2026-11-27 20:23:31.897338	2	t	f	2026-11-27 20:15:43	4	1	2	7
34	7fb22931-7537-4f40-8d23-c8b4ecabcbc6	2	2	2026-11-27 20:27:46.590432	2	t	f	2026-11-27 20:23:30	4	1	2	8
35	14327e4c-2b1c-43f2-934c-76b3d27bb3a9	2	2	2026-11-27 20:40:13.950825	2	t	f	2026-11-27 20:27:44	4	1	2	9
36	ad4fa313-2b88-4d8a-962a-560a12f44a83	2	2	2026-11-27 20:40:14.020548	2	t	f	2026-11-27 20:40:12	4	1	1	10
\.


--
-- Data for Name: profile; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.profile (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, avatar, email, name, profile_user_id, recovery_key, recovery_limit) FROM stdin;
1	c8d507dc-e6b9-4850-92ef-14f710745573	0	0	2026-11-12 19:49:12.069455	0	t	f		admin@admin.com	admin	2		\N
\.


--
-- Data for Name: translation; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.translation (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, entry_id, language_id, value) FROM stdin;
1	c03074a8-130f-4abf-a952-1e35f2d0d3cc	0	0	2026-11-12 19:49:25.713118	0	t	f	1	1	Tipo
2	4fcb80b3-747d-4d55-8bc0-923528ef2566	0	0	2026-11-12 19:49:25.727717	0	t	f	2	1	Nova Coluna
3	5522bafc-3956-4e2d-9463-e98b6528da4d	0	0	2026-11-12 19:49:25.7351	0	t	f	3	1	Descrição
4	82e75341-3b68-405c-8970-527347e54514	0	0	2026-11-12 19:49:25.747239	0	t	f	4	1	Editar Descrição
5	11990a6e-4cb6-4024-9173-8e8154778f60	0	0	2026-11-12 19:49:25.763176	0	t	f	188	1	Nome
6	e130993c-b071-4977-966f-3efa77f197b7	0	0	2026-11-12 19:49:25.781882	0	t	f	5	1	${label} é de preenchimento obrigatório.<br>
7	3c61988c-1477-49e2-9e40-ee257bef372a	0	0	2026-11-12 19:49:25.793855	0	t	f	6	1	${label} não é um e-mail válido.<br>
8	6dfa7992-c17c-415d-8aea-c3830eb57df0	0	0	2026-11-12 19:49:25.807738	0	t	f	7	1	Não foi possível enviar os dados, tente novamente mais tarde.
9	eae92d03-0bf6-4d8d-b927-5aef545ee2a9	0	0	2026-11-12 19:49:25.819713	0	t	f	23	2	${label} is mandatory.
10	1a3b7585-cdd7-42cc-8a2e-dbcad7de6972	0	0	2026-11-12 19:49:25.834411	0	t	f	8	1	Os dados foram enviados com sucesso, obrigado.
11	329a0401-386a-41cb-9d93-3186bd4a0343	0	0	2026-11-12 19:49:25.845431	0	t	f	23	1	${label} é de preenchimento obrigatório.
12	07a7e579-e7f5-4fae-a964-991995c9048e	0	0	2026-11-12 19:49:25.862309	0	t	f	9	1	Nome
13	aeb2ea01-ed37-41cd-9526-63c23627f24c	0	0	2026-11-12 19:49:25.878501	0	t	f	10	1	E-mail
14	93358790-473a-46f5-a282-188e6cf7b953	0	0	2026-11-12 19:49:25.898513	0	t	f	24	1	Iniciar Sessão
15	e34bdbbd-a4c8-43af-be57-ce212dadce88	0	0	2026-11-12 19:49:25.912605	0	t	f	11	1	Título
16	6c267748-62bf-48cc-9e3d-6f65397ad6a4	0	0	2026-11-12 19:49:25.923437	0	t	f	12	1	Mensagem
17	b33f08a2-01c4-4509-87f3-433b0b0fb7f7	0	0	2026-11-12 19:49:25.933399	0	t	f	24	2	Sign In
18	4d0e1d26-e443-4cd4-95cc-bae494294fff	0	0	2026-11-12 19:49:25.947518	0	t	f	13	1	Enviar
19	fc1cf2a5-5560-48aa-8683-01766e7f3cf1	0	0	2026-11-12 19:49:25.958915	0	t	f	5	2	${label} is mandatory.<br>
20	5d83858a-fecb-4529-a6cf-78126b811b45	0	0	2026-11-12 19:49:25.970852	0	t	f	6	2	${label} is not a valid e-mail.<br>
21	007cf96b-1f7d-4952-ae4c-b114882bcb6c	0	0	2026-11-12 19:49:25.9826	0	t	f	7	2	Unable to send data, please try again later.<br>
22	212bfcf2-4ace-40c7-ae9f-300461859125	0	0	2026-11-12 19:49:25.990435	0	t	f	25	2	Sign in with your details.
23	2ef5fa06-5ac4-4bcd-a107-4bafae0bb0ab	0	0	2026-11-12 19:49:26.000338	0	t	f	8	2	Data has been sent successfully, thank you.<br>
24	e8723ce6-82d0-469f-b7d3-66fa6cb8c0ba	0	0	2026-11-12 19:49:26.011186	0	t	f	9	2	Name
25	23dd65b4-d960-4319-8368-6b11a3c7c3b1	0	0	2026-11-12 19:49:26.022785	0	t	f	25	1	Iniciar sessão com seus dados.
26	bfeb5f5a-471d-441b-9ab8-ac5d65d50d06	0	0	2026-11-12 19:49:26.033371	0	t	f	10	2	E-mail
27	6f12f4b0-362f-48e8-a8a5-6e68277a35d3	0	0	2026-11-12 19:49:26.045166	0	t	f	11	2	Subject
28	4e55a9b7-c3b8-4ad2-bea5-5b54e58dbb2e	0	0	2026-11-12 19:49:26.053552	0	t	f	26	1	Esqueceu-se da palavra-passe?
29	e43c4485-6370-486b-8125-5968a9ce992e	0	0	2026-11-12 19:49:26.061363	0	t	f	12	2	Message
30	76ef9bd4-9244-4f32-afae-295fca3617ce	0	0	2026-11-12 19:49:26.072674	0	t	f	13	2	Send
31	8a47a126-ed8c-4cb5-a395-1a221cd28330	0	0	2026-11-12 19:49:26.080086	0	t	f	26	2	Forgot your password?
32	f6fb17b3-1cb5-4959-88b7-0d7c997df77f	0	0	2026-11-12 19:49:26.094794	0	t	f	27	1	Criar Conta
33	e9398f0b-6c67-4c24-ac0e-8205246d2a31	0	0	2026-11-12 19:49:26.10635	0	t	f	27	2	Register
34	cb0ff74b-73e1-4c01-bcd7-b26d117bdff1	0	0	2026-11-12 19:49:26.119173	0	t	f	28	1	ou
35	211213b8-a3a0-4c7f-a6b5-148c8f8f524f	0	0	2026-11-12 19:49:26.131991	0	t	f	28	2	or
36	3a7a47fe-55c2-4ba6-a581-12ceeafdf55e	0	0	2026-11-12 19:49:26.140476	0	t	f	29	1	Por favor verifique as credenciais inseridas.
37	1d57d677-56a8-44fd-a8a2-7f9f1c334b20	0	0	2026-11-12 19:49:26.150326	0	t	f	21	1	Login Inválido
38	c232a03e-261f-40ae-b67f-4d759f1b83ef	0	0	2026-11-12 19:49:26.162227	0	t	f	21	2	Invalid login
39	e357d649-4a29-4b97-ac88-a7aa6fe8b026	0	0	2026-11-12 19:49:26.172704	0	t	f	14	1	Login bloqueado
40	641bd8b7-d342-4895-82db-3caea0270bb0	0	0	2026-11-12 19:49:26.185018	0	t	f	16	1	Cluar - Recuperação de Password
41	12713761-7082-4346-aa81-a06365932c62	0	0	2026-11-12 19:49:26.197807	0	t	f	16	2	Cluar - Password Recovery
42	f261bb20-f7ab-4ce5-b30d-69a023ba9eb8	0	0	2026-11-12 19:49:26.206109	0	t	f	14	2	Login blocked
43	262ad4ca-4b2c-4496-9f9b-11d187c50c92	0	0	2026-11-12 19:49:26.217865	0	t	f	17	1	O login foi bloqueado, realize o processo de desbloqueio ou contacte o suporte.
44	74476486-ef35-4576-b189-1c1b64cd3ebc	0	0	2026-11-12 19:49:26.263375	0	t	f	15	2	Dear <span style="font-weight: bold;">${name}</span>, To recover your password click <a href="${link}" target="_blank">here</a>. Thank you.
45	199cd714-bbc0-4bce-8e70-e9144a9b1182	0	0	2026-11-12 19:49:26.275546	0	t	f	15	1	Caro ${name}, Para recuperação da password clique <a href="${link}" target="_blank">aqui</a>. Obrigado.
46	de110dad-85e2-4430-a84e-5df2b40bd129	0	0	2026-11-12 19:49:26.288668	0	t	f	17	2	Your login has been blocked, complete the unblocking process or contact the support.
47	eebd8b9b-0237-41c2-861f-873ce387630e	0	0	2026-11-12 19:49:26.297228	0	t	f	18	1	Iniciar sessão.
48	b189faa5-6c7f-4e87-8c2d-500510afc98b	0	0	2026-11-12 19:49:26.309772	0	t	f	29	2	Please verify your credentials.
49	980cedc9-3fa0-43f4-b0d8-f88bc636fc8e	0	0	2026-11-12 19:49:26.322816	0	t	f	18	2	Sign In.
50	e3872401-b445-40f0-a41d-532a0d1adf50	0	0	2026-11-12 19:49:26.332813	0	t	f	31	1	Entrar com ${label}
51	fc2664f4-baff-40b9-a126-a442166e125c	0	0	2026-11-12 19:49:26.346273	0	t	f	31	2	Login with ${label}
52	2d3d2b8d-e98f-4707-96e8-4b884a6d4a41	0	0	2026-11-12 19:49:26.359553	0	t	f	19	1	Utilizador
53	12b09fcc-3361-4db1-851b-ac8e2ac9cc17	0	0	2026-11-12 19:49:26.373033	0	t	f	30	1	Utilizador inválido, somente letras minúsculas e maiúsculas.
54	a662d103-6c61-4528-b181-5ed348c7541a	0	0	2026-11-12 19:49:26.383839	0	t	f	19	2	Username
55	a03f70c3-f408-457b-bffe-d8663aa110d0	0	0	2026-11-12 19:49:26.395997	0	t	f	20	1	Palavra-passe
56	1a9eacd8-079c-4eb0-a569-34994ee87c47	0	0	2026-11-12 19:49:26.406907	0	t	f	30	2	Invalid username, only uppercase or lowercase letters.
57	f24400cc-f734-430c-9a17-ab56ca75799c	0	0	2026-11-12 19:49:26.416796	0	t	f	20	2	Password
58	3dfaf8a5-b82a-4d54-8722-bf63537a7826	0	0	2026-11-12 19:49:26.428743	0	t	f	22	1	Relembrar
59	8757e0bf-3189-4d83-a68c-28140a30c7c6	0	0	2026-11-12 19:49:26.441749	0	t	f	34	1	Criar conta.
60	ff37d8b8-412b-4498-b235-54384b7b4665	0	0	2026-11-12 19:49:26.451563	0	t	f	22	2	Remember
61	04a486cc-9fe0-4458-bd6b-164a70b37390	0	0	2026-11-12 19:49:26.462199	0	t	f	34	2	Register.
62	4b721504-b947-4a2b-86d4-2cd6a4b1b3fb	0	0	2026-11-12 19:49:26.473119	0	t	f	35	1	Registar com ${label}
63	ded98a1d-fc1a-4a3f-ad72-8ca690400fdf	0	0	2026-11-12 19:49:26.482357	0	t	f	35	2	Register with ${label}
64	33c823a3-b8bc-4caa-a7ac-d533f97f140b	0	0	2026-11-12 19:49:26.492129	0	t	f	37	1	Nome
65	934bac64-97c4-4593-8f9b-70569d6e2ba0	0	0	2026-11-12 19:49:26.503207	0	t	f	37	2	Name
66	2ee2fdd0-392f-49ec-8081-d3d006011854	0	0	2026-11-12 19:49:26.513007	0	t	f	38	1	Utilizador
67	eb3011c7-b56f-479d-9de9-557e3f562b05	0	0	2026-11-12 19:49:26.522897	0	t	f	38	2	Username
68	f352984a-07a8-4b18-96b6-d38a5ee13ff9	0	0	2026-11-12 19:49:26.53315	0	t	f	40	1	E-mail
69	3205ee9b-9a80-4a70-9147-827305d08d6f	0	0	2026-11-12 19:49:26.540933	0	t	f	40	2	E-mail
70	64e6617e-6529-44db-8b89-295e31a1cc74	0	0	2026-11-12 19:49:26.551538	0	t	f	39	1	Palavra-passe
71	b4b43b90-6105-45b4-b3d6-00dc92e5049d	0	0	2026-11-12 19:49:26.55966	0	t	f	39	2	Password
1311	6418c89e-245b-463a-94ab-f485d6282b78	2	2	2026-11-16 19:39:14.746721	2	t	f	658	1	GitHub
72	36db5f26-b427-4bf5-a4cd-caea0731ed31	0	0	2026-11-12 19:49:26.570955	0	t	f	353	2	Upload
73	b0822730-a9a0-4f83-86c7-6b59cd0ccaf9	0	0	2026-11-12 19:49:26.578389	0	t	f	32	1	Confirmar a Palavra-passe
74	889baa3f-1587-4ebc-ae6c-68b6ef404d2e	0	0	2026-11-12 19:49:26.585572	0	t	f	53	1	Utilizador Existente
75	6f50648a-0ead-4506-bd08-41da28f93885	0	0	2026-11-12 19:49:26.595906	0	t	f	326	2	Item title updated!
76	7096a8b6-14a7-4b24-bdd0-1b0f69d8d71c	0	0	2026-11-12 19:49:26.603779	0	t	f	36	1	Criar Conta
77	b8b135b1-ba32-41e8-8c93-c18182b5ac4f	0	0	2026-11-12 19:49:26.614409	0	t	f	68	1	Edição do Perfil
78	de6096a3-c323-43bf-91d3-ce7b344fd8f8	0	0	2026-11-12 19:49:26.623645	0	t	f	55	1	Erro na Criação de Conta
79	6bbd7b48-fabb-4958-9de8-a88587f2b046	0	0	2026-11-12 19:49:26.633444	0	t	f	36	2	Register
80	a6ba195e-191f-429f-972a-6c4ed7d2708b	0	0	2026-11-12 19:49:26.643378	0	t	f	194	1	Novo Utilizador
81	3f066682-fe5d-42f5-86db-09e12338b30d	0	0	2026-11-12 19:49:26.65299	0	t	f	56	1	Não foi possível criar a conta, contacte-nos através do chat de suporte.
82	a40c3166-e2d6-42df-87dd-ae3a7259f0dd	0	0	2026-11-12 19:49:26.662768	0	t	f	68	2	Edit Profile
83	2db1d3f7-cf0e-4053-a887-53195d5b77c6	0	0	2026-11-12 19:49:26.67241	0	t	f	59	1	Recuperar o acesso
84	2be88d79-6802-48ad-a5d3-1fa6ef427f31	0	0	2026-11-12 19:49:26.683848	0	t	f	78	1	Os dados do seu perfil foram alterados com sucesso.
85	fd2a6501-e555-4c0f-ba5b-d86900c31db1	0	0	2026-11-12 19:49:26.690961	0	t	f	70	1	${label} é de preenchimento obrigatório.
86	1d5086d9-f029-4e5e-a9a5-0dc2fdafa81d	0	0	2026-11-12 19:49:26.702718	0	t	f	70	2	${label} is mandatory.
87	6105ea1a-aaff-4174-889c-e4c205d3d446	0	0	2026-11-12 19:49:26.712204	0	t	f	78	2	Your profile has been updated successfully.
88	f44dea45-727b-494d-82aa-3061f57ae8ee	0	0	2026-11-12 19:49:26.725158	0	t	f	71	2	The mail entered is not valid.
89	6ab6910d-1a43-4725-aa3d-cc485bab5108	0	0	2026-11-12 19:49:26.735208	0	t	f	72	1	Cancelar
90	f3754379-55d0-45ee-aa9d-a83ee9416e5d	0	0	2026-11-12 19:49:26.745028	0	t	f	80	1	Utilizador existente
91	16d0ef4a-df19-4fc1-a932-ef8f2d134a00	0	0	2026-11-12 19:49:26.756035	0	t	f	73	1	Enviar
92	63b0115a-b7d6-49c1-9224-61b488291d36	0	0	2026-11-12 19:49:26.768497	0	t	f	74	1	Alteração de Palavra-passe
93	4e1e40e9-4293-48ad-a10f-22247feed41e	0	0	2026-11-12 19:49:26.777417	0	t	f	74	2	Password change
94	30d72805-6ddb-49d6-8f55-65577f9deb2c	0	0	2026-11-12 19:49:26.789733	0	t	f	75	1	Foi enviado um e-mail para a alteração da Palavra-passe.
95	43508642-ea6b-463e-a05a-c80385c0462a	0	0	2026-11-12 19:49:26.798475	0	t	f	82	1	Nome de utilizador ou e-mail já existentes.
96	2abe40fa-f686-40b9-85b6-852b03138c2a	0	0	2026-11-12 19:49:26.808732	0	t	f	75	2	An email has been sent to change the password.
97	21ddda72-d3a0-44cf-aef0-6f43d507f20d	0	0	2026-11-12 19:49:26.820716	0	t	f	61	1	Recuperar Acesso
98	92a00440-0e7d-42bf-855e-f909124f923b	0	0	2026-11-12 19:49:26.828633	0	t	f	82	2	Username or e-mail already exists.
99	230d0250-1ea7-491f-b52e-691a51f3468f	0	0	2026-11-12 19:49:26.840038	0	t	f	79	2	Password
100	1a7f20db-2f8d-43f3-9499-23ca69130d48	0	0	2026-11-12 19:49:26.851515	0	t	f	329	1	Confirmar a Palavra-passe
101	c62070cf-5d3c-473c-be26-9e6621468f35	0	0	2026-11-12 19:49:26.862179	0	t	f	84	1	Erro na Edição do Perfil
102	1a33b06f-d3cb-453e-8b9b-f31a4e8fe4f4	0	0	2026-11-12 19:49:26.872509	0	t	f	81	2	Reset Password
103	ff4a98ee-5b5e-4533-b5c9-ed98c5193c3b	0	0	2026-11-12 19:49:26.882925	0	t	f	83	1	${label} é de preenchimento obrigatório.
104	d8e13b4a-7fd7-45d5-b118-fe3fdebd2528	0	0	2026-11-12 19:49:26.890985	0	t	f	84	2	Failed to update profile
105	fb6df033-91a1-4517-b301-de811a716022	0	0	2026-11-12 19:49:26.902056	0	t	f	83	2	${label} is mandatory.
106	5cc7ea20-586b-45c4-b3e1-1b647b693b44	0	0	2026-11-12 19:49:26.908721	0	t	f	65	1	As palavras-passes não são iguais.
107	98b0676d-1f76-430c-94af-0952262e78ee	0	0	2026-11-12 19:49:26.920638	0	t	f	85	1	Palavra-passe deverá ter entre 8 a 25 caracteres.
108	fe656a8e-5cee-48ca-a5be-bf0263cf968c	0	0	2026-11-12 19:49:26.929382	0	t	f	87	1	Ocorreu um erro na edição do seu perfil, por favor contacte-nos através do chat de suporte.
109	f2879ae2-feae-4489-9802-4348acc70f8c	0	0	2026-11-12 19:49:26.940826	0	t	f	85	2	The password must be between 8 and 25 characters long.
110	e20a08ac-3f34-4391-9a29-e23a0b007727	0	0	2026-11-12 19:49:26.950219	0	t	f	86	1	Alteração de Palavra-passe
111	581685a6-9847-4753-b0df-d434327562c5	0	0	2026-11-12 19:49:26.961326	0	t	f	87	2	An error occurred while editing your profile, please contact us via support chat.
112	b74497d4-d9ef-44cb-b865-75e5558f97a8	0	0	2026-11-12 19:49:26.96933	0	t	f	86	2	Password Change
113	de77b2d1-2831-4960-bb9a-f24fe47e9d11	0	0	2026-11-12 19:49:26.977893	0	t	f	89	1	Erro na alteração de palavra-passe
114	c669120c-fd3e-44d2-a290-340a3aea487b	0	0	2026-11-12 19:49:26.990308	0	t	f	63	1	Carregar Outra Imagem
115	15820d16-9a9e-4a15-a9da-8b619ff1abf1	0	0	2026-11-12 19:49:27.000341	0	t	f	89	2	Failed to change password
116	a79f3d4c-dfa8-4d7a-8f58-b02dc3fc714a	0	0	2026-11-12 19:49:27.011322	0	t	f	62	2	It was not possible to change your password, please contact us through the support chat.
117	306dc762-f9b5-466f-b8bd-b8a63a9082eb	0	0	2026-11-12 19:49:27.021898	0	t	f	63	2	Upload Another Image
118	151bfe41-a333-4a44-a1ce-51fdbe112dba	0	0	2026-11-12 19:49:27.032735	0	t	f	90	2	Previous
119	1442427b-df97-4b7c-b4bd-cad0c3cf4dca	0	0	2026-11-12 19:49:27.043469	0	t	f	104	1	Configurar Imagem
120	aa7fe2c1-b9ed-4f86-84a5-2b95034b57b9	0	0	2026-11-12 19:49:27.050948	0	t	f	67	1	Informações Gerais
121	d3ef61fe-f048-4ee2-ab83-b520b13713f3	0	0	2026-11-12 19:49:27.058002	0	t	f	93	1	Nome
122	cde37eb7-e162-4140-bc1c-721d4517e881	0	0	2026-11-12 19:49:27.069928	0	t	f	93	2	Name
123	97badec3-3719-453e-b50b-df99bd6c83da	0	0	2026-11-12 19:49:27.080326	0	t	f	94	2	Username
124	8592970c-a41a-4786-8980-1a15708ded87	0	0	2026-11-12 19:49:27.090652	0	t	f	96	1	E-mail
125	7dafa8c1-6600-4cc7-a7b7-8b58dd4599ff	0	0	2026-11-12 19:49:27.10006	0	t	f	104	2	configure image
126	e11a21b3-c30e-411d-8d05-58f15489b25a	0	0	2026-11-12 19:49:27.112276	0	t	f	96	2	E-mail
127	cbea1191-6003-4b05-bc4a-5a0fb673806c	0	0	2026-11-12 19:49:27.126382	0	t	f	97	1	Palavra-passe
128	4d92655f-3d5c-48b9-aecd-f70eeaa6f11f	0	0	2026-11-12 19:49:27.138272	0	t	f	97	2	Password
129	e57c57b3-cfb9-4bb8-acb0-1308790f029d	0	0	2026-11-12 19:49:27.149763	0	t	f	99	1	Confirme nova Palavra-passe
130	36654d53-b3c2-46ee-aebb-9d36269c5fdd	0	0	2026-11-12 19:49:27.157424	0	t	f	99	2	Confirm Password
131	30f6d8d4-73c3-41d0-8a57-420dc4ffecb8	0	0	2026-11-12 19:49:27.174003	0	t	f	57	1	Nome inválido, apenas letras minúsculas e maiúsculas.
132	3794e757-f0ca-4e0d-bf89-637b45385150	0	0	2026-11-12 19:49:27.184246	0	t	f	60	2	The entered mail is not valid.
133	8dfbd7db-8e3c-430c-a5d8-69750e0ac8f2	0	0	2026-11-12 19:49:27.200721	0	t	f	64	2	Password must be between 8 and 25 characters long.
134	e18c0c68-9ee3-4c0d-9aef-f5a08d01dac9	0	0	2026-11-12 19:49:27.211603	0	t	f	66	1	As palavras-passes não são iguais.
135	e779296a-ce91-4942-a878-b2bfce93742e	0	0	2026-11-12 19:49:27.220372	0	t	f	66	2	The passwords are not equal.
136	b86dbfc8-b879-4895-9f59-235a04f45217	0	0	2026-11-12 19:49:27.227377	0	t	f	353	1	Upload
137	2d903381-0c11-43d6-8951-2d4e851fc0ff	0	0	2026-11-12 19:49:27.240933	0	t	f	67	2	General Information
138	fae24e25-b069-42b0-ae2e-1ad5d1211fdd	0	0	2026-11-12 19:49:27.250552	0	t	f	32	2	Confirm Password
139	c5e2902b-a90c-482d-abf7-125945c60190	0	0	2026-11-12 19:49:27.265111	0	t	f	42	1	ou
140	1d79962d-01a7-459d-9870-b9bdd709a77f	0	0	2026-11-12 19:49:27.276174	0	t	f	53	2	Username already exists
141	100c1839-ec5f-48d5-81a0-c33f4de71a2b	0	0	2026-11-12 19:49:27.285373	0	t	f	42	2	or
142	e37f58f3-5b52-4bb7-a21a-47b32af5f139	0	0	2026-11-12 19:49:27.29264	0	t	f	43	1	Iniciar Sessão
143	11572227-ba28-4d4b-b067-aa1f0bba711b	0	0	2026-11-12 19:49:27.304988	0	t	f	514	1	Trocar idioma
144	73006731-ef12-4652-ad6c-226a577c82e1	0	0	2026-11-12 19:49:27.312521	0	t	f	54	1	Este utilizador já existe, faça a recuperação do acesso no ecrã de login ou escolha outro.
145	c977237b-10f6-47b0-aff6-e00a09594b94	0	0	2026-11-12 19:49:27.325408	0	t	f	326	1	Título do item atualizado!
146	12c80d0d-5242-4494-ad42-c4006cf47b8e	0	0	2026-11-12 19:49:27.336018	0	t	f	43	2	Sign In
147	adbae296-a6f5-40d1-8c9a-1715cd1d99b4	0	0	2026-11-12 19:49:27.347222	0	t	f	41	1	${label} é de preenchimento obrigatório.
148	0e3a38a4-e6e8-4005-a766-b855bd7b5662	0	0	2026-11-12 19:49:27.358486	0	t	f	54	2	This username already exists, regain access on the sign-in page or choose another one.
149	7eeef947-79f3-4533-ae1d-1b3001d13edf	0	0	2026-11-12 19:49:27.37069	0	t	f	41	2	${label} is mandatory.
150	cc0530af-ca4e-4d32-9fb6-931f1077a866	0	0	2026-11-12 19:49:27.380783	0	t	f	45	1	Nome inválido, apenas letras minúsculas e maiúsculas.
151	989e4c52-19c8-4ad9-bfdf-db66692074e8	0	0	2026-11-12 19:49:27.388061	0	t	f	55	2	Failed to Create Account
152	98e5e022-3cbe-4d3b-a5f9-a3b42109946f	0	0	2026-11-12 19:49:27.398844	0	t	f	45	2	Invalid name, only lowercase and uppercase letters.
153	eaea9081-fa7e-4643-b5c9-ddddd843df13	0	0	2026-11-12 19:49:27.409828	0	t	f	46	1	Utilizador inválido, apenas letras minúsculas e maiúsculas.
154	2d1da46c-e81b-48b0-8d30-6055d4852888	0	0	2026-11-12 19:49:27.420568	0	t	f	56	2	It was not possible to create an account. Please contact us through the support chat.
155	24e4d9c0-a448-4fd4-bf5f-3a20bcb6fb09	0	0	2026-11-12 19:49:27.431248	0	t	f	46	2	Invalid username, only lowercase and uppercase letters.
156	faf78241-ae1e-40de-939f-4694e7d3b1b2	0	0	2026-11-12 19:49:27.443505	0	t	f	52	2	This e-mail already exists, regain access on the sign-in page or choose another one.
157	ec5291a8-b2fb-4669-bf92-d486bdff93a1	0	0	2026-11-12 19:49:27.456341	0	t	f	44	1	O e-mail inserido não é válido.
158	f2f36726-9d33-4aa7-9abd-7ba0d79be96c	0	0	2026-11-12 19:49:27.464611	0	t	f	44	2	The entered mail is not valid.
159	7cec2f1c-d93f-4d10-b021-4029e762f808	0	0	2026-11-12 19:49:27.476331	0	t	f	59	2	Access Recovery
160	9f0cb9b8-bb01-4aa0-8850-a1bf7718eff1	0	0	2026-11-12 19:49:27.488678	0	t	f	47	1	Palavra-passe deverá ter entre 8 a 25 caracteres.
161	6a3c0e13-5110-408b-ac04-e20526779a88	0	0	2026-11-12 19:49:27.499338	0	t	f	47	2	Password must be between 8 and 25 characters.
162	d90de9e8-6abe-4879-9cc3-e58fd1ae6d51	0	0	2026-11-12 19:49:27.512106	0	t	f	69	1	Endereço de E-mail
163	615b9668-dbd4-4f8b-b5bb-85b16e2c98a0	0	0	2026-11-12 19:49:27.524414	0	t	f	48	1	As palavras-passes não são iguais.
164	89285105-b628-486a-a310-b19b27725400	0	0	2026-11-12 19:49:27.536351	0	t	f	48	2	The passwords are not the same.
165	c0a3a1e9-8255-44a4-9800-e891f4c4104e	0	0	2026-11-12 19:49:27.548948	0	t	f	69	2	Email address
166	e3a39177-fc31-4ac3-801d-a169ade528c8	0	0	2026-11-12 19:49:27.55956	0	t	f	50	1	Conta Criada
167	6ec00225-2ea4-46a9-90a6-3bc05d26508e	0	0	2026-11-12 19:49:27.569006	0	t	f	50	2	Account Created
168	bff9a174-6083-4822-9f23-95e53944f68d	0	0	2026-11-12 19:49:27.582988	0	t	f	71	1	O e-mail inserido não é válido.
169	b65506c4-a67c-429c-b9c9-2810ee95b358	0	0	2026-11-12 19:49:27.595436	0	t	f	49	1	A conta foi criada com sucesso, pode iniciar sessão.
170	7402f9e9-65c7-494e-a7a5-a0da4781d569	0	0	2026-11-12 19:49:27.604109	0	t	f	49	2	Account successfully created, you can sign in.
171	22b4677f-8c43-4515-8c0c-7e71069db530	0	0	2026-11-12 19:49:27.614875	0	t	f	72	2	Cancel
172	9ac1350f-5216-4f62-a631-efaa544e8b11	0	0	2026-11-12 19:49:27.625853	0	t	f	51	1	E-mail existente
173	b486faec-854f-411e-868d-4ccc400441c5	0	0	2026-11-12 19:49:27.635545	0	t	f	51	2	E-mail already exists
174	159b8faf-80cc-4a14-97c0-18715901f074	0	0	2026-11-12 19:49:27.646991	0	t	f	73	2	Send
175	32d32e22-bc42-4f19-80e0-f1b8d79b7588	0	0	2026-11-12 19:49:27.65723	0	t	f	52	1	Este e-mail já existe, faça a recuperação no ecrã de login ou escolha outro.
176	0876684d-a61f-40c9-ac48-cd29a458e20a	0	0	2026-11-12 19:49:27.666293	0	t	f	76	1	Erro na Alteração da Palavra-passe
177	19524125-a9e9-4c26-bc41-db9cb7fb9908	0	0	2026-11-12 19:49:27.674131	0	t	f	76	2	Error changing password
178	55a013d0-23ed-4b7a-a609-e8886d87e214	0	0	2026-11-12 19:49:27.688371	0	t	f	77	2	Impossible to change password, contact us through support chat.
179	e3b51635-c269-45ab-aa50-4bf578eca60f	0	0	2026-11-12 19:49:27.696577	0	t	f	77	1	Não foi possível alterar a palavra-passe, contacte-nos através do chat de suporte.
180	341a60d8-4d03-454b-a277-bc813e60b480	0	0	2026-11-12 19:49:27.710487	0	t	f	79	1	Palavra-passe
181	e10d37ba-4666-4d0d-acf1-632d0e8ccc81	0	0	2026-11-12 19:49:27.722399	0	t	f	329	2	Confirm Password
182	936f3d6b-da0e-4680-bf5f-eab4241c570f	0	0	2026-11-12 19:49:27.733632	0	t	f	81	1	Redefinir Palavra-passe
183	ebc7500d-fc0a-4c60-a3c7-9b375404eea9	0	0	2026-11-12 19:49:27.745714	0	t	f	65	2	Passwords are not equal.
184	82189f27-24dd-4aa2-9138-5c56289b5705	0	0	2026-11-12 19:49:27.7556	0	t	f	88	1	A sua palavra-passe foi alterada com sucesso.
185	1c80893a-a20e-4601-ad7c-7a2c007ac2f6	0	0	2026-11-12 19:49:27.766666	0	t	f	88	2	Your password has been changed successfully.
186	ac530f3b-d7b9-414d-b498-07ff5a7da746	0	0	2026-11-12 19:49:27.774176	0	t	f	62	1	Não foi possível alterar a sua palavra-passe, por favor contacte-nos através do chat de suporte.
187	89944a40-59a2-4259-ad8c-6e291b20d609	0	0	2026-11-12 19:49:27.78659	0	t	f	61	2	Recover Access
188	636c4610-06e6-4a8e-8463-3d29c60a13d4	0	0	2026-11-12 19:49:27.794237	0	t	f	90	1	Voltar atrás
189	eb386232-2c0b-4feb-b442-c832fa211753	0	0	2026-11-12 19:49:27.806842	0	t	f	91	1	Editar Perfil
190	d048b143-487c-46c5-b8da-831626526a40	0	0	2026-11-12 19:49:27.816233	0	t	f	91	2	Edit Profile
191	ca31c581-001c-4e54-9a7d-20b7ce23a0e1	0	0	2026-11-12 19:49:27.830658	0	t	f	94	1	Nome de Utilizador
192	ab2967e7-6af1-44f1-9661-05d489b8c8d3	0	0	2026-11-12 19:49:27.842083	0	t	f	100	1	Atualizar Perfil
193	dc108d0a-ce26-44ec-a791-f6ddd08d752a	0	0	2026-11-12 19:49:27.852264	0	t	f	100	2	Update Profile
194	0777d05a-a6c8-4bad-ac65-3f7be20d2ea3	0	0	2026-11-12 19:49:27.859528	0	t	f	102	1	${label} é de preenchimento obrigatório.
195	4e23b064-22c2-47e3-a4d9-57912859fba5	0	0	2026-11-12 19:49:27.871578	0	t	f	102	2	${label} is mandatory.
196	9cb57405-82eb-43c0-8f0f-e3a2f41c623f	0	0	2026-11-12 19:49:27.881244	0	t	f	57	2	Invalid name, only lowercase and uppercase letters.
197	5088bec2-c0fb-4af6-aaf2-1e83af4dccaa	0	0	2026-11-12 19:49:27.893763	0	t	f	60	1	O e-mail inserido não é válido.
198	b1d66222-0f7d-4ecf-b76a-f829cfb17012	0	0	2026-11-12 19:49:27.906884	0	t	f	192	1	Cancelar
199	8afc0cdf-48b5-487e-920a-003ad396b19d	0	0	2026-11-12 19:49:27.917101	0	t	f	64	1	Palavra-Passe deverá ter entre 8 a 25 caracteres.
200	f41267d1-5c65-4453-a636-2b19b1a8e35f	0	0	2026-11-12 19:49:27.929495	0	t	f	366	2	Page Versions
201	f25ee763-000b-402b-9166-e6b57ed75bcf	0	0	2026-11-12 19:49:27.938273	0	t	f	92	1	Dimensionar:
202	3e3813e9-3f98-4189-9a3a-b3e0d113ccf9	0	0	2026-11-12 19:49:27.952464	0	t	f	92	2	Scale
1312	d1269a97-bd2c-4618-8ba7-7ccf8cc85dd1	2	2	2026-11-17 19:39:01.804393	2	t	f	659	1	Formulários e campos
203	72a1c1b7-66fc-4167-a1f5-56f72e7b3430	0	0	2026-11-12 19:49:27.964526	0	t	f	229	2	Save
204	341c711f-20b0-4282-8013-6d1b9fd16288	0	0	2026-11-12 19:49:27.975625	0	t	f	229	1	Guardar
205	cab6a0b3-d7c8-4c5e-b6b1-22117491a578	0	0	2026-11-12 19:49:27.986906	0	t	f	195	1	Editar Utilizador
206	4fed4aed-fea1-4d7e-ab27-4a2311c7ec53	0	0	2026-11-12 19:49:27.998367	0	t	f	98	2	Background Color:
207	0849366a-46e1-4992-89d0-d00654763049	0	0	2026-11-12 19:49:28.012035	0	t	f	197	1	${label} é obrigatório.
208	106835de-5a8a-4578-8653-3ef480f4816d	0	0	2026-11-12 19:49:28.020851	0	t	f	470	2	Delete
209	4bf49b7b-40ff-4cca-b1ed-041976e96fb6	0	0	2026-11-12 19:49:28.0346	0	t	f	101	1	Apenas para imagens com transparência.
210	436cab4b-ede8-4002-bf18-047c9b0f4f44	0	0	2026-11-12 19:49:28.042995	0	t	f	470	1	Apagar
211	ada46465-a66e-4230-91da-e987c688f596	0	0	2026-11-12 19:49:28.054051	0	t	f	230	2	Cancel
212	60fecaf7-459b-4f61-a42b-87b67cf97479	0	0	2026-11-12 19:49:28.064655	0	t	f	375	1	Editar Título
213	3d5f7855-2f89-4f7f-a308-f54a19d02217	0	0	2026-11-12 19:49:28.07833	0	t	f	319	2	Edit Member
214	da97f76f-90a6-4f7c-bf60-d13d6e114152	0	0	2026-11-12 19:49:28.089582	0	t	f	103	1	Desfazer
215	900ab65e-b3b6-44bd-8ba4-e3fa6a09bb2a	0	0	2026-11-12 19:49:28.100071	0	t	f	274	1	Idioma
216	cd764232-eee4-49e2-a400-51609ca3898c	0	0	2026-11-12 19:49:28.112703	0	t	f	95	1	Rodar:
217	f17e9756-4236-4d7a-8d32-46673c62c835	0	0	2026-11-12 19:49:28.122547	0	t	f	95	2	Rotation:
218	0bbcd4bc-b57a-46ec-84bb-7a46c3204e45	0	0	2026-11-12 19:49:28.132201	0	t	f	197	2	${label} is mandatory.
219	513e0d63-c573-45b4-913a-bea8b2784a3e	0	0	2026-11-12 19:49:28.139311	0	t	f	195	2	Edit User
220	084651e6-b01d-4728-8624-d0f69a42459a	0	0	2026-11-12 19:49:28.151906	0	t	f	103	2	Discard
221	6a855ad0-b12e-474b-8c1d-943997c42310	0	0	2026-11-12 19:49:28.16076	0	t	f	101	2	For transparent images only.
222	ed4253a8-f8f2-4e11-8bc5-cdbf91573167	0	0	2026-11-12 19:49:28.17024	0	t	f	200	1	
223	aef31209-4fdf-40ea-b8d4-1249d68f119e	0	0	2026-11-12 19:49:28.180064	0	t	f	200	2	
224	133f362b-9d1e-4433-90e2-887d2e3d7192	0	0	2026-11-12 19:49:28.192996	0	t	f	203	1	
225	8df0529d-668b-428a-9af6-ac12e10c5b29	0	0	2026-11-12 19:49:28.202277	0	t	f	203	2	
226	0e4b4142-8728-44f7-96ee-366890e18a75	0	0	2026-11-12 19:49:28.214609	0	t	f	199	1	
227	b27b1aac-c43f-43a8-b9c1-b0f2d1f7fbb8	0	0	2026-11-12 19:49:28.226316	0	t	f	199	2	
228	fb1d07df-b3c6-485c-87a7-9bc9f5847104	0	0	2026-11-12 19:49:28.234443	0	t	f	201	1	Utilizador registado com sucesso.
229	d7734dad-342f-4c11-aa46-5dacf6f24070	0	0	2026-11-12 19:49:28.24337	0	t	f	201	2	User successfully registered.
230	4d3624f3-c7a5-4da3-b110-97aa3f921c7b	0	0	2026-11-12 19:49:28.254216	0	t	f	202	1	Falha ao registar utilizador.
231	f2bfbacc-fbe3-4051-96d0-5f61548b5610	0	0	2026-11-12 19:49:28.262764	0	t	f	202	2	Failed to register user.
232	9c2a976c-6ae6-493c-83c4-b9eb55c09dc2	0	0	2026-11-12 19:49:28.276567	0	t	f	198	1	Falha ao carregar grupos.
233	81969b22-7271-4a76-a147-8dbdab5982b3	0	0	2026-11-12 19:49:28.284021	0	t	f	198	2	Failed to load groups.
234	1ac9b41e-fdfc-492b-8dc2-e57deece88a6	0	0	2026-11-12 19:49:28.296285	0	t	f	205	1	
235	695e6487-16f8-42cc-a2ac-99cd352ca1fc	0	0	2026-11-12 19:49:28.307948	0	t	f	205	2	
236	30a7927e-0c71-44e2-909d-946dafd3e85c	0	0	2026-11-12 19:49:28.318915	0	t	f	207	1	
237	0dea49f4-477d-4b19-96e6-bd3354e8a3b7	0	0	2026-11-12 19:49:28.329064	0	t	f	207	2	
238	4b6acb20-e675-41d7-9b60-872bd33e9b62	0	0	2026-11-12 19:49:28.337493	0	t	f	204	1	Utilizador atualizado com sucesso.
239	0443229b-0d7f-42bd-a923-59a5e4490764	0	0	2026-11-12 19:49:28.348592	0	t	f	204	2	User successfully edited
240	9cb97b4d-df14-41ef-b872-26cd2a086640	0	0	2026-11-12 19:49:28.359566	0	t	f	206	1	Falha ao editar utilizador.
241	e80a86b8-1078-41f2-bb50-40901914efbc	0	0	2026-11-12 19:49:28.372936	0	t	f	206	2	Failed to edit user
242	a7805a10-7985-4764-a9a0-19fa89c06a06	0	0	2026-11-12 19:49:28.383702	0	t	f	218	2	
243	2f5d9c8a-7ec9-49fa-a271-8d6bcbb7c336	0	0	2026-11-12 19:49:28.397023	0	t	f	218	1	
244	51ac8980-9dbd-4c3e-bd64-f313b0861dfd	0	0	2026-11-12 19:49:28.409927	0	t	f	109	1	Idioma desactivado com sucesso.
245	3d1b28e5-699d-42da-9f56-985ad6e5cb03	0	0	2026-11-12 19:49:28.421962	0	t	f	208	2	Active
246	9649681f-aedc-44ab-b718-f41883b37e79	0	0	2026-11-12 19:49:28.429799	0	t	f	208	1	Activo
247	bae4e50a-6522-4dce-8b77-85eef57f5781	0	0	2026-11-12 19:49:28.444783	0	t	f	209	1	Descrição
248	0f707e5d-167c-4823-89c9-a2b4853ae27d	0	0	2026-11-12 19:49:28.456179	0	t	f	210	2	Code
249	a11d00f9-c2c0-4b01-bc51-67ba3fe96345	0	0	2026-11-12 19:49:28.466667	0	t	f	210	1	Código
250	f8238d34-aac1-4bd1-90d8-f2cac489830d	0	0	2026-11-12 19:49:28.479575	0	t	f	211	2	Locale
251	a8385925-e2f6-482b-a407-bffbed0c0861	0	0	2026-11-12 19:49:28.488085	0	t	f	211	1	Localização
252	54119ce0-ae84-4e58-b514-e6b8a08cb2ac	0	0	2026-11-12 19:49:28.497698	0	t	f	212	2	Default
253	16648ba7-1f88-4f5a-be97-693314403f0d	0	0	2026-11-12 19:49:28.508957	0	t	f	212	1	Padrão
254	fa82831a-c5dc-46c9-a192-0cc815334543	0	0	2026-11-12 19:49:28.520119	0	t	f	213	2	Actions
255	fffdfb15-832c-4efd-9b5f-03b9f3244a20	0	0	2026-11-12 19:49:28.531998	0	t	f	214	2	Languages
256	fdc48496-8052-49bc-b133-4ff82a5bd36d	0	0	2026-11-12 19:49:28.54339	0	t	f	214	1	Idiomas
257	5b752268-92d9-495a-99b7-663ac66e09dd	0	0	2026-11-12 19:49:28.552227	0	t	f	215	2	New
258	00ed7982-fcfe-477a-810e-8101b524891c	0	0	2026-11-12 19:49:28.562996	0	t	f	215	1	Novo
259	e73dbef3-e40a-437c-bab4-2d0a901545ff	0	0	2026-11-12 19:49:28.57477	0	t	f	216	2	Failed to load languages.
260	1c711a21-f353-4929-af19-a53ecfa62616	0	0	2026-11-12 19:49:28.58446	0	t	f	219	2	Failed to activate language.
261	3c7919c5-f369-480a-bff2-1c98a1b4f037	0	0	2026-11-12 19:49:28.593038	0	t	f	219	1	Falha ao activar idioma.
262	d45d922d-dc95-4aee-a181-5210aba44b92	0	0	2026-11-12 19:49:28.603863	0	t	f	220	2	Failed to deactivate language.
263	a5ed6e82-e28b-4e54-b41d-1c9d6827cddf	0	0	2026-11-12 19:49:28.612345	0	t	f	222	2	Active
264	9afd876d-0df3-4b26-8a2e-fdc159aaff78	0	0	2026-11-12 19:49:28.622788	0	t	f	222	1	Activo
265	cd27ebb0-1dd8-48df-9079-9619aaa4f835	0	0	2026-11-12 19:49:28.632085	0	t	f	223	2	Failed to set language as default.
266	1a86e7b7-f241-480d-8941-029ec364b1a1	0	0	2026-11-12 19:49:28.641941	0	t	f	223	1	Falha ao definir idioma como padrão.
267	2e61b724-242a-4a91-b082-e1746c474793	0	0	2026-11-12 19:49:28.65271	0	t	f	224	1	Idioma activado com sucesso.
268	e2ef27d1-e538-48b8-9277-6d5b39fe707a	0	0	2026-11-12 19:49:28.660837	0	t	f	225	2	Default
269	9226998e-4872-42c4-8b8b-be6bf884e7c3	0	0	2026-11-12 19:49:28.671833	0	t	f	225	1	Padrão
270	541d44d7-fa55-409d-bc12-0dac9da31650	0	0	2026-11-12 19:49:28.679387	0	t	f	226	2	Description
271	5e8a95e5-9f34-4fc2-9ba3-f6ee2a541388	0	0	2026-11-12 19:49:28.690962	0	t	f	226	1	Descrição
272	f54146e0-9bf8-48d9-84cb-a757628a8d0f	0	0	2026-11-12 19:49:28.700745	0	t	f	227	1	Código
273	23a684da-72a0-462a-9417-8a6c52fd46c1	0	0	2026-11-12 19:49:28.71032	0	t	f	228	2	Locale
274	b9e92331-a194-452d-aabe-2a52ec0a485d	0	0	2026-11-12 19:49:28.719481	0	t	f	228	1	Localidade
275	2fc97c93-1390-4423-9779-725f2106974b	0	0	2026-11-12 19:49:28.730031	0	t	f	98	1	Cor de Fundo:
276	c71c0fe7-6122-4cbe-aed9-a245dc9c4708	0	0	2026-11-12 19:49:28.737832	0	t	f	163	1	Nova Página
277	b67e211e-def2-4a5b-8795-119eb418d304	0	0	2026-11-12 19:49:28.74876	0	t	f	163	2	New Page
278	55b0869d-8050-4006-90c1-afb3856f6be0	0	0	2026-11-12 19:49:28.75796	0	t	f	164	1	Editar Página
279	1dab74e5-20e2-416d-a84b-b2a6b1b8b5bf	0	0	2026-11-12 19:49:28.769112	0	t	f	164	2	Edit Page
280	fe3b6d0d-4ba1-4903-a372-ca6abb682d39	0	0	2026-11-12 19:49:28.778366	0	t	f	166	1	Título
281	b8293dd1-b326-489e-90f2-42dcfd9ef861	0	0	2026-11-12 19:49:28.78721	0	t	f	166	2	Title
282	e7b310eb-4d59-4a53-a220-90b5c6421cef	0	0	2026-11-12 19:49:28.798055	0	t	f	167	1	Descrição
283	86d8f2dc-de07-4767-93f1-0679d2fbf12f	0	0	2026-11-12 19:49:28.80672	0	t	f	167	2	Description
284	903d6e85-1bfa-44d8-81cc-b9a1847c0868	0	0	2026-11-12 19:49:28.818911	0	t	f	168	1	Palavras-Chave
285	330a2ac0-2341-4174-ac41-01c0362a62a7	0	0	2026-11-12 19:49:28.82766	0	t	f	168	2	Keywords
286	02e8e6a1-194a-4d2c-81cd-06a190e526eb	0	0	2026-11-12 19:49:28.839751	0	t	f	472	2	Delete this action?
287	fe094737-92c5-4dba-89d2-e63c63def3b1	0	0	2026-11-12 19:49:28.853927	0	t	f	169	1	Ligação
288	642dc62b-0938-4640-9988-103bd5302c65	0	0	2026-11-12 19:49:28.86501	0	t	f	169	2	Link
289	7f02dc1b-c7d3-4c68-b974-79d9f71d4a96	0	0	2026-11-12 19:49:28.877429	0	t	f	170	1	Página Parente
290	409c4dfe-9742-45c5-b0c5-e16ad0742c1a	0	0	2026-11-12 19:49:28.888212	0	t	f	170	2	Parent Page
291	1fd28f04-5dac-4fa4-bef1-c5bacd4f0f2c	0	0	2026-11-12 19:49:28.895139	0	t	f	171	1	Mostrar no Menu
292	3062110a-ebc1-402b-9797-749ce4063b65	0	0	2026-11-12 19:49:28.907618	0	t	f	171	2	Show in Menu
293	d51e84e5-d864-4db1-8dfa-01223d6c08c8	0	0	2026-11-12 19:49:28.917719	0	t	f	172	1	Navegável
294	f0b18e52-6347-43b0-a14d-40127229e21c	0	0	2026-11-12 19:49:28.928301	0	t	f	172	2	Navigable
295	715ac35f-a808-43bc-a40c-524665b30103	0	0	2026-11-12 19:49:28.938927	0	t	f	173	1	Título no Menu
296	54455a7a-d232-4a38-b367-1e490cad9cae	0	0	2026-11-12 19:49:28.951066	0	t	f	173	2	Menu Title
297	28f4ddb6-7ee5-47ae-aebf-201c01066db2	0	0	2026-11-12 19:49:28.961343	0	t	f	174	1	Cancelar
298	1655ef99-9cd1-43b9-be75-683e92858f4b	0	0	2026-11-12 19:49:28.973343	0	t	f	174	2	Cancel
299	90f15d56-b64c-4afd-b79c-13a9437b2d7d	0	0	2026-11-12 19:49:28.984024	0	t	f	175	1	Guardar
300	388a90c5-5787-4ab9-93a9-7c51ed66e174	0	0	2026-11-12 19:49:28.993819	0	t	f	175	2	Save
301	5cf234cd-3af0-4739-8455-f6bf57af5d7f	0	0	2026-11-12 19:49:29.004107	0	t	f	176	1	Adicionar
302	8ce8e9d0-cc47-4781-997e-5351c5ba6ea9	0	0	2026-11-12 19:49:29.01254	0	t	f	176	2	Add
303	ed76ac04-507f-4050-9627-2090f5ff911a	0	0	2026-11-12 19:49:29.022601	0	t	f	177	1	Descrição para Redes Sociais
304	2d56d1fb-9884-49da-9b54-839ff1b927b2	0	0	2026-11-12 19:49:29.028948	0	t	f	177	2	Description for Social Media
305	c12beed5-5bac-46d6-82b3-718c8e28a38d	0	0	2026-11-12 19:49:29.038908	0	t	f	178	1	Imagem para partilha do link
306	d6701271-f665-4ef9-b599-245636b464a1	0	0	2026-11-12 19:49:29.045249	0	t	f	178	2	Image for sharing the link
307	a16244b0-5e41-45aa-9f7a-fe78c6ce75c5	0	0	2026-11-12 19:49:29.054683	0	t	f	179	1	Estrutura
308	5a9fa189-1729-4c35-8f88-ec5392950b72	0	0	2026-11-12 19:49:29.061072	0	t	f	179	2	Structure
309	0df29d89-e52e-4735-8b51-c510ee24ae5c	0	0	2026-11-12 19:49:29.071702	0	t	f	180	1	Nova Página
310	4337eb19-7bbb-42ed-991d-f3532ba3770b	0	0	2026-11-12 19:49:29.079338	0	t	f	180	2	New Page
311	66e99430-5557-43be-9203-c0a9540fe6d1	0	0	2026-11-12 19:49:29.091149	0	t	f	181	1	Configurações da Página
312	290cdc71-8ef2-4f20-aaad-b947f87919d4	0	0	2026-11-12 19:49:29.101465	0	t	f	181	2	Page Settings
313	d3c1f207-c714-41fd-ac99-95c9f05a0817	0	0	2026-11-12 19:49:29.112693	0	t	f	182	1	Configurações do Site
314	17f96fb7-c5cd-4d54-9bb0-f8c088e342b0	0	0	2026-11-12 19:49:29.123199	0	t	f	182	2	Site Settings
315	995469b6-1e69-49ab-82d3-4edfc8fb3ed9	0	0	2026-11-12 19:49:29.131346	0	t	f	183	1	Ver
316	eccc07e8-3dbb-4ad8-8cd7-1560ba2f64b9	0	0	2026-11-12 19:49:29.14259	0	t	f	183	2	See
317	fa329fa1-bd21-45da-967b-d751fd7893c2	0	0	2026-11-12 19:49:29.154184	0	t	f	184	1	Editar
318	59be0cb1-1e12-4ac4-ab52-b063816dda6e	0	0	2026-11-12 19:49:29.162021	0	t	f	184	2	Edit
319	13c42705-543e-41d7-b418-c5fd97b6faf4	0	0	2026-11-12 19:49:29.174878	0	t	f	185	1	Guardar
320	035450d0-fc6b-412c-b31a-3b3305d3e9ef	0	0	2026-11-12 19:49:29.184987	0	t	f	185	2	Save
321	ceaa5351-9df0-4c34-b663-1ecdb2913a4f	0	0	2026-11-12 19:49:29.194938	0	t	f	186	1	Publicar
322	127bdf06-dac3-4534-8c6c-6f7258809462	0	0	2026-11-12 19:49:29.206312	0	t	f	186	2	Publish
323	be0cd827-637e-4ca3-939a-6c63ce87c1c6	0	0	2026-11-12 19:49:29.217654	0	t	f	187	1	Activo
324	7f53b49c-4f27-4f97-84d3-a91d7c4622c0	0	0	2026-11-12 19:49:29.227271	0	t	f	187	2	Active
325	7ca73630-246e-4671-84f5-3a4db0e54bc1	0	0	2026-11-12 19:49:29.241319	0	t	f	113	1	Editar Perfil
326	c4d63622-d50c-4a89-9ff5-3b0769fe1d17	0	0	2026-11-12 19:49:29.250791	0	t	f	113	2	Edit Profile
327	7ca73630-246e-4671-84f5-3a4db0e54bc1	0	0	2026-11-12 19:49:29.262184	0	t	f	114	1	Voltar ao site
328	c4d63622-d50c-4a89-9ff5-3b0769fe1d17	0	0	2026-11-12 19:49:29.270394	0	t	f	114	2	Return to the site
329	4fa5e343-20c9-47ba-afef-862880743011	0	0	2026-11-12 19:49:29.280839	0	t	f	188	2	Name
330	936843a3-2235-48b7-99a5-b1775fbf9077	0	0	2026-11-12 19:49:29.28981	0	t	f	115	1	Terminar Sessão
331	e2b21141-1ebc-405c-a366-40d5b7766f4c	0	0	2026-11-12 19:49:29.300612	0	t	f	189	1	Utilizador
332	23b1a96c-e483-47e2-af7d-24e820c5e55c	0	0	2026-11-12 19:49:29.308211	0	t	f	115	2	Sign Out
333	6388e529-81af-497d-a677-004dd1975c92	0	0	2026-11-12 19:49:29.318916	0	t	f	189	2	Username
334	570d5e6c-3078-4bef-8556-dae05a32f9e6	0	0	2026-11-12 19:49:29.327146	0	t	f	105	1	Gestão
335	3eeb9952-09f5-4c52-9532-610d877bfc82	0	0	2026-11-12 19:49:29.337635	0	t	f	105	2	Manager
336	ea0ada01-663d-42e7-9c39-2f4d85d8786b	0	0	2026-11-12 19:49:29.346806	0	t	f	106	1	Páginas
337	b22e4a54-738a-4303-a2f8-6c0937e4d63c	0	0	2026-11-12 19:49:29.357915	0	t	f	106	2	Pages
338	ead316d2-0820-48d5-abff-1fffa79c8710	0	0	2026-11-12 19:49:29.367583	0	t	f	190	1	Palavra-passe
339	118c86f6-3837-4c83-909a-a45acbd55506	0	0	2026-11-12 19:49:29.378522	0	t	f	190	2	Password
340	afc2dd58-acea-4282-bd8d-8d9a2db6c166	0	0	2026-11-12 19:49:29.391921	0	t	f	107	1	Utilizadores
341	c6bfb3d9-042c-4d8d-b540-7f7ffaea8dbb	0	0	2026-11-12 19:49:29.403443	0	t	f	108	1	Ações
342	3268b063-472b-430f-ad76-7840fa5aec77	0	0	2026-11-12 19:49:29.41403	0	t	f	108	2	Actions
343	45059304-0323-41ec-8c01-a8bc5c7db5b1	0	0	2026-11-12 19:49:29.425138	0	t	f	191	1	E-mail
344	47cb10b7-8096-404e-adbe-5e020f98d893	0	0	2026-11-12 19:49:29.434935	0	t	f	191	2	E-mail
345	6b86ce79-4628-4ab6-8e41-329eecd581ed	0	0	2026-11-12 19:49:29.445028	0	t	f	196	1	Grupo
346	c952ca26-e8c5-48a9-a575-2341865cc3a5	0	0	2026-11-12 19:49:29.45608	0	t	f	110	1	Idiomas
347	81012402-d29b-4510-88d3-31098e508d72	0	0	2026-11-12 19:49:29.465568	0	t	f	196	2	Group
348	7b089dc7-707e-4efe-9bb9-ba5266302499	0	0	2026-11-12 19:49:29.475502	0	t	f	110	2	Languages
349	80789898-d99d-47be-bdaf-947bdfee4fb1	0	0	2026-11-12 19:49:29.487073	0	t	f	194	2	New User
350	91cd20a0-b547-45ab-8d84-acfac2c0f5d2	0	0	2026-11-12 19:49:29.495385	0	t	f	111	1	Configurações
351	5ceeff08-ecd9-4108-88d5-3b6cc78908c2	0	0	2026-11-12 19:49:29.506586	0	t	f	111	2	Configurations
352	2fd85e55-476e-4acc-b8eb-e146218e5d6c	0	0	2026-11-12 19:49:29.51629	0	t	f	335	2	Failed to load languages.
353	72ec0f95-2278-4a61-815b-d60922972396	0	0	2026-11-12 19:49:29.524423	0	t	f	192	2	Cancel
354	fc9b5879-b669-4f4c-a7f3-b468363520ce	0	0	2026-11-12 19:49:29.53405	0	t	f	112	1	Traduções
355	6507847e-a0df-4f85-ac90-8d1f5aa67345	0	0	2026-11-12 19:49:29.54298	0	t	f	112	2	Translations
356	2202fc67-b934-44a5-ac9a-1e455d58b0ec	0	0	2026-11-12 19:49:29.553982	0	t	f	116	1	Dados do Utilizador
357	5820394f-e4e6-4340-8261-5f862bd780ff	0	0	2026-11-12 19:49:29.562345	0	t	f	193	1	Guardar
358	41315131-dac2-46e5-99b9-75027b320cb2	0	0	2026-11-12 19:49:29.572532	0	t	f	116	2	User Info
359	3bbc026e-905d-41ba-8489-4b7c500198a5	0	0	2026-11-12 19:49:29.582069	0	t	f	193	2	Save
360	2ce3fc6a-fa12-4ce2-90bd-27eef28814ad	0	0	2026-11-12 19:49:29.593897	0	t	f	117	1	Ocorreu um erro a carregar os dados, por favor tente novamente.
361	f5d44b9e-caf7-47e6-8039-31e1085af995	0	0	2026-11-12 19:49:29.606852	0	t	f	295	1	Salvar
362	750f627c-ea08-4579-9c86-5b52dec4e400	0	0	2026-11-12 19:49:29.618166	0	t	f	117	2	An error occurred while loading user info, please try again.
363	6773782a-46e4-4e93-a77a-23d7e6713631	0	0	2026-11-12 19:49:29.632593	0	t	f	514	2	Change language
364	0a5119c0-efce-4f27-89e9-5992395f7ea4	0	0	2026-11-12 19:49:29.648027	0	t	f	107	2	Users
365	8b814dee-d20b-41d7-94bc-683cb8b0c312	0	0	2026-11-12 19:49:29.657605	0	t	f	118	1	Páginas
366	1537240f-0b84-42b5-82da-b086024489c1	0	0	2026-11-12 19:49:29.670819	0	t	f	472	1	Apagar esta ação?
367	035096fd-cc66-4794-9007-9187c45d9502	0	0	2026-11-12 19:49:29.680603	0	t	f	118	2	Pages
368	5d4494f5-062d-42df-a1f1-86a49949458e	0	0	2026-11-12 19:49:29.695154	0	t	f	151	1	Ações
369	ca9ccc4d-b543-4100-85ea-057d52603418	0	0	2026-11-12 19:49:29.703435	0	t	f	151	2	Actions
370	539131b3-0458-4a7c-afa9-1b4cbc5a8143	0	0	2026-11-12 19:49:29.716896	0	t	f	119	1	Idioma
371	357d176e-8684-4487-b0c7-3f75e51b9ee2	0	0	2026-11-12 19:49:29.724695	0	t	f	119	2	Language
372	43348337-c8dd-4bf7-83c5-eee9c71e0ffc	0	0	2026-11-12 19:49:29.737585	0	t	f	376	2	Content
373	076cfd9e-3689-4acb-91f0-67a270570789	0	0	2026-11-12 19:49:29.746047	0	t	f	120	1	Título
374	ded2536a-e16a-4b3a-b0af-0cc326035869	0	0	2026-11-12 19:49:29.7585	0	t	f	120	2	Title
375	a07a803e-7d1a-4dd9-9f23-81a9f09f9dd4	0	0	2026-11-12 19:49:29.772858	0	t	f	121	1	Template
376	8899dcf8-f2d1-4a18-a522-0717cb2fc0ea	0	0	2026-11-12 19:49:29.787052	0	t	f	121	2	Template
377	cfafc94e-c098-4fd6-920e-1e84be701c47	0	0	2026-11-12 19:49:29.800337	0	t	f	122	1	Ligação
378	554dacfc-083e-4755-8055-74caf8c841a6	0	0	2026-11-12 19:49:29.808043	0	t	f	122	2	Link
379	8cf08796-3e53-4fce-a58e-cce8a3860815	0	0	2026-11-12 19:49:29.821377	0	t	f	123	1	Mostrar no Menu
380	f5680e58-9216-4dc3-8019-0d4883082794	0	0	2026-11-12 19:49:29.830795	0	t	f	123	2	Show in Menu
381	ca4ddac1-cf99-4856-a7b8-f1668f0540e2	0	0	2026-11-12 19:49:29.842119	0	t	f	152	1	Nova Ação
382	64cdd150-ec5c-4567-9ab7-593785be63e0	0	0	2026-11-12 19:49:29.853499	0	t	f	152	2	New Action
383	f700fb1b-7e43-4dbe-91b8-6be0dbea4791	0	0	2026-11-12 19:49:29.862069	0	t	f	153	1	Editar Ação
384	b66afb06-16b9-471a-8a40-480bffb8cc9b	0	0	2026-11-12 19:49:29.870367	0	t	f	153	2	Edit Action
385	f2a561d9-4013-43d2-9029-4fd06ed8c8e0	0	0	2026-11-12 19:49:29.879588	0	t	f	154	1	Idioma
386	c354304f-5906-4a1b-951a-afa23cf985cd	0	0	2026-11-12 19:49:29.887667	0	t	f	154	2	Language
387	228e7461-4251-49b9-93c8-92abd71b1793	0	0	2026-11-12 19:49:29.896662	0	t	f	155	1	Título
388	688945f0-cb55-4f1d-b779-e11ac91e1298	0	0	2026-11-12 19:49:29.904832	0	t	f	155	2	Title
389	d92692ee-2ea1-40cd-a6b1-1862377d8faf	0	0	2026-11-12 19:49:29.913718	0	t	f	156	1	Conteúdo
390	9230b258-2da8-457b-8297-766a9bf43796	0	0	2026-11-12 19:49:29.922948	0	t	f	156	2	Content
391	4ab5d92e-7394-4986-b4b6-d6b81abdeceb	0	0	2026-11-12 19:49:29.936163	0	t	f	157	1	Indicação
392	26a5fdb4-cabd-49cf-b13a-6c1bc9557ffa	0	0	2026-11-12 19:49:29.946023	0	t	f	157	2	Indication
393	26847a90-0796-41ab-af39-3adfe939e72a	0	0	2026-11-12 19:49:29.956272	0	t	f	158	1	Ligação
394	51ea7ac1-2c8c-441a-a816-8a9e5df2bcce	0	0	2026-11-12 19:49:29.965118	0	t	f	158	2	Link
395	7b807c0b-db6c-4ab5-bf6f-711bb8233863	0	0	2026-11-12 19:49:29.978148	0	t	f	159	1	Activo
396	3a967668-19a6-4b9c-a2ee-c81315e74555	0	0	2026-11-12 19:49:29.988464	0	t	f	159	2	Active
397	835b36e3-b975-4458-b5e2-c585214b2fb9	0	0	2026-11-12 19:49:30.000953	0	t	f	160	1	Imagem
398	35b7345f-8c2e-4b51-97dc-b9d029c782ec	0	0	2026-11-12 19:49:30.013651	0	t	f	160	2	Image
399	7c16ad06-825c-43c8-a3e9-94e389231af5	0	0	2026-11-12 19:49:30.0244	0	t	f	161	1	Cancelar
400	6b5fd319-d754-4019-b78e-533076d54406	0	0	2026-11-12 19:49:30.034723	0	t	f	161	2	Cancel
401	082789b1-b08d-40e1-9cce-9d4449b42c67	0	0	2026-11-12 19:49:30.046612	0	t	f	162	1	Guardar
402	f34e3f44-bb3b-40a8-85d7-17b6946d477b	0	0	2026-11-12 19:49:30.059155	0	t	f	162	2	Save
403	63d4a63f-7bcd-4a2e-a7a7-9c56d21c2501	0	0	2026-11-12 19:49:30.07022	0	t	f	144	1	Activo
404	0e32f872-6991-4769-a18e-bac55a8fe588	0	0	2026-11-12 19:49:30.08316	0	t	f	144	2	Active
405	12bd5351-c2ba-4906-a0ad-14e2641574d3	0	0	2026-11-12 19:49:30.09081	0	t	f	145	1	Idioma
406	17e9d851-04c3-4ef7-9445-47fac6b1004d	0	0	2026-11-12 19:49:30.10258	0	t	f	145	2	Language
407	c14a616f-41d2-4298-81f0-9bf356142998	0	0	2026-11-12 19:49:30.113276	0	t	f	146	1	Título
408	2d6d0f73-114f-4cf2-952e-c79b20194efa	0	0	2026-11-12 19:49:30.124114	0	t	f	146	2	Title
409	45e08a15-ac4d-4727-8360-c4974244421d	0	0	2026-11-12 19:49:30.134232	0	t	f	147	1	Conteúdo
410	02f476c6-ded7-4eec-a8dc-bf97b6822147	0	0	2026-11-12 19:49:30.144373	0	t	f	147	2	Content
411	7d853704-cea7-4577-8f78-71e32adb060c	0	0	2026-11-12 19:49:30.152612	0	t	f	148	1	Indicação
412	1ada0d79-ea2a-4691-a60f-b7534b7f6efd	0	0	2026-11-12 19:49:30.160146	0	t	f	148	2	Indication
413	c7c2c285-ff1b-4b1a-bb1e-ff5dddc79922	0	0	2026-11-12 19:49:30.171394	0	t	f	149	1	Ligação
414	169f383e-b43a-47b2-bc4e-218aa58c2848	0	0	2026-11-12 19:49:30.179915	0	t	f	149	2	Link
415	f73655de-3cd6-439c-abe5-331d789287a7	0	0	2026-11-12 19:49:30.193121	0	t	f	150	1	Ações
416	3c7fed30-0e58-43d6-b963-c243e7e568bb	0	0	2026-11-12 19:49:30.201963	0	t	f	150	2	Actions
417	2699cbe1-1a56-4fe6-9242-51e7bb74cd90	0	0	2026-11-12 19:49:30.214958	0	t	f	124	1	Ações
418	ad72fe56-cc87-407b-ab08-5c0f673738be	0	0	2026-11-12 19:49:30.22703	0	t	f	124	2	Actions
419	a7c3f265-28d6-49fa-a834-ac8cc14a5eeb	0	0	2026-11-12 19:49:30.236753	0	t	f	125	1	Utilizadores
420	8bceb2bd-8b50-4527-b5c1-7a01fd82a392	0	0	2026-11-12 19:49:30.246635	0	t	f	125	2	Users
421	86a1e8a1-7271-4ef9-9030-24b7d10304f5	0	0	2026-11-12 19:49:30.257924	0	t	f	126	1	Novo
422	8e41661b-5e7e-401b-a941-b319b62fe3db	0	0	2026-11-12 19:49:30.266348	0	t	f	126	2	New
423	ed12bc3f-6296-4ee0-aaba-6a38a04523ab	0	0	2026-11-12 19:49:30.2782	0	t	f	127	1	Activo
424	fb08fcb8-1c5a-43a1-b3d7-dc9ade3216ee	0	0	2026-11-12 19:49:30.288442	0	t	f	127	2	Active
425	8a091fbb-ca3f-4fcc-ae01-dc7a41d08e87	0	0	2026-11-12 19:49:30.301342	0	t	f	128	1	Nome
426	0a1bdab1-f179-4364-a5dc-add4d24be35c	0	0	2026-11-12 19:49:30.312947	0	t	f	128	2	Name
427	98d01a0c-92e9-45c9-a3c0-cc664e9e2e66	0	0	2026-11-12 19:49:30.321654	0	t	f	133	1	Utilizador
428	aaa493fc-ea10-4824-bfa1-b4c75bd3659f	0	0	2026-11-12 19:49:30.334448	0	t	f	133	2	User
429	19c8ddce-6f0d-4165-93b6-05d97259c2d0	0	0	2026-11-12 19:49:30.345093	0	t	f	129	1	E-mail
430	9c621299-cc7c-4428-bd3d-fb17bd3ba450	0	0	2026-11-12 19:49:30.356195	0	t	f	129	2	E-mail
431	101a15d4-1ede-4714-8dc2-019f9114cb7e	0	0	2026-11-12 19:49:30.365201	0	t	f	130	1	Grupo
432	30e797e5-1b2f-4a14-871f-c31c25920f18	0	0	2026-11-12 19:49:30.375855	0	t	f	130	2	Group
433	7ebdf945-7f07-4121-8178-1740974f8347	0	0	2026-11-12 19:49:30.3867	0	t	f	131	1	Ações
434	7af8ba7d-016f-4671-be83-237e5b2b15f7	0	0	2026-11-12 19:49:30.397945	0	t	f	131	2	Actions
435	def5396f-4e32-487a-a8e6-d08e31deaa6c	0	0	2026-11-12 19:49:30.410902	0	t	f	132	1	Editar
436	96e5f1b7-bc10-4409-b760-a8099d487c23	0	0	2026-11-12 19:49:30.420675	0	t	f	132	2	Edit
1317	fadca7f5-7345-44a1-beb2-bd6f02a285b6	2	2	2026-11-17 19:47:27.519848	2	t	f	664	1	React, Webpack e Sass/Less já ligados, com Ant Design pronto a usar.
437	cc1be017-9af6-44d8-85c1-72a3c67aef72	0	0	2026-11-12 19:49:30.437019	0	t	f	134	2	User activated successfully.
438	04a03231-ffdd-4204-9fa9-edc3b8a30197	0	0	2026-11-12 19:49:30.447309	0	t	f	134	1	Utilizador activado com sucesso.
439	2306eb96-3e14-4be0-99a5-c2f289b5c03c	0	0	2026-11-12 19:49:30.462569	0	t	f	136	1	Falha ao activar utilizador.
440	93ca03db-4153-46dc-8cd1-44b0a3949a13	0	0	2026-11-12 19:49:30.470763	0	t	f	136	2	Failed to activate user.
441	68b15de3-80a6-4bda-893c-321f5dd4b2e5	0	0	2026-11-12 19:49:30.482175	0	t	f	142	1	
442	9194dcab-5eb3-4c5c-891c-537e0297f373	0	0	2026-11-12 19:49:30.492811	0	t	f	142	2	
443	8f0aa79d-1ecd-402b-b286-0694f2fc71c4	0	0	2026-11-12 19:49:30.506794	0	t	f	143	1	Falha ao desactivar utilizador.
444	cd1a371b-9a74-43b6-afaa-790e43a524fd	0	0	2026-11-12 19:49:30.516519	0	t	f	143	2	Failed to deactivate user.
445	918de194-3527-48d7-82df-5b7d3c43c5e6	0	0	2026-11-12 19:49:30.529758	0	t	f	141	1	
446	005a1c55-a56b-4606-abc6-a68f6eeaf60f	0	0	2026-11-12 19:49:30.540741	0	t	f	141	2	
447	711d9d11-b7c5-4b0f-804f-47740f89a56f	0	0	2026-11-12 19:49:30.553401	0	t	f	513	2	Action deleted successfully.
448	e1c8c45a-ce47-494a-874d-bcf8a3b7dd6d	0	0	2026-11-12 19:49:30.561106	0	t	f	140	1	Utilizador desactivado com sucesso.
449	10d01ea2-6b4b-4ece-813e-f703d8ebf1af	0	0	2026-11-12 19:49:30.573338	0	t	f	140	2	User deactivated successfully.
450	fd9729a3-53b0-4b77-9d82-7cb450bdd10e	0	0	2026-11-12 19:49:30.583312	0	t	f	137	1	
451	59545214-b78e-40f1-b608-a2d9ee7d23d3	0	0	2026-11-12 19:49:30.596051	0	t	f	137	2	
452	8557c730-cb5a-45a0-8c80-2563dcd1629b	0	0	2026-11-12 19:49:30.607405	0	t	f	135	1	
453	2ef0dfc3-f551-4636-94ae-decfdb972eeb	0	0	2026-11-12 19:49:30.617734	0	t	f	135	2	
454	365333f9-14cd-496f-ab7c-c8f69b87c8de	0	0	2026-11-12 19:49:30.629339	0	t	f	138	1	Falha ao carregar utilizadores.
455	20a7ffe5-ed25-4336-a7be-75bfd248956f	0	0	2026-11-12 19:49:30.637729	0	t	f	138	2	Failed to load users.
456	dd483fcb-8f9a-4e91-8e4c-3bec591ba6d7	0	0	2026-11-12 19:49:30.646235	0	t	f	139	1	
457	c40ba273-69e5-4a21-8dbb-bff15d9eb33f	0	0	2026-11-12 19:49:30.658378	0	t	f	139	2	
458	29fa9b4d-ebec-40a5-88ba-4929c0863eb5	0	0	2026-11-12 19:49:30.666506	0	t	f	320	1	Fechar
459	a2727615-8070-48be-a0ca-3ceaa066286d	0	0	2026-11-12 19:49:30.678623	0	t	f	230	1	Cancelar
460	80738eb2-76b2-4c5b-978f-d7ed9a4ab953	0	0	2026-11-12 19:49:30.690566	0	t	f	231	2	${label} is mandatory.
461	5e16dd29-6192-48a2-8037-2b3d089b3894	0	0	2026-11-12 19:49:30.70068	0	t	f	231	1	${label} é obrigatário.
462	ce47205a-f99d-48d5-83cb-f33232a367da	0	0	2026-11-12 19:49:30.708242	0	t	f	232	2	Language successfully saved.
463	41ab693e-0c41-47c3-8a2b-c94639951d50	0	0	2026-11-12 19:49:30.721023	0	t	f	232	1	Idioma salvo com sucesso.
464	dd868a58-84f7-4992-a592-f789cacd5c50	0	0	2026-11-12 19:49:30.730728	0	t	f	233	2	Failed to save language.
465	a2f61651-f78e-4ec5-b91b-1b987ad012d2	0	0	2026-11-12 19:49:30.743078	0	t	f	233	1	Falha ao guardar idioma.
466	94b64624-a2ef-404c-b848-b4f37ef286d2	0	0	2026-11-12 19:49:30.751826	0	t	f	235	2	New Language
467	274d6147-05bb-43cc-a21f-c27ce5c9351a	0	0	2026-11-12 19:49:30.764443	0	t	f	235	1	Novo Idioma
468	206d36d1-aa1b-4aed-9360-8536c1fe0869	0	0	2026-11-12 19:49:30.77583	0	t	f	236	2	Edit Language
469	3d2392a6-d522-416f-930c-3e718966289a	0	0	2026-11-12 19:49:30.785378	0	t	f	209	2	Description
470	8c29824f-87e2-4da2-9eb1-efcde3fa9b48	0	0	2026-11-12 19:49:30.79265	0	t	f	213	1	Ações
471	40cfb69c-fe64-4886-9554-561a085e9499	0	0	2026-11-12 19:49:30.806078	0	t	f	216	1	Falha ao carregar idiomas.
472	7fd2509f-3d43-450b-84f3-7d82cae58e11	0	0	2026-11-12 19:49:30.816784	0	t	f	220	1	Falha ao desactivar idioma.
473	109da6ce-51e8-4c08-ac7c-d37506e1bdfd	0	0	2026-11-12 19:49:30.829778	0	t	f	224	2	Language activated successfully.
474	5f93d44e-71c8-4570-909c-e0df1c2561be	0	0	2026-11-12 19:49:30.84233	0	t	f	227	2	Code
475	7f1cfc42-8a5a-4aa8-a10e-24ac63fc359c	0	0	2026-11-12 19:49:30.854801	0	t	f	236	1	Editar Idioma
476	bdb4928b-c042-4c98-b63a-bf252736d9c6	0	0	2026-11-12 19:49:30.863224	0	t	f	237	2	Language successfully edited.
477	b0b0552f-8288-4f08-a941-46a3810a7cd8	0	0	2026-11-12 19:49:30.877733	0	t	f	237	1	Idioma editado com sucesso.
478	cfd586b6-b68f-4f61-9fbb-2eaf81951544	0	0	2026-11-12 19:49:30.88729	0	t	f	238	2	Failed to edit language.
479	fed39d56-5a0b-4496-ab86-485358c07e63	0	0	2026-11-12 19:49:30.899601	0	t	f	238	1	Falha ao editar idioma.
480	65fda492-7c61-4ab1-9caf-8c5b131b312f	0	0	2026-11-12 19:49:30.908503	0	t	f	109	2	Language deactivated successfully.
481	ee7d16f2-e079-495a-930d-d68b36e87d32	0	0	2026-11-12 19:49:30.9218	0	t	f	221	2	Language successfully updated.
482	922e5fb1-e290-42e5-b0c7-e3e5680af869	0	0	2026-11-12 19:49:30.933514	0	t	f	221	1	Idioma atualizado com sucesso.
483	f801239a-e6f9-47b1-af6d-60535eb58f80	0	0	2026-11-12 19:49:30.943735	0	t	f	239	1	Idioma
484	9bc0b4a6-70e2-485a-9faa-b02886c4b94b	0	0	2026-11-12 19:49:30.959416	0	t	f	239	2	Language
485	6a1393ae-8f1a-4514-b30a-35a6c1e23ec5	0	0	2026-11-12 19:49:30.972353	0	t	f	240	1	Parâmetro
486	e540433f-868b-4c0e-8262-ddb57c861743	0	0	2026-11-12 19:49:30.982283	0	t	f	240	2	Parameter
487	56cd2306-5789-45a6-8079-e974e5e580fe	0	0	2026-11-12 19:49:30.99637	0	t	f	241	1	Valor
488	4e333ce3-8fff-4f1d-b172-5ad7e361c021	0	0	2026-11-12 19:49:31.005055	0	t	f	241	2	Value
489	b723a33c-9bbf-4e7e-b167-cbc0fe975cdc	0	0	2026-11-12 19:49:31.016336	0	t	f	242	1	Ações
490	82e1aa4a-0a59-47c0-8728-e6e9534fbfa4	0	0	2026-11-12 19:49:31.023313	0	t	f	242	2	Actions
491	497fba7d-d62f-414f-bd38-ea2ecc4eb0ef	0	0	2026-11-12 19:49:31.032147	0	t	f	243	1	Configurações
492	1c8ac3af-8c7d-42ff-ac99-8ddba9ea2265	0	0	2026-11-12 19:49:31.042248	0	t	f	243	2	Configurations
493	875f6b78-33a5-401a-902f-4fbb15e7fb00	0	0	2026-11-12 19:49:31.051968	0	t	f	244	1	Nova
494	454244a4-dbf5-45f4-a836-9f686052d585	0	0	2026-11-12 19:49:31.063228	0	t	f	244	2	New
495	130556cb-2ed5-441e-b7e9-07a131eff629	0	0	2026-11-12 19:49:31.072226	0	t	f	234	1	Falha ao carregar configurações.
496	49e558af-a209-45d9-a8e2-29cf8ca524df	0	0	2026-11-12 19:49:31.084318	0	t	f	234	2	Failed to load configurations.
497	c99621d3-ac01-4e57-8533-682c4d2dedd2	0	0	2026-11-12 19:49:31.091738	0	t	f	254	1	Editar Configuração
498	a522596b-8472-4b9b-8d3e-b8aa0e63213c	0	0	2026-11-12 19:49:31.103652	0	t	f	254	2	Edit Configuration
499	492d2356-d636-430f-94a9-5612d10cf8bc	0	0	2026-11-12 19:49:31.111998	0	t	f	245	1	Parâmetro
500	f00e1469-818f-4e58-9b40-61e80a185d82	0	0	2026-11-12 19:49:31.124395	0	t	f	245	2	Parameter
501	c434e0cf-8dfe-4a5b-8909-7a125a0553be	0	0	2026-11-12 19:49:31.13571	0	t	f	246	1	Idioma
502	a1a00f79-b89d-47dd-a381-6a588d30a454	0	0	2026-11-12 19:49:31.143545	0	t	f	246	2	language
503	4c274d49-eba5-4dd2-a479-673490fe4a93	0	0	2026-11-12 19:49:31.150922	0	t	f	247	1	Valor
504	27118733-c7a2-43e3-aab0-885cfccc6106	0	0	2026-11-12 19:49:31.157642	0	t	f	247	2	Value
505	5b1f3b39-541e-44d1-91eb-293b7be8b9e3	0	0	2026-11-12 19:49:31.167081	0	t	f	248	1	Guardar
506	f42d73cd-3201-4ee5-9a26-2a34f9a83102	0	0	2026-11-12 19:49:31.174478	0	t	f	335	1	Falha ao carregar idiomas.
507	c21d7c19-0cb2-4f6b-a51e-6a8e9dede142	0	0	2026-11-12 19:49:31.182325	0	t	f	248	2	Save
508	f6fd4091-9e86-4246-908d-56c068f2ee30	0	0	2026-11-12 19:49:31.188882	0	t	f	249	1	Cancelar
509	a3699d44-e516-490c-a903-b2da31a82eb0	0	0	2026-11-12 19:49:31.199372	0	t	f	249	2	Cancel
510	3688e2a0-e6f3-43c7-8c2c-2624654a6c2f	0	0	2026-11-12 19:49:31.209622	0	t	f	250	1	${label} é obrigatário.
511	ef8092ea-9b8e-4208-8951-dd1c91a3b92e	0	0	2026-11-12 19:49:31.222226	0	t	f	250	2	${label} is mandatory.
512	d77c0c1f-b10c-4a18-8d57-24d573117f6f	0	0	2026-11-12 19:49:31.231869	0	t	f	255	1	Configuração registada com sucesso.
513	222493f7-8d44-46a2-9a26-74e19de6238b	0	0	2026-11-12 19:49:31.243346	0	t	f	255	2	Configuration successfully registered.
514	6adc7066-1c7a-4576-8936-007c142dc03f	0	0	2026-11-12 19:49:31.254237	0	t	f	256	1	Falha ao registar configuração.
515	99a9bb9d-9e15-42e1-b222-3018427e3581	0	0	2026-11-12 19:49:31.264583	0	t	f	256	2	Failed to register configuration.
516	1a485143-adb6-4e15-8a7e-199e60ec29a4	0	0	2026-11-12 19:49:31.271081	0	t	f	253	1	Nova Configuração
517	b79e759d-4e63-448f-9bab-b77bd3dc8759	0	0	2026-11-12 19:49:31.282869	0	t	f	253	2	New Configuration
518	7e811909-d8ff-4aff-a635-5799872e481b	0	0	2026-11-12 19:49:31.29404	0	t	f	516	1	Página apagada com sucesso.
519	5246d166-67f9-4f59-b30d-b0e4792c5c1c	0	0	2026-11-12 19:49:31.304187	0	t	f	251	1	Configuração editada com sucesso.
520	9a69baad-46bc-495c-bcbd-fd866b866e4c	0	0	2026-11-12 19:49:31.316778	0	t	f	251	2	Configuration successfully edited.
521	3f5def91-e03f-4f11-bdef-1f655db25b77	0	0	2026-11-12 19:49:31.327455	0	t	f	252	1	Falha ao editar configuração.
522	e62589e6-0284-4859-a0ca-5786cef35167	0	0	2026-11-12 19:49:31.339761	0	t	f	252	2	Failed to edit configuration.
523	f74dcd6d-f61f-4376-a98c-536a381e2ab3	0	0	2026-11-12 19:49:31.347818	0	t	f	257	1	Idioma
524	31cecf4e-3427-4030-b7fb-b6993c9886ef	0	0	2026-11-12 19:49:31.361894	0	t	f	257	2	Language
525	e7566d3a-a178-447f-8715-3ec85a0533ad	0	0	2026-11-12 19:49:31.375938	0	t	f	258	1	Chave
526	aba453a9-a316-476c-8f75-b56ac4137756	0	0	2026-11-12 19:49:31.387661	0	t	f	259	1	Valor
527	29786a46-ea09-494d-aa0a-e464c90c2b4b	0	0	2026-11-12 19:49:31.392869	0	t	f	259	2	Value
528	8b71df48-7f11-4f44-bb8e-6d088cdffd3c	0	0	2026-11-12 19:49:31.40043	0	t	f	260	1	Ações
529	8db1754c-72f5-4933-8754-0225f29db8dd	0	0	2026-11-12 19:49:31.411726	0	t	f	328	2	Item content updated!
530	86816c61-c261-43ff-91b1-71541583fa2c	0	0	2026-11-12 19:49:31.421355	0	t	f	285	1	Falha ao editar organização.
531	a98adfdd-cd70-477b-b928-7e635c7dfbe6	0	0	2026-11-12 19:49:31.43237	0	t	f	260	2	Actions
532	9caed70b-2aa6-47a2-812c-c376e636d0dd	0	0	2026-11-12 19:49:31.441344	0	t	f	261	1	Traduções
533	81b6ba7f-25cd-4d0a-9210-b362975be672	0	0	2026-11-12 19:49:31.450826	0	t	f	261	2	Translations
534	f9f61140-b7ce-40c1-b360-4ee667f56b52	0	0	2026-11-12 19:49:31.456844	0	t	f	262	1	Nova
535	0bdc723c-a6de-490f-8f6f-6226ef86cc6d	0	0	2026-11-12 19:49:31.464138	0	t	f	262	2	New
536	8f07f6aa-9d57-4889-a22f-ede410430e73	0	0	2026-11-12 19:49:31.475508	0	t	f	263	1	Falha ao carregar traduções.
537	4e204a5b-107c-4830-ba22-93eb27cc6c4d	0	0	2026-11-12 19:49:31.48411	0	t	f	263	2	Failed to load translations.
538	372fae03-3781-4a46-b96d-e146f509a779	0	0	2026-11-12 19:49:31.496608	0	t	f	258	2	Entry
539	ad82a3ec-9f3e-481a-a139-f093e53b2ebb	0	0	2026-11-12 19:49:31.506477	0	t	f	274	2	Language
540	ec1dc1e8-c9fb-4443-b089-92b45e76be1f	0	0	2026-11-12 19:49:31.517063	0	t	f	275	1	Chave
541	e6d452ec-f3c2-4cf9-b4d5-a1494d452d20	0	0	2026-11-12 19:49:31.524126	0	t	f	275	2	Entry
542	50b3a339-bed0-49ee-8385-7138e532ce30	0	0	2026-11-12 19:49:31.534574	0	t	f	264	1	Valor
543	92e695e7-50c0-4cb4-8a1e-e938d7097c7a	0	0	2026-11-12 19:49:31.54496	0	t	f	264	2	Value
544	2868127a-309f-4b2c-a118-46d42bb914b1	0	0	2026-11-12 19:49:31.557658	0	t	f	265	1	Guardar
545	8300a756-254b-4fd0-8f20-26d1ae8a2677	0	0	2026-11-12 19:49:31.569038	0	t	f	265	2	Save
546	c8cae2ea-6c4f-4295-91c9-7b679ee61e08	0	0	2026-11-12 19:49:31.58202	0	t	f	266	1	Cancelar
547	a387ccbc-51d3-448b-923f-7fafe78880f5	0	0	2026-11-12 19:49:31.59374	0	t	f	266	2	Cancel
548	68116a67-e9e8-4b7c-9e86-1cf74e286135	0	0	2026-11-12 19:49:31.604592	0	t	f	267	1	${label} é obrigatório.
549	8c1d40ea-2d87-4f12-8688-2a5fa77c2737	0	0	2026-11-12 19:49:31.613209	0	t	f	267	2	${label} is mandatory.
550	55043e76-3dd7-438a-8e77-a4d4bca82a4c	0	0	2026-11-12 19:49:31.625907	0	t	f	268	1	Tradução registado com sucesso.
551	272b3ddb-92b8-46e6-a9d3-c279ce7601e7	0	0	2026-11-12 19:49:31.635055	0	t	f	268	2	Translation successfully registered.
552	c95208d3-1d96-40cc-8265-35afa178286a	0	0	2026-11-12 19:49:31.646974	0	t	f	269	2	Failed to register translation.
553	5aab376f-7bf3-4fff-8c29-50cd008464be	0	0	2026-11-12 19:49:31.656145	0	t	f	270	1	Tradução editado com sucesso.
554	d0f32443-f8a9-4217-9f7f-1a4c6330bdd2	0	0	2026-11-12 19:49:31.667347	0	t	f	270	2	Translation successfully edited.
555	65fe4ec4-7c29-4184-80f9-52b2913ddd91	0	0	2026-11-12 19:49:31.677585	0	t	f	271	1	Falha ao editar tradução.
556	a5eb54e9-99ea-48c6-ab62-f1c7fcc91f18	0	0	2026-11-12 19:49:31.690616	0	t	f	271	2	Failed to edit translation.
557	8e371294-721b-4674-b1e4-66bdcd63635f	0	0	2026-11-12 19:49:31.70134	0	t	f	272	1	Novo Tradução
558	104222ca-0a7e-4437-a304-74df96121a85	0	0	2026-11-12 19:49:31.715452	0	t	f	272	2	New Translation
559	7acfbbec-76e2-4a16-92a3-6bd95e1e76f9	0	0	2026-11-12 19:49:31.724816	0	t	f	273	1	Editar Tradução
560	8d008105-636c-4d02-8d42-e00ee9970e70	0	0	2026-11-12 19:49:31.736851	0	t	f	273	2	Edit Translation
561	4fb97186-feaa-4cd5-ac7a-be66d7add195	0	0	2026-11-12 19:49:31.746355	0	t	f	276	1	Organizações
562	34e90430-4667-4bbd-86c3-4c67b82b5fab	0	0	2026-11-12 19:49:31.761205	0	t	f	276	2	Organizations
563	10b62ef9-41b1-41a9-be53-ac7431d9b8fb	0	0	2026-11-12 19:49:31.773123	0	t	f	277	1	Nova
564	a28cfb56-1dc8-4651-8e4b-f35b9de022e5	0	0	2026-11-12 19:49:31.785487	0	t	f	277	2	New
565	ad3d1cce-6a31-4ace-83b3-367421fce266	0	0	2026-11-12 19:49:31.794237	0	t	f	278	1	Organizações
566	eae426fa-c541-4818-a83e-e7cbaa051a14	0	0	2026-11-12 19:49:31.808098	0	t	f	278	2	Organizations
567	eed82660-c4ff-4679-ab1e-53a7c24fd3b7	0	0	2026-11-12 19:49:31.817364	0	t	f	279	1	Activo
568	ea5ca554-91a0-4bc0-82bf-65250781d5f6	0	0	2026-11-12 19:49:31.829334	0	t	f	279	2	Active
569	abd8a77f-08ab-48f9-bd79-aae5c99c4f58	0	0	2026-11-12 19:49:31.841203	0	t	f	283	1	Nome
570	51ffd779-e694-4bd9-8785-fb80e550d8f0	0	0	2026-11-12 19:49:31.851632	0	t	f	283	2	Name
571	2407e6aa-5a90-4bc2-a531-2e6e29565b5a	0	0	2026-11-12 19:49:31.861328	0	t	f	282	1	Código
572	3c3f348b-a743-4813-be41-81d9ec91a397	0	0	2026-11-12 19:49:31.872572	0	t	f	282	2	Code
573	baee3c11-2efa-4110-8c41-768752ca63dd	0	0	2026-11-12 19:49:31.883367	0	t	f	280	1	Ações
574	707c28fc-2cb2-4f34-85fe-9adb277333c6	0	0	2026-11-12 19:49:31.89355	0	t	f	280	2	Actions
575	e32e1f5c-88e1-4c2a-83f3-b37407ccec6e	0	0	2026-11-12 19:49:31.903763	0	t	f	281	1	Pai
576	924ef541-3fc7-4264-b53e-c7f3ca72f520	0	0	2026-11-12 19:49:31.912884	0	t	f	281	2	Parent
577	d58c2d52-f6e7-4811-a93f-3b3935f74b34	0	0	2026-11-12 19:49:31.923949	0	t	f	269	1	Falha ao registar tradução.
578	073e436b-865a-439e-a8b5-28b92acfb703	0	0	2026-11-12 19:49:31.934588	0	t	f	284	1	Organização editada com sucesso.
579	717c1571-3e64-4c72-882f-6d21b6c2f380	0	0	2026-11-12 19:49:31.944104	0	t	f	284	2	Organization successfully edited.
580	64ad3c84-bc2f-4aaf-aabe-bc009b205a67	0	0	2026-11-12 19:49:31.957402	0	t	f	285	2	Failed to edit organization.
581	5374a4ef-7c61-461e-a66b-82889f4e28d7	0	0	2026-11-12 19:49:31.968146	0	t	f	287	1	Falha ao registar organização.
582	67851d4b-e49b-4722-aff8-4e3c8fadc823	0	0	2026-11-12 19:49:31.977817	0	t	f	336	2	Failed to load versions.
583	c248127d-b2cd-476f-a286-b95bc7a3e53f	0	0	2026-11-12 19:49:31.98924	0	t	f	287	2	Failed to register organization.
584	33b00489-409b-46e8-8b83-f77d918d1cb3	0	0	2026-11-12 19:49:32.000992	0	t	f	286	1	Organização registada com sucesso.
585	7005d7f0-5b12-4e46-8180-5c37eb8e5f28	0	0	2026-11-12 19:49:32.010596	0	t	f	286	2	Organization successfully registered.
586	ab4634da-daad-406f-9f93-1ca18c805179	0	0	2026-11-12 19:49:32.021796	0	t	f	288	1	Nova Organização
587	090bc20a-6b3b-4f91-8699-2581c644ab56	0	0	2026-11-12 19:49:32.029497	0	t	f	288	2	New Organization
588	bfa13a57-3b6f-43d3-a3b8-266782a8868e	0	0	2026-11-12 19:49:32.042688	0	t	f	289	1	Editar Organização
589	0184d478-becf-4b1c-99a8-1efa49451d7d	0	0	2026-11-12 19:49:32.055257	0	t	f	289	2	Edit Organization
590	6fa2e1d2-24ec-4c7c-a797-c69ec1f57191	0	0	2026-11-12 19:49:32.064839	0	t	f	294	1	Cancelar
591	33fd3dda-a87a-4801-b585-09f34a45b62c	0	0	2026-11-12 19:49:32.076104	0	t	f	294	2	Cancel
592	b9e2b988-10b9-42bb-b3e0-494121cdb7f0	0	0	2026-11-12 19:49:32.088713	0	t	f	295	2	Save
593	49aa47e9-920b-4b71-9d50-cfbfe0247d84	0	0	2026-11-12 19:49:32.098244	0	t	f	293	1	${label} é obrigatório.
594	6a966fd6-a33a-447c-b4c9-ad8d7f6141fe	0	0	2026-11-12 19:49:32.110152	0	t	f	293	2	${label} is mandatory.
595	9f00dfd9-921d-4094-ac3c-cd8176b9893f	0	0	2026-11-12 19:49:32.124158	0	t	f	296	1	Activo
596	11430daf-175a-4bf5-92c9-39aa5efc017c	0	0	2026-11-12 19:49:32.135023	0	t	f	296	2	Active
597	410c1d8d-942f-4da8-ada7-1e247742c87c	0	0	2026-11-12 19:49:32.146918	0	t	f	292	1	Nome
598	4edf95fb-cd58-419b-87f3-1ec3ef30e17a	0	0	2026-11-12 19:49:32.155044	0	t	f	292	2	Name
599	ce2174ee-bbe8-4720-ba56-2b7d590a3cdc	0	0	2026-11-12 19:49:32.168285	0	t	f	320	2	Close
600	4bc02c86-c716-4b75-84ef-3af4a685fc57	0	0	2026-11-12 19:49:32.176724	0	t	f	321	2	Save
601	346a8114-5b15-48ff-924e-1b014fd13cc0	0	0	2026-11-12 19:49:32.189774	0	t	f	323	2	Active
602	8553ee6a-6707-4ef0-a198-60484b101201	0	0	2026-11-12 19:49:32.199445	0	t	f	217	1	Utilizador
603	2bb59ee2-a256-471e-bd30-d9c8093a83be	0	0	2026-11-12 19:49:32.211498	0	t	f	217	2	User
604	bc7057f6-0db9-4790-8a01-2b63c02bc588	0	0	2026-11-12 19:49:32.219782	0	t	f	328	1	Conteúdo do item atualizado!
605	6c67c59f-5e76-4bda-8ccc-59053e58b6f1	0	0	2026-11-12 19:49:32.2269	0	t	f	327	2	Group
606	e7d7c451-d8f8-4d87-b284-d5a5cdade2a3	0	0	2026-11-12 19:49:32.2339	0	t	f	290	1	Código
607	c5406903-c4f5-4b2f-8755-6dc119df752c	0	0	2026-11-12 19:49:32.241534	0	t	f	290	2	Code
608	812adba6-0c3e-4104-a7f0-f2769a4df866	0	0	2026-11-12 19:49:32.251972	0	t	f	321	1	Guardar
609	a67e453c-3c13-458f-8547-755cfc57601a	0	0	2026-11-12 19:49:32.261628	0	t	f	291	2	Parent
610	20027e58-f9b8-432d-a45e-9c685cefc119	0	0	2026-11-12 19:49:32.271197	0	t	f	325	1	Organização
611	49164e04-2dd6-4939-a6c5-23b8fda0409e	0	0	2026-11-12 19:49:32.280781	0	t	f	325	2	Organization
612	4dda01ea-805b-4e66-b047-4be44437a177	0	0	2026-11-12 19:49:32.290503	0	t	f	324	1	${label} é obrigatório.
613	fb195a9e-6c7f-4a07-b2f8-8367a2b0e974	0	0	2026-11-12 19:49:32.301928	0	t	f	324	2	${label} is mandatory.
614	06dbea11-4963-4f6c-82ed-96c49692de9c	0	0	2026-11-12 19:49:32.3109	0	t	f	330	2	The user is already a member of the organization. You can manage your group in the same organization.
615	27e275de-4504-41ba-9441-ae4ab33572f4	0	0	2026-11-12 19:49:32.321041	0	t	f	330	1	O utilizador já é membro da organização. Você pode gerir o grupo dentro da mesma.
616	490328e6-655e-4601-a60b-be9eb7111daf	0	0	2026-11-12 19:49:32.327368	0	t	f	332	1	Uma organização não pode ter como pai outra organização que está abaixo da sua hierarquia.
617	5e6cae8f-c6cc-4afa-8f74-af7f610167b0	0	0	2026-11-12 19:49:32.338099	0	t	f	291	1	Pai
618	6b8c45d1-8957-44db-9fff-fbf399a6db39	0	0	2026-11-12 19:49:32.345451	0	t	f	299	1	Falha ao activar organização.
619	ab11bdf3-2f78-4349-8481-2e39d8b18332	0	0	2026-11-12 19:49:32.35671	0	t	f	323	1	Activo
620	25bb4eef-e7ba-4167-9c17-6d8df4703718	0	0	2026-11-12 19:49:32.364935	0	t	f	299	2	Failed to activate organization.
621	321f3573-08cf-4b82-942c-083f41919ff3	0	0	2026-11-12 19:49:32.376718	0	t	f	298	1	Organização activada com sucesso.
622	5a5a09d2-8b5d-4812-ab9d-a458e4d20584	0	0	2026-11-12 19:49:32.387366	0	t	f	327	1	Grupo
623	085712b8-05c9-443b-a936-c0ad45331c85	0	0	2026-11-12 19:49:32.393644	0	t	f	298	2	Organization activated successfully.
624	540bdaed-a345-414f-a625-de396357e0c1	0	0	2026-11-12 19:49:32.404307	0	t	f	309	2	Active
625	037d5f3a-6b1b-453f-a766-8c2c0714abac	0	0	2026-11-12 19:49:32.413301	0	t	f	300	1	Falha ao desactivar organização.
626	ea38a9f7-2fc4-464e-a881-50caf126c7c6	0	0	2026-11-12 19:49:32.425939	0	t	f	300	2	Failed to deactivate organization.
627	47df853e-4876-43a6-9b1e-61e5216559b2	0	0	2026-11-12 19:49:32.437756	0	t	f	331	1	Código já em uso por outra organização.
628	6bdbf129-6a36-40c2-92e5-bb106ff0d0ab	0	0	2026-11-12 19:49:32.447457	0	t	f	297	1	Organização desactivada com sucesso.
629	a1cff852-3112-4166-82bf-06b5cab44b7e	0	0	2026-11-12 19:49:32.4603	0	t	f	297	2	Organization deactivated successfully.
630	10a3f7a2-c275-4c39-ab43-7e4478f85124	0	0	2026-11-12 19:49:32.468886	0	t	f	331	2	The code is already in use by another organization.
631	f9f2c873-9004-43a4-8009-39096f8cacaa	0	0	2026-11-12 19:49:32.479388	0	t	f	301	1	Membros
632	68c553fe-b35b-4458-a8b1-fbf12456bc58	0	0	2026-11-12 19:49:32.488958	0	t	f	301	2	Members
633	858894a9-b661-49a9-aab1-9a70af28732e	0	0	2026-11-12 19:49:32.502337	0	t	f	302	1	Membros
634	f01ec073-b528-44f1-8630-ab58cca824b2	0	0	2026-11-12 19:49:32.510891	0	t	f	332	2	An organization cannot have as parent an organization below its hierarchy
635	c908b25a-fab6-4225-a514-6b7c6a78d423	0	0	2026-11-12 19:49:32.525476	0	t	f	302	2	Members
636	eca4e75d-e5f1-41b8-86e9-f418d76abd43	0	0	2026-11-12 19:49:32.537227	0	t	f	303	1	Nova
637	5ac3dad1-144c-4bcc-a94b-454f81171574	0	0	2026-11-12 19:49:32.548054	0	t	f	303	2	New
638	38fdbec5-f995-4fb2-b978-70eacc56ee67	0	0	2026-11-12 19:49:32.558536	0	t	f	305	1	Membro activado com sucesso.
639	41063cbe-412b-41e2-a12e-6a2ad2684e36	0	0	2026-11-12 19:49:32.566664	0	t	f	305	2	Member activated successfully.
640	84916150-3ba8-4702-addb-26053f690f9c	0	0	2026-11-12 19:49:32.574647	0	t	f	304	1	Membro desactivado com sucesso.
641	43baf907-269b-4aee-87bd-93d1fb246d61	0	0	2026-11-12 19:49:32.587188	0	t	f	304	2	Member deactivated successfully.
642	5a688ca4-5cfa-4dda-a3cf-ba8b20a5ad09	0	0	2026-11-12 19:49:32.598243	0	t	f	306	1	Falha ao desactivar membro.
643	c0678c46-041b-4842-89c6-14990c830180	0	0	2026-11-12 19:49:32.609971	0	t	f	306	2	Failed to deactivate member.
644	e1131d79-8d04-492d-897f-ad9985001385	0	0	2026-11-12 19:49:32.624207	0	t	f	307	1	Falha ao activar membro.
645	cdc2d497-1e70-448a-82ed-c301b9444f36	0	0	2026-11-12 19:49:32.633934	0	t	f	307	2	Failed to activate member.
646	bdad3772-d1dc-4cdf-9c0d-771e3096d35d	0	0	2026-11-12 19:49:32.645906	0	t	f	308	1	Falha ao carregar membros.
647	d5bc6bc2-43c7-44e6-805f-071ff41e3ad1	0	0	2026-11-12 19:49:32.653984	0	t	f	310	1	Utilizador
648	68f0ae7a-903f-4e02-9a19-01f4f9475ae1	0	0	2026-11-12 19:49:32.660682	0	t	f	310	2	User
649	14c27159-5b86-48b0-8e5a-e15edb07b934	0	0	2026-11-12 19:49:32.672143	0	t	f	336	1	Falha ao carregar versões.
650	63d89d06-9788-492c-9057-18ac8fef31a0	0	0	2026-11-12 19:49:32.682169	0	t	f	311	1	Organização
651	f2db7e78-d64f-41d1-a28e-90e7eaa109fe	0	0	2026-11-12 19:49:32.693854	0	t	f	337	2	Page cloned successfully.
652	387fcfd9-35cc-4ea0-905d-a8793a244298	0	0	2026-11-12 19:49:32.705834	0	t	f	311	2	Organization
653	8e8d0b79-dbd7-4c47-be22-fc82a845492e	0	0	2026-11-12 19:49:32.716018	0	t	f	337	1	Página clonada com sucesso.
654	9ce4ccf1-4e2d-47aa-87a1-00fb8d8e98ec	0	0	2026-11-12 19:49:32.727802	0	t	f	312	1	Grupo
655	dbec7486-1985-4a35-b333-ebd57c9049c6	0	0	2026-11-12 19:49:32.738295	0	t	f	338	2	Failed to clone page.
656	ffb95b13-e797-49db-9518-9173e33f1236	0	0	2026-11-12 19:49:32.74771	0	t	f	312	2	Group
657	c9d2461e-40f3-4170-9264-996beb066525	0	0	2026-11-12 19:49:32.755232	0	t	f	338	1	Falha ao clonar página.
658	c9a4ccaf-8ea3-45b2-a24d-1cbd873733d9	0	0	2026-11-12 19:49:32.767121	0	t	f	309	1	Activo
659	41ecd813-ca15-4b84-87df-dc571ff0550d	0	0	2026-11-12 19:49:32.775053	0	t	f	339	2	Clone Page
660	c6af7db2-c2ea-4b1a-8c31-72339bd03e83	0	0	2026-11-12 19:49:32.788786	0	t	f	313	1	Ações
661	ad55202f-0bc6-46f2-94d7-fc7f059d37c2	0	0	2026-11-12 19:49:32.799518	0	t	f	339	1	Clonar Página
662	ee97cebb-afd5-44d0-b871-6b13a9079dc0	0	0	2026-11-12 19:49:32.811526	0	t	f	313	2	Actions
663	21f62d83-6f61-4c85-b2e6-5b7feecb202e	0	0	2026-11-12 19:49:32.82195	0	t	f	340	2	Clone
664	aaddf307-14e0-4641-b5ad-58cdaa0553f9	0	0	2026-11-12 19:49:32.830325	0	t	f	516	2	Page deleted successfully.
665	05236e30-2843-4d94-8113-7598ed916d64	0	0	2026-11-12 19:49:32.837886	0	t	f	314	1	Falha ao editar membro!
666	b8e5a456-ba92-4652-8fd7-cf1e19e5de92	0	0	2026-11-12 19:49:32.850377	0	t	f	340	1	Clonar
667	d08b94ba-741e-4ba3-97d3-5ccce6ebbb28	0	0	2026-11-12 19:49:32.859517	0	t	f	314	2	Failed to edit member!
668	ed50f6d6-ba43-46c9-b357-ce0001e15fc9	0	0	2026-11-12 19:49:32.872939	0	t	f	341	2	Please enter the page title.
669	58abf6ef-4647-4346-af7a-7b8d5a417ede	0	0	2026-11-12 19:49:32.883095	0	t	f	317	1	Membro editado com sucesso.
670	7cd9ae2f-64bd-44d6-a7d6-bf1f38028fcc	0	0	2026-11-12 19:49:32.896065	0	t	f	341	1	Por favor, insira o título da página.
671	cc50015a-740e-472b-8252-22337493c90c	0	0	2026-11-12 19:49:32.90449	0	t	f	317	2	Member successfully edited.
672	da0bda4d-388c-4f9c-86d2-f9879c88a407	0	0	2026-11-12 19:49:32.917077	0	t	f	342	2	Please enter the page link.
673	00be6daa-c048-4e1e-9154-9a8be063a053	0	0	2026-11-12 19:49:32.924707	0	t	f	316	1	Falha ao registar membro.
674	896474b4-7473-4efb-845e-1f63f26b1437	0	0	2026-11-12 19:49:32.936181	0	t	f	342	1	Por favor, insira o link da página.
675	07f34f16-aa2d-429e-8bc8-c339daa02616	0	0	2026-11-12 19:49:32.94739	0	t	f	316	2	Failed to register member.
676	7e491f0e-9f2a-42ee-9ef5-8b988942f1f9	0	0	2026-11-12 19:49:32.960747	0	t	f	374	2	Title
677	ad8d880b-b431-4d4b-8d79-0399149a7e3b	0	0	2026-11-12 19:49:32.972022	0	t	f	343	2	Language
678	a0e413a8-c04d-4ec1-9331-6c2470d174aa	0	0	2026-11-12 19:49:32.983653	0	t	f	374	1	Título
679	71a398ba-269d-4c9b-a630-3705d0b37093	0	0	2026-11-12 19:49:32.992176	0	t	f	315	1	Membro editado com sucesso.
680	b6e052c2-2ace-447b-b3a1-6d3869f11adc	0	0	2026-11-12 19:49:33.007149	0	t	f	375	2	Edit Title
681	d5720fa6-3355-4b71-943c-d5c184ca280a	0	0	2026-11-12 19:49:33.017584	0	t	f	343	1	Idioma
682	f4ee6620-333c-461d-b5fd-ee833487acb0	0	0	2026-11-12 19:49:33.02938	0	t	f	315	2	Member successfully registered.
683	35ca3236-f581-472d-a736-c412521deed4	0	0	2026-11-12 19:49:33.043068	0	t	f	344	2	Select the language of the new page
684	e475a18b-f000-443b-a85c-335e7fb10034	0	0	2026-11-12 19:49:33.051282	0	t	f	318	1	Novo Membro
685	bb276961-5c02-4fa1-b6da-085f9c7ee698	0	0	2026-11-12 19:49:33.061093	0	t	f	344	1	Selecione o idioma da nova página
686	e8047a00-4b87-4994-967b-f90be4d799d2	0	0	2026-11-12 19:49:33.069981	0	t	f	318	2	New Member
687	a1066a61-b31a-4116-a90b-02ec5fc9c9e4	0	0	2026-11-12 19:49:33.078316	0	t	f	345	2	Select a language
688	4e6c15bb-0ab6-4297-867c-082a433948b1	0	0	2026-11-12 19:49:33.088964	0	t	f	319	1	Editar Membro
689	46fceecb-304c-4d99-8dca-423e5c558510	0	0	2026-11-12 19:49:33.097085	0	t	f	345	1	Selecione um idioma
690	f0cda7f3-0319-424c-b75e-b05ce2ea2f30	0	0	2026-11-12 19:49:33.106981	0	t	f	333	1	Tipo
691	d9ad6ede-6748-49b2-b816-9331551e63ae	0	0	2026-11-12 19:49:33.113845	0	t	f	346	2	Version
692	79306620-cba0-469f-90bb-8c3dbee73b4f	0	0	2026-11-12 19:49:33.123382	0	t	f	333	2	Type
693	36948889-c54c-40d8-aeaf-11cc81f5709d	0	0	2026-11-12 19:49:33.131048	0	t	f	346	1	Versão
694	1856910f-bb79-4ddd-9537-9c80a6095f31	0	0	2026-11-12 19:49:33.140932	0	t	f	334	1	Imagem
695	61287569-3d9c-4834-ae00-5f3eb000658c	0	0	2026-11-12 19:49:33.14893	0	t	f	347	2	Select the version of the page to be cloned
696	d33c5c20-a80d-4fe1-8697-5808d8ebbebe	0	0	2026-11-12 19:49:33.15828	0	t	f	334	2	Image
697	da87cb20-bc54-4013-905d-6d08459a5a36	0	0	2026-11-12 19:49:33.164884	0	t	f	347	1	Selecione a versão da página a ser clonada
698	ae97a3c8-3498-4e61-9061-413ca62a836d	0	0	2026-11-12 19:49:33.17526	0	t	f	348	2	Select a version
699	d5bcc0c2-3346-42ce-aa55-8f2e5bf1006f	0	0	2026-11-12 19:49:33.185392	0	t	f	348	1	Selecione uma versão
700	1880923d-3149-433c-9d8d-a111e357d23a	0	0	2026-11-12 19:49:33.193613	0	t	f	349	2	Published
701	91143813-6cb9-4782-bf58-fd69c760846f	0	0	2026-11-12 19:49:33.206018	0	t	f	349	1	Publicada
702	3a72b2ba-c5aa-4ba2-8ea8-353cd28e979d	0	0	2026-11-12 19:49:33.214986	0	t	f	350	2	Current
703	1e954f89-c671-41b0-80d7-3fcd87772e2f	0	0	2026-11-12 19:49:33.226226	0	t	f	350	1	Atual
704	b03a48a8-a87c-4e5c-a749-6f46089c39c3	0	0	2026-11-12 19:49:33.237427	0	t	f	351	2	Published
705	162d04d2-8f9c-41db-9fce-a1d41f7f52c0	0	0	2026-11-12 19:49:33.248033	0	t	f	351	1	Publicada
706	b592045b-8745-465f-9f3a-408047d3af6e	0	0	2026-11-12 19:49:33.256943	0	t	f	352	2	This field is mandatory.
707	250ba8f4-e450-46c4-b388-f34ec506fd6b	0	0	2026-11-12 19:49:33.267289	0	t	f	352	1	Este campo é de preenchimento obrigatório.
708	2259e979-dc27-43f6-bdff-d755bd926b13	0	0	2026-11-12 19:49:33.277176	0	t	f	354	2	Page created successfully.
709	6675bae9-89df-427f-8bac-554d71e1b4cb	0	0	2026-11-12 19:49:33.287143	0	t	f	354	1	Página criada com sucesso.
710	08ff31cd-7a60-4983-b503-80e28ab552de	0	0	2026-11-12 19:49:33.296564	0	t	f	355	2	Page updated successfully.
711	02f5f7db-c00e-4ad6-8012-b7b583acb31b	0	0	2026-11-12 19:49:33.304857	0	t	f	355	1	Página atualizada com sucesso.
712	b4ccf526-0d95-4128-923f-bcaf3390650c	0	0	2026-11-12 19:49:33.315717	0	t	f	356	2	Failed to create page.
713	ec3769cb-a355-42e3-9601-379937c77e1a	0	0	2026-11-12 19:49:33.323701	0	t	f	356	1	Falha ao criar página.
714	c8e493f2-63c6-4c7e-90ff-be5b05818bd5	0	0	2026-11-12 19:49:33.333815	0	t	f	357	2	Failed to update page.
715	db64fb2a-b06f-447f-9b8a-831ef010a48a	0	0	2026-11-12 19:49:33.34228	0	t	f	357	1	Falha ao atualizar página.
716	04df15f4-2bff-430b-ad15-c163ef90589f	0	0	2026-11-12 19:49:33.353729	0	t	f	358	2	New structure order saved successfully.
717	abfc64c3-9913-41b8-82f6-c3e30aa5c6bc	0	0	2026-11-12 19:49:33.365073	0	t	f	358	1	Nova ordem de estruturas salva com sucesso.
718	b6fad2c5-bbe5-47ef-aca0-754667f74206	0	0	2026-11-12 19:49:33.377021	0	t	f	359	2	Failed to save new structure order.
719	4e30736b-b598-472b-8a1f-5a4e37458206	0	0	2026-11-12 19:49:33.390837	0	t	f	359	1	Falha ao salvar nova ordem de estruturas.
720	8817f9cf-9f3c-454c-89cf-a9cef1775dc1	0	0	2026-11-12 19:49:33.402066	0	t	f	360	2	Please enter the page title.
721	1dd3b1bf-8e8b-4f59-8481-ebd7be059ebd	0	0	2026-11-12 19:49:33.412887	0	t	f	360	1	Por favor, insira o título da página.
722	0cb84287-6422-4428-a8e2-736942a4bba9	0	0	2026-11-12 19:49:33.421176	0	t	f	361	2	Please select a template.
723	2c782213-ce6d-4cd3-90c0-c88f08ec5379	0	0	2026-11-12 19:49:33.43258	0	t	f	361	1	Por favor, selecione um template.
724	98920292-592e-4ccd-8e07-3054049364b8	0	0	2026-11-12 19:49:33.44107	0	t	f	362	2	Please enter the page link.
725	293c65d3-e625-4e09-8f6d-86ce1f37666c	0	0	2026-11-12 19:49:33.452331	0	t	f	362	1	Por favor, insira o link da página.
726	53046857-b9bd-456a-a157-9cb51f013654	0	0	2026-11-12 19:49:33.460892	0	t	f	363	2	The homepage link cannot be changed.
1320	d5cf8086-3733-4eb0-9148-1d0538d67ad7	2	2	2026-11-17 19:51:24.560593	2	t	f	667	1	Consola e erros
727	7c371caa-966e-45fb-9543-d67ed70c3b34	0	0	2026-11-12 19:49:33.471663	0	t	f	363	1	O link da página inicial não pode ser alterado.
728	77d7a3c4-d322-4852-898a-f71e6cb929b1	0	0	2026-11-12 19:49:33.481991	0	t	f	364	2	Select the parent page of this page
729	1cdc5bec-eed3-4e7a-bd4c-eab5b13bf4d3	0	0	2026-11-12 19:49:33.489394	0	t	f	364	1	Selecione a página parente desta página
730	d94768d2-a760-4eec-990f-6e63b1bdabec	0	0	2026-11-12 19:49:33.500482	0	t	f	365	2	Select a parent page
731	e50e647d-72f7-4b7d-9c58-5c8b9d35ae3f	0	0	2026-11-12 19:49:33.508379	0	t	f	365	1	Selecione uma página pai
732	012ea116-9948-4270-adbb-7ec19aa8c6d4	0	0	2026-11-12 19:49:33.516234	0	t	f	366	1	Versões da Página
733	5f8b63f4-9a53-49fe-b632-2fcfb3d7af5b	0	0	2026-11-12 19:49:33.526181	0	t	f	367	2	Current
734	9c098e9d-de3f-49b9-89eb-797aa99ddb5d	0	0	2026-11-12 19:49:33.533925	0	t	f	367	1	Atual
735	c9772c9c-fcc4-45db-b057-51370199cb94	0	0	2026-11-12 19:49:33.544135	0	t	f	368	2	Published
736	2086cc4a-d5a8-43fa-8093-90a130cfb39e	0	0	2026-11-12 19:49:33.552394	0	t	f	368	1	Publicada
737	d6810c23-b36a-465c-ac9a-b92202b9dd5c	0	0	2026-11-12 19:49:33.562603	0	t	f	369	2	Do you want to remove this version?
738	4a9413c7-d618-4c26-9203-2643fa5d25af	0	0	2026-11-12 19:49:33.570445	0	t	f	369	1	Deseja remover esta versão?
739	fdcb06ad-1d34-4f46-8022-1a4304c186d5	0	0	2026-11-12 19:49:33.580086	0	t	f	513	1	Ação apagada com sucesso.
740	9e3846c1-f3cc-4a38-bb35-019a1a66c6c7	0	0	2026-11-12 19:49:33.587694	0	t	f	370	2	Yes
741	8f26034a-3fee-4d8a-86d0-2ecd15105e58	0	0	2026-11-12 19:49:33.598309	0	t	f	370	1	Sim
742	b7e95c78-0085-4549-8006-b639c98411c8	0	0	2026-11-12 19:49:33.60597	0	t	f	371	2	No
743	eb9aada1-8d17-430a-adde-7908f20d4878	0	0	2026-11-12 19:49:33.616646	0	t	f	371	1	Não
744	21c56d96-f0f0-4a87-959a-e1cf29e0724f	0	0	2026-11-12 19:49:33.62472	0	t	f	372	2	Load More
745	fa2b81d8-d31c-4809-8eaf-8208db14e4a8	0	0	2026-11-12 19:49:33.636085	0	t	f	372	1	Carregar Mais
746	df0afa1e-e182-437e-bb37-82bf94d4072f	0	0	2026-11-12 19:49:33.645036	0	t	f	373	2	Clone page
747	f6d5e621-28f7-4f41-baaf-4a91f7cd431e	0	0	2026-11-12 19:49:33.654092	0	t	f	373	1	Clonar página
748	7336fa01-a68f-46cf-93f6-6a1db3d50719	0	0	2026-11-12 19:49:33.664124	0	t	f	376	1	Conteúdo
749	662f1d78-3072-4166-a3cc-7292cbf66bb8	0	0	2026-11-12 19:49:33.672076	0	t	f	377	2	Edit Content
750	ec46a9d1-6296-4c3b-b5ed-80a5ec6cf638	0	0	2026-11-12 19:49:33.683039	0	t	f	377	1	Editar Conteúdo
751	06885b8a-7d4d-429f-99a2-33a2bb598303	0	0	2026-11-12 19:49:33.691387	0	t	f	378	2	Mode:
752	5f691835-b44d-4b09-a10b-972396bcaf78	0	0	2026-11-12 19:49:33.704499	0	t	f	378	1	Modo:
753	aef75d13-1195-4ca8-870b-b2a59a15dd77	0	0	2026-11-12 19:49:33.713251	0	t	f	379	2	Code
754	4081d777-7eaf-4d6f-afa1-b76b4dc55452	0	0	2026-11-12 19:49:33.724424	0	t	f	379	1	Código
755	214884d1-feb6-4348-8ac9-3d95fc5c80ef	0	0	2026-11-12 19:49:33.732765	0	t	f	380	2	Visual
756	3b4d8bec-ae5e-4da6-b1a1-087eaffaa7d4	0	0	2026-11-12 19:49:33.745023	0	t	f	380	1	Visual
757	c20cd9a0-9252-4a97-983c-48127b7525c3	0	0	2026-11-12 19:49:33.756719	0	t	f	381	2	Actions
758	a65c718b-503e-4c33-9b11-ea88b9d651d4	0	0	2026-11-12 19:49:33.768103	0	t	f	381	1	Ações
759	4a38dc27-2abe-4e15-b711-67b82146e153	0	0	2026-11-12 19:49:33.779734	0	t	f	382	2	Add
760	55a74e5f-c42c-4044-a747-6d82c3a60ee4	0	0	2026-11-12 19:49:33.792287	0	t	f	382	1	Adicionar
761	619b021d-0054-4d9a-9d7e-ce57408bb202	0	0	2026-11-12 19:49:33.804742	0	t	f	383	2	Section
762	02ac5e43-e17e-4632-8c84-a3194223266f	0	0	2026-11-12 19:49:33.820346	0	t	f	383	1	Secção
763	389fa5ab-bf98-4be8-b9b5-28c76acd8b10	0	0	2026-11-12 19:49:33.83325	0	t	f	384	2	UID
764	00bb8d75-5ba4-496d-b3a3-2f90af2b7f74	0	0	2026-11-12 19:49:33.847049	0	t	f	384	1	UID
765	41700ac2-6eee-4c29-9f4b-1b2abf2f7d27	0	0	2026-11-12 19:49:33.861103	0	t	f	385	2	Edit Title
766	b659f187-a7aa-4653-b5de-27c098fb63da	0	0	2026-11-12 19:49:33.873401	0	t	f	385	1	Editar Título
767	4435cea5-1fd3-4477-a26f-f0b3477a5817	0	0	2026-11-12 19:49:33.886924	0	t	f	386	2	Invert background color:
768	12e72b5e-3109-4d15-bbe4-f0e0cfc8336a	0	0	2026-11-12 19:49:33.895418	0	t	f	386	1	Inverter cor de fundo:
769	c1abddb0-65d7-433c-ac4b-1bb53aa06e25	0	0	2026-11-12 19:49:33.906843	0	t	f	387	2	Save
770	a8a60907-210c-4f03-923b-1b4816c0e7bf	0	0	2026-11-12 19:49:33.916068	0	t	f	387	1	Salvar
771	3bfd8baf-fbea-4fed-8d92-091b1d059900	0	0	2026-11-12 19:49:33.928646	0	t	f	388	2	Cancel
772	49b6c437-f014-4e54-9a94-a9981be8606c	0	0	2026-11-12 19:49:33.939192	0	t	f	388	1	Cancelar
773	38232c5d-0e86-4ebd-be40-c7c94b00486d	0	0	2026-11-12 19:49:33.94984	0	t	f	389	2	Edit Content
774	b2978b6a-8401-44b9-860c-06162f62b0cf	0	0	2026-11-12 19:49:33.957587	0	t	f	389	1	Editar Conteúdo
775	2050ae59-0581-4438-b6ee-35d497b96db6	0	0	2026-11-12 19:49:33.96869	0	t	f	390	2	Item title updated!
776	522f5c79-fb3d-4774-a745-2a3c0be93bc3	0	0	2026-11-12 19:49:33.980868	0	t	f	390	1	Título do item atualizado!
777	93525aa6-684f-4c9e-8dcd-5250982b729b	0	0	2026-11-12 19:49:33.993092	0	t	f	391	2	Item content updated!
778	1c981a48-d0db-4eb1-9ce0-64f66f103295	0	0	2026-11-12 19:49:34.001949	0	t	f	391	1	Conteúdo do item atualizado!
779	c8e30fc0-f471-4094-9f54-7ccbca726f64	0	0	2026-11-12 19:49:34.012447	0	t	f	392	2	Title
780	b0c3f38d-66e1-4603-b6e8-ff8335f0441f	0	0	2026-11-12 19:49:34.020114	0	t	f	392	1	Título
781	dc5a98d0-b8d0-4e1f-927c-01babfb52339	0	0	2026-11-12 19:49:34.026958	0	t	f	393	2	Edit Title
782	e05169d9-9de5-4d99-b989-e1b5dffd345b	0	0	2026-11-12 19:49:34.039045	0	t	f	393	1	Editar Título
783	03be1672-8c66-4378-a478-b6b785561ec9	0	0	2026-11-12 19:49:34.047282	0	t	f	394	2	Content
784	556e0f13-fece-44de-9175-469a0bcd8d35	0	0	2026-11-12 19:49:34.060542	0	t	f	394	1	Conteúdo
785	fbea2427-256c-49ca-885d-69a2f3a8c960	0	0	2026-11-12 19:49:34.069917	0	t	f	395	2	Edit Content
786	7419b5dc-28cf-415d-aa44-99134748d7ec	0	0	2026-11-12 19:49:34.081147	0	t	f	395	1	Editar Conteúdo
787	fab66c0e-785e-48ce-b671-777be1f6147d	0	0	2026-11-12 19:49:34.088539	0	t	f	396	2	Mode:
788	326e0fd5-98cb-45cd-92c7-5ae351d065c2	0	0	2026-11-12 19:49:34.100411	0	t	f	396	1	Modo:
789	dce59e4b-2b38-49a0-ab98-54d7dbad7a15	0	0	2026-11-12 19:49:34.111919	0	t	f	397	2	Code
790	2e69ba2b-16b1-45e3-930f-e17f7dadf601	0	0	2026-11-12 19:49:34.124276	0	t	f	397	1	Código
791	4ecb4d92-caa4-4d23-9f62-5e6c1958aba0	0	0	2026-11-12 19:49:34.1383	0	t	f	398	2	Visual
792	f2c119f0-8c4c-4228-bf0c-9518cf65cc69	0	0	2026-11-12 19:49:34.151775	0	t	f	398	1	Visual
793	afc12f34-7eed-48e8-adfb-29d2594f5018	0	0	2026-11-12 19:49:34.160625	0	t	f	399	2	Link
794	7666e83c-1ba3-4e18-ae4e-1b3cf7cf5e00	0	0	2026-11-12 19:49:34.172941	0	t	f	399	1	Link
795	66599436-c729-4335-8b7a-f25885a85259	0	0	2026-11-12 19:49:34.184169	0	t	f	400	2	Section
796	bd600529-dabe-4d34-bf7f-54f3cb6c51c6	0	0	2026-11-12 19:49:34.195545	0	t	f	400	1	Secção
797	b326d729-ab69-47fb-ad12-1bac3e180885	0	0	2026-11-12 19:49:34.205132	0	t	f	401	2	UID
798	9b39d820-68d7-4517-8894-71944bc71282	0	0	2026-11-12 19:49:34.216134	0	t	f	401	1	UID
799	a07a51dc-de82-4f2d-a44d-0d2253890311	0	0	2026-11-12 19:49:34.232079	0	t	f	402	2	Edit Title
800	9b83bcb1-8d04-453c-b14a-67cbf55113e7	0	0	2026-11-12 19:49:34.245808	0	t	f	402	1	Editar Título
801	87f2f21b-630a-4f01-9f8e-69050031abb7	0	0	2026-11-12 19:49:34.256272	0	t	f	403	2	Invert background color:
802	bbf1a206-2954-42d1-80ff-86091485d265	0	0	2026-11-12 19:49:34.27206	0	t	f	403	1	Inverter cor de fundo:
803	083336df-b928-4f17-a706-9864ea22046c	0	0	2026-11-12 19:49:34.28304	0	t	f	404	2	Save
804	8cff8f75-b1cb-40a3-abfb-5ff7b00ec28a	0	0	2026-11-12 19:49:34.297634	0	t	f	404	1	Salvar
805	ad115586-2c68-4e25-8519-4d22593acda5	0	0	2026-11-12 19:49:34.314481	0	t	f	405	2	Cancel
806	d0191e64-3d49-42e5-a5a6-af792a413290	0	0	2026-11-12 19:49:34.327127	0	t	f	405	1	Cancelar
807	375a1b90-f41a-4211-8dd0-892cc66baca8	0	0	2026-11-12 19:49:34.337916	0	t	f	406	2	Edit Content
808	001f5089-9039-44dd-8846-7ece39bc0393	0	0	2026-11-12 19:49:34.350681	0	t	f	406	1	Editar Conteúdo
809	8badb297-7e64-4a6e-8736-e30daf11478e	0	0	2026-11-12 19:49:34.362329	0	t	f	407	2	Apply
810	d740da80-331f-4bec-88a3-91968b7f7601	0	0	2026-11-12 19:49:34.374055	0	t	f	407	1	Aplicar
811	a7a14687-25a0-4931-af43-0015b4838402	0	0	2026-11-12 19:49:34.383757	0	t	f	408	2	Title
812	19006e67-7fd1-4917-a593-d90a0b2fe1ed	0	0	2026-11-12 19:49:34.39689	0	t	f	408	1	Título
813	e37f6a7d-ebc1-4cab-8e22-b2f757105ae4	0	0	2026-11-12 19:49:34.410973	0	t	f	409	2	Edit Title
814	c5a9f824-cd9c-4f44-b520-d7102339cbe2	0	0	2026-11-12 19:49:34.421939	0	t	f	409	1	Editar Título
815	4d0dbcaf-65ee-4d99-8b0b-b43548e428ca	0	0	2026-11-12 19:49:34.435691	0	t	f	410	2	Content
816	576dc032-a240-4df2-9d03-13ad10c6c2c5	0	0	2026-11-12 19:49:34.444202	0	t	f	410	1	Conteúdo
817	c08f8fca-e7fa-4399-837c-8fef5bb42208	0	0	2026-11-12 19:49:34.458418	0	t	f	411	2	Edit Content
818	15d83261-c6a9-4574-be90-430dee56ed41	0	0	2026-11-12 19:49:34.469323	0	t	f	411	1	Editar Conteúdo
819	f246dd8b-26dd-45e3-8f1f-f6b3f7c302e0	0	0	2026-11-12 19:49:34.484446	0	t	f	412	2	Mode: 
820	8b7a6e0f-b4a2-4642-b04f-855ab3b61e44	0	0	2026-11-12 19:49:34.495699	0	t	f	412	1	Modo: 
821	6caaae9d-9242-4861-81a7-98177d3e28df	0	0	2026-11-12 19:49:34.507147	0	t	f	413	2	Code
822	eb5a5a23-f6bd-4f2c-9ba4-160118b6cbd8	0	0	2026-11-12 19:49:34.519769	0	t	f	413	1	Código
823	04049abb-f4c2-437c-84c1-e91386677fb9	0	0	2026-11-12 19:49:34.531568	0	t	f	414	2	Visual
824	30e816d9-ac9d-48bb-b60b-932617e2895b	0	0	2026-11-12 19:49:34.541784	0	t	f	414	1	Visual
825	1ebeffa9-fd9e-443b-9f6b-09cf8e62c672	0	0	2026-11-12 19:49:34.551968	0	t	f	415	2	Order
826	b3696faf-0e11-4d46-a714-8484bbdad2be	0	0	2026-11-12 19:49:34.564962	0	t	f	415	1	Ordem
827	06202b77-bff2-4a3f-9512-b6cb2339d3b3	0	0	2026-11-12 19:49:34.578483	0	t	f	416	2	Edit Title
828	c1815608-c171-4835-a401-84a85f6cd435	0	0	2026-11-12 19:49:34.588895	0	t	f	416	1	Editar Título
829	2ca689b9-e044-4030-9ba5-6e9a2f77f8c9	0	0	2026-11-12 19:49:34.597485	0	t	f	417	2	Invert background color:
830	3750d801-ab58-4d1c-b3e3-442c1dc11f8c	0	0	2026-11-12 19:49:34.609988	0	t	f	417	1	Inverter cor de fundo:
831	b4768afe-1619-4520-aa67-657e946f2c6d	0	0	2026-11-12 19:49:34.619682	0	t	f	418	2	Save
832	1b5a67ea-95c7-4339-879f-5c9045af9bdf	0	0	2026-11-12 19:49:34.63366	0	t	f	418	1	Salvar
833	0eab9228-93be-4101-b2ee-45e8b7bc202f	0	0	2026-11-12 19:49:34.64699	0	t	f	419	2	Cancel
834	f8462c53-588e-487e-8924-3df60c5a2f1c	0	0	2026-11-12 19:49:34.662953	0	t	f	419	1	Cancelar
835	af771ac5-f518-4445-b1c1-8c5633399233	0	0	2026-11-12 19:49:34.674484	0	t	f	421	2	Edit Content
836	c679c835-d59a-4329-a4ff-23ab23a36c79	0	0	2026-11-12 19:49:34.687212	0	t	f	421	1	Editar Conteúdo
837	47bdec60-f254-4dd0-aef4-344a755276d5	0	0	2026-11-12 19:49:34.695416	0	t	f	422	2	Hide AI
838	94d07921-4942-4af1-8a6d-ffccfff0850c	0	0	2026-11-12 19:49:34.703999	0	t	f	422	1	Esconder AI
839	4aa3d550-d871-403a-beaa-f2fb216092e3	0	0	2026-11-12 19:49:34.719849	0	t	f	423	2	AI Assistant
840	7ccb62f3-fd8b-480d-935f-74b9e24e2281	0	0	2026-11-12 19:49:34.733377	0	t	f	423	1	Assistente AI
841	746014e0-eff3-4b33-ac8f-e7273ed2991e	0	0	2026-11-12 19:49:34.747609	0	t	f	424	2	Instructions for the AI:
842	e8863213-eab1-4232-b75b-ad156e0b70d6	0	0	2026-11-12 19:49:34.757198	0	t	f	424	1	Instruções para a IA:
843	e834fbfe-dfac-4583-b54e-11be2dcc6f05	0	0	2026-11-12 19:49:34.770503	0	t	f	425	2	Describe what you want the AI to generate or modify in the content...
844	4702d88b-28d5-4bff-a411-73276333b18b	0	0	2026-11-12 19:49:34.783635	0	t	f	425	1	Descreva o que você deseja que a IA gere ou modifique no conteúdo...
845	342bc885-c8f7-42dc-806a-565f926505aa	0	0	2026-11-12 19:49:34.795284	0	t	f	426	2	Generate
846	00dc66c7-f4db-4193-bf47-9d254a831b8e	0	0	2026-11-12 19:49:34.806907	0	t	f	426	1	Gerar
847	8570951e-3dcf-4c23-8b4f-42dc2f61ffcb	0	0	2026-11-12 19:49:34.819291	0	t	f	427	2	Please enter instructions for the AI
848	e662cd42-653d-4e8b-88d8-48120243fb95	0	0	2026-11-12 19:49:34.830764	0	t	f	427	1	Por favor, insira instruções para a IA
849	7c2451ba-2955-4508-b4f1-5c2828043ed7	0	0	2026-11-12 19:49:34.841511	0	t	f	428	2	Content generated successfully
850	ca7d136c-4fb8-4d8e-a39c-618b38b12a29	0	0	2026-11-12 19:49:34.8533	0	t	f	428	1	Conteúdo gerado com sucesso
851	d43db069-1b71-4725-8e73-31eefc84a57b	0	0	2026-11-12 19:49:34.862736	0	t	f	429	2	Failed to generate the content with the AI assistant. Please try again later.
852	abe1f756-d2a0-4b4a-821e-ed046ac573b2	0	0	2026-11-12 19:49:34.87507	0	t	f	429	1	Falha ao gerar o conteúdo com o assistente de IA. Tente novamente mais tarde.
853	2cea20ef-015c-4751-b5c0-94ff66114403	0	0	2026-11-12 19:49:34.884578	0	t	f	430	2	Title updated!
854	0ff0664e-b7bf-4910-8686-71237c873ab7	0	0	2026-11-12 19:49:34.891584	0	t	f	430	1	Título atualizado!
855	60d15bd4-cb54-49d3-a1b3-a3e5e68576b1	0	0	2026-11-12 19:49:34.899072	0	t	f	431	2	Content updated!
856	c92b2686-edb3-4ff1-977d-6416e77f8dbe	0	0	2026-11-12 19:49:34.907159	0	t	f	431	1	Conteúdo atualizado!
857	4e99dec1-86b6-4130-af4d-7ee9a13eb02f	0	0	2026-11-12 19:49:34.920919	0	t	f	432	2	Type
858	1d23f62a-75aa-4940-ba25-222f4bb482d2	0	0	2026-11-12 19:49:34.929413	0	t	f	432	1	Tipo
859	8363d653-afec-4a43-9204-119ff575c50d	0	0	2026-11-12 19:49:34.945202	0	t	f	433	2	Actions
860	5ff7a8cf-2c9e-4e9c-89d5-3177a342e1ee	0	0	2026-11-12 19:49:34.956221	0	t	f	433	1	Ações
861	153e569d-2a9c-4e08-959a-c83f200df58e	0	0	2026-11-12 19:49:34.967782	0	t	f	434	2	Add
862	2b8de4d8-a979-4a20-839d-9a98103be1ac	0	0	2026-11-12 19:49:34.980221	0	t	f	434	1	Adicionar
863	14552729-e427-469d-a1d5-be843afad126	0	0	2026-11-12 19:49:34.989529	0	t	f	435	2	Type
864	6501148c-dbd3-43e3-928b-eeb2129be075	0	0	2026-11-12 19:49:34.999483	0	t	f	435	1	Tipo
865	446235ab-fc97-47b1-93af-df8e314bdf04	0	0	2026-11-12 19:49:35.009845	0	t	f	436	2	Actions
866	11cc1bd0-234f-4323-a8ed-a845a0e881f1	0	0	2026-11-12 19:49:35.018592	0	t	f	436	1	Ações
867	eb6d2ca4-8f84-4e6a-bafd-b5154ec6f4ce	0	0	2026-11-12 19:49:35.031272	0	t	f	437	2	Add
868	6048aa26-2020-4c35-9364-234ee2ea2361	0	0	2026-11-12 19:49:35.042266	0	t	f	437	1	Adicionar
869	5d23058c-20b5-4528-b2dc-2347c0c5e8ae	0	0	2026-11-12 19:49:35.050911	0	t	f	438	2	Type
870	8ee20d2c-e787-417a-b697-861023cba0ae	0	0	2026-11-12 19:49:35.061924	0	t	f	438	1	Tipo
871	07a5a3f9-a686-4b8c-bff0-295beec2f05a	0	0	2026-11-12 19:49:35.073474	0	t	f	439	2	Actions
872	3255484b-d469-4dd2-a147-d5ded97b70f2	0	0	2026-11-12 19:49:35.083872	0	t	f	439	1	Ações
873	f419f1c6-0e0c-44d7-8dd0-68636a782d5c	0	0	2026-11-12 19:49:35.09634	0	t	f	440	2	Add
874	828b3083-bbca-49bb-bafc-4d4c39d1f2ae	0	0	2026-11-12 19:49:35.107743	0	t	f	440	1	Adicionar
875	320bd35b-a109-4e91-8278-23d31b1367c8	0	0	2026-11-12 19:49:35.122653	0	t	f	441	2	Type
876	4a1cb5fd-108a-4bd8-bde8-b2bfffff1e54	0	0	2026-11-12 19:49:35.13108	0	t	f	441	1	Tipo
877	dc27373e-a9cc-4591-83e9-192630ac77ff	0	0	2026-11-12 19:49:35.139289	0	t	f	442	2	Actions
878	2fd9e288-c1be-4ab8-b795-85fde4d034f0	0	0	2026-11-12 19:49:35.147382	0	t	f	442	1	Ações
879	e91cc688-bb88-4b24-859d-be26f508dbaa	0	0	2026-11-12 19:49:35.155108	0	t	f	443	2	Add
880	3dabf8e0-4819-43bf-ba24-a8df837d9821	0	0	2026-11-12 19:49:35.166792	0	t	f	443	1	Adicionar
881	7c08bd3b-ee30-47d1-9f6d-5dd7489bebdf	0	0	2026-11-12 19:49:35.176435	0	t	f	444	2	New Item
882	0e2352c5-dc75-4228-b618-317d8578fa7c	0	0	2026-11-12 19:49:35.187741	0	t	f	444	1	Novo Item
883	2db33a9d-49e7-458b-b6c8-ee7f7fe48739	0	0	2026-11-12 19:49:35.198934	0	t	f	445	2	Failed to load languages.
884	d4600877-690c-4e5a-ac10-6dc4ef7bfbd7	0	0	2026-11-12 19:49:35.209132	0	t	f	445	1	Falha ao carregar idiomas.
885	8dd7dc98-941f-48d4-9a44-33343aa2bccb	0	0	2026-11-12 19:49:35.22109	0	t	f	446	2	Upload
886	17bdbe01-05c4-45a9-a6eb-ffd9ac6ebaaa	0	0	2026-11-12 19:49:35.230146	0	t	f	446	1	Upload
887	ad164e40-ca4d-429c-bdd6-a5f86cf462b5	0	0	2026-11-12 19:49:35.241899	0	t	f	447	2	Parameter
888	36bcf55e-8be2-49c0-a1a1-a2b54e5e0f06	0	0	2026-11-12 19:49:35.253106	0	t	f	447	1	Parâmetro
889	4db29dd8-a558-402b-aedb-ba4c62d831a7	0	0	2026-11-12 19:49:35.264267	0	t	f	511	2	Create entry
890	1e1f5259-8848-45e1-9ced-11cb4bbe2d38	0	0	2026-11-12 19:49:35.275943	0	t	f	448	2	This field is mandatory.
891	25e2bcab-d328-4740-b31f-4e0a58ce6080	0	0	2026-11-12 19:49:35.286512	0	t	f	519	1	Falha ao apagar a página.
892	780e9351-3360-4d7c-9991-6a10a55732b6	0	0	2026-11-12 19:49:35.294745	0	t	f	448	1	Este campo é de preenchimento obrigatório.
893	bdd17094-d0ef-4bef-8f13-4547bfd88e84	0	0	2026-11-12 19:49:35.302411	0	t	f	449	2	Select a parameter
894	bd931a8c-4320-4cfe-9c44-1b549e414113	0	0	2026-11-12 19:49:35.313197	0	t	f	449	1	Selecione um parâmetro
895	e918ac52-62a5-43f6-9ccf-8efac7374e25	0	0	2026-11-12 19:49:35.321853	0	t	f	450	2	Failed to load parameters.
896	934133bb-3f97-4ceb-b2e1-1f3d9217b2db	0	0	2026-11-12 19:49:35.332889	0	t	f	450	1	Falha ao carregar parâmetros.
897	6fe8679f-4345-45e1-b03b-4c21a5c53124	0	0	2026-11-12 19:49:35.34133	0	t	f	451	2	Please fill in code and description.
898	81a78fe4-6359-43c1-bbac-57a650d5942b	0	0	2026-11-12 19:49:35.352829	0	t	f	451	1	Preencha código e descrição.
899	5055f3b3-2753-4811-9391-0ee4bea89875	0	0	2026-11-12 19:49:35.360635	0	t	f	452	2	Failed to create parameter.
900	46e7ddb9-f9ab-42df-b58b-abb477935f29	0	0	2026-11-12 19:49:35.37212	0	t	f	452	1	Falha ao criar parâmetro.
901	cf43a6c7-9fef-4d63-b0a8-6b6dcfd365be	0	0	2026-11-12 19:49:35.380346	0	t	f	453	2	Parameter updated successfully.
902	ec7762c2-4ffc-4429-a04f-19fa691e2981	0	0	2026-11-12 19:49:35.391632	0	t	f	453	1	Sucesso ao atualizar parâmetro.
903	2b20601a-5c6e-45c4-88ac-cef24977a03b	0	0	2026-11-12 19:49:35.401625	0	t	f	454	2	Failed to update parameter.
904	8df9d682-5708-421b-b48b-c33a2dcef091	0	0	2026-11-12 19:49:35.409927	0	t	f	454	1	Falha ao atualizar parâmetro.
905	1d426839-bcd7-4b8c-a90f-211d9877483c	0	0	2026-11-12 19:49:35.421624	0	t	f	455	2	Parameter deleted.
906	e52e4136-82ff-49f3-8a40-fb971de3cc8b	0	0	2026-11-12 19:49:35.429504	0	t	f	455	1	Parâmetro apagado.
907	f5160347-7fab-4bdf-bf2e-3c64205e7366	0	0	2026-11-12 19:49:35.441216	0	t	f	456	2	Failed to delete parameter.
908	84372998-8de2-46cf-81c7-c6712c8c2b1d	0	0	2026-11-12 19:49:35.450851	0	t	f	456	1	Falha ao apagar parâmetro.
909	b433b181-c54f-4832-a5e3-5abc2e9050c3	0	0	2026-11-12 19:49:35.460549	0	t	f	457	2	No parameter found.
910	6d9d9496-7089-4917-a36b-f06e527d9e38	0	0	2026-11-12 19:49:35.471198	0	t	f	457	1	Nenhum parâmetro encontrado.
911	59463046-fa1f-4587-b51f-5f60d3d6d53d	0	0	2026-11-12 19:49:35.484242	0	t	f	458	2	Code
912	447548af-4c44-4fa4-b104-c9133845df35	0	0	2026-11-12 19:49:35.494825	0	t	f	458	1	Código
913	333a8ef3-0fe8-4ff3-89d4-308eff39fc66	0	0	2026-11-12 19:49:35.507788	0	t	f	459	2	Description
914	966bfdfc-4b86-4e00-bb6e-6b95d19e2328	0	0	2026-11-12 19:49:35.517726	0	t	f	459	1	Descrição
915	21ce7888-3c4b-405a-b7c6-4ba1253a5c0e	0	0	2026-11-12 19:49:35.52808	0	t	f	460	2	Delete this parameter?
916	1ad8c767-5d05-4dd2-9e59-43e38c4a8231	0	0	2026-11-12 19:49:35.53573	0	t	f	460	1	Apagar este parâmetro?
917	085bce8d-d40d-495f-a15e-38bcd7bc4721	0	0	2026-11-12 19:49:35.547488	0	t	f	461	2	Save
918	3f8d567c-37c0-4727-b514-3f27d865c489	0	0	2026-11-12 19:49:35.556355	0	t	f	461	1	Salvar
919	57e6c15d-fc11-40db-b937-35ec9c85ee19	0	0	2026-11-12 19:49:35.56883	0	t	f	462	2	Cancel
920	880bbc4c-7559-46d1-8faf-9c33dcb3caa3	0	0	2026-11-12 19:49:35.576702	0	t	f	462	1	Cancelar
921	5fb578f1-f195-40a4-937e-734df48d4726	0	0	2026-11-12 19:49:35.587632	0	t	f	463	2	Create parameter
922	ab7e68bf-4aec-4969-aadd-75f74dc149ca	0	0	2026-11-12 19:49:35.594832	0	t	f	463	1	Criar parâmetro
923	02a7e0b1-3bc3-48dc-9afc-5ce027c52f46	0	0	2026-11-12 19:49:35.60625	0	t	f	464	2	New parameter
924	3e9131d0-5167-487f-9e5e-bd9fcf73daaa	0	0	2026-11-12 19:49:35.615461	0	t	f	464	1	Novo parâmetro
925	7c19ea5f-c856-4b90-b392-78e7e3667a17	0	0	2026-11-12 19:49:35.627889	0	t	f	465	2	Failed to load actions.
926	24b708cd-92ac-4bb2-b3af-40e39e3bf2fe	0	0	2026-11-12 19:49:35.638963	0	t	f	465	1	Falha ao carregar as ações.
927	f7f8133b-01c7-4285-8ae9-8a9ae6495b29	0	0	2026-11-12 19:49:35.64635	0	t	f	466	2	Active
928	a6ae4be6-5536-429c-af46-3e4726e300cc	0	0	2026-11-12 19:49:35.656956	0	t	f	466	1	Activo
929	9fe8fd29-6df8-4c73-a29c-a53318a63a10	0	0	2026-11-12 19:49:35.666176	0	t	f	467	2	Inactive
930	74b92331-02f3-4e5a-ab3f-0a7de93b9b4b	0	0	2026-11-12 19:49:35.675255	0	t	f	467	1	Inactivo
931	c0105d71-7229-4f5f-b396-f863f11db0b5	0	0	2026-11-12 19:49:35.684442	0	t	f	468	2	Parameter
932	07347252-f695-408c-86b3-be964552919a	0	0	2026-11-12 19:49:35.693682	0	t	f	468	1	Parâmetro
933	dd883f14-0ca0-4f17-811d-3c10e911eaf7	0	0	2026-11-12 19:49:35.703687	0	t	f	420	2	Image
934	28edc03d-26a6-429a-bbfa-ad3bef077824	0	0	2026-11-12 19:49:35.71152	0	t	f	420	1	Imagem
935	0f50b521-f011-4427-8876-aa38ac604eb9	0	0	2026-11-12 19:49:35.722708	0	t	f	469	2	Edit
936	b4c1774f-a415-491e-af1d-96a4d7f06d73	0	0	2026-11-12 19:49:35.730318	0	t	f	469	1	Editar
937	d543da0f-611d-409d-b8f5-6dd52260a705	0	0	2026-11-12 19:49:35.740758	0	t	f	471	2	Format HTML
938	d5dc231b-47ce-4e45-98dc-a192532a9a12	0	0	2026-11-12 19:49:35.750027	0	t	f	471	1	Formatar HTML
939	ae8ad4e5-8a47-4a38-bb0e-57f4d4b76ed2	0	0	2026-11-12 19:49:35.760865	0	t	f	473	2	Shift+Alt+F to format
940	3f15fb76-8614-4bbb-86c9-8c8900da282c	0	0	2026-11-12 19:49:35.771513	0	t	f	473	1	Shift+Alt+F para formatar
941	b22b1c5e-b4b7-4adb-a989-50eba44d729a	0	0	2026-11-12 19:49:35.779773	0	t	f	474	2	Action deactivated successfully.
942	c30d62f9-d614-401e-a58f-081c75dc9319	0	0	2026-11-12 19:49:35.79049	0	t	f	474	1	Ação desativada com sucesso.
943	555370db-7461-4a77-bbfa-7b47d5f42022	0	0	2026-11-12 19:49:35.799658	0	t	f	475	2	Action activated successfully.
944	9ca891c3-a613-4b66-88a1-5d00f4c5b6e8	0	0	2026-11-12 19:49:35.809268	0	t	f	475	1	Ação ativada com sucesso.
945	5a974fba-4b68-4370-99a5-fd17de86dbd1	0	0	2026-11-12 19:49:35.819388	0	t	f	476	2	Failed to deactivate action.
946	63861861-44ca-4cb0-a122-d747110eb6a8	0	0	2026-11-12 19:49:35.828978	0	t	f	476	1	Falha ao desativar a ação.
947	54589619-398f-4644-87bf-8d2a8549c0b3	0	0	2026-11-12 19:49:35.840395	0	t	f	477	2	Failed to activate action.
948	d479fc03-56c0-4e2d-8a95-9ba8603cfd82	0	0	2026-11-12 19:49:35.849202	0	t	f	477	1	Falha ao ativar a ação.
949	8bf9ad0b-629f-41d1-8135-3bf126515910	0	0	2026-11-12 19:49:35.860158	0	t	f	478	2	New Item
950	0011a9d6-bbd6-4250-880c-bb4f397cf96a	0	0	2026-11-12 19:49:35.871308	0	t	f	478	1	Novo Item
951	a8ee8d03-84a0-4649-91a5-57905fdb0c66	0	0	2026-11-12 19:49:35.879765	0	t	f	58	2	Order
952	6d0c56f4-35f3-44d0-aad4-949f722e42cf	0	0	2026-11-12 19:49:35.893752	0	t	f	58	1	Ordem
1322	9d4b0963-fbcf-4f4f-9d8f-f2a35ec49a72	2	2	2026-11-17 20:00:24.598655	2	t	f	669	1	o mockup acompanha o scroll — clique num passo para saltar
953	a4ff0256-06f6-41f7-a2c5-1c54a8c56228	0	0	2026-11-12 19:49:35.903339	0	t	f	479	2	Automatic (last position)
954	c76ff170-273b-4d86-8646-02d1347026d5	0	0	2026-11-12 19:49:35.915896	0	t	f	479	1	Automático (última posição)
955	6c88bfeb-e532-4e78-9952-d47854b9dc66	0	0	2026-11-12 19:49:35.928472	0	t	f	480	2	Leave blank for the page to always appear after the last one at the same menu level.
956	eea6f850-fbac-42cc-a50e-aa3d648aa2e9	0	0	2026-11-12 19:49:35.936969	0	t	f	480	1	Deixa em branco para a página entrar sempre a seguir à última do mesmo nível de menu.
957	88f68a7f-a8f8-4e42-bf1a-8a5e77f2bbe6	0	0	2026-11-12 19:49:35.949822	0	t	f	165	2	Synchronize
958	4671e45e-b368-432d-8ea4-4009146ed588	0	0	2026-11-12 19:49:35.960405	0	t	f	165	1	Sincronizar
959	d0843417-4cb9-45ac-8a43-e1cc96bb192d	0	0	2026-11-12 19:49:35.973263	0	t	f	481	2	Select a parameter
960	a492dd7e-84e9-4e2c-9eb2-e9dd48b5b796	0	0	2026-11-12 19:49:35.982244	0	t	f	481	1	Selecione um parâmetro
961	361c8aae-8efd-4811-b774-ac89a6b7b50f	0	0	2026-11-12 19:49:35.996413	0	t	f	482	2	Please fill in code, description, and type.
962	dd493f47-132a-456e-968a-e68b1c2ababb	0	0	2026-11-12 19:49:36.007142	0	t	f	482	1	Preencha código, descrição e tipo.
963	e3de6a2c-fec3-4367-83e8-71c296cb07ae	0	0	2026-11-12 19:49:36.016996	0	t	f	483	2	Failed to create parameter.
964	da452f58-9239-4443-9833-1249e3bd2266	0	0	2026-11-12 19:49:36.024676	0	t	f	483	1	Falha ao criar parâmetro.
965	744d6500-8ba9-4539-9252-97d52a5cdf04	0	0	2026-11-12 19:49:36.036643	0	t	f	484	2	Parameter updated successfully.
966	8418af65-0f2e-4fbb-9de8-a7bb4ac6dfea	0	0	2026-11-12 19:49:36.04552	0	t	f	484	1	Sucesso ao atualizar parâmetro.
967	feacf826-c670-4df4-ae25-10188d97cd93	0	0	2026-11-12 19:49:36.055549	0	t	f	485	2	Failed to update parameter.
968	0e6045a8-dbdf-4737-a29a-23aba8f1016f	0	0	2026-11-12 19:49:36.064698	0	t	f	515	2	Failed to delete the action.
969	40c00a19-e1b9-4069-aef6-9e5c3f702f5c	0	0	2026-11-12 19:49:36.074114	0	t	f	485	1	Falha ao atualizar parâmetro.
970	f0470c7d-2e04-4fc9-af98-02e0d55cf63b	0	0	2026-11-12 19:49:36.084544	0	t	f	515	1	Falha ao apagar a ação.
971	04d53434-9a0a-4bd6-9bb9-3e2ba6e46c5a	0	0	2026-11-12 19:49:36.093598	0	t	f	486	2	Parameter deleted.
972	fd41ffa2-23b0-4242-87d1-873e4352a3ce	0	0	2026-11-12 19:49:36.102232	0	t	f	517	2	Delete this configuration?
973	3ade20b5-8292-4a28-a737-17d2c1dc5aa2	0	0	2026-11-12 19:49:36.110156	0	t	f	486	1	Parâmetro apagado.
974	2811f319-bde7-4dfe-9238-8071f85356a7	0	0	2026-11-12 19:49:36.116706	0	t	f	517	1	Apagar esta configuração?
975	de8ed652-516b-445b-bab1-1e4848219a3c	0	0	2026-11-12 19:49:36.12473	0	t	f	487	2	Failed to delete parameter.
976	c71bcb07-d7c5-4164-85aa-2d5f08eda762	0	0	2026-11-12 19:49:36.13436	0	t	f	518	2	Configuration deleted successfully.
977	d3b5ea90-616a-4404-b5f1-29acd9386cc2	0	0	2026-11-12 19:49:36.141718	0	t	f	487	1	Falha ao apagar parâmetro.
978	dc5c5274-6372-4427-bdd8-a17262b09602	0	0	2026-11-12 19:49:36.147368	0	t	f	518	1	Configuração apagada com sucesso.
979	a8e1e794-6105-4a7b-aecd-7aefb2e51f62	0	0	2026-11-12 19:49:36.154444	0	t	f	488	2	No parameter found.
980	585fa5a7-fe58-4055-a247-07a1fbdb06e4	0	0	2026-11-12 19:49:36.166208	0	t	f	520	2	Failed to delete the configuration.
981	5a799309-f6a0-42ba-bb6f-a84962751f3b	0	0	2026-11-12 19:49:36.175315	0	t	f	488	1	Nenhum parâmetro encontrado.
982	f2d8171d-1de7-419d-9a24-1dd892eda0fa	0	0	2026-11-12 19:49:36.189482	0	t	f	520	1	Falha ao apagar a configuração.
983	5f27c07a-6a69-4330-8d44-833a509e8a34	0	0	2026-11-12 19:49:36.199599	0	t	f	489	2	Code
984	b8485856-dbe0-4923-9bdb-e052dfda9c72	0	0	2026-11-12 19:49:36.209896	0	t	f	521	2	Delete this translation record?
985	524d8fe7-8756-4a0a-96dd-31f4fd8166f9	0	0	2026-11-12 19:49:36.221285	0	t	f	489	1	Código
986	1be57362-b5ae-4233-9517-07b2d8103b2b	0	0	2026-11-12 19:49:36.229669	0	t	f	521	1	Apagar este registo do tradução?
987	247cfe00-2a02-4644-93ec-f75221308416	0	0	2026-11-12 19:49:36.241315	0	t	f	490	2	Description
988	8255e87a-5ab4-4029-8c7e-53d9f0980541	0	0	2026-11-12 19:49:36.250257	0	t	f	523	2	Record deleted successfully.
989	47155f5c-d80a-486b-af77-63e10d1d00e0	0	0	2026-11-12 19:49:36.257368	0	t	f	490	1	Descrição
990	79842928-e0ac-4f89-96ce-95c8954c01d9	0	0	2026-11-12 19:49:36.264405	0	t	f	523	1	Registo apagado com sucesso.
991	d487dea7-9c49-42b7-ace5-bc2877f9eba8	0	0	2026-11-12 19:49:36.271421	0	t	f	491	2	Select
992	42f53b20-8374-458a-b946-9f551efdc153	0	0	2026-11-12 19:49:36.282773	0	t	f	525	2	Failed to delete the record.
993	7a01bc6d-fad2-4384-80e1-c7044c2a6de4	0	0	2026-11-12 19:49:36.29183	0	t	f	491	1	Selecione
994	3e7d8f97-4bd0-4bb1-baf8-179f330cf361	0	0	2026-11-12 19:49:36.302742	0	t	f	525	1	Falha ao apagar o registo.
995	bbfc6cb3-bc6c-491d-99ee-421849bdaa64	0	0	2026-11-12 19:49:36.312457	0	t	f	492	2	Select a type
996	61ff630e-aad6-419a-9eff-5c8af6cf0a37	0	0	2026-11-12 19:49:36.323901	0	t	f	492	1	Selecione um tipo
997	56b9d6d1-7350-4bd5-bb9e-e43b615e0c0d	0	0	2026-11-12 19:49:36.334732	0	t	f	493	2	Delete this parameter?
998	1f6ecd5c-8d3a-4b6c-8b6a-b9a276ff014c	0	0	2026-11-12 19:49:36.348828	0	t	f	493	1	Apagar este parâmetro?
999	a5090f4a-f6bd-4d50-bfc8-6cb5b76b1541	0	0	2026-11-12 19:49:36.356796	0	t	f	494	2	Save
1000	e247313a-7df6-4ae3-9def-209789a6ece8	0	0	2026-11-12 19:49:36.369501	0	t	f	494	1	Salvar
1001	e5ce6243-ee42-4d87-bbe0-4446fa9b89b1	0	0	2026-11-12 19:49:36.379707	0	t	f	495	2	Cancel
1002	c7ebca47-36b8-4a85-888c-8ac176ebb0f6	0	0	2026-11-12 19:49:36.392427	0	t	f	495	1	Cancelar
1003	763ebe31-95d2-4f4c-b101-28320081807a	0	0	2026-11-12 19:49:36.406738	0	t	f	496	2	Create parameter
1004	99c7288c-cb64-4479-9fb1-b6214f018c31	0	0	2026-11-12 19:49:36.41657	0	t	f	496	1	Criar parâmetro
1005	2a0a2e79-4ea8-41d8-b5ce-acdfd297ae56	0	0	2026-11-12 19:49:36.425829	0	t	f	497	2	New parameter
1006	67f826cc-d416-4f1e-a1ec-bf5cd4c31842	0	0	2026-11-12 19:49:36.433416	0	t	f	497	1	Novo parâmetro
1007	4b0f8e11-f388-4697-8d41-842e698bca07	0	0	2026-11-12 19:49:36.442959	0	t	f	498	2	Select an entry
1008	bdda6e71-bc72-4992-af70-6da6e2d307c1	0	0	2026-11-12 19:49:36.453838	0	t	f	498	1	Selecione uma entrada
1009	8c765ef5-0293-4a63-a4ac-b8eafb598112	0	0	2026-11-12 19:49:36.465404	0	t	f	499	2	Please fill in code and description.
1010	5b7fa84a-1c01-4b8f-a3c6-fa469a21dfe9	0	0	2026-11-12 19:49:36.475032	0	t	f	499	1	Preencha código e descrição.
1011	b2b1315d-77c7-4314-9ea2-ea56b2f0fd7e	0	0	2026-11-12 19:49:36.486515	0	t	f	500	2	Failed to create entry.
1012	0a6ffcb3-2ef8-4369-b918-464a2b3b37c5	0	0	2026-11-12 19:49:36.495047	0	t	f	500	1	Falha ao criar entrada.
1013	6d9748d2-8081-44b3-baef-73f33f697d48	0	0	2026-11-12 19:49:36.543851	0	t	f	501	2	Entry updated successfully.
1014	7a27dd5e-09b3-4306-90e2-c7804808f36d	0	0	2026-11-12 19:49:36.55698	0	t	f	501	1	Sucesso ao atualizar entrada.
1015	0f60780c-ab62-487f-87a9-3a8fcaf713a4	0	0	2026-11-12 19:49:36.566278	0	t	f	502	2	Failed to update entry.
1016	6019ccc1-c7d5-43b8-bdf3-4ac9be0946ac	0	0	2026-11-12 19:49:36.578599	0	t	f	502	1	Falha ao atualizar entrada.
1017	8c21d6c9-0df8-41ea-9618-72beca676eb8	0	0	2026-11-12 19:49:36.598924	0	t	f	503	2	Entry deleted.
1018	29f448b6-9e1b-4eaa-b65d-5e8e81c1a1ce	0	0	2026-11-12 19:49:36.607689	0	t	f	503	1	Entrada apagada.
1019	ad0275f3-d8e2-4977-957b-75e73a2f5cfc	0	0	2026-11-12 19:49:36.619643	0	t	f	504	2	Failed to delete entry.
1020	81430718-ed89-4123-93d8-c287f1c2da4b	0	0	2026-11-12 19:49:36.629339	0	t	f	504	1	Falha ao apagar entrada.
1021	f6abbdb8-22a5-456f-b43f-4f0efad0a918	0	0	2026-11-12 19:49:36.640892	0	t	f	505	2	No entry found.
1022	4003b69b-62ef-4714-847f-6ca1f552c17e	0	0	2026-11-12 19:49:36.650876	0	t	f	505	1	Nenhuma entrada encontrada.
1023	b59c3344-85a9-4343-a788-ff306a408915	0	0	2026-11-12 19:49:36.662254	0	t	f	506	2	Code
1024	fef811c0-aa65-4a5e-bf71-324a5d1065d4	0	0	2026-11-12 19:49:36.672923	0	t	f	506	1	Código
1025	cb9eed77-bb98-48f4-ab02-0997d3d730cf	0	0	2026-11-12 19:49:36.682857	0	t	f	507	2	Description
1026	5b069ce1-ade1-40c1-b4b5-bbd34882c321	0	0	2026-11-12 19:49:36.691144	0	t	f	507	1	Descrição
1027	e30db40c-4ab3-499f-80b4-13fffef9d804	0	0	2026-11-12 19:49:36.70088	0	t	f	508	2	Delete this entry?
1028	cedf83f0-a8ef-4983-9d86-5e6d29886ca1	0	0	2026-11-12 19:49:36.709949	0	t	f	508	1	Apagar esta entrada?
1029	6a1940f4-c2e3-427f-be66-60a392f206f6	0	0	2026-11-12 19:49:36.720493	0	t	f	509	2	Save
1030	040377ea-779e-43ca-9431-ec23ee3d6ea5	0	0	2026-11-12 19:49:36.729364	0	t	f	509	1	Salvar
1031	83858c15-dfe1-4ce4-a415-626107c989b3	0	0	2026-11-12 19:49:36.740509	0	t	f	510	2	Cancel
1032	e1f6b6c2-4195-4cb5-b75a-9fb09297f502	0	0	2026-11-12 19:49:36.747664	0	t	f	510	1	Cancelar
1033	2f3e34b4-32dd-437f-9c48-57342bfdee70	0	0	2026-11-12 19:49:36.759634	0	t	f	511	1	Criar entrada
1034	daa466e9-94d8-4317-859b-f71062e1684e	0	0	2026-11-12 19:49:36.771071	0	t	f	519	2	Failed to delete the page.
1035	10f2dc03-e059-405b-abe5-4f6bd60bdc6c	0	0	2026-11-12 19:49:36.781566	0	t	f	512	2	New entry
1036	2f0cf106-14ee-497b-8da7-ed23e5cc16e6	0	0	2026-11-12 19:49:36.792021	0	t	f	512	1	Nova entrada
1037	0f6594c9-eb5a-45df-9beb-ffc458f5cf57	0	0	2026-11-12 19:49:36.802613	0	t	f	522	2	Delete this page?
1038	2d792e20-2529-42ab-ab92-aa5b614bb591	0	0	2026-11-12 19:49:36.81259	0	t	f	522	1	Apagar esta página?
1039	55d89d27-29ec-469c-8e01-dfc7a2ac9171	0	0	2026-11-12 19:49:36.820472	0	t	f	524	1	Alterar para Claro
1040	f938f05e-ea93-447b-be63-b5208d88c690	0	0	2026-11-12 19:49:36.831852	0	t	f	524	2	Switch to Light Mode
1041	4019b946-60a7-4564-b44c-c7005b0d01f5	0	0	2026-11-12 19:49:36.84186	0	t	f	526	1	Alterar para Escuro
1042	ef7a8c29-5de7-45ec-9ecc-cb2180de4cd2	0	0	2026-11-12 19:49:36.849778	0	t	f	526	2	Switch to Dark Mode
1043	605c7ddf-feb3-4911-99e6-35bccd2af9b8	0	0	2026-11-12 19:49:36.857645	0	t	f	527	2	Failed to load organizations.
1044	f556ec11-5dd6-4e7a-962e-e673b0134b00	0	0	2026-11-12 19:49:36.868336	0	t	f	527	1	Falha ao carregar organizações.
1045	6d957cd3-c99e-4dda-837e-381e54f0e63a	0	0	2026-11-12 19:49:36.877818	0	t	f	528	2	Please enter the menu title.
1046	0900a112-e6db-47f1-a1fd-70be0716c61e	0	0	2026-11-12 19:49:36.887069	0	t	f	528	1	Por favor, insira o título do menu.
1047	4b8543da-cb72-43be-a60d-5f061bbab9ec	0	0	2026-11-12 19:49:36.896215	0	t	f	529	2	Failed to edit page.
1048	27fb4733-eb8b-46cd-9a41-29d96ff8384c	0	0	2026-11-12 19:49:36.904098	0	t	f	529	1	Falha ao editar página.
1049	e1faec2d-435d-42e2-8e95-2602a395cac4	0	0	2026-11-12 19:49:36.913509	0	t	f	530	2	Page successfully edited.
1050	aa958e18-4f30-46af-ae17-ca2f0c23245a	0	0	2026-11-12 19:49:36.921621	0	t	f	530	1	Página editada com sucesso.
1051	5d323c0a-a925-4ce3-9cb8-a4498ffaa7f3	0	0	2026-11-12 19:49:36.931771	0	t	f	531	2	Failed to save page.
1052	14928b60-1e8f-4906-92c6-3dc175fc21bd	0	0	2026-11-12 19:49:36.940679	0	t	f	531	1	Falha ao guardar página.
1053	82d5b686-7fc7-46cb-b0d8-8a567cda7d76	0	0	2026-11-12 19:49:36.952629	0	t	f	532	2	Page successfully saved.
1054	2cdc3f35-f7b3-4789-ab94-9a2f02867d7d	0	0	2026-11-12 19:49:36.961201	0	t	f	532	1	Página guardada com sucesso.
1055	b10d9a7c-bb33-4e62-9d68-f2b4241ec16e	0	0	2026-11-12 19:49:36.973488	0	t	f	533	2	Failed to activate page.
1056	da8d87cb-e9ee-43d0-89d1-513a0a4cd011	0	0	2026-11-12 19:49:36.983958	0	t	f	533	1	Falha ao ativar página.
1057	62662249-8bc3-4da6-935b-516acd121a24	0	0	2026-11-12 19:49:36.993846	0	t	f	534	2	Page activated successfully.
1058	e069a01b-0818-45cf-a4ab-f74e860fee79	0	0	2026-11-12 19:49:37.005757	0	t	f	534	1	Página ativada com sucesso.
1059	3229554e-d54d-4b9e-b6bd-a34531b98dec	0	0	2026-11-12 19:49:37.013371	0	t	f	535	2	Failed to deactivate page.
1060	15974e38-f240-4b06-aec1-c824579840be	0	0	2026-11-12 19:49:37.025108	0	t	f	535	1	Falha ao desativar página.
1061	a7845c8c-c0f0-4ed8-a3ad-5d6df8d6aa3e	0	0	2026-11-12 19:49:37.034146	0	t	f	536	2	Page deactivated successfully.
1062	04e8425f-6349-4f85-b680-eeaeae25725f	0	0	2026-11-12 19:49:37.044047	0	t	f	536	1	Página desativada com sucesso.
1063	3b60113a-bac2-49c2-8796-7c1d81e8a0c5	0	0	2026-11-12 19:49:37.054268	0	t	f	537	2	Type
1064	72ddbe1d-9061-4f91-bb58-0caa4d72c7b7	0	0	2026-11-12 19:49:37.065138	0	t	f	537	1	Tipo
1065	85f117f5-2947-44a2-84ed-4dfea050745c	0	0	2026-11-12 19:49:37.07571	0	t	f	538	2	Scroll down
1066	086185ea-ecbe-45d5-84b8-4a3c0ae73195	0	0	2026-11-12 19:49:37.085758	0	t	f	538	1	Desça
1067	8fa58248-d862-4b20-9ad8-9a6720aab6eb	0	0	2026-11-12 19:49:37.094115	0	t	f	539	2	Switch to Dark Mode
1068	0215dcd2-4a78-484c-9203-66312ec6d0af	0	0	2026-11-12 19:49:37.107008	0	t	f	539	1	Alterar para Escuro
1069	44a4d53d-ae07-4182-8d9c-f8a0fd41fcb0	0	0	2026-11-12 19:49:37.115562	0	t	f	540	2	Switch to Light Mode
1070	16115fac-8c47-47cd-b31e-6527bc9c4f9c	0	0	2026-11-12 19:49:37.127701	0	t	f	540	1	Alterar para Claro
1071	10a85401-0d53-4875-8903-c3c4d35547df	0	0	2026-11-12 19:49:37.138934	0	t	f	308	2	Failed to load members.
1072	cd1d776d-f27c-4e7f-a45d-d429da3d21ab	0	0	2026-11-12 19:49:37.14726	0	t	f	80	2	User already exists.
1073	e4f4f524-5ce0-4ab1-9bd3-3628a8054d33	0	0	2026-11-12 19:49:37.154423	0	t	f	33	1	Registar com seus dados.
1074	3dfba720-e3d0-4a36-acec-3b05d97140f4	0	0	2026-11-12 19:49:37.165145	0	t	f	33	2	Register with your details.
1075	4accc5e9-4e0c-4891-8d15-436d35f70083	0	0	2026-11-12 19:49:37.175606	0	t	f	541	2	Delete this organization?
1076	4873dfd0-9e6a-4308-a700-fee4bfaaac2f	0	0	2026-11-12 19:49:37.184699	0	t	f	541	1	Apagar esta organização?
1077	017b227b-58ec-42ca-b7ea-a20858362f21	0	0	2026-11-12 19:49:37.196176	0	t	f	542	2	Edit
1078	ec9a34d9-26d4-4eb4-a1df-82629e4c4d73	0	0	2026-11-12 19:49:37.204382	0	t	f	542	1	Editar
1079	71b20967-ead4-48ae-9db0-0967fd860af3	0	0	2026-11-12 19:49:37.215354	0	t	f	543	2	Delete
1080	b1b0c56b-7e40-47a2-91ce-1c0793e21ee9	0	0	2026-11-12 19:49:37.225091	0	t	f	543	1	Apagar
1081	7f8b4a2c-de3e-4816-9f0a-9f3a47f2c5f1	0	0	2026-11-12 19:49:37.237435	0	t	f	544	2	Organization deleted successfully.
1082	cbf0835a-91b9-4b9e-8d2e-b7d7bd9a2e6d	0	0	2026-11-12 19:49:37.246377	0	t	f	544	1	Organização apagada com sucesso.
1083	afc50c1e-9ad5-4a7e-99ba-03e2a0af8c18	0	0	2026-11-12 19:49:37.256158	0	t	f	545	2	Failed to delete the organization.
1084	8f45079b-8771-4aa6-8e88-be0c4d22f5fc	0	0	2026-11-12 19:49:37.265495	0	t	f	545	1	Falha ao apagar a organização.
1085	52ae9bf6-3f8f-4d29-b908-3e35968f3a60	0	0	2026-11-12 19:49:37.275157	0	t	f	546	2	Delete this user?
1086	1b4ffcbb-e2c0-4cc9-a41b-57ec8df8963c	0	0	2026-11-12 19:49:37.285537	0	t	f	546	1	Apagar este utilizador?
1087	f5b6c11c-9f5c-4ebb-9552-323bfe9d3e5d	0	0	2026-11-12 19:49:37.294779	0	t	f	547	2	Delete
1088	be0e7172-870e-4182-8135-02eecb1f7f9a	0	0	2026-11-12 19:49:37.306234	0	t	f	547	1	Apagar
1089	28395df4-4910-4c90-a1ef-3f087bfccd11	0	0	2026-11-12 19:49:37.315459	0	t	f	548	2	User deleted successfully.
1090	2ed87efd-90d8-4bdf-90f4-87186243ded2	0	0	2026-11-12 19:49:37.327509	0	t	f	548	1	Utilizador apagado com sucesso.
1091	1563b843-e5d1-4bbc-970c-0b2e58f2b0d3	0	0	2026-11-12 19:49:37.338893	0	t	f	549	2	Failed to delete the user.
1092	c25a7a71-a04c-49d0-9052-cd6b46fc9654	0	0	2026-11-12 19:49:37.34723	0	t	f	549	1	Falha ao apagar o utilizador.
1093	e7a4aa8d-5123-4c9d-ba2b-9d6f6bcc1c2a	0	0	2026-11-12 19:49:37.356901	0	t	f	550	2	Delete this member?
1094	f5b083d4-19a4-4fc5-93a5-4dd371fcbd7a	0	0	2026-11-12 19:49:37.366731	0	t	f	550	1	Apagar este membro?
1095	9e28b4ec-7172-41c3-aafd-9def7cd21c39	0	0	2026-11-12 19:49:37.374268	0	t	f	551	2	Delete
1096	cbab0d34-02b4-4b68-8502-c37515566bc1	0	0	2026-11-12 19:49:37.384108	0	t	f	551	1	Apagar
1097	b48f6b9f-46bb-4065-a4a9-b42b497d971d	0	0	2026-11-12 19:49:37.390259	0	t	f	552	2	Member deleted successfully.
1098	9098f8b6-27ba-4cdd-a73f-071ad48f06ca	0	0	2026-11-12 19:49:37.399995	0	t	f	552	1	Membro apagado com sucesso.
1099	1478a453-125d-4112-836e-a38ee294f3b1	0	0	2026-11-12 19:49:37.405831	0	t	f	553	2	Failed to delete the member.
1100	b933b399-aa84-46c0-b33d-27f971b2ea1a	0	0	2026-11-12 19:49:37.412498	0	t	f	553	1	Falha ao apagar o membro.
1101	5cee5b14-c9e0-4b85-a9a0-ae7de542a3a3	0	0	2026-11-12 19:49:37.420762	0	t	f	554	2	Undo
1102	9ec068f3-ea02-4be9-8f43-ee8646fb5e74	0	0	2026-11-12 19:49:37.426279	0	t	f	554	1	Desfazer
1103	b08ca68b-a5b6-4fd4-9fe0-557547fc34cb	0	0	2026-11-12 19:49:37.436564	0	t	f	555	2	Redo
1104	4fd7550d-aebd-40d7-b532-ed35ed7eeb15	0	0	2026-11-12 19:49:37.44371	0	t	f	555	1	Refazer
1105	4169471e-c89b-40c6-b970-5d9cd99cde0c	0	0	2026-11-12 19:49:37.453639	0	t	f	556	2	Styles
1106	bc0700a5-e3df-4e54-b9f5-c955dff4c615	0	0	2026-11-12 19:49:37.461051	0	t	f	556	1	Estilos
1107	d209af6a-b67f-429f-8a7e-13266252d1ce	0	0	2026-11-12 19:49:37.472048	0	t	f	557	2	Font
1108	b1b11c16-b9b9-4e5c-a897-3911e926abc6	0	0	2026-11-12 19:49:37.480105	0	t	f	557	1	Fonte
1109	f28e40d5-ebd7-4d97-abd4-f74626c9f173	0	0	2026-11-12 19:49:37.489695	0	t	f	558	2	Decrease font size
1110	8ca26c54-e5c6-4a73-a09a-9059ab5e0b45	0	0	2026-11-12 19:49:37.498423	0	t	f	558	1	Diminuir tamanho da fonte
1111	c9380868-78ac-4877-a0ed-2db3150d45f2	0	0	2026-11-12 19:49:37.509241	0	t	f	559	2	Increase font size
1112	63f72324-75e1-4b61-afbe-e048d63c6703	0	0	2026-11-12 19:49:37.518479	0	t	f	559	1	Aumentar tamanho da fonte
1113	f387e283-44cb-4ccd-a0b4-e034f3bd6f75	0	0	2026-11-12 19:49:37.529793	0	t	f	560	2	Bold
1114	1ec33dc7-ba75-4650-8984-5b14ffabfe94	0	0	2026-11-12 19:49:37.541661	0	t	f	560	1	Negrito
1115	e0a20c80-f043-44db-bb86-616735eb68d6	0	0	2026-11-12 19:49:37.553313	0	t	f	561	2	Italic
1116	2f0ab124-6a21-4656-9a4d-99e3b65e628b	0	0	2026-11-12 19:49:37.566543	0	t	f	561	1	Itálico
1117	12e2412f-755f-4254-a438-474fd16296fa	0	0	2026-11-12 19:49:37.57915	0	t	f	562	2	Underline
1118	c386b4dc-03cb-42e0-85c9-cfc7c3970484	0	0	2026-11-12 19:49:37.588031	0	t	f	562	1	Sublinhado
1119	877ea050-1fa6-4f49-8e66-bd3579ebb63c	0	0	2026-11-12 19:49:37.600837	0	t	f	563	2	Insert Link
1120	6020ab3f-cede-45ed-9127-48b3f1a3a477	0	0	2026-11-12 19:49:37.610879	0	t	f	563	1	Inserir Link
1121	33e7c63f-1eab-426b-8d39-d8c2682b60b0	0	0	2026-11-12 19:49:37.624275	0	t	f	564	2	HTML Mode
1122	725f3bed-7cdf-40dd-993c-789ca30d1ced	0	0	2026-11-12 19:49:37.635375	0	t	f	564	1	Modo HTML
1123	99f46921-f7cc-4661-96b0-000b5a3bc76f	0	0	2026-11-12 19:49:37.65029	0	t	f	565	2	Left Align
1124	93795d70-145e-45f6-860d-9f90c5e7886c	0	0	2026-11-12 19:49:37.660952	0	t	f	565	1	Alinhar à Esquerda
1125	b8b9ef56-2c85-4b1a-8fa2-2a03374b3624	0	0	2026-11-12 19:49:37.669351	0	t	f	566	2	Center Align
1126	3d73fe92-6e4f-4baf-bcc6-2907543d55f7	0	0	2026-11-12 19:49:37.679434	0	t	f	566	1	Alinhar ao Centro
1127	5b90ba1e-cf56-440c-b7f9-20047222df01	0	0	2026-11-12 19:49:37.687548	0	t	f	567	2	Right Align
1128	b6e8620d-a7c2-4729-a5f5-702e2f001d78	0	0	2026-11-12 19:49:37.700554	0	t	f	567	1	Alinhar à Direita
1129	cabc2c32-e8b0-4387-b4a7-1c78048de501	0	0	2026-11-12 19:49:37.708151	0	t	f	568	2	Insert Image
1130	1d471d34-5840-421d-92e7-f84383e18804	0	0	2026-11-12 19:49:37.719221	0	t	f	568	1	Inserir Imagem
1131	da3157ec-1511-488d-9a5e-db05395fad5d	0	0	2026-11-12 19:49:37.727147	0	t	f	569	2	Upload Image
1132	3ef5c1e4-1a18-425c-9240-ffde6eca6806	0	0	2026-11-12 19:49:37.738761	0	t	f	569	1	Upload de Imagem
1133	1f8605ca-c1db-48ef-a891-8256eed32cb8	0	0	2026-11-12 19:49:37.747604	0	t	f	570	2	Image URL
1134	c9379158-9519-4126-bbc2-9b70b9cda7ab	0	0	2026-11-12 19:49:37.757994	0	t	f	570	1	URL da Imagem
1135	f677189c-4f67-4241-9db6-98d319ad3510	0	0	2026-11-12 19:49:37.767153	0	t	f	571	2	Insert Columns
1136	e343a5ef-32cc-4c04-bd13-a59fddfbbece	0	0	2026-11-12 19:49:37.776807	0	t	f	571	1	Inserir Colunas
1137	1ff95064-44d0-4fb7-bef2-87a8c8620a33	0	0	2026-11-12 19:49:37.784152	0	t	f	572	2	Select the Columns Layout
1138	88ed1958-38d1-4773-9f7e-5b836c6c02c5	0	0	2026-11-12 19:49:37.792774	0	t	f	572	1	Selecione o Layout das Colunas
1139	21367601-51ae-4d6c-bc24-ec1e5e2194d9	0	0	2026-11-12 19:49:37.802959	0	t	f	573	2	Image
1140	1e9e9854-757a-4409-bae8-d8fbc54c3dfe	0	0	2026-11-12 19:49:37.813737	0	t	f	573	1	Imagem
1141	39ea1202-00dc-4832-af81-30ab8a98fd22	0	0	2026-11-12 19:49:37.82196	0	t	f	574	2	Image Title
1142	baf17b0e-582f-4c7a-ac1b-44e30f4b5f3d	0	0	2026-11-12 19:49:37.832129	0	t	f	574	1	Título da Imagem
1143	6704be51-6d08-45eb-9970-4af6f33652f6	0	0	2026-11-12 19:49:37.840936	0	t	f	575	2	Alt Text
1144	d47da105-a58c-45f4-9583-77dd1ecc552e	0	0	2026-11-12 19:49:37.850761	0	t	f	575	1	Título Alt
1145	8352c221-512b-4015-8faa-73046a722f06	0	0	2026-11-12 19:49:37.860839	0	t	f	576	2	New Section
1146	14df393a-e1d6-4617-ab46-8fd912c7312d	0	0	2026-11-12 19:49:37.872331	0	t	f	576	1	Nova seção
1147	f37c3432-be16-4abd-9409-e008b7d1ee9c	0	0	2026-11-12 19:49:37.881738	0	t	f	577	2	Organizations
1148	12a162b4-5e8f-4a48-a047-f84eb9ce19b0	0	0	2026-11-12 19:49:37.888877	0	t	f	577	1	Organizações
1149	12c73238-ffff-43ed-86e0-94a74b039d3b	0	0	2026-11-12 19:49:37.897781	0	t	f	578	2	Edit
1150	53b041a6-6efc-4ce2-8b2b-7b61112219fe	0	0	2026-11-12 19:49:37.904489	0	t	f	578	1	Editar
1151	d0214ad2-ac94-4ad4-a546-a75acd7abd70	0	0	2026-11-12 19:49:37.911613	0	t	f	579	2	Edit
1152	ac758e8f-c9ab-4c79-8eb3-f9276c092379	0	0	2026-11-12 19:49:37.9205	0	t	f	579	1	Editar
1153	79fc4c86-7ca6-4053-bf01-4749feffb31c	0	0	2026-11-12 19:49:37.928024	0	t	f	580	2	Delete
1154	4a7813a9-e2e9-408d-a170-534a1a08aef8	0	0	2026-11-12 19:49:37.936832	0	t	f	580	1	Apagar
1155	278fc2d4-5302-4179-97ee-a569be539be9	0	0	2026-11-12 19:49:37.945209	0	t	f	581	2	Edit
1156	4afba9c7-b117-43c5-92bb-771027f38c24	0	0	2026-11-12 19:49:37.95557	0	t	f	581	1	Editar
1157	8dd797a7-aff6-4338-b6e7-1736d5e03938	0	0	2026-11-12 19:49:37.964969	0	t	f	582	2	Delete
1158	7f209abb-295a-4cf6-a656-4b9e97d6eda3	0	0	2026-11-12 19:49:37.974479	0	t	f	582	1	Apagar
1159	3d7cca1b-cb4c-406e-9659-2cfc05e690e9	0	0	2026-11-12 19:49:37.985639	0	t	f	583	2	Edit
1160	d37df7ec-878c-41bd-a9c2-f9cd083e4a48	0	0	2026-11-12 19:49:37.99485	0	t	f	583	1	Editar
1161	84d41284-ae85-4628-93db-98dca783e789	0	0	2026-11-12 19:49:38.006588	0	t	f	584	2	User Organizations
1162	9f8cbfe6-f0d9-42ef-be94-ecd79d7e588c	0	0	2026-11-12 19:49:38.014517	0	t	f	584	1	Organizações do Utilizador
1163	5baaf0c7-360b-453c-956f-988c60583dfe	0	0	2026-11-12 19:49:38.025936	0	t	f	585	2	Organization Members
1164	b15bbd8d-293e-44d2-b8f6-4a587676bdeb	0	0	2026-11-12 19:49:38.037451	0	t	f	585	1	Membros da Organização
1165	369f322f-9b62-443e-b286-2f616abe77d4	0	0	2026-11-12 19:49:38.046668	0	t	f	586	2	Members
1166	e41eda12-2389-45fd-9a8a-36270aab4fd2	0	0	2026-11-12 19:49:38.057298	0	t	f	586	1	Membros
1167	acf47459-8f7b-4752-9de4-ef2cd1921a23	0	0	2026-11-12 19:49:38.067805	0	t	f	587	2	Action successfully edited.
1168	6b553ba1-c600-41a4-bb2b-aeeab4904416	0	0	2026-11-12 19:49:38.075734	0	t	f	587	1	Ação editada com sucesso.
1169	cf4ee209-b321-435d-bf4f-bd807d238106	0	0	2026-11-12 19:49:38.086102	0	t	f	588	2	Action successfully saved.
1170	310f64d9-de9a-478c-b7fd-427a7cbed179	0	0	2026-11-12 19:49:38.092917	0	t	f	588	1	Ação guardada com sucesso.
1313	c29f8346-739d-45c9-be61-1b2f42ad3f3a	2	2	2026-11-17 19:40:38.595361	2	t	f	660	1	Desenha o formulário; o Netuno cria a tabela, o CRUD e as permissões por utilizador e grupo.
1171	1f8de305-f943-42ae-a014-a230528416c7	0	0	2026-11-12 19:49:38.10479	0	t	f	589	2	Failed to edit action.
1172	ce0e4f24-fcf0-4749-9d71-d352f8eb320a	0	0	2026-11-12 19:49:38.113307	0	t	f	589	1	Falha ao editar ação.
1173	85743d6e-ad9e-4bf7-b734-78fd5996a4e5	0	0	2026-11-12 19:49:38.123793	0	t	f	590	2	Failed to save action.
1174	1cc6b789-1b42-4875-8276-830ac0a33853	0	0	2026-11-12 19:49:38.132464	0	t	f	590	1	Falha ao guardar ação.
1175	fe777dc0-9474-4661-9b25-77c28db86c8b	0	0	2026-11-12 19:49:38.141272	0	t	f	591	2	Failed to load pages.
1176	ccc17023-3c8b-409a-9db0-33798210c668	0	0	2026-11-12 19:49:38.150381	0	t	f	591	1	Falha ao carregar as páginas.
1177	6e3e8db0-75ac-4e98-8355-b701e076115d	0	0	2026-11-12 19:49:38.159574	0	t	f	592	2	New
1178	79db2f87-2b74-4728-9422-6d57f44efc83	0	0	2026-11-12 19:49:38.169728	0	t	f	592	1	Nova
1179	b6f5c25c-43e5-486f-a6ce-a32d1caffc24	0	0	2026-11-12 19:49:38.178787	0	t	f	593	2	New
1180	32487e55-0d2a-42cf-a6a1-46eec7df5ee1	0	0	2026-11-12 19:49:38.190258	0	t	f	593	1	Nova
1181	c128adfa-179e-4f80-9505-5b5de730ee4d	0	0	2026-11-12 19:49:38.200481	0	t	f	594	2	Organization
1182	6b175e01-f745-4b7b-9bf0-f3e35456a2e7	0	0	2026-11-12 19:49:38.208959	0	t	f	594	1	Organização
1183	f763fc3c-bdfe-4a19-bfd8-19e2a860f01a	0	0	2026-11-12 19:49:38.2177	0	t	f	595	2	An organization cannot have as parent an organization below its hierarchy
1184	e11f4fe4-38f0-4338-9315-b246daa7f567	0	0	2026-11-12 19:49:38.229028	0	t	f	595	1	Uma organização não pode ter como pai outra organização que está abaixo da sua hierarquia.
1185	aa16219f-7280-4d49-83ed-4848838ce2e3	0	0	2026-11-12 19:49:38.23711	0	t	f	596	1	Não é possível apagar esta entrada pois ela está sendo usada em uma ou mais traduções.
1186	1fa4a91d-418f-4077-b5dc-5e81f9a42acb	0	0	2026-11-12 19:49:38.246766	0	t	f	596	2	The entry cannot be removed because it is being used by one or more translations.
1187	31ee1270-ccec-4f59-82d2-8ca26fab8354	0	0	2026-11-12 19:49:38.254329	0	t	f	597	1	Não é possível apagar esta ação pois ela está sendo usada por uma ou mais páginas.
1188	20063643-780a-48fc-bcc7-098feb98fd80	0	0	2026-11-12 19:49:38.262856	0	t	f	597	2	The action cannot be removed because it is being used by one or more pages.
1189	59a36dab-3f95-4e96-a95b-4320cb22861a	0	0	2026-11-12 19:49:38.275107	0	t	f	598	1	Não é possível apagar este parâmetro pois ele está sendo usado por uma ou mais configurações.
1190	b7aeb6dc-945b-4c52-9c79-0d4687771a16	0	0	2026-11-12 19:49:38.282901	0	t	f	598	2	The parameter cannot be removed because it is being used by one or more configurations.
1191	047ffb23-ab96-43b4-a7b9-9ad57980835a	0	0	2026-11-12 19:49:38.295278	0	t	f	599	1	Não é possível apagar este parâmetro pois ele está sendo usado por uma ou mais ações.
1192	2f90bad9-7b2b-428a-9e7e-8bf6aad41059	0	0	2026-11-12 19:49:38.303311	0	t	f	599	2	The parameter cannot be removed because it is being used by one or more actions.
1193	39bf7f0f-9d14-46cb-b5a2-78ffc5550d87	0	0	2026-11-12 19:49:38.313423	0	t	f	600	1	A ação não foi encontrada.
1194	dd382dac-923f-41bc-9052-6e662dc5cb0d	0	0	2026-11-12 19:49:38.320846	0	t	f	600	2	The action was not found.
1195	76408619-d1cd-472f-bb11-9c1324e07992	0	0	2026-11-12 19:49:38.329213	0	t	f	601	1	Não é possível remover o próprio utilizador.
1196	cbaaa60c-dada-4caf-97c5-bafa12734ed2	0	0	2026-11-12 19:49:38.340354	0	t	f	601	2	Users cannot delete themselves.
1197	bbfbf2f8-16bd-4a28-8b38-f6c2c2b88c95	0	0	2026-11-12 19:49:38.348539	0	t	f	602	1	O código já está em uso por outra organização.
1198	01081df3-606c-4fbd-8e09-95678268df26	0	0	2026-11-12 19:49:38.359488	0	t	f	602	2	The code is already in use by another organization.
1199	8df09788-4a74-4ddd-a18f-be1647c19ba5	0	0	2026-11-12 19:49:38.369179	0	t	f	603	1	O código é obrigatório.
1200	aec16f2e-f172-4b7d-bb55-7b8cc31f515d	0	0	2026-11-12 19:49:38.379878	0	t	f	603	2	The code is required.
1201	9d07203f-fb3f-4ea7-8a83-beda1e643dfc	0	0	2026-11-12 19:49:38.388125	0	t	f	604	1	A configuração não foi encontrada.
1202	ddb05cc3-20aa-4a50-9168-641b9eecd68d	0	0	2026-11-12 19:49:38.398744	0	t	f	604	2	The configuration was not found.
1203	7ddce4ff-20db-4c1a-98a5-c971e7e6685d	0	0	2026-11-12 19:49:38.410353	0	t	f	605	1	A descrição é obrigatória.
1204	2122abbd-f9d8-4bf8-adc3-eea41ed202b7	0	0	2026-11-12 19:49:38.419469	0	t	f	605	2	The description is required.
1205	9909e7e8-ee7a-4163-b8cb-e4d12d1a2fe5	0	0	2026-11-12 19:49:38.431613	0	t	f	606	1	Já existe uma entrada de tradução com este código.
1206	9870e831-6079-46c3-8afb-7e8f0b8f0789	0	0	2026-11-12 19:49:38.443106	0	t	f	606	2	A translation entry with this code already exists.
1207	7e9b6580-9a02-4643-bf4b-2426e84ac95b	0	0	2026-11-12 19:49:38.453147	0	t	f	607	1	A entrada de tradução não foi encontrada.
1208	d8a52caa-e750-4fd4-8f1d-af76709a7381	0	0	2026-11-12 19:49:38.460938	0	t	f	607	2	The translation entry was not found.
1209	4a390c12-afa8-469c-97f9-3eb02d89f741	0	0	2026-11-12 19:49:38.471889	0	t	f	608	1	O grupo não foi encontrado.
1210	cfe4f54d-fa37-4a39-a110-70713aadb332	0	0	2026-11-12 19:49:38.482262	0	t	f	608	2	The group was not found.
1211	15f6ce7b-7437-41ef-a5c0-e961c8194125	0	0	2026-11-12 19:49:38.494258	0	t	f	609	1	Uma organização não pode ter como orgção pai uma organização abaixo da sua hierarquia.
1212	b29d1e90-88d2-43ca-9010-be58b6caa066	0	0	2026-11-12 19:49:38.505132	0	t	f	609	2	An organization cannot have as parent an organization below its hierarchy.
1213	e89322fd-dbcd-43cc-a97d-8c27aa5ce507	0	0	2026-11-12 19:49:38.512996	0	t	f	610	1	A validação Altcha falhou.
1214	4986fb27-071f-4dd9-8ba2-00d4310ce455	0	0	2026-11-12 19:49:38.524745	0	t	f	610	2	The Altcha validation failed.
1215	fa87af20-4f00-43a8-846c-c4ee03c48647	0	0	2026-11-12 19:49:38.53566	0	t	f	611	1	Os dados do provedor de autenticação são inválidos.
1216	29dd019d-3536-4cf3-bfe2-d0c6712249c6	0	0	2026-11-12 19:49:38.548603	0	t	f	611	2	The authentication provider data is invalid.
1217	09c71bbc-29f0-4576-ac6f-6cd3efba244e	0	0	2026-11-12 19:49:38.55771	0	t	f	612	1	Utilizador inválido.
1218	70db0473-8a94-4719-afc2-3ee376684dec	0	0	2026-11-12 19:49:38.569574	0	t	f	612	2	Invalid user.
1219	da7d442f-1e2e-47e7-bfc9-f5c5a6ea1ca3	0	0	2026-11-12 19:49:38.579111	0	t	f	613	1	O código do idioma é obrigatório.
1220	48b49994-2c7a-4eb9-8524-66bfecd20439	0	0	2026-11-12 19:49:38.591358	0	t	f	613	2	The language code is required.
1221	479d0672-02bb-4d6d-a6a7-52ff418336d6	0	0	2026-11-12 19:49:38.602503	0	t	f	614	1	Já existe um idioma com este código ou localidade.
1222	8b61dbe0-7bbe-4c48-a5d3-156d04d91086	0	0	2026-11-12 19:49:38.615299	0	t	f	614	2	A language with this code or locale already exists.
1223	9ee8a195-4a56-49bc-99e9-95b09b974b89	0	0	2026-11-12 19:49:38.623194	0	t	f	615	1	O idioma não foi encontrado.
1224	55871979-6550-4b23-9221-fc1673d4fd4a	0	0	2026-11-12 19:49:38.632082	0	t	f	615	2	The language was not found.
1225	9c34cc2a-0871-4683-a397-d7660aa48db7	0	0	2026-11-12 19:49:38.644282	0	t	f	616	1	O link é obrigatório.
1226	bfd2d4d6-a195-425b-97ab-aa39293530f5	0	0	2026-11-12 19:49:38.652601	0	t	f	616	2	The link is required.
1227	72b1fe9e-2794-409d-9f2e-c837d12132be	0	0	2026-11-12 19:49:38.662644	0	t	f	617	1	O membro não foi encontrado.
1228	91bd17d5-2341-43e6-aff5-a676c2c003ce	0	0	2026-11-12 19:49:38.671228	0	t	f	617	2	The member was not found.
1229	b4fd5b56-1341-4972-9465-d0bbd8bff3f2	0	0	2026-11-12 19:49:38.67981	0	t	f	618	1	A associação não foi encontrada.
1230	186810f3-aaf8-40e2-8e4a-7bcc867dec6a	0	0	2026-11-12 19:49:38.69233	0	t	f	618	2	The membership was not found.
1231	80695b36-26d0-415e-8323-6872406d8685	0	0	2026-11-12 19:49:38.700615	0	t	f	619	1	Falha ao processar o pedido com o serviço de IA.
1232	180e764f-14a6-47ed-b182-2d386d146901	0	0	2026-11-12 19:49:38.712448	0	t	f	619	2	Failed to process the request with the AI service.
1233	5ca5131f-ab88-44eb-b906-255dae14cba0	0	0	2026-11-12 19:49:38.722602	0	t	f	620	1	A organização não pode ser removida porque tem membros.
1234	305ab58d-1ffc-4226-9a5a-f9844b3afaa3	0	0	2026-11-12 19:49:38.733097	0	t	f	620	2	The organization cannot be removed because it has members.
1235	14e2198b-5ce3-46af-8f7f-9224b08c9bf4	0	0	2026-11-12 19:49:38.740172	0	t	f	622	1	A organização não foi encontrada.
1236	6fa0fd2c-19d3-4aef-821e-b91d79a89de9	0	0	2026-11-12 19:49:38.751051	0	t	f	622	2	The organization was not found.
1237	53608a59-bed9-4cdf-b45a-4a3b96e9b9df	0	0	2026-11-12 19:49:38.760639	0	t	f	623	1	A página tem uma versão inválida.
1238	2152f8b4-fe61-4b3d-ab2b-b9a3ccd34ca2	0	0	2026-11-12 19:49:38.769325	0	t	f	623	2	The page has an invalid version.
1239	5d91e060-0dce-4246-b3ee-92cf807e5faf	0	0	2026-11-12 19:49:38.780394	0	t	f	624	1	A página tem subpáginas, não é possível removê-la.
1240	820f6c53-6c9c-45c8-a9e5-3e5b13b0f983	0	0	2026-11-12 19:49:38.789183	0	t	f	624	2	The page has children, it cannot be removed.
1241	ab23e08c-b7cd-4a2d-9931-ad1b7824ec83	0	0	2026-11-12 19:49:38.801248	0	t	f	625	1	A página não tem uma versão anterior.
1242	3bf7d006-9718-4725-a0c5-4efd2c7a6fac	0	0	2026-11-12 19:49:38.809424	0	t	f	625	2	The page has no previous version.
1243	94be628e-2d26-4f75-bfcb-ffde3944252e	0	0	2026-11-12 19:49:38.820144	0	t	f	626	1	A página não tem uma versão publicada.
1244	08e2c493-6852-4cb9-8de7-35ba183c0552	0	0	2026-11-12 19:49:38.832712	0	t	f	626	2	The page has no published version.
1245	413b470a-5590-4c02-a196-7e88c97d19c5	0	0	2026-11-12 19:49:38.845283	0	t	f	627	1	Já existe uma página com este link.
1246	bd29d89b-d516-4739-b5c1-a60241ebf77c	0	0	2026-11-12 19:49:38.856799	0	t	f	627	2	A page with this link already exists.
1247	7aef33d4-2e88-4b7f-9eff-75ad89139cef	0	0	2026-11-12 19:49:38.865799	0	t	f	628	1	O título de menu da página é obrigatório.
1248	884a72e3-253b-44c7-a77e-15f5cc82ea6f	0	0	2026-11-12 19:49:38.877854	0	t	f	628	2	The page menu title is required.
1249	1371ba6e-2d9d-4285-8471-70bd0b6faa42	0	0	2026-11-12 19:49:38.889778	0	t	f	629	1	A página não foi encontrada.
1250	a1cf4f42-a14d-43b4-9ad5-7c77b957398c	0	0	2026-11-12 19:49:38.900654	0	t	f	629	2	The page was not found.
1251	d78fc222-0693-4bf7-9e49-aef0ac013443	0	0	2026-11-12 19:49:38.910601	0	t	f	630	1	A versão da página não foi encontrada.
1252	327fdc7e-593e-422d-bd34-04d221e18bfe	0	0	2026-11-12 19:49:38.922046	0	t	f	630	2	The page version was not found.
1253	58ae3a09-9f40-487b-97b9-d25329f0683e	0	0	2026-11-12 19:49:38.930691	0	t	f	631	1	O UID da versão da página é obrigatório.
1254	93061246-a13d-4fe2-a0d2-946b586194db	0	0	2026-11-12 19:49:38.941885	0	t	f	631	2	The page version UID is required.
1255	9c891a2e-53ad-4e25-9bb5-674034e1ed27	0	0	2026-11-12 19:49:38.954331	0	t	f	632	1	Já existe um parâmetro com este código.
1256	5fc42f37-9165-42be-ba99-730c5701bd46	0	0	2026-11-12 19:49:38.96428	0	t	f	632	2	A parameter with this code already exists.
1257	d1054463-fdf7-487a-b763-95c742128294	0	0	2026-11-12 19:49:38.975387	0	t	f	633	1	O parâmetro não foi encontrado.
1258	496d0da2-61dc-457c-8af3-f22eee696a1f	0	0	2026-11-12 19:49:38.984122	0	t	f	633	2	The parameter was not found.
1259	18757148-71dd-4529-a33c-bb7a1084b4da	0	0	2026-11-12 19:49:38.994273	0	t	f	634	1	O tipo de parâmetro não foi encontrado.
1260	f74c9a93-d64c-494c-a73e-0219d4190347	0	0	2026-11-12 19:49:39.003126	0	t	f	634	2	The parameter type was not found.
1261	f9d6531e-12a3-462b-85df-b604ec3d29de	0	0	2026-11-12 19:49:39.014745	0	t	f	635	1	A organização pai não foi encontrada.
1262	76b753ec-d904-4a06-9f1d-7eee2bb7c2da	0	0	2026-11-12 19:49:39.025307	0	t	f	635	2	The parent organization was not found.
1263	f80c05bb-a1c8-49c7-87fe-15319d221215	0	0	2026-11-12 19:49:39.034195	0	t	f	636	1	Este perfil já é membro desta organização.
1264	e98cc7e9-aa27-46d7-92b0-29ee592d85ab	0	0	2026-11-12 19:49:39.040918	0	t	f	636	2	This profile is already a member of this organization.
1265	c9f619fe-d249-4312-a7c7-ddb5790324a1	0	0	2026-11-12 19:49:39.051743	0	t	f	637	1	O perfil não foi encontrado.
1266	44f29361-4c1f-490f-959f-ff3eb74d23af	0	0	2026-11-12 19:49:39.059722	0	t	f	637	2	The profile was not found.
1267	3c492629-0c26-40af-9b0f-5fbf8812abbe	0	0	2026-11-12 19:49:39.068733	0	t	f	638	1	O prompt é obrigatório.
1268	e5d9489a-cbe2-44e0-b430-1fcba485c0d0	0	0	2026-11-12 19:49:39.079928	0	t	f	638	2	The prompt is required.
1269	d19d0c2f-d85e-49b2-ad43-8e3bf13a6a51	0	0	2026-11-12 19:49:39.088214	0	t	f	639	1	O campo publicado é obrigatório.
1270	0ad8495f-c8ae-40f0-9855-3a7113aa412a	0	0	2026-11-12 19:49:39.097774	0	t	f	639	2	The published field is required.
1271	dcc11163-d67c-49d9-93d2-0449c8e917b0	0	0	2026-11-12 19:49:39.104304	0	t	f	640	1	A validação do reCAPTCHA falhou.
1272	4b885600-6770-4123-9341-5f01a82459de	0	0	2026-11-12 19:49:39.114806	0	t	f	640	2	The reCAPTCHA validation failed.
1273	71fb5440-48fe-415a-8331-980f3d429d7c	0	0	2026-11-12 19:49:39.124175	0	t	f	641	1	A página de origem não foi encontrada.
1274	fde398dc-2b35-4439-9626-69707dd92665	0	0	2026-11-12 19:49:39.133824	0	t	f	641	2	The source page was not found.
1275	7c4c5e2a-6ed9-421a-ab95-746d41897072	0	0	2026-11-12 19:49:39.143635	0	t	f	642	1	O título é obrigatório.
1276	52dec3b9-47d8-4a16-b25f-8e7d69a98428	0	0	2026-11-12 19:49:39.154049	0	t	f	642	2	The title is required.
1277	95db2966-0d0d-4338-a1ad-ebb0bd63eefc	0	0	2026-11-12 19:49:39.163074	0	t	f	643	1	A tradução não foi encontrada.
1278	58d153e0-bfaf-4e3f-b062-b9bad510f6e4	0	0	2026-11-12 19:49:39.174397	0	t	f	643	2	The translation was not found.
1279	4f2f0912-df6c-400c-85cf-713473a3314f	0	0	2026-11-12 19:49:39.184353	0	t	f	644	1	O código do tipo é obrigatório.
1280	2699dad3-4903-4525-8729-55db70ccbfa8	0	0	2026-11-12 19:49:39.1949	0	t	f	644	2	The type code is required.
1281	092f14d4-9673-4997-bb3f-d384be1d7689	0	0	2026-11-12 19:49:39.203299	0	t	f	645	1	O UID é obrigatório.
1282	f7ca3c76-5390-42f0-a15b-66d05bfdabb8	0	0	2026-11-12 19:49:39.211622	0	t	f	645	2	The UID is required.
1283	a8c9fd39-7989-468f-82a1-1f9ec34fd348	0	0	2026-11-12 19:49:39.224923	0	t	f	646	1	Já existe um utilizador com este nome de utilizador ou e-mail.
1284	4afd5cde-e9a1-4c3a-b202-1303c2aa6ea1	0	0	2026-11-12 19:49:39.23278	0	t	f	646	2	A user with this username or email already exists.
1285	c86fc2f8-6cc1-4894-a398-eaef1009b0c6	0	0	2026-11-12 19:49:39.244427	0	t	f	647	1	Não é possível remover o utilizador, pois pertence a mais do que uma organização.
1286	6fe143d4-0c99-4000-bdca-5aba57354acb	0	0	2026-11-12 19:49:39.254809	0	t	f	647	2	Cannot remove the user because they belong to more than one organization.
1287	44511548-6e89-4b52-8a53-6a815e28de35	0	0	2026-11-12 19:49:39.267198	0	t	f	648	1	O utilizador precisa de pertencer a pelo menos uma organização.
1288	41dbd53b-ace4-4784-b9b5-13a90b3b7d06	0	0	2026-11-12 19:49:39.274086	0	t	f	648	2	The user needs to belong to at least one organization.
1289	b1f07527-1b0c-4f3e-ac09-d26518e48863	0	0	2026-11-12 19:49:39.280976	0	t	f	649	1	O utilizador não está ativo.
1290	24564e21-3db4-4d8b-88b3-8c7a44a0f0ac	0	0	2026-11-12 19:49:39.293795	0	t	f	649	2	The user is not active.
1291	0659a50c-c433-4510-b195-511c7aa3cb7d	0	0	2026-11-12 19:49:39.303856	0	t	f	650	1	O utilizador não foi encontrado.
1314	c7e373bb-0141-4ad3-a44a-93e56fd94544	2	2	2026-11-17 19:41:53.876521	2	t	f	661	1	Serviços poliglotas
1292	cec19fff-d0ec-4c64-a71c-0e70e3049060	0	0	2026-11-12 19:49:39.315706	0	t	f	650	2	The user was not found.
1293	01eac652-15d7-4983-ad8b-573f92d28a1a	0	0	2026-11-12 19:49:39.323292	0	t	f	651	1	Utilizador não autorizado.
1315	e1c750eb-8c99-4e59-b78c-d712b9b6b98c	2	2	2026-11-17 19:42:55.145282	2	t	f	662	1	Um ficheiro por endpoint, na linguagem que preferir. Guarda e corre — sem compilar, sem reiniciar.
1294	0e348b78-aca9-4a8f-b713-17950646df3a	0	0	2026-11-12 19:49:39.334847	0	t	f	651	2	User unauthorized.
1295	8611f033-ca5e-49da-8dc3-5f034db6c744	0	0	2026-11-12 19:49:39.343113	0	t	f	652	1	Já existe um utilizador registado com este e-mail.
1316	5219d595-df9a-43ee-96c9-9149f0ef70bc	2	2	2026-11-17 19:46:23.396446	2	t	f	663	1	Frontend integrado
1296	f45dea3b-45a1-4f7b-b36c-9ad82adf7942	0	0	2026-11-12 19:49:39.353057	0	t	f	652	2	A user with this email already exists.
1297	33da4bfe-ffa7-4e10-ad2f-21dae1f3ec0b	0	0	2026-11-12 19:49:39.362785	0	t	f	653	1	Já existe um utilizador com este nome de utilizador.
1318	feab61b0-acb0-4c5d-83d1-d72900b11d05	2	2	2026-11-17 19:48:32.793425	2	t	f	665	1	Integrações
1298	9f74c5c9-fa84-49be-853e-38897fb10e74	0	0	2026-11-12 19:49:39.370726	0	t	f	653	2	A user with this username already exists.
1299	2c57417e-17d7-4eeb-85de-6f0b74d1e1c4	0	0	2026-11-12 19:49:39.379343	0	t	f	654	1	Você recebeu um novo pedido de contacto em cluarwebsite.com
1319	c852d6bf-4993-498b-929c-97b3a9df9798	2	2	2026-11-17 19:50:18.30084	2	t	f	666	1	Firebase, REST, SOAP, Excel, Mail, SMS e PDF disponíveis como bibliotecas do servidor.
1300	9c76ba8c-e830-4918-9cf2-01ec55349a1c	0	0	2026-11-12 19:49:39.388375	0	t	f	654	2	You received a new contact request on cluarwebsite.com
1321	98d8ff0a-3088-4106-a9df-83d58ed665df	2	2	2026-11-17 19:52:24.808316	2	t	f	668	1	Servidor e UI na mesma consola, com os erros de runtime apanhados onde acontecem.
1301	f91121aa-9eb0-43c9-8146-653519b5a2e1	0	0	2026-11-12 19:49:39.399601	0	t	f	655	2	Organizations
1302	58fccfdd-fac6-47af-aadf-c56b79213a16	0	0	2026-11-12 19:49:39.407026	0	t	f	655	1	Organizações
1323	4aab8001-99bd-41b5-8d34-24b688132953	2	2	2026-11-17 20:02:21.185102	2	t	f	670	1	backoffice
1303	895634f5-1e97-4926-bc6f-7145472ce94e	0	0	2026-11-12 19:49:39.41704	0	t	f	656	2	Page Organizations
1304	87623903-dbce-471c-a299-f965aa652217	0	0	2026-11-12 19:49:39.423904	0	t	f	656	1	Organizações da Página
1324	9df12940-f70d-4664-8d73-e5d0221671bf	2	2	2026-11-17 20:03:32.470154	2	t	f	671	1	servico/pedidos.kt
1305	2c2b77bc-c8b5-4152-b8b1-68a43bc819e9	0	0	2026-11-12 19:49:39.43492	0	t	f	657	2	The page was reassigned to your organization.
1306	b4c7318f-4d56-43e6-8475-7e0f9cf0489a	0	0	2026-11-12 19:49:39.443476	0	t	f	657	1	A página foi reatribuída à sua organização.
1325	070ddbea-d3f1-4beb-b89c-57d4a01794ed	2	2	2026-11-17 20:05:12.734625	2	t	f	672	1	app/src · build a correr
1307	47ad460b-5f54-457b-83d9-819bc0237c24	0	0	2026-11-12 19:49:39.452053	0	t	f	621	2	The organization cannot be removed because it has pages.
1308	bd9fdcdc-c92e-402d-ae08-2a22d23063ba	0	0	2026-11-12 19:49:39.460771	0	t	f	621	1	A organização não pode ser removida porque tem páginas.
1326	6cfde015-5388-4487-af28-b3554f5e8bc9	2	2	2026-11-17 20:06:50.491101	2	t	f	673	1	integração · exportar Excel
1309	a947191a-d8d4-47a6-91f0-fe30f48bc647	0	0	2026-11-12 19:49:39.468661	0	t	f	322	2	Close
1310	c9b70e14-178a-4727-bf33-b6d618548452	0	0	2026-11-12 19:49:39.477892	0	t	f	322	1	Fechar
1327	c7e3a503-88ea-4341-af87-8776942de1c6	2	2	2026-11-17 20:08:06.581491	2	t	f	674	1	consola · runtime
1328	6bc897f5-11ae-4d80-9fcc-7be5e5568773	2	2	2026-11-17 20:11:10.587375	2	t	f	675	1	GERAÇÃO AUTOMÁTICA
1329	dc67df3a-4fb3-4a41-ba9d-cd90139b0fce	2	2	2026-11-17 20:12:20.264934	2	t	f	676	1	REST EM TEMPO REAL
1330	9e211a2d-d3d1-40a0-92d2-b1633442882c	2	2	2026-11-17 20:16:22.117379	2	t	f	677	1	PRONTO A USAR
1331	d4932088-cc96-47d9-baa1-238da0e83421	2	2	2026-11-17 20:19:18.260047	2	t	f	678	1	OUT-OF-THE-BOX
1332	9d3be9cf-353f-4ad6-8efa-f134c46e311c	2	2	2026-11-17 20:20:31.409761	2	t	f	679	1	OBSERVABILIDADE
1333	015fd4e3-b06a-44b2-8087-aacfc2b6e9ca	2	2	2026-11-17 20:23:12.242899	2	t	f	680	1	O campo que acaba de adicionar já existe na base de dados e no backoffice.
1334	4ef34c07-24a4-418a-8de1-b1d27391d3db	2	2	2026-11-17 20:24:17.716028	2	t	f	681	1	JavaScript, Kotlin, Groovy, Python, Ruby ou Java no mesmo projeto.
1335	11d6651a-f7f7-4f5f-8d86-0ce167b64aac	2	2	2026-11-17 20:25:17.444431	2	t	f	682	1	Sem configurar bundlers: o projeto arranca com o frontend ligado ao backend.
1336	f867256b-74cc-41cb-972b-8484461243b3	2	2	2026-11-17 20:26:17.475942	2	t	f	683	1	Três linhas para gerar um PDF ou enviar um SMS.
1337	6c3da921-60b2-426d-935c-906105504f6c	2	2	2026-11-17 20:27:27.560428	2	t	f	684	1	Vê o pedido, a query e o erro sem sair do browser.
1338	81dded4b-9e29-4049-8338-17688f40e420	2	2	2026-11-17 20:30:05.469849	2	t	f	685	1	Documentação do poliglota
1339	8b9e7e9c-151d-4489-a7fe-a88d6f5a4b8f	2	2	2026-11-17 20:32:35.118914	2	t	f	686	1	BASES DE DADOS
1340	29a0bdc5-6bd6-4fb4-ad7c-5fa593ab9405	2	2	2026-11-17 20:33:39.947394	2	t	f	687	1	LINGUAGENS
1341	1f1c3f93-40a6-4aba-bd3c-c8b1c2b5daaf	2	2	2026-11-17 20:34:55.900321	2	t	f	688	1	INTEGRAÇÕES
1342	52f8070e-262c-4221-a9ed-bf7aeed73e37	2	2	2026-11-17 20:35:58.712335	2	t	f	689	1	FRONTEND
1343	f7ac90c5-a53f-4f0d-8374-c93c2b8a671c	2	2	2026-11-17 21:04:50.364915	2	t	f	690	1	CMS
1344	4705f730-fbf2-4ea4-8538-f6eead3dbc01	2	2	2026-11-17 21:16:49.983859	2	t	f	691	1	CLUAR - editor de conteúdo
1345	1c83b733-7770-47e1-b221-f52875ab5c74	2	2	2026-11-18 20:43:15.00318	2	t	f	692	1	Documentação
1346	67a33016-bc96-4ac9-ae22-fac582bbbb13	2	2	2026-11-18 21:19:37.236922	2	t	f	693	1	YouTube
1347	0b1fd4d0-a1a2-4ddb-a520-917f4059db7f	2	2	2026-11-23 19:41:55.18037	2	t	f	694	1	Low code e poliglota
1348	3ccc3638-2dc6-432b-9e4e-6e4190900458	2	2	2026-11-23 19:45:02.143816	2	t	f	695	1	OPEN SOURCE
1349	fd2fb80d-3d73-49a6-b319-88231f9d6f21	2	2	2026-11-23 20:03:28.210076	2	t	f	696	1	ECOSSISTEMA
1350	76b50725-8130-4e5c-b317-d1ebb3aed408	2	2	2026-11-23 20:30:23.459791	2	t	f	697	1	Formulários e campos
1351	9dc6e18a-3f56-48c6-a138-3bdc90263d1e	2	2	2026-11-23 20:31:54.350441	2	t	f	698	1	O formulário define o modelo: tabelas, CRUD e permissões por utilizador e grupo geradas automaticamente.
1352	6769cd47-fb4e-4b3f-8294-812e29ce1b27	2	2	2026-11-23 20:33:32.39455	2	t	f	699	1	Ver como o CRUD é gerado
1353	82dceeed-4693-4733-91cc-759ebd1dd4a5	2	2	2026-11-23 20:34:56.052018	2	t	f	700	1	Frontend poderoso
1354	9b1e4bed-8c67-4013-a305-1c2445184f77	2	2	2026-11-23 20:36:03.59612	2	t	f	701	1	React, Webpack e Sass/Less ligados de origem, com Ant Design incluído.
1355	cd7ca594-5ee7-4b58-9819-52f401cbbee7	2	2	2026-11-23 20:37:24.298062	2	t	f	702	1	Ver estrutura do projeto
1356	c50c8189-6ea9-409c-a1e3-152f76ab0f8d	2	2	2026-11-23 20:42:27.05637	2	t	f	703	1	REST poliglota
1357	e779e727-624b-4412-9752-efa805da914b	2	2	2026-11-23 20:43:18.202173	2	t	f	704	1	Serviços em seis linguagens, recarregados em tempo real sem reiniciar o servidor.
1358	558a0ed0-20c9-45b8-80c4-bdb315bb27e2	2	2	2026-11-23 20:44:23.198127	2	t	f	705	1	Ver documentação poliglota
1359	b4a6b4e0-5fc1-4b6d-acb8-7b31d5be0bd9	2	2	2026-11-23 20:46:56.269618	2	t	f	706	1	Integre com o mundo
1360	1de9727a-8175-4c73-bf70-7ac67fb4fc9e	2	2	2026-11-23 20:48:14.225916	2	t	f	707	1	Firebase, REST, SOAP, Excel, Mail, SMS e PDF prontos a chamar.
1361	587c59b7-1b8d-45f8-a6a9-dae0a7c981bc	2	2	2026-11-23 20:49:23.414188	2	t	f	708	1	Ver bibliotecas 
1362	b2b7ab0d-92ce-49cf-881d-4592671a7d3e	2	2	2026-11-24 19:15:53.642821	2	t	f	709	1	Linguagens do servidor
1363	2cce6600-dbbb-40db-b7a1-1673d2b3cc74	2	2	2026-11-24 19:18:54.77008	2	t	f	710	1	Bases de dados suportadas
1364	41579f43-c2b3-47d8-8dbf-184f02487670	2	2	2026-11-24 19:23:59.721771	2	t	f	711	1	Menos custo de desenvolvimento
1365	27cfb1bd-76b4-4df2-b1d2-f71c93b9d52f	2	2	2026-11-24 19:26:38.86841	2	t	f	712	1	Medido em projetos de clientes.
1366	2e01e977-744c-42d0-b10d-176617b8bc64	2	2	2026-11-24 19:30:32.070849	2	t	f	713	1	Mais rápido a criar backoffice
1367	4ac948d4-9072-4a87-935d-c55ab96b9590	2	2	2026-11-24 19:31:40.469932	2	t	f	714	1	Do formulário ao CRUD completo.
1368	a30cd342-2084-4062-bc0e-ee8cfb194c5a	2	2	2026-11-27 20:06:48.938295	2	t	f	715	1	Saiba mais
1369	de9f1bb1-9b15-433f-a01b-79a8f36c77bb	2	2	2026-12-08 21:15:07.528034	2	t	f	716	1	Repositório
1370	33d5338e-0fe7-4d77-8d82-cf2c2eb77313	2	2	2026-12-08 21:23:54.587908	2	t	f	717	1	Documentação
\.


--
-- Data for Name: translation_entry; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.translation_entry (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, code, description) FROM stdin;
1	01dba58a-e67e-4e72-a5f8-7c134c9f6426	0	0	2026-11-12 19:49:12.481452	0	t	f	row-editor-field-type	Formulário de Linha - Campo Tipo
2	de2a66e1-34a9-4af8-84ae-c6b938b19433	0	0	2026-11-12 19:49:12.493191	0	t	f	row-editor-button-new-item	Formulário de Linha - Botão Novo Item
3	5662996e-447b-4386-bb2d-7a5138857d2d	0	0	2026-11-12 19:49:12.512292	0	t	f	sortable-col-item-field-title	Formulário de Linha - Campo Título
4	5031c05c-4064-4455-9063-a2fd32fddb63	0	0	2026-11-12 19:49:12.526965	0	t	f	sortable-col-item-button-edit-title	Formulário de Linha - Botão Editar Título
5	8aa071de-147a-4774-bcba-414ba656a267	0	0	2026-11-12 19:49:12.546933	0	t	f	contact-form-validate-message-required	Formulário de Contato - Mensagem Validação - Obrigatório
6	31e6aeb9-f7a7-4c1c-9330-a294be006f32	0	0	2026-11-12 19:49:12.558932	0	t	f	contact-form-validate-message-email	Formulário de Contato - Mensagem Validação - E-mail
7	c5a81306-6f43-4dd5-9162-d14b9e836a81	0	0	2026-11-12 19:49:12.57421	0	t	f	contact-form-fail	Formulário de Contato - Falhou
8	50d5d744-83a2-4998-97ba-cac58fc04567	0	0	2026-11-12 19:49:12.584762	0	t	f	contact-form-success	Formulário de Contato - Sucesso
9	b0184ea5-c404-476e-bb6f-75943474e955	0	0	2026-11-12 19:49:12.598496	0	t	f	contact-form-name	Formulário de Contato - Nome
10	a6909e12-db4a-4868-ba83-940c640ee43d	0	0	2026-11-12 19:49:12.618487	0	t	f	contact-form-email	Formulário de Contato - E-mail
11	4bacb148-e1dc-44d0-a9de-5a435275b945	0	0	2026-11-12 19:49:12.62887	0	t	f	contact-form-subject	Formulário de Contato - Título
12	98c54df2-e402-49ef-9294-ebfd5741189b	0	0	2026-11-12 19:49:12.645353	0	t	f	contact-form-message	Formulário de Contato - Mensagem
13	25a5efa8-24c2-441b-8304-ce597fe1604b	0	0	2026-11-12 19:49:12.662715	0	t	f	contact-form-send	Formulário de Contato - Enviar
14	35866522-6dae-4953-8930-5360b0f42b6a	0	0	2026-11-12 19:49:12.67801	0	t	f	login-form-user-blocked-message	Formulário de Login - Utilizador Bloqueado - Message
15	89cc2ec4-8fe2-466a-8280-e9ee98e867ba	0	0	2026-11-12 19:49:12.693142	0	t	f	recovery-mail-message	E-mail de Recuperação de Palavra-Passe - Mensagem
16	b7fca4b8-97f7-4f88-9966-9a84ed91f784	0	0	2026-11-12 19:49:12.704565	0	t	f	recovery-mail-subject	E-mail de Recuperação de Palavra-Passe - Assunto
17	d8ce1b44-a9ad-412b-97f8-4b55476a7448	0	0	2026-11-12 19:49:12.719229	0	t	f	login-form-user-blocked-description	Formulário de Login - Utilizador Bloqueado - Descrição
18	e0cd6b39-744b-4de7-a3b9-267e9078ff84	0	0	2026-11-12 19:49:12.7309	0	t	f	login-form-subject	Formulário de Login - Título
19	ad500719-8427-4096-b8d1-73216f82359e	0	0	2026-11-12 19:49:12.738414	0	t	f	login-form-username	Formulário de Login - Utilizador
20	03cf1142-c8dc-4ef6-957b-a2cd74327795	0	0	2026-11-12 19:49:12.751482	0	t	f	login-form-password	Formulário de Login - Palavra-passe
21	d92c36d3-3f3d-4d8c-96c2-6fac07c60f37	0	0	2026-11-12 19:49:12.764474	0	t	f	login-form-wrong-credentials-message	Formulário de Login - Credenciais Incorretas - Message
22	9c94ed1c-bcf4-4002-80c1-95ee0afafd59	0	0	2026-11-12 19:49:12.777811	0	t	f	login-form-remember	Formulário de Login - Relembrar
23	4a3c26c7-2d51-4a9b-bfbc-aebd90107605	0	0	2026-11-12 19:49:12.789219	0	t	f	login-form-validate-message-required	Formulário de Login - Mensagem Validação - Obrigatório
24	01888102-bc0c-4422-bb24-c36a925c2237	0	0	2026-11-12 19:49:12.802646	0	t	f	login-form-sign-in	Formulário de Login - Sign In
25	35306dcb-8da0-4248-b000-c4e79531d50c	0	0	2026-11-12 19:49:12.811578	0	t	f	login-form-providers-title	Formulário de Login - Providers - Título
26	47cbe608-c011-4eb2-9d94-80755ac72187	0	0	2026-11-12 19:49:12.82411	0	t	f	login-form-forgot-password	Formulário de Login - Esqueceu Palavra-passe
27	332b2879-c1d8-4af6-abaf-4c426deef8fa	0	0	2026-11-12 19:49:12.837169	0	t	f	login-form-register	Formulário de Login - Registar
28	7efcb6c5-ba89-4557-9780-a07bc6d6abea	0	0	2026-11-12 19:49:12.848154	0	t	f	login-form-division-title	Formulário de Login - Descrição da Divisão
29	c5288530-5c27-4020-9309-daa895320297	0	0	2026-11-12 19:49:12.863452	0	t	f	login-form-wrong-credentials-description	Formulário de Login - Credenciais Incorretas - Descrição
30	86511b41-df6c-4181-ba4c-53b660be6caa	0	0	2026-11-12 19:49:12.878166	0	t	f	login-form-invalid-username-message	Formulário de Login - Utilizador Inválido
31	c46c88eb-0b20-4fed-ab98-36855d3774de	0	0	2026-11-12 19:49:12.890545	0	t	f	login-form-login-provider	Formulário de Login - Entrar com Providers
32	2918a23d-6180-4a78-85f0-760ce8f7f838	0	0	2026-11-12 19:49:12.90213	0	t	f	register-form-confirm-password	Formulário de Registo - Confirmar Palavra-passe
33	9fd434b1-50f5-4fa4-8ba4-713eb35cdc03	0	0	2026-11-12 19:49:12.913249	0	t	f	register-form-providers-title	Formulário de Registo - Providers - Título
34	6a954dd9-e370-494b-9d60-aa960f5442f2	0	0	2026-11-12 19:49:12.928188	0	t	f	register-form-subject	Formulário de Registo - Título
35	84371ded-38cf-4516-b47c-1aed6f6c3ea7	0	0	2026-11-12 19:49:12.943725	0	t	f	register-form-register-provider	Formulário de Registo - Registar com Providers
36	20de2489-c499-49a5-88cd-16c9ec31dd48	0	0	2026-11-12 19:49:12.955847	0	t	f	register-form-register	Formulario de Registo - Criar Conta
37	fcfefd34-10f1-42ea-a5be-54673b4600a9	0	0	2026-11-12 19:49:12.966002	0	t	f	register-form-name	Formulário de Registo - Nome
38	58e835de-45b8-4fb9-b8b0-8cfb8cf5dcf7	0	0	2026-11-12 19:49:12.97978	0	t	f	register-form-username	Formulário de Registo - Utilizador
39	e8fcc665-c129-4d35-a777-636d181ae4ec	0	0	2026-11-12 19:49:12.993328	0	t	f	register-form-password	Formulário de Registo - Palavra-passe
40	20ab0348-1b1f-4f7f-87c7-92597641ab03	0	0	2026-11-12 19:49:13.005792	0	t	f	register-form-mail	Formulário de Registo - E-mail
41	86cd0e21-810e-40d0-8671-1e34bc91a49a	0	0	2026-11-12 19:49:13.015056	0	t	f	register-form-validate-message-required	Formulário de Registo - Mensagem Validação - Obrigatório
42	f57f4c30-7567-4bb4-b5e2-ae13122e2017	0	0	2026-11-12 19:49:13.032004	0	t	f	register-form-division-title	Formulario de Registo - Descrição da Divisão
43	55050e8a-7e5d-424b-bd90-5251be74eda0	0	0	2026-11-12 19:49:13.050174	0	t	f	register-form-sign-in	Formulário de Registo - Iniciar Sessão
44	cc053026-bd19-4170-ac1e-5398c94e7ddd	0	0	2026-11-12 19:49:13.067617	0	t	f	register-form-mail-valid-message	Formulário de Registo - Validação de E-mail - Mensagem
45	17e575b7-3b9b-4ffc-92f6-1a68ee404a59	0	0	2026-11-12 19:49:13.077916	0	t	f	register-form-name-valid-message	Formulário de Registo - Validação de Nome - Mensagem
46	9570c3fa-0576-45b1-be93-aaeb15fd13f1	0	0	2026-11-12 19:49:13.088902	0	t	f	register-form-username-valid-message	Formulário de Registo - Validação de Utilizador - Mensagem
47	bd48eea8-8de1-408b-ae12-1f8559632eac	0	0	2026-11-12 19:49:13.103268	0	t	f	register-form-password-valid-message	Formulário de Registo - Validação de Palavra-passe - Mensagem
48	3d036cba-067c-4a95-b294-cacc26ee936b	0	0	2026-11-12 19:49:13.115505	0	t	f	register-form-passwords-not-equals-message	Formulário de Registo - Palavras-passes Diferentes - Mensagem
49	359bd760-8623-426e-8cfb-152b49fb9ca8	0	0	2026-11-12 19:49:13.133759	0	t	f	register-form-success-description	Formulário de Registo - Sucesso - Descrição
50	406f7d5a-4096-4113-b7ab-d016efb268fe	0	0	2026-11-12 19:49:13.150872	0	t	f	register-form-success-message	Formulário de Registo - Sucesso - Mensagem
51	a03419cf-3f04-4293-9c09-74f565b05b33	0	0	2026-11-12 19:49:13.164615	0	t	f	register-form-existing-mail-message	Formulário de Registo - E-mail Existente - Mensagem
52	5e663edf-3134-4447-bd6f-bac5e02fb4cd	0	0	2026-11-12 19:49:13.174614	0	t	f	register-form-existing-mail-description	Formulário de Registo - E-mail Existente - Descrição
53	fb143426-3b21-4c4f-9e5b-30f38b65debd	0	0	2026-11-12 19:49:13.187441	0	t	f	register-form-existing-username-message	Formulário de Registo - Utilizador Existente - Mensagem
54	0cdd3033-37f6-4054-a040-cc174ebbec30	0	0	2026-11-12 19:49:13.198939	0	t	f	register-form-existing-username-description	Formulário de Registo - Utilizador Existente - Descrição
55	9c1e97de-f486-493c-89aa-797117e3a895	0	0	2026-11-12 19:49:13.210288	0	t	f	register-form-failed-message	Formulário de Registo - Falha - Mensagem
56	c061db42-4cc6-407d-a0a7-ad9900df07b4	0	0	2026-11-12 19:49:13.223463	0	t	f	register-form-failed-description	Formulário de Registo - Falha - Descrição
57	ad342be1-4e9d-47da-8a9f-d8295c1ba982	0	0	2026-11-12 19:49:13.234786	0	t	f	profile-form-name-validate-message	Formulário do Perfil - Validação Nome - Mensagem
58	da546fe2-c962-4ad3-80c8-ae1003ebd5a9	0	0	2026-11-12 19:49:13.245786	0	t	f	page-form-sorter	Páginas - Formulário - Campo - Ordem
59	ac2923d0-7278-4665-887e-ac10690805fd	0	0	2026-11-12 19:49:13.259325	0	t	f	recovery-modal-title	Modal Recuperar Acesso - Título
60	14566191-f6f5-46fa-9430-3afd54765073	0	0	2026-11-12 19:49:13.273316	0	t	f	profile-form-mail-validate-message	Formulário do Perfil - Validação do E-mail - Mensagem
61	cb174d2b-7c0d-49c8-b179-d008c00e7299	0	0	2026-11-12 19:49:13.283852	0	t	f	recovery-form-title	Formulário de Recuperação de Acesso - Título
62	22476929-015c-4ded-8364-10fad2c27953	0	0	2026-11-12 19:49:13.297204	0	t	f	recovery-form-failed-description	Formulário de Recuperação de Acesso - Falha - Descrição
63	e96ed750-b07e-4859-a7a7-9a384f339a8b	0	0	2026-11-12 19:49:13.309671	0	t	f	profile-form-image-upload	Formulário do Perfil - Imagem - Carregar Outra
64	98844598-1635-46e2-b118-1f9a9508c192	0	0	2026-11-12 19:49:13.324229	0	t	f	profile-form-validate-password-message	Formulário do Perfil - Validação de Palavra-passe - Mensagem
65	26106564-6c4c-487e-99e4-9cb001e67300	0	0	2026-11-12 19:49:13.338239	0	t	f	recovery-form-passwords-not-equals-message	Formulário de Recuperação de Acesso - Palavras-passes Diferentes - Mensagem
66	7140f2ec-41ff-41d8-8e2f-0144291afa66	0	0	2026-11-12 19:49:13.352558	0	t	f	profile-form-password-not-equals-message	Formulário do Perfil - Palavras-passes Diferentes - Mensagem
67	16a2cda9-4161-457a-b201-06ef90c5152a	0	0	2026-11-12 19:49:13.364407	0	t	f	profile-page-general-info	Página de Perfil - Informações Gerais
68	ab84558e-5bbf-427c-bc8a-93c8222004fb	0	0	2026-11-12 19:49:13.37862	0	t	f	profile-form-success-message	Formulário do Perfil - Sucesso - Mensagem
69	f3ed0c3f-77f9-45b8-884f-25bffeb1969a	0	0	2026-11-12 19:49:13.393958	0	t	f	recovery-modal-mail	Modal de Recuperação de Acesso - E-mail
70	dbba73e3-df9e-4902-810f-a0d077c4dc88	0	0	2026-11-12 19:49:13.411481	0	t	f	recovery-modal-validate-message-required	Modal de Recuperação de Acesso - Mensagem Validação - Obrigatório
71	a2a7b5ad-0084-4892-9d58-137ee2ce1d05	0	0	2026-11-12 19:49:13.42788	0	t	f	recovery-modal-mail-valid-message	Modal de Recuperação de Acesso - Validação de E-mail - Mensagem
72	d0384103-b28d-4960-a9b7-248b5c97f18e	0	0	2026-11-12 19:49:13.443352	0	t	f	recovery-modal-cancel	Modal de Recuperação de Acesso - Cancelar
73	10b39eb3-03ae-47a8-9258-d93619aab8e3	0	0	2026-11-12 19:49:13.461336	0	t	f	recovery-modal-send	Modal de Recuperação de Acesso - Enviar
74	302c52b2-84da-4681-b306-fdd82044690c	0	0	2026-11-12 19:49:13.477588	0	t	f	recovery-modal-success-message	Modal de Recuperação de Acesso - Sucesso - Mensagem
75	7585150e-bf0f-49c2-9294-60e0bf120889	0	0	2026-11-12 19:49:13.488445	0	t	f	recovery-modal-success-description	Modal de Recuperação de Acesso - Sucesso - Descrição
76	98971777-122b-4cf5-a875-e91e72b2aa51	0	0	2026-11-12 19:49:13.502871	0	t	f	recovery-modal-failed-message	Modal de Recuperação de Acesso - Failed - Message
77	731da96c-df13-4758-8598-6a76fea886a8	0	0	2026-11-12 19:49:13.513879	0	t	f	recovery-modal-failed-description	Modal de Recuperação de Acesso - Failed - Descrição
78	6a96ad63-3798-4290-acb0-8527dd9aee57	0	0	2026-11-12 19:49:13.530236	0	t	f	profile-form-success-description	Formulário do Perfil - Sucesso - Descrição
79	68d1e1c1-bca9-49dd-b0fa-1fbfca27fbbb	0	0	2026-11-12 19:49:13.546218	0	t	f	recovery-form-password	Formulário de Recuperação de Acesso - Palavra-passe
80	ce1a750e-2671-4ce8-bd89-490473488d09	0	0	2026-11-12 19:49:13.561479	0	t	f	profile-form-user-exists-message	Formulário do Perfil - Utilizador Existente - Mensagem
81	fc39a4ed-536b-4f90-9960-cee7da711873	0	0	2026-11-12 19:49:13.575051	0	t	f	recovery-form-reset-password	Formulário de Recuperação de Acesso - Redefinir Palavra-passe
82	6b356877-27fe-40cc-93e9-71b5328744e4	0	0	2026-11-12 19:49:13.58906	0	t	f	profile-form-user-exists-description	Formulário do Perfil - Utilizador Existente - Descrição
83	ff9656e8-796c-4efe-b9cf-c741aeb2848f	0	0	2026-11-12 19:49:13.601818	0	t	f	recovery-form-validate-message-required	Formulário de Recuperação de Acesso - Mensagem Validação - Obrigatório
84	63261db9-2127-4a43-9fb7-1a651fa005b4	0	0	2026-11-12 19:49:13.614618	0	t	f	profile-form-failed-message	Formulário do Perfil - Falha - Mensagem
85	77f85f74-1ce6-4728-9388-e8f621eef787	0	0	2026-11-12 19:49:13.628623	0	t	f	recovery-form-password-valid-message	Formulário de Recuperação de Acesso - Validação de Palavra-passe
86	8d9deec7-9898-4629-bd98-37054f69fc77	0	0	2026-11-12 19:49:13.641373	0	t	f	recovery-form-success-message	Formulário de Recuperação de Acesso - Sucesso - Mensagem
87	685ad355-51cc-49a8-9a3a-c24171a9deed	0	0	2026-11-12 19:49:13.653569	0	t	f	profile-form-failed-description	Formulário do Perfil - Falha - Descrição
88	aca1863c-af41-4b84-ac23-fae36ad20ae6	0	0	2026-11-12 19:49:13.66866	0	t	f	recovery-form-success-description	Formulário de Recuperação de Acesso - Sucesso - Descrição
89	ff81abe7-b2e8-4f55-a0f4-9844885071f1	0	0	2026-11-12 19:49:13.680784	0	t	f	recovery-form-failed-message	Formulário de Recuperação de Acesso - Falha - Mensagem
90	c91ca4ff-4434-4d5f-afc0-0cb72e051719	0	0	2026-11-12 19:49:13.703067	0	t	f	profile-page-previous	Página de Perfil - Voltar atrás
91	0b635075-6de0-46df-ae0a-a549947d49ad	0	0	2026-11-12 19:49:13.719654	0	t	f	profile-page-title	Página de Perfil - Título
92	dae1b64b-4cd8-493b-b44a-3632b6ff8a27	0	0	2026-11-12 19:49:13.732696	0	t	f	profile-form-image-scale	Formulário do Perfil - Imagem - Dimensionar
93	555e48fd-f034-4321-9a14-77fd88d1eb3f	0	0	2026-11-12 19:49:13.743376	0	t	f	profile-form-name	Formulário do Perfil - Nome
94	a863275c-13a3-4159-8ca6-caa72bf2ee4d	0	0	2026-11-12 19:49:13.759916	0	t	f	profile-form-username	Formulário do Perfil - Utilizador
95	39cdaeb6-0f27-45ff-8d58-8122d8fd0508	0	0	2026-11-12 19:49:13.771566	0	t	f	profile-form-image-ratation	Formulário do Perfil - Imagem - Rodar
96	f52f48be-1b8c-4998-9b1d-e37bf4695b85	0	0	2026-11-12 19:49:13.791768	0	t	f	profile-form-mail	Formulário do Perfil - E-mail
97	499febae-d1b5-425a-b052-907ad97b4aa4	0	0	2026-11-12 19:49:13.807471	0	t	f	profile-form-password	Formulário do Perfil - Palavra-passe
98	27fc4363-7d18-4717-a030-d8d0bbe0da80	0	0	2026-11-12 19:49:13.821356	0	t	f	profile-form-image-background-color	Formulário do Perfil - Imagem - Cor de Fundo
99	047e1c9d-9ce4-4dfa-93aa-c796ae4cde59	0	0	2026-11-12 19:49:13.836696	0	t	f	profile-form-confirm-password	Formulário do Perfil - Confirme Palavra-passe
100	ec2f7187-59bb-4792-849a-e6de254bbbfe	0	0	2026-11-12 19:49:13.852265	0	t	f	profile-form-update	Formulário do Perfil - Atualizar Perfil
101	ea8484b0-6760-42b8-bfa6-50f4d5327b3e	0	0	2026-11-12 19:49:13.870374	0	t	f	profile-form-image-background-color-description	Formulário do Perfil - Imagem - Cor de Fundo - Descrição
212	99924c2c-d3c8-428a-bb90-5692fb81e67a	0	0	2026-11-12 19:49:15.806166	0	t	f	language-table-default	Tabela de Idioma - Padrão
102	5525a1b5-afe8-481d-a635-dfbb70121f74	0	0	2026-11-12 19:49:13.887113	0	t	f	profile-form-validate-message-required	Formulário do Perfil - Mensagem Validação - Obrigatório
103	eb7c2c2f-0860-44c2-a044-c75e1d381966	0	0	2026-11-12 19:49:13.906095	0	t	f	profile-form-image-undo	Formulário do Perfil - Imagem - Desfazer
104	31e14337-7030-45fc-8fe6-48e023d058e4	0	0	2026-11-12 19:49:13.923781	0	t	f	profile-form-image-config	Formulário do Perfil - Imagem - Configurar
105	596c06af-d381-407d-a36f-2990080bf5f2	0	0	2026-11-12 19:49:13.937122	0	t	f	side-menu-options-manage	Menu Lateral - Opções - Gestão
106	0f22278d-ed19-466f-b445-17150dbb9043	0	0	2026-11-12 19:49:13.959096	0	t	f	side-menu-options-pages	Menu Lateral - Opções - Páginas
107	0c5189d7-4671-48ab-a250-f4c9e8522772	0	0	2026-11-12 19:49:13.984232	0	t	f	side-menu-options-users	Menu Lateral - Opções - Utilizadores
108	2c8aad71-b519-4a93-9383-59132a9ddc6b	0	0	2026-11-12 19:49:14.000805	0	t	f	side-menu-options-actions	Menu Lateral - Opções - Ações
109	c0e85d7c-adc6-486c-8de1-53c988eb8696	0	0	2026-11-12 19:49:14.019981	0	t	f	language-table-inactive-success-message	Tabela de Idioma - Desactivar - Sucesso - Mensagem
110	0efeb924-2c00-4fa9-934f-61b1deb727d1	0	0	2026-11-12 19:49:14.038311	0	t	f	side-menu-options-languages	Menu Lateral - Opções - Idiomas
111	58a903b7-9c78-49e2-acc2-0e2fedb3694f	0	0	2026-11-12 19:49:14.052759	0	t	f	side-menu-options-configurations	Menu Lateral - Opções - Configurações
112	46088a01-26bf-4a60-8738-1a1d1f4c9ac5	0	0	2026-11-12 19:49:14.068184	0	t	f	side-menu-options-translations	Menu Lateral - Opções - Traduções
113	afa8733f-39f9-4d22-afc8-7c513f0dcfd1	0	0	2026-11-12 19:49:14.08909	0	t	f	user-menu-edit-profile	Menu Utilizador - Editar Perfil
114	0dec40c8-a6d2-4f3f-96b4-d039a2c8f362	0	0	2026-11-12 19:49:14.106385	0	t	f	user-menu-return-site	Menu Utilizador - Voltar ao site
115	615ab387-5d27-4b30-a79b-5deda5d75543	0	0	2026-11-12 19:49:14.126773	0	t	f	user-menu-sign-out	Menu Utilizador - Terminar Sessão
116	ec8c39fd-8f93-4bf9-9f28-5a886dcba63c	0	0	2026-11-12 19:49:14.144931	0	t	f	side-menu-load-user-info-failed-message	Menu Lateral - Falha ao Carregar Utilizador - Mensagem
117	44d841f5-560d-4bb9-a778-bc5574e7e5c0	0	0	2026-11-12 19:49:14.167118	0	t	f	side-menu-load-user-info-failed-description	Menu Lateral - Falha ao Carregar Utilizador - Descrição
118	9491cf29-ee04-44cc-8c44-4ff441eb693e	0	0	2026-11-12 19:49:14.186486	0	t	f	page-page-title	Página de Páginas - Título
119	b8f6858c-bf9c-489a-9090-b821e7dfabfb	0	0	2026-11-12 19:49:14.20586	0	t	f	page-table-language	Tabela de Páginas - Idioma
120	ce2e63ea-5206-48ed-b227-25d083232ddc	0	0	2026-11-12 19:49:14.225205	0	t	f	page-table-title	Tabela de Páginas - Título
121	68408f29-df1a-4a45-be50-c4061f9f2dc9	0	0	2026-11-12 19:49:14.238641	0	t	f	page-table-template	Tabela de Páginas - Template
122	2541dbd4-5e53-4e73-b0ca-8acccf08b36e	0	0	2026-11-12 19:49:14.2556	0	t	f	page-table-link	Tabela de Páginas - Ligação
123	ec00ab62-b6d3-496a-aeaf-19aeb17b69d4	0	0	2026-11-12 19:49:14.274439	0	t	f	page-table-menu	Tabela de Páginas - Menu
124	b6e05fd7-a46d-4ec0-9911-7ce8a4ae9f7f	0	0	2026-11-12 19:49:14.287894	0	t	f	page-table-actions	Tabela de Páginas - Ações
125	01329d49-b5e8-460f-9af5-fedc8acf7c5f	0	0	2026-11-12 19:49:14.309555	0	t	f	user-page-title	Página de Utilizadores - Título
126	939cb82a-1a03-467e-af9c-4c585c5d456e	0	0	2026-11-12 19:49:14.326498	0	t	f	user-page-new	Página de Utilizadores - Novo
127	32d95621-1eec-475a-ac75-b219b86ad488	0	0	2026-11-12 19:49:14.339467	0	t	f	user-table-active	Tabela de Utilizadores - Activo
128	7d5ec0e1-3c9a-4bc4-90df-e159a62af600	0	0	2026-11-12 19:49:14.359252	0	t	f	user-table-name	Tabela de Utilizadores - Nome
129	9a481dbc-6f15-4df0-9ed2-eff1988d8ce0	0	0	2026-11-12 19:49:14.377847	0	t	f	user-table-mail	Tabela de Utilizadores - E-mail
130	fc9bb440-6c0d-4a47-a262-7de29a1ba3de	0	0	2026-11-12 19:49:14.396126	0	t	f	user-table-group	Tabela de Utilizadores - Grupo
131	fe721b26-ab85-4878-b349-5d37a9f186d9	0	0	2026-11-12 19:49:14.41942	0	t	f	user-table-actions	Tabela de Utilizadores - Ações
132	1e19f885-a528-4538-95ac-dfa2a90bae7e	0	0	2026-11-12 19:49:14.437093	0	t	f	user-table-actions-edit-title	Tabela de Utilizadores - Ações - Editar - Título
133	2f315e92-ccb7-4ee1-aa3f-416a8b66d967	0	0	2026-11-12 19:49:14.454005	0	t	f	user-table-user	Tabela de Utilizadores - Utilizador
134	9f447ef7-d096-4b0e-886c-13db1971afd8	0	0	2026-11-12 19:49:14.47181	0	t	f	user-table-active-success-message	Tabela de Utilizadores - Ativo - Sucesso - Mensagem
135	ef55fd8a-0777-4726-bc57-920e528de15a	0	0	2026-11-12 19:49:14.489002	0	t	f	user-table-active-success-description	Tabela de Utilizadores - Ativo - Sucesso - Descrição
136	9fa040cb-6bf9-49c7-805c-946e88768171	0	0	2026-11-12 19:49:14.503015	0	t	f	user-table-active-failed-message	Tabela de Utilizadores - Ativo - Failed - Mensagem
137	671aa3d2-79e6-44a2-85fd-39db4aa1805b	0	0	2026-11-12 19:49:14.519332	0	t	f	user-table-active-failed-description	Tabela de Utilizadores - Ativo - Failed - Descrição
138	95e71496-e332-439a-a98f-d314fb99f1ee	0	0	2026-11-12 19:49:14.537092	0	t	f	user-table-load-failed-message	Tabela de Utilizadores - Falha no Carregamento - Mensagem
139	c0a02b36-ed83-4084-b01a-36c5f1548ff0	0	0	2026-11-12 19:49:14.550283	0	t	f	user-table-load-failed-description	Tabela de Utilizadores - Falha no Carregamento - Descrição
140	c11efd6a-9634-4ba0-bbe2-fedffa97bc82	0	0	2026-11-12 19:49:14.567027	0	t	f	user-table-inactive-success-message	Tabela de Utilizadores - Inativo - Sucesso - Mensagem
141	ab2dbd34-3b6b-4696-a157-188ce223b266	0	0	2026-11-12 19:49:14.582958	0	t	f	user-table-inactive-success-description	Tabela de Utilizadores - Inativo - Sucesso - Description
142	384101dd-2e4e-4d41-9ee3-cff1e35883f0	0	0	2026-11-12 19:49:14.597778	0	t	f	user-table-inactive-failed-description	Tabela de Utilizadores - Inativo - Falha - Descrição
143	f9aac546-1091-4eda-a930-ca49915cb3a2	0	0	2026-11-12 19:49:14.610372	0	t	f	user-table-inactive-failed-message	Tabela de Utilizadores - Inativo - Falha - Mensagem
144	7ca07cf4-1c8b-4fc3-8a72-6522cff0bbe3	0	0	2026-11-12 19:49:14.62854	0	t	f	action-table-active	Tabela de Ações - Activo
145	766f75f0-73a1-4841-ac00-2db1154e720d	0	0	2026-11-12 19:49:14.646825	0	t	f	action-table-language	Tabela de Ações - Idioma
146	50a0860d-44c7-4eb9-a19c-735687b5f283	0	0	2026-11-12 19:49:14.665315	0	t	f	action-table-title	Tabela de Ações - Título
147	08c8347e-b139-449c-aa5a-ee0005e362ff	0	0	2026-11-12 19:49:14.680232	0	t	f	action-table-content	Tabela de Ações - Conteúdo
148	384a3701-c54d-4185-a94d-6881e72b084e	0	0	2026-11-12 19:49:14.699032	0	t	f	action-table-indication	Tabela de Ações - Indicação
149	db388310-d856-44f4-984b-838caae3f6e0	0	0	2026-11-12 19:49:14.717611	0	t	f	action-table-link	Tabela de Ações - Ligação
150	c2b9fa69-5635-4008-878a-b3cca3dffc97	0	0	2026-11-12 19:49:14.737772	0	t	f	action-table-actions	Tabela de Ações - Ações
151	c13e2474-11a5-4ebd-bd53-654bfb1e4dcf	0	0	2026-11-12 19:49:14.752777	0	t	f	action-page-title	Página de Ações - Título
152	ee32cf09-a300-4bc8-9660-306f78e81677	0	0	2026-11-12 19:49:14.767902	0	t	f	action-modal-new-title	Modal de Ações - Título - Nova
153	86aebfec-736a-4f8f-80d0-ff5751a84766	0	0	2026-11-12 19:49:14.786602	0	t	f	action-modal-edit-title	Modal de Ações - Título - Editar
154	4e13260e-6d31-417e-a24b-d0b6bb50d8ac	0	0	2026-11-12 19:49:14.804711	0	t	f	action-form-language	Formulário de Ações - Idioma
155	d5a0ce33-749a-4e3d-9b88-0c40d825e3a3	0	0	2026-11-12 19:49:14.819333	0	t	f	action-form-title	Formulário de Ações - Título
156	c2fe7e0d-b8d6-422b-a14f-088507827383	0	0	2026-11-12 19:49:14.837852	0	t	f	action-form-content	Formulário de Ações - Conteúdo
157	db520b1f-5b76-4d9c-a7b8-6330bececa0d	0	0	2026-11-12 19:49:14.856831	0	t	f	action-form-indication	Formulário de Ações - Indicação
158	9bdb44bd-fc9d-433f-88c3-ee0bae2db7d3	0	0	2026-11-12 19:49:14.872005	0	t	f	action-form-link	Formulário de Ações - Ligação
159	1e817d05-5c5b-482b-b10a-a5e65b9dff17	0	0	2026-11-12 19:49:14.884642	0	t	f	action-form-active	Formulário de Ações - Activo
160	3ebcc6ec-ade0-411d-af37-f6fd7ab1faf7	0	0	2026-11-12 19:49:14.899653	0	t	f	action-form-image	Formulário de Ações - Imagem
161	2001be2a-7155-404f-a845-8e6c460759f8	0	0	2026-11-12 19:49:14.91754	0	t	f	action-form-cancel	Formulário de Ações - Cancelar
162	397e44cb-ebae-4669-9ece-86b3a69dfae3	0	0	2026-11-12 19:49:14.932979	0	t	f	action-form-save	Formulário de Ações - Guardar
163	6da8cd84-90c8-4374-a522-c973d500d858	0	0	2026-11-12 19:49:14.947956	0	t	f	page-modal-new-title	Modal de Páginas - Título - Nova
164	d3ad183d-2e55-4ddd-b72e-077ffb498126	0	0	2026-11-12 19:49:14.966195	0	t	f	page-modal-edit-title	Modal de Páginas - Título - Editar
165	cd9ca6b4-b7de-411c-a35d-6b2ebb9370d3	0	0	2026-11-12 19:49:14.98387	0	t	f	page-page-sync	Páginas - Botão - Sincronizar
166	d3a70c44-9e95-4660-a358-370c4fb7f668	0	0	2026-11-12 19:49:14.999849	0	t	f	page-form-title	Formulário de Páginas - Título
167	b691ea29-895e-4f8e-b476-4e1b9e225540	0	0	2026-11-12 19:49:15.010804	0	t	f	page-form-description	Formulário de Páginas - Descrição
168	a4fa03bc-2405-49b9-bfc5-b11933983a8a	0	0	2026-11-12 19:49:15.027445	0	t	f	page-form-keywords	Formulário de Páginas - Palavras-Chave
169	3bbd772e-873c-489e-b550-a109a086ea33	0	0	2026-11-12 19:49:15.044537	0	t	f	page-form-link	Formulário de Páginas - Ligação
170	ab115471-0dd6-430e-8f2a-751ea677189a	0	0	2026-11-12 19:49:15.063654	0	t	f	page-form-parent	Formulário de Páginas - Página Parente
171	64b8c108-a097-42fb-bf1e-9c0c5028e1c2	0	0	2026-11-12 19:49:15.075718	0	t	f	page-form-menu	Formulário de Páginas - Mostrar no Menu
172	91239b01-a66a-4f1a-8fb6-8ad098298955	0	0	2026-11-12 19:49:15.093144	0	t	f	page-form-navigable	Formulário de Páginas - Navegável
173	336a6ff0-e830-4f65-9c43-6588bb489293	0	0	2026-11-12 19:49:15.111894	0	t	f	page-form-menu-title	Formulário de Páginas - Título no Menu
174	fdcb9837-ab95-4106-8868-b6721a410a07	0	0	2026-11-12 19:49:15.128885	0	t	f	page-form-cancel	Formulário de Páginas - Cancelar
175	f4d0b147-7740-446b-ada3-cf41c8c4ad8f	0	0	2026-11-12 19:49:15.142726	0	t	f	page-form-save	Formulário de Páginas - Guardar
176	0a47fa40-6986-4854-99ff-e48dfeb02c69	0	0	2026-11-12 19:49:15.158888	0	t	f	page-form-add	Formulário de Páginas - Adicionar
177	7afc0a65-ee82-49f2-9c14-55149c465866	0	0	2026-11-12 19:49:15.178402	0	t	f	page-form-social-description	Formulário de Páginas - Descrição para Redes Sociais
178	1d960d8c-69b8-4ac2-a90c-7c183b80b811	0	0	2026-11-12 19:49:15.194359	0	t	f	page-form-social-image	Formulário de Páginas - Imagem para partilha do link
179	886c3471-f06e-44db-bc64-b4b8d18f85fc	0	0	2026-11-12 19:49:15.208871	0	t	f	page-form-structure	Formulário de Páginas - Estrutura
180	6f444452-4700-4553-afe6-70ab9f18bf6e	0	0	2026-11-12 19:49:15.231865	0	t	f	page-drawer-new-title	Formulário de Páginas - Nova Página
181	2eeee514-1c90-40a5-98f7-57d571ce0d4c	0	0	2026-11-12 19:49:15.252487	0	t	f	page-drawer-config-title	Formulário de Páginas - Configurações da Página
182	cc169dff-7182-4043-82db-8296a7a00652	0	0	2026-11-12 19:49:15.267784	0	t	f	admin-bar-site-config	Barra de Administrador - Configurações do Site
183	7e2ed56d-0811-424c-bc65-b56d65a79cdb	0	0	2026-11-12 19:49:15.284885	0	t	f	admin-bar-switch-see	Barra de Administrador - Switch - Ver
184	54bdc22a-e6be-418c-b7ef-278ddb49ec00	0	0	2026-11-12 19:49:15.305601	0	t	f	admin-bar-switch-edit	Barra de Administrador - Switch - Editar
185	0cf0bed4-5b1d-49f5-a5fa-4ef503ef3c1d	0	0	2026-11-12 19:49:15.324492	0	t	f	extra-bar-admin-save	Barra Extra de Administrador - Botão - Guardar
186	cd2f6e68-a499-4ecc-9ccc-2ea504671fcc	0	0	2026-11-12 19:49:15.341881	0	t	f	extra-bar-admin-publish	Barra Extra de Administrador - Botão - Publicar
187	62cdf9d3-f760-4df4-b27f-132a86f2894f	0	0	2026-11-12 19:49:15.363575	0	t	f	user-form-active	Formulário de Utilizadores - Activo
188	0deeec16-fbc5-4121-9971-571f84020489	0	0	2026-11-12 19:49:15.38536	0	t	f	user-form-name	Formulário de Utilizadores - Nome
189	5765fb68-58e1-468e-ac4b-e5e523fb773e	0	0	2026-11-12 19:49:15.405837	0	t	f	user-form-username	Formulário de Utilizadores - Utilizador
190	f8ba1570-686c-4e27-9511-42357e574aa3	0	0	2026-11-12 19:49:15.426201	0	t	f	user-form-password	Formulário de Utilizadores - Palavra-passe
191	c2a55741-9e10-4568-b35a-17d1d94161f1	0	0	2026-11-12 19:49:15.449784	0	t	f	user-form-email	Formulário de Utilizadores - E-mail
192	de64a4fd-c309-438f-a2ad-f1a01a758a3c	0	0	2026-11-12 19:49:15.474344	0	t	f	user-form-cancel	Formulário de Utilizadores - Cancelar
193	3a37f86e-4ed5-486d-b4ec-b951164eefaf	0	0	2026-11-12 19:49:15.497247	0	t	f	user-form-save	Formulário de Utilizadores - Guardar
194	7faf345a-8348-44df-8727-d1f359b38a5e	0	0	2026-11-12 19:49:15.515125	0	t	f	user-modal-title-new	Modal de Utilizadores - Título - Novo
195	a39f13d4-a3e8-4ad6-9375-9667b6fe6f8f	0	0	2026-11-12 19:49:15.538217	0	t	f	user-modal-title-edit	Modal de Utilizadores - Título - Editar
196	204b44bc-537e-45e6-a510-c25ed15f29fd	0	0	2026-11-12 19:49:15.557812	0	t	f	user-form-group	Formulário de Utilizadores - Grupo
197	f3dafdf1-0e4c-409a-98fb-aec0a4231aae	0	0	2026-11-12 19:49:15.577322	0	t	f	user-form-validate-message-required	Formulário de Utilizadores - Validação Mensagem - Obrigatório
198	650ba746-8ac2-4486-b4c4-73ba611b10c4	0	0	2026-11-12 19:49:15.592157	0	t	f	user-form-load-groups-failed-message	Formulário de Utilizadores - Carregar Grupos - Falha - Mensagem
199	cac15cb8-b9f0-47a2-adce-7c5cd6596878	0	0	2026-11-12 19:49:15.610648	0	t	f	user-form-load-groups-failed-description	Formulário de Utilizadores - Carregar Grupos - Falha - Descrição
200	eac3f61f-2672-4aa2-bf44-657a66bb1050	0	0	2026-11-12 19:49:15.629258	0	t	f	user-form-save-success-description	Formulário de Utilizadores - Guardar - Sucesso - Descrição
201	70c03cc5-523d-483d-82e3-db9e35a6e5b2	0	0	2026-11-12 19:49:15.647616	0	t	f	user-form-save-success-message	Formulário de Utilizadores - Guardar - Sucesso - Mensagem
202	2c6c6417-bb02-4533-89c1-edb779bc014b	0	0	2026-11-12 19:49:15.666071	0	t	f	user-form-save-failed-message	Formulário de Utilizadores - Guardar - Falha - Mensagem
203	2980c79d-89f6-4a31-aabe-765788b53047	0	0	2026-11-12 19:49:15.680278	0	t	f	user-form-save-failed-description	Formulário de Utilizadores - Guardar - Falha - Descrição
204	69367e06-9a65-4908-849b-9cdcd1e42a2a	0	0	2026-11-12 19:49:15.696034	0	t	f	user-form-edit-success-message	Formulário de Utilizadores - Editar - Sucesso - Mensagem
205	6c0e9206-20eb-4fc9-b4e9-30f5dd022383	0	0	2026-11-12 19:49:15.710364	0	t	f	user-form-edit-success-description	Formulário de Utilizadores - Editar - Sucesso - Descrição
206	f212f926-3c99-4fe7-91fc-bb4acf5d0d95	0	0	2026-11-12 19:49:15.722504	0	t	f	user-form-edit-failed-message	Formulário de Utilizadores - Editar - Falha - Mensagem
207	ea4cddb1-aee0-42b9-bd7d-47eb7c6cec80	0	0	2026-11-12 19:49:15.735951	0	t	f	user-form-edit-failed-description	Formulário de Utilizadores - Editar - Falha - Descrição
208	1089597b-1e53-473a-9b6f-019aa20c577c	0	0	2026-11-12 19:49:15.747483	0	t	f	language-table-active	Tabela de Idioma - Ativo
209	19999ff0-ea70-45dc-9f08-45c4ace29641	0	0	2026-11-12 19:49:15.762562	0	t	f	language-table-description	Tabela de Idioma - Descrição
210	24ec84ca-6c16-4d2a-9de8-d84fa9bf0734	0	0	2026-11-12 19:49:15.776516	0	t	f	language-table-code	Tabela de Idioma - Código
211	af965b06-e729-4228-ab7e-cecd43abda9d	0	0	2026-11-12 19:49:15.791345	0	t	f	language-table-locale	Tabela de Idioma - Localização
213	0d7d2f4d-2cdc-49f6-9b7c-62bbb5008ed1	0	0	2026-11-12 19:49:15.826811	0	t	f	language-table-actions	Tabela de Idioma - Ações
214	9441c47c-ef63-472d-8b6c-d723141ec762	0	0	2026-11-12 19:49:15.848809	0	t	f	language-page-title	Página de Idioma - Título
215	58eae766-a1e9-4976-b5d0-830707eddcab	0	0	2026-11-12 19:49:15.867937	0	t	f	language-page-new	Página de Idioma - Novo
216	4999cd5c-e2c3-41ee-bd39-cfb26bf0932e	0	0	2026-11-12 19:49:15.888807	0	t	f	language-load-failed-message	Página de Idioma - Falha no Carregamento - Mensagem
217	abd3c711-4b0f-4ffb-a43c-a936bf2a5500	0	0	2026-11-12 19:49:15.906548	0	t	f	member-form-user	Formulário de Membros - Utilizador
218	742718d1-b1ef-4061-8020-7e6f93517546	0	0	2026-11-12 19:49:15.926842	0	t	f	language-load-failed-description	Página de Idioma - Falha no Carregamento - Descrição
219	b7032ed4-515e-4794-91ef-233002dc7dc4	0	0	2026-11-12 19:49:15.939758	0	t	f	language-table-active-failed-message	Tabela de Idioma - Activar - Falha - Mensagem
220	0e16b5e4-777f-4c53-a55e-157d5ec99fd8	0	0	2026-11-12 19:49:15.956203	0	t	f	language-table-inactive-failed-message	Tabela de Idioma - Desactivar - Falha - Mensagem
221	f98114e4-46b5-43ec-a056-88b6a373043f	0	0	2026-11-12 19:49:15.973784	0	t	f	language-table-default-success-message	Tabela de Idioma - Padrão - Sucesso - Mensagem
222	e5295fc7-4f85-4e61-8516-524f6245722a	0	0	2026-11-12 19:49:15.991486	0	t	f	language-form-active	Formulário de Idioma - Activo
223	a8487bbe-cdc8-4fc7-bcb0-41848b46bc8c	0	0	2026-11-12 19:49:16.00735	0	t	f	language-table-default-failed-message	Tabela de Idioma - Padrão - Falha - Mensagem
224	135dd3e4-331f-48f1-821b-1ca4a21a3257	0	0	2026-11-12 19:49:16.024217	0	t	f	language-table-active-success-message	Tabela de Idioma - Activar - Sucesso - Mensagem
225	71ba2954-01b1-4850-a22e-75ffc4675110	0	0	2026-11-12 19:49:16.042724	0	t	f	language-form-default	Formulário de Idioma - Padrão
226	43a7dd91-e95f-46ae-b293-f6946529797f	0	0	2026-11-12 19:49:16.060274	0	t	f	language-form-description	Formulário de Idioma - Descrição
227	1b5370e7-35f4-4203-848f-596235a790cb	0	0	2026-11-12 19:49:16.074093	0	t	f	language-form-code	Formulário de Idioma - Código
228	7c646556-7fa2-439f-a200-5e3686f0e085	0	0	2026-11-12 19:49:16.09108	0	t	f	language-form-locale	Formulário de Idioma - Localidade
229	9bc40e20-c585-4da5-bd86-a77e37133df5	0	0	2026-11-12 19:49:16.109236	0	t	f	language-form-save	Formulário de Idioma - Salvar
230	8916ad4b-8610-4e6a-9479-548ed028d255	0	0	2026-11-12 19:49:16.123486	0	t	f	language-form-cancel	Formulário de Idioma - Cancelar
231	8a3f27bb-e54f-414b-8c51-f5dbf5fbe2e3	0	0	2026-11-12 19:49:16.137294	0	t	f	language-form-validate-message-required	Formulário de Idioma - Validação Mensagem - Obrigarório
232	47d34694-353e-46cb-89ab-9bb9fd4326ed	0	0	2026-11-12 19:49:16.152661	0	t	f	language-form-save-success-message	Formulário de Idioma - Guardar - Sucesso - Mensagem
233	aac3fdcc-7140-4f67-86fe-19135da4013c	0	0	2026-11-12 19:49:16.168331	0	t	f	language-form-save-failed-message	Formulário de Idioma - Guardar - falha - Mensagem
234	c28388dc-a19a-4430-ae23-d6db2258ad4d	0	0	2026-11-12 19:49:16.185599	0	t	f	configuration-page-load-failed-message	Página de Configuração - Falha no Carregamento - Mensagem
235	7bbfce83-2661-4360-b294-453953b91abd	0	0	2026-11-12 19:49:16.20548	0	t	f	language-modal-new-title	Modal de Idioma - Novo - Título
236	3de00b94-0c1a-4742-8e78-b35ad7b23b45	0	0	2026-11-12 19:49:16.221096	0	t	f	language-modal-edit-title	Modal de Idioma - Editar - Título
237	2097e99b-c1b4-42c6-8b8a-9fcd2e304a32	0	0	2026-11-12 19:49:16.237685	0	t	f	language-form-edit-success-message	Formulário de Idioma - Editar - Sucesso - Mensagem
238	36a6dfaf-b246-4be3-801c-4eef3514fcf0	0	0	2026-11-12 19:49:16.254342	0	t	f	language-form-edit-failed-message	Formulário de Idioma - Editar - Falha - Mensagem
239	5fd54121-3338-4a7e-947f-54a9eddac87e	0	0	2026-11-12 19:49:16.269939	0	t	f	configuration-table-language	Tabela de Configuração - Idioma
240	423445fd-e1da-49f7-bd8a-4fe1e6075d1f	0	0	2026-11-12 19:49:16.285109	0	t	f	configuration-table-parameter	Tabela de Configuração - Parâmetro
241	5493a821-70b1-4e3f-b656-5b59f1778853	0	0	2026-11-12 19:49:16.300309	0	t	f	configuration-table-value	Tabela de Configuração - Valor
242	830edd57-0318-40f2-b016-87e755e9e29b	0	0	2026-11-12 19:49:16.315623	0	t	f	configuration-table-actions	Tabela de Configuração - Ações
243	53acceb0-1a0b-4554-949a-3d59dc121f5d	0	0	2026-11-12 19:49:16.332663	0	t	f	configuration-page-title	Página de Configuração - Título
244	a73528a8-5c4c-46d5-bff6-55df42332125	0	0	2026-11-12 19:49:16.353441	0	t	f	configuration-page-new	Página de Configuração - Nova
245	46092aaf-4897-4cf2-911d-fb06ff2af921	0	0	2026-11-12 19:49:16.370079	0	t	f	configuration-form-parameter_code	Formulário de Configuração - Paramêtro
246	90a1a0ca-4590-43ce-8c92-dfac9b63e683	0	0	2026-11-12 19:49:16.3863	0	t	f	configuration-form-language_code	Formulário de Configuração - Idioma
247	593020a1-626f-4530-986a-7bb14a61b15d	0	0	2026-11-12 19:49:16.404347	0	t	f	configuration-form-value	Formulário de Configuração - Valor
248	448ddc3e-62fa-42a2-b6ce-f01aabf4ef77	0	0	2026-11-12 19:49:16.422604	0	t	f	configuration-form-save	Formulário de Configuração - Salvar
249	a4083d2d-4899-419a-9341-42fee39cc765	0	0	2026-11-12 19:49:16.441996	0	t	f	configuration-form-cancel	Formulário de Configuração - Cancelar
250	77605255-4ac8-4400-9371-1a5e59404bee	0	0	2026-11-12 19:49:16.461549	0	t	f	configuration-form-validate-message-required	Formulário de Configuração - Validação Mensagem - Obrigarório
251	eddfa972-32c8-445f-bb7d-1d555fe5b4ff	0	0	2026-11-12 19:49:16.482817	0	t	f	configuration-modal-edit-success-message	Formulário de Configuração - Editar - Sucesso - Mensagem
252	68c68489-6603-4c30-8d7b-85422b6c4dd0	0	0	2026-11-12 19:49:16.504645	0	t	f	configuration-form-edit-failed-message	Formulário de Configuração - Editar - Falha - Mensagem
253	87b56caa-b055-435e-9cf1-6d3bfc605719	0	0	2026-11-12 19:49:16.524533	0	t	f	configuration-modal-new-title	Modal de Configuração - Nova - Título
254	5d436742-18bf-4ee9-8d40-0c727b5e1e49	0	0	2026-11-12 19:49:16.539642	0	t	f	configuration-modal-edit-title	Modal de Configuração - Editar - Título
255	cf9d6a57-b31c-4673-8dbe-1eaa8ba22011	0	0	2026-11-12 19:49:16.556115	0	t	f	configuration-form-new-success-message	Formulário de Configuração - Nova - Sucesso - Mensagem
256	175a2b74-7e9b-45e6-a95c-bbfc039895e5	0	0	2026-11-12 19:49:16.573462	0	t	f	configuration-form-new-failed-message	Formulário de Configuração - Nova - Falha - Mensagem
257	402a690a-d0d6-4d1d-bb52-dd97af58349a	0	0	2026-11-12 19:49:16.591836	0	t	f	translation-table-language	Tabela de Tradução - Idioma
258	a1b52138-3b67-439f-9228-5062189903d5	0	0	2026-11-12 19:49:16.605411	0	t	f	translation-table-entry	Tabela de Tradução - Chave
259	9cbda42e-28b7-44a5-893c-d819b6f5a89c	0	0	2026-11-12 19:49:16.623523	0	t	f	translation-table-value	Tabela de Tradução - Valor
260	b35a25a5-3efe-4dd2-b337-c958b1be2c24	0	0	2026-11-12 19:49:16.639207	0	t	f	translation-table-actions	Tabela de Tradução - Ações
261	40fbbeed-393e-4ee9-9178-12b3eac13af8	0	0	2026-11-12 19:49:16.655321	0	t	f	translation-page-title	Página de Tradução - Título
262	aa18e013-5806-4704-8e0e-73a9444e26fc	0	0	2026-11-12 19:49:16.670764	0	t	f	translation-page-new	Página de Tradução - Nova
263	c9a40e9a-bdb8-454c-b5f9-81c182fedf64	0	0	2026-11-12 19:49:16.684206	0	t	f	translation-load-failed-message	Página de Tradução - Falha no Carregamento - Mensagem
264	28b78dd0-58a9-44a1-aa61-fbc128974156	0	0	2026-11-12 19:49:16.701783	0	t	f	translation-form-value	Formulário de Tradução - Valor
265	a910f0ba-a452-4646-8aca-03ea2f4cffe3	0	0	2026-11-12 19:49:16.718718	0	t	f	translation-form-save	Formulário de Tradução - Salvar
266	4d337149-f744-4301-8a42-4025c4f7528a	0	0	2026-11-12 19:49:16.731219	0	t	f	translation-form-cancel	Formulário de Tradução - Cancelar
267	8d717a42-63a7-47f4-b0e6-364c5f1b1c7a	0	0	2026-11-12 19:49:16.746548	0	t	f	translation-form-validate-message-required	Formulário de Tradução - Validação Mensagem - Obrigarório
268	391d9bc8-312b-46b3-8700-4f169560da23	0	0	2026-11-12 19:49:16.762941	0	t	f	translation-form-new-success-message	Formulário de Tradução - Nova - Sucesso - Mensagem
269	c98a1856-eda5-47fd-aeae-3d6b0feaab56	0	0	2026-11-12 19:49:16.774907	0	t	f	translation-form-new-failed-message	Formulário de Tradução - Nova - falha - Mensagem
270	0496ed82-7447-42f8-b3f7-69cc39020553	0	0	2026-11-12 19:49:16.789713	0	t	f	translation-form-edit-success-message	Formulário de Tradução - Editar - Sucesso - Mensagem
271	33834852-597e-421a-bdf6-c17619c41622	0	0	2026-11-12 19:49:16.80452	0	t	f	translation-form-edit-failed-message	Formulário de Tradução - Editar - falha - Mensagem
272	3a5820d8-b9f9-4a58-8577-345e7a0973f2	0	0	2026-11-12 19:49:16.822725	0	t	f	translation-modal-new-title	Modal de Tradução - Nova - Título
273	4eb1851b-58ca-44d4-ae75-d205ba3b424b	0	0	2026-11-12 19:49:16.840272	0	t	f	translation-modal-edit-title	Modal de Tradução - Editar - Título
274	f759c970-119f-4915-a10b-a754cd20a353	0	0	2026-11-12 19:49:16.859245	0	t	f	translation-form-language	Formulário de Tradução - Idioma
275	3877cb25-ea48-4cd2-a865-37c647f9cbf6	0	0	2026-11-12 19:49:16.878345	0	t	f	translation-form-entry	Formulário de Tradução - Chave
276	9f5477f2-28eb-4e82-9ba4-9974f1c3418c	0	0	2026-11-12 19:49:16.896429	0	t	f	organization-page-title	Página de Organizações - Título
277	748da9ef-a657-407e-92a7-0a16229b7232	0	0	2026-11-12 19:49:16.918474	0	t	f	organization-page-new	Página de Organizações - Nova
278	125d55aa-c207-44a4-be25-9ae51f923e86	0	0	2026-11-12 19:49:16.936288	0	t	f	side-menu-options-organizations	Menu Lateral - Opções - Organizações
279	8e0d5702-5ea2-4ada-a186-204d3bcd5e8e	0	0	2026-11-12 19:49:16.95118	0	t	f	organization-table-active	Página de Organizações - Tabela - Ativo
280	09b66002-7950-4c96-bb50-876ed814b3f6	0	0	2026-11-12 19:49:16.966264	0	t	f	organization-table-actions	Página de Organizações - Tabela - Ações
281	136253f7-05df-44d2-a063-c98809a8b5cc	0	0	2026-11-12 19:49:16.983011	0	t	f	organization-table-parent	Página de Organizações - Tabela - Pai
282	59024300-b55d-4665-b302-8cf0dfbb7c02	0	0	2026-11-12 19:49:17.002478	0	t	f	organization-table-code	Página de Organizações - Tabela - Código
283	82e4ead0-1146-4716-bcdb-d0db44c2d4a3	0	0	2026-11-12 19:49:17.018619	0	t	f	organization-table-name	Página de Organizações - Tabela - Nome
284	95c955f4-81e2-415c-b1a6-71f387c31b3f	0	0	2026-11-12 19:49:17.035714	0	t	f	organization-form-edit-success-message	Formulário de Organizações - Edição - Sucesso - Mensagem
285	1c0b5b13-6710-4f25-ae7f-e73dfd7f9062	0	0	2026-11-12 19:49:17.053285	0	t	f	organization-form-edit-failed-message	Formulário de Organizações - Edição - Falha - Mensagem
286	cb9111a2-eb58-4518-a425-b987042a1564	0	0	2026-11-12 19:49:17.072801	0	t	f	organization-form-save-success-message	Formulário de Organizações - Registar - Sucesso - Mensagem
287	705d5773-59fc-4cce-98d9-6d2f9d31885e	0	0	2026-11-12 19:49:17.092622	0	t	f	organization-form-save-failed-message	Formulário de Organizações - Registar - Falha - Mensagem
288	52b890b9-6907-4a10-91e1-bb73bde6ec3c	0	0	2026-11-12 19:49:17.111273	0	t	f	organization-modal-new-title	Modal de Organizações - Nova - Título
289	d009f0e9-dcfe-43d5-afbd-4ee243d1e6c1	0	0	2026-11-12 19:49:17.130605	0	t	f	organization-modal-edit-title	Modal de Organizações - Edição - Título
290	791a07c5-f1e2-4ace-8467-f47010d90d4c	0	0	2026-11-12 19:49:17.156231	0	t	f	organization-form-code	Formulário de Organizações - Código
291	886c03c0-327e-49be-9e67-01f26e12397f	0	0	2026-11-12 19:49:17.179017	0	t	f	organization-form-parent	Formulário de Organizações - Pai
292	9e16bf01-7c52-4f2e-8988-79effcec8026	0	0	2026-11-12 19:49:17.199091	0	t	f	organization-form-name	Formulário de Organizações - Nome
293	07db142b-fb6b-423a-b3ba-798f040b4e03	0	0	2026-11-12 19:49:17.218793	0	t	f	organization-form-validate-message-required	Formulário de Organizações - Validação - Obrigatório
294	12f09ff2-6e0a-42c8-9557-1b26473e6e59	0	0	2026-11-12 19:49:17.236743	0	t	f	organization-form-cancel	Formulário de Organizações - Cancelar
295	304b4775-7c88-477b-a3e9-763b1e8e67fa	0	0	2026-11-12 19:49:17.257137	0	t	f	organization-form-save	Formulário de Organizações - Salvar
296	888ba0d7-e076-4e65-8aec-a7238d528d79	0	0	2026-11-12 19:49:17.277194	0	t	f	organization-form-active	Formulário de Organizações - Activo
297	aa6d53ed-05d1-4882-a11c-47ac91973e3d	0	0	2026-11-12 19:49:17.300629	0	t	f	organization-table-inactive-success-message	Tabela de Organizações - Inativo - Sucesso - Mensagem
298	1fc54c9f-9df3-4f7f-bdaa-89ede681e789	0	0	2026-11-12 19:49:17.322309	0	t	f	organization-table-active-success-message	Tabela de Organizações - Ativo - Sucesso - Mensagem
299	f67ca465-d026-40c7-8af0-33b6161a4a4b	0	0	2026-11-12 19:49:17.341583	0	t	f	organization-table-active-failed-message	Tabela de Organizações - Ativo - Falha - Mensagem
300	e0d784bc-8283-4fb4-aae2-d74117c908f4	0	0	2026-11-12 19:49:17.359174	0	t	f	organization-table-inactive-failed-message	Tabela de Organizações - Inativo - Falha - Mensagem
301	65048a18-f9de-42a9-9e9d-94b31f5a0b0b	0	0	2026-11-12 19:49:17.376837	0	t	f	side-menu-options-members	Menu Lateral - Opções - Membros
302	b3d5d524-15af-493f-a11e-727df00fd4fd	0	0	2026-11-12 19:49:17.394005	0	t	f	member-page-title	Página de Membros - Título
303	8209f931-d4ee-4fd1-b7c0-b3c286b54bd4	0	0	2026-11-12 19:49:17.413034	0	t	f	member-page-new	Página de Membros - Nova
304	0227f944-4457-420c-a573-125b908a5952	0	0	2026-11-12 19:49:17.431978	0	t	f	member-table-inactive-success-message	Tabela de Membros - Desactivo - Sucesso
305	d9a81108-c5b6-4695-9a3a-79c28fdcf8b3	0	0	2026-11-12 19:49:17.449219	0	t	f	member-table-active-success-message	Tabela de Membros - Activo - Sucesso
306	d2f6a57b-a310-4035-8534-04d0aa1b4c6d	0	0	2026-11-12 19:49:17.46796	0	t	f	member-table-inactive-failed-message	Tabela de Membros - Desactivo - Falha
307	9a173070-390c-4ffa-869a-dfdbf0a7e325	0	0	2026-11-12 19:49:17.491064	0	t	f	member-table-active-failed-message	Tabela de Membros - Activo - Falha
308	3a226649-cbad-414d-9d78-56b395d422b8	0	0	2026-11-12 19:49:17.511986	0	t	f	member-table-load-failed	Tabela de Membros - Carregar - Falha
309	2bfa0550-0c45-45f1-943f-fd65640ba018	0	0	2026-11-12 19:49:17.530598	0	t	f	member-table-active	Tabela de Membros - Activo
310	abe67bcd-0c27-42cb-a2f7-c4fe64dba1f8	0	0	2026-11-12 19:49:17.54674	0	t	f	member-table-user	Tabela de Membros - Utilizador
311	9066ed56-778f-41a6-8ef8-57971b508508	0	0	2026-11-12 19:49:17.562718	0	t	f	member-table-organization	Tabela de Membros - Organização
312	f0a58c1f-1a0d-449d-b7bf-a50f9a1acdb0	0	0	2026-11-12 19:49:17.578998	0	t	f	member-table-group	Tabela de Membros - Grupo
313	76f495d3-6cd3-4577-8fa9-ba43ba4bd81c	0	0	2026-11-12 19:49:17.597072	0	t	f	member-table-actions	Tabela de Membros - Ações
314	71f61d7c-0ee5-4381-8cd8-27c36dc3c33c	0	0	2026-11-12 19:49:17.614718	0	t	f	member-form-edit-failed-message	Formulário de Membros - Editar - Falha
315	d365088c-7315-4f1a-8fca-ce5b208ac10f	0	0	2026-11-12 19:49:17.632151	0	t	f	member-form-save-success-message	Formulário de Membros - Registar - Sucesso
316	350ab06f-d9c0-4870-ad92-816700442733	0	0	2026-11-12 19:49:17.652543	0	t	f	member-form-save-failed-message	Formulário de Membros - Registar - Falha
317	cd3a71cb-d46b-4e3c-8fa6-782183bf1047	0	0	2026-11-12 19:49:17.674574	0	t	f	member-form-edit-success-message	Formulário de Membros - Editar - Sucesso
318	8dc6a2d2-6917-463d-8c4c-9d4392283c33	0	0	2026-11-12 19:49:17.694615	0	t	f	member-modal-new-title	Formulário de Membros - Título - Novo
319	c8baa7ee-9475-4c80-9c84-d60b26522ffe	0	0	2026-11-12 19:49:17.713262	0	t	f	member-modal-edit-title	Formulário de Membros - Título - Editar
320	1f8a0bca-6eeb-4289-af0e-0eafe8d74d3f	0	0	2026-11-12 19:49:17.733313	0	t	f	member-form-cancel	Formulário de Membros - Cancelar
321	c3839a26-a4f6-4349-909d-78645661e3ab	0	0	2026-11-12 19:49:17.754506	0	t	f	member-form-save	Formulário de Membros - Guardar
322	b1d19dff-3d19-44e1-bcb7-5a23f3f0eaa9	0	0	2026-11-12 19:49:17.770848	0	t	f	member-form-close	Formulário de Membros - Fechar
323	7453deef-535b-4537-93ff-c517dfb4696f	0	0	2026-11-12 19:49:17.791442	0	t	f	member-form-active	Formulário de Membros - Activo
324	02472161-92c4-4d9e-b802-edd52eddc744	0	0	2026-11-12 19:49:17.818217	0	t	f	member-form-validate-message-required	Formulário de Membros - Obrigatório - Mensagem
325	0cc13f0f-280f-4790-86b2-f64e943ab9bc	0	0	2026-11-12 19:49:17.839821	0	t	f	member-form-organization	Formulário de Membros - Organização
326	c3eda478-ea94-4376-a2b4-9e9a1681f309	0	0	2026-11-12 19:49:17.858746	0	t	f	sortable-slider-item-notification-title-success	Editor - Item Arrastável - Notificação - Sucesso ao salvar título
327	2885a2e0-ac23-4002-a625-dbbdfc3fe281	0	0	2026-11-12 19:49:17.878325	0	t	f	member-form-group	Formulário de Membros - Grupo
328	d715bffd-9f6d-40a4-83cd-e89cd6d8c443	0	0	2026-11-12 19:49:17.899414	0	t	f	sortable-slider-item-notification-content-success	Editor - Item Arrastável - Notificação - Sucesso ao salvar conteúdo
329	a14404a3-4752-4cfd-b6f7-f8a078f748f2	0	0	2026-11-12 19:49:17.920287	0	t	f	recovery-form-confirm-password	Formulário de Recuperação de Acesso - Confirmar Palavra-passe
330	090ad0da-732a-48ee-92b5-45150e500d2c	0	0	2026-11-12 19:49:17.939384	0	t	f	member-form-already-exists-validation-message	Formulário de Membros - Validação - Já existente - Mensagem
331	617577cc-29e6-4735-b449-7d96ab869cb3	0	0	2026-11-12 19:49:17.959039	0	t	f	organization-form-already-exists-message	Formulário de Organizações - Validação - Já existente - Mensagem
332	d7aed264-c531-4b34-a368-07bef7943613	0	0	2026-11-12 19:49:17.978746	0	t	f	member-form-validation-hierarchy-breakdown	Formulário de Membros - Validação - Quebra de Hierarquia
333	ce58038a-80b2-42b3-b90c-d4387790ce0e	0	0	2026-11-12 19:49:17.997068	0	t	f	configuration-table-parameter-type	Página de Configuração - Coluna de tipo
334	ef709b5f-e9b8-4bdd-809c-7dad02bec511	0	0	2026-11-12 19:49:18.015095	0	t	f	configuration-table-value-img	Página de Configuração - Coluna de imagem
335	64b4a7b2-4611-40e4-b270-7bd5aa99f92d	0	0	2026-11-12 19:49:18.036343	0	t	f	page-clone-notification-load-languages-fail	Páginas - Clonar - Notificação - Falha ao carregar idiomas
336	fb29964f-aa81-4ba8-a9fc-034458730866	0	0	2026-11-12 19:49:18.055556	0	t	f	page-clone-notification-load-versions-fail	Páginas - Clonar - Notificação - Falha ao carregar versões
337	40185450-2f0e-4396-af0c-ec5ad6db9767	0	0	2026-11-12 19:49:18.077498	0	t	f	page-clone-notification-clone-success	Páginas - Clonar - Notificação - Sucesso ao clonar
338	3af32e4f-ed4b-43e6-9dc9-d7b720cb7f10	0	0	2026-11-12 19:49:18.099556	0	t	f	page-clone-notification-clone-fail	Páginas - Clonar - Notificação - Falha ao clonar
339	d6b96618-d58d-49ea-948f-638a20e0e702	0	0	2026-11-12 19:49:18.122129	0	t	f	page-drawer-clone-title	Páginas - Clonar - Drawer - Título
340	09dee2ce-c4d0-4a92-a856-ac0910f018e2	0	0	2026-11-12 19:49:18.141275	0	t	f	page-form-clone	Páginas - Clonar - Formulário - Botão Clonar
341	ee43fc4d-f967-471f-8b13-3cfd13d3767e	0	0	2026-11-12 19:49:18.164631	0	t	f	page-clone-validation-title	Páginas - Clonar - Validação - Título
342	a89f64fd-f7ea-4086-bbc7-cd34a1b63fb1	0	0	2026-11-12 19:49:18.18465	0	t	f	page-clone-validation-link	Páginas - Clonar - Validação - Link
343	0146a4db-6a99-4893-b71f-ad4cd1e0a029	0	0	2026-11-12 19:49:18.203437	0	t	f	page-form-language	Páginas - Formulário - Campo - Idioma
344	4cd59f4a-782c-4f9a-b7de-8b27142b3d66	0	0	2026-11-12 19:49:18.222096	0	t	f	page-form-language-tooltip	Páginas - Formulário - Campo - Idioma - Dica
345	f29b40c1-0390-43ee-b85d-b1e417f483ca	0	0	2026-11-12 19:49:18.241652	0	t	f	page-form-language-placeholder	Páginas - Formulário - Campo - Idioma - Placeholder
346	6a834eb9-fe32-4b9b-92e3-de7d7563f506	0	0	2026-11-12 19:49:18.260772	0	t	f	page-form-version	Páginas - Formulário - Campo - Versão
347	1a54e24e-0563-4829-9207-4b6915d58097	0	0	2026-11-12 19:49:18.283247	0	t	f	page-form-version-tooltip	Páginas - Formulário - Campo - Versão - Dica
348	398fa666-bb32-4946-bba7-4f403df73920	0	0	2026-11-12 19:49:18.303657	0	t	f	page-form-version-placeholder	Páginas - Formulário - Campo - Versão - Placeholder
349	b5cfcbad-58b4-4b81-9018-6f3976909123	0	0	2026-11-12 19:49:18.323215	0	t	f	page-form-published	Páginas - Formulário - Campo - Publicada
350	309008c5-f24f-4336-977d-04d88127c434	0	0	2026-11-12 19:49:18.340713	0	t	f	page-clone-tag-current	Páginas - Clonar - Tag - Atual
351	759ee362-708e-4031-89b7-464e0a6c7e4e	0	0	2026-11-12 19:49:18.362633	0	t	f	page-clone-tag-published	Páginas - Clonar - Tag - Publicada
352	13ab9d06-d297-4e48-b4a5-ea68c757c4b6	0	0	2026-11-12 19:49:18.381487	0	t	f	page-form-validate-message-required	Páginas - Formulário - Mensagem Validação - Obrigatório
353	94c417c9-c5ff-4bd2-9977-e28db2db105e	0	0	2026-11-12 19:49:18.400368	0	t	f	page-form-upload	Páginas - Formulário - Botão Upload
354	fa1be165-c478-4cfa-a9a3-fe25029af7a4	0	0	2026-11-12 19:49:18.417097	0	t	f	page-configuration-notification-create-success	Páginas - Configuração - Notificação - Sucesso ao criar
355	6f82a91b-e4f4-4346-b65b-4c49d5b39cba	0	0	2026-11-12 19:49:18.437802	0	t	f	page-configuration-notification-update-success	Páginas - Configuração - Notificação - Sucesso ao atualizar
356	91bce98e-f217-4f81-8fc2-99213fedfd97	0	0	2026-11-12 19:49:18.460445	0	t	f	page-configuration-notification-create-fail	Páginas - Configuração - Notificação - Falha ao criar
357	d8eabfbc-1148-484c-832a-98ae5b87b8ee	0	0	2026-11-12 19:49:18.480576	0	t	f	page-configuration-notification-update-fail	Páginas - Configuração - Notificação - Falha ao atualizar
358	9a28974a-e3bc-4bc4-9297-cdab2df52799	0	0	2026-11-12 19:49:18.49892	0	t	f	page-configuration-notification-structure-order-success	Páginas - Configuração - Notificação - Sucesso ao salvar ordem das estruturas
359	d07102de-1352-462c-97c2-74d35d663679	0	0	2026-11-12 19:49:18.521205	0	t	f	page-configuration-notification-structure-order-fail	Páginas - Configuração - Notificação - Falha ao salvar ordem das estruturas
360	ac176117-9b7f-48e2-a8a8-5059e455a736	0	0	2026-11-12 19:49:18.546661	0	t	f	page-configuration-validation-title	Páginas - Configuração - Validação - Título
361	21b5e453-52ec-4c47-9070-76a3a624f424	0	0	2026-11-12 19:49:18.564733	0	t	f	page-configuration-validation-template	Páginas - Configuração - Validação - Template
362	1f20e4cd-ce06-462a-b84e-a9d94e5f2cae	0	0	2026-11-12 19:49:18.586506	0	t	f	page-configuration-validation-link	Páginas - Configuração - Validação - Link
363	4b9e35cd-354f-45ce-bcd6-b0bc71346ebe	0	0	2026-11-12 19:49:18.60669	0	t	f	page-configuration-tooltip-link-root	Páginas - Configuração - Dica - Link raiz não pode ser alterado
364	b1f50276-c8f6-4aca-be67-95ad7e7301d0	0	0	2026-11-12 19:49:18.624947	0	t	f	page-configuration-tooltip-parent	Páginas - Configuração - Dica - Selecionar página parente
365	014a4b5b-73a2-43b6-9f9a-96cc0d68861a	0	0	2026-11-12 19:49:18.64257	0	t	f	page-configuration-placeholder-parent	Páginas - Configuração - Placeholder - Selecionar página pai
366	b9e11f18-13ea-48dc-81c9-32995c1ce0c2	0	0	2026-11-12 19:49:18.664548	0	t	f	page-versions-drawer-title	Páginas - Versões - Drawer - Título
367	fd85301b-a17f-445c-b639-03d63e07a909	0	0	2026-11-12 19:49:18.681062	0	t	f	page-versions-tag-current	Páginas - Versões - Tag - Atual
368	f09cc95e-7a33-4b2a-a531-ece1e7e93d88	0	0	2026-11-12 19:49:18.698172	0	t	f	page-versions-tag-published	Páginas - Versões - Tag - Publicada
369	716f122c-6477-46b4-91e7-0ff4204ce6cd	0	0	2026-11-12 19:49:18.720318	0	t	f	page-versions-popconfirm-delete-description	Páginas - Versões - Popconfirm - Descrição Remover
370	a25eaa97-56c4-457c-b59f-c6b14318156b	0	0	2026-11-12 19:49:18.746776	0	t	f	page-versions-popconfirm-ok	Páginas - Versões - Popconfirm - Botão Sim
371	dfde66d4-0dc6-4e82-a0ff-98251f75c9c6	0	0	2026-11-12 19:49:18.770246	0	t	f	page-versions-popconfirm-cancel	Páginas - Versões - Popconfirm - Botão Não
372	96c139f8-708f-4f9b-9823-155c180c114d	0	0	2026-11-12 19:49:18.788883	0	t	f	page-versions-load-more-button	Páginas - Versões - Botão - Carregar Mais
373	7c419a17-3613-4a49-b9e8-b148b3d865ba	0	0	2026-11-12 19:49:18.809503	0	t	f	admin-bar-clone-page	Barra de Administrador - Botão - Clonar Página
374	0be83435-5509-451e-bc85-0d206644dd03	0	0	2026-11-12 19:49:18.830064	0	t	f	sortable-slider-item-field-title	Editor - Item Arrastável - Campo - Título
375	f15c9f9c-0ceb-4763-a625-297b718220e2	0	0	2026-11-12 19:49:18.852465	0	t	f	sortable-slider-item-button-edit-title	Editor - Item Arrastável - Botão - Editar Título
376	5a6c6375-db31-4ab5-8778-57a7565ed9f8	0	0	2026-11-12 19:49:18.877796	0	t	f	sortable-slider-item-field-content	Editor - Item Arrastável - Campo - Conteúdo
377	8ff7825c-17c9-4c9b-bc82-80f2e09a3d76	0	0	2026-11-12 19:49:18.896081	0	t	f	sortable-slider-item-button-edit-content	Editor - Item Arrastável - Botão - Editar Conteúdo
378	8c44376f-41fa-498c-b005-ecf9cc9dccd8	0	0	2026-11-12 19:49:18.916497	0	t	f	sortable-slider-item-mode-label	Editor - Item Arrastável - Rótulo - Modo
379	d212180b-5dff-4cf7-930e-e0851a1d0243	0	0	2026-11-12 19:49:18.936132	0	t	f	sortable-slider-item-mode-code	Editor - Item Arrastável - Modo - Código
380	ec0cf3ff-5a9a-47c5-a823-e4e9cf920516	0	0	2026-11-12 19:49:18.952896	0	t	f	sortable-slider-item-mode-visual	Editor - Item Arrastável - Modo - Visual
381	9937fde1-d920-4be3-acd2-aa7ed303f195	0	0	2026-11-12 19:49:18.972723	0	t	f	sortable-slider-item-field-actions	Editor - Item Arrastável - Campo - Ações
382	15b2f6fc-0d44-4e44-816b-a974278697e7	0	0	2026-11-12 19:49:18.992782	0	t	f	sortable-slider-item-placeholder-add	Editor - Item Arrastável - Placeholder - Adicionar
383	30073674-6f4f-4e86-983c-19968ba8d897	0	0	2026-11-12 19:49:19.017914	0	t	f	sortable-slider-item-field-section	Editor - Item Arrastável - Campo - Secção
384	ef25042f-5581-433d-ad80-e256e49866e6	0	0	2026-11-12 19:49:19.036958	0	t	f	sortable-slider-item-field-uid	Editor - Item Arrastável - Campo - UID
385	631c447f-3bb2-4105-b53b-944e62c45265	0	0	2026-11-12 19:49:19.055285	0	t	f	sortable-slider-item-modal-title-edit-title	Editor - Item Arrastável - Modal - Título Editar Título
386	3d0cba3c-251b-4cf8-b217-0c3e519ba6de	0	0	2026-11-12 19:49:19.071698	0	t	f	sortable-slider-item-invert-background	Editor - Item Arrastável - Switch - Inverter cor de fundo
387	82ea9ef9-ae13-4568-aa1a-7027f5b5d0ab	0	0	2026-11-12 19:49:19.088586	0	t	f	sortable-slider-item-modal-save	Editor - Item Arrastável - Modal - Botão Salvar
388	8ffef4a3-13eb-4f85-82fa-0237edcee5a5	0	0	2026-11-12 19:49:19.105524	0	t	f	sortable-slider-item-modal-cancel	Editor - Item Arrastável - Modal - Botão Cancelar
389	d1165825-9e43-4e84-9737-b7b653e8b9b9	0	0	2026-11-12 19:49:19.122891	0	t	f	sortable-slider-item-modal-title-edit-content	Editor - Item Arrastável - Modal - Título Editar Conteúdo
390	ed7afe2f-0653-4e40-a8b7-7db5b04353ce	0	0	2026-11-12 19:49:19.142473	0	t	f	sortable-list-item-notification-title-success	Editor - Item Arrastável (Lista) - Notificação - Sucesso ao salvar título
391	2e9b6509-7673-4bfc-8901-2fdfb77ea52a	0	0	2026-11-12 19:49:19.159498	0	t	f	sortable-list-item-notification-content-success	Editor - Item Arrastável (Lista) - Notificação - Sucesso ao salvar conteúdo
392	69382728-f979-4ca8-9a87-d717e91651a0	0	0	2026-11-12 19:49:19.174955	0	t	f	sortable-list-item-field-title	Editor - Item Arrastável (Lista) - Campo - Título
393	cb149679-2687-444d-b488-336c5b792d92	0	0	2026-11-12 19:49:19.193245	0	t	f	sortable-list-item-button-edit-title	Editor - Item Arrastável (Lista) - Botão - Editar Título
394	decd32da-cc5e-43d9-8b66-e4a99bbeea5d	0	0	2026-11-12 19:49:19.211173	0	t	f	sortable-list-item-field-content	Editor - Item Arrastável (Lista) - Campo - Conteúdo
395	bca0b770-fe78-47bd-a6c3-f964a6ace87b	0	0	2026-11-12 19:49:19.231478	0	t	f	sortable-list-item-button-edit-content	Editor - Item Arrastável (Lista) - Botão - Editar Conteúdo
396	f9b93032-c51d-46d2-8a72-e750dd8798e9	0	0	2026-11-12 19:49:19.252288	0	t	f	sortable-list-item-mode-label	Editor - Item Arrastável (Lista) - Rótulo - Modo
397	9408eeac-7937-4e34-a3ef-7676a052686a	0	0	2026-11-12 19:49:19.268933	0	t	f	sortable-list-item-mode-code	Editor - Item Arrastável (Lista) - Modo - Código
398	40ad7016-c391-4ba4-a88c-5d6967f6b7da	0	0	2026-11-12 19:49:19.286212	0	t	f	sortable-list-item-mode-visual	Editor - Item Arrastável (Lista) - Modo - Visual
399	b4551819-e49b-4b08-9872-4eb2208ccb45	0	0	2026-11-12 19:49:19.304465	0	t	f	sortable-list-item-field-link	Editor - Item Arrastável (Lista) - Campo - Link
400	83370f99-cc7b-47c7-a97c-89f01bb8a2ca	0	0	2026-11-12 19:49:19.322139	0	t	f	sortable-list-item-field-section	Editor - Item Arrastável (Lista) - Campo - Secção
401	03194670-fe7f-40af-b681-bf4005c55408	0	0	2026-11-12 19:49:19.341209	0	t	f	sortable-list-item-field-uid	Editor - Item Arrastável (Lista) - Campo - UID
402	3e86948e-6593-42ce-8d23-9fdd86486a6d	0	0	2026-11-12 19:49:19.360652	0	t	f	sortable-list-item-modal-title-edit-title	Editor - Item Arrastável (Lista) - Modal - Título Editar Título
403	2afda6cd-0933-430b-bace-3c8377a6bccf	0	0	2026-11-12 19:49:19.389272	0	t	f	sortable-list-item-invert-background	Editor - Item Arrastável (Lista) - Switch - Inverter cor de fundo
404	c53d0566-2dac-4a91-81f9-0e3357aa7215	0	0	2026-11-12 19:49:19.41058	0	t	f	sortable-list-item-modal-save	Editor - Item Arrastável (Lista) - Modal - Botão Salvar
405	4bdb581c-72b9-467c-ae8d-1f74bb3efe53	0	0	2026-11-12 19:49:19.431958	0	t	f	sortable-list-item-modal-cancel	Editor - Item Arrastável (Lista) - Modal - Botão Cancelar
406	9e538b95-b606-49fd-b02e-53b0fd06d8ba	0	0	2026-11-12 19:49:19.457526	0	t	f	sortable-list-item-modal-title-edit-content	Editor - Item Arrastável (Lista) - Modal - Título Editar Conteúdo
407	c98a0478-598c-44cb-9584-1adc92e997c5	0	0	2026-11-12 19:49:19.478619	0	t	f	section-editor-button-apply	Editor de Secção - Botão - Aplicar
408	01410110-e13f-4374-999f-b04e14d7c9f9	0	0	2026-11-12 19:49:19.501509	0	t	f	section-editor-field-title	Editor de Secção - Campo - Título
409	2592ef5a-a5df-454c-bd6b-37603220b3c9	0	0	2026-11-12 19:49:19.520664	0	t	f	section-editor-button-edit-title	Editor de Secção - Botão - Editar Título
410	d116160f-5ec3-425c-88b3-5dbbaccce686	0	0	2026-11-12 19:49:19.538918	0	t	f	section-editor-field-content	Editor de Secção - Campo - Conteúdo
411	b7854501-0fa9-4223-9527-1f2d84bf18a9	0	0	2026-11-12 19:49:19.557176	0	t	f	section-editor-button-edit-content	Editor de Secção - Botão - Editar Conteúdo
412	486563c7-060d-404e-981d-8d3601a731f6	0	0	2026-11-12 19:49:19.577952	0	t	f	section-editor-mode-label	Editor de Secção - Rótulo - Modo
413	2ebc3e80-53ee-43bc-928a-6746ca7cc62b	0	0	2026-11-12 19:49:19.598333	0	t	f	section-editor-mode-code	Editor de Secção - Modo - Código
414	49b2c790-0c37-4df2-a584-252946ab05af	0	0	2026-11-12 19:49:19.61776	0	t	f	section-editor-mode-visual	Editor de Secção - Modo - Visual
415	8023f14a-50f4-4cbc-bda4-93fcc66f3701	0	0	2026-11-12 19:49:19.638567	0	t	f	section-editor-field-order	Editor de Secção - Campo - Ordem
416	1b5b9708-374a-43af-ad7a-41caca2cc60c	0	0	2026-11-12 19:49:19.659151	0	t	f	section-editor-modal-title-edit-title	Editor de Secção - Modal - Título Editar Título
417	92ed9a26-5cb3-44a7-8a35-f4aeba98acc6	0	0	2026-11-12 19:49:19.680151	0	t	f	section-editor-invert-background	Editor de Secção - Switch - Inverter cor de fundo
418	18662fb9-0b9f-4943-915c-14e699b5926d	0	0	2026-11-12 19:49:19.69893	0	t	f	section-editor-modal-save	Editor de Secção - Modal - Botão Salvar
419	1890de29-de66-4907-b400-a1d1e8f812f2	0	0	2026-11-12 19:49:19.717734	0	t	f	section-editor-modal-cancel	Editor de Secção - Modal - Botão Cancelar
420	fc57bd9b-e8a2-41b1-85f6-c2991871a620	0	0	2026-11-12 19:49:19.739163	0	t	f	action-table-image	Ações - Tabela - Coluna - Imagem
421	c269210e-ae3e-491d-82ec-4991f242d218	0	0	2026-11-12 19:49:19.760866	0	t	f	section-editor-modal-title-edit-content	Editor de Secção - Modal - Título Editar Conteúdo
422	b904f7b6-50a4-41eb-bffa-ff82b7dd81f2	0	0	2026-11-12 19:49:19.779782	0	t	f	section-editor-button-hide-ai	Editor de Secção - Botão - Esconder AI
423	686f5856-e1de-4338-8828-06408fc05029	0	0	2026-11-12 19:49:19.798539	0	t	f	section-editor-button-ai-assistant	Editor de Secção - Botão - Assistente AI
424	8e23191a-0e20-4d31-bca7-aaf5cce4ef11	0	0	2026-11-12 19:49:19.817899	0	t	f	section-editor-label-ai-instructions	Editor de Secção - Rótulo - Instruções para a IA
425	371cffcd-43ad-41a9-bf33-10e2ab1b6857	0	0	2026-11-12 19:49:19.83911	0	t	f	section-editor-placeholder-ai-instructions	Editor de Secção - Placeholder - Instruções para a IA
426	9be3f53c-1680-465f-a6fb-a23c0280d029	0	0	2026-11-12 19:49:19.860309	0	t	f	section-editor-button-generate	Editor de Secção - Botão - Gerar
427	0e589ae2-4e65-4c9e-a4dc-af2621c7c943	0	0	2026-11-12 19:49:19.881922	0	t	f	section-editor-notification-ai-prompt-required	Editor de Secção - Notificação - Prompt da IA obrigatório
428	9323af39-dc68-491e-9afb-1fa55960f3af	0	0	2026-11-12 19:49:19.904456	0	t	f	section-editor-notification-ai-generate-success	Editor de Secção - Notificação - Sucesso ao gerar conteúdo
429	05e9d57a-2204-43ec-a863-915197475c89	0	0	2026-11-12 19:49:19.925449	0	t	f	section-editor-notification-ai-generate-fail	Editor de Secção - Notificação - Falha ao gerar conteúdo
430	e8b1903e-2413-4507-b562-6e0536e475fe	0	0	2026-11-12 19:49:19.947253	0	t	f	section-editor-notification-title-success	Editor de Secção - Notificação - Sucesso ao atualizar título
431	877e8671-d29e-4243-b811-e1c046b888cc	0	0	2026-11-12 19:49:19.970083	0	t	f	section-editor-notification-content-success	Editor de Secção - Notificação - Sucesso ao atualizar conteúdo
432	e378f2b9-d47c-49d2-bab7-d0694b74d85a	0	0	2026-11-12 19:49:19.991054	0	t	f	banner-editor-field-type	Editor - Banner - Campo - Tipo
433	ce1a6579-02fd-4e95-a6b2-aaeb8d6e7349	0	0	2026-11-12 19:49:20.011638	0	t	f	banner-editor-field-actions	Editor - Banner - Campo - Ações
434	7b2f180b-8f49-40c3-8281-97b09a454964	0	0	2026-11-12 19:49:20.034452	0	t	f	banner-editor-placeholder-add	Editor - Banner - Placeholder - Adicionar
435	391c7163-e211-40fe-b00a-371c908864af	0	0	2026-11-12 19:49:20.056098	0	t	f	content-editor-field-type	Editor - Conteúdo - Campo - Tipo
436	04605f78-8156-455f-b8cd-322375eee3f9	0	0	2026-11-12 19:49:20.079364	0	t	f	content-editor-field-actions	Editor - Conteúdo - Campo - Ações
437	e57d8787-1dbd-4e8b-a37f-a9a3678304f7	0	0	2026-11-12 19:49:20.106362	0	t	f	content-editor-placeholder-add	Editor - Conteúdo - Placeholder - Adicionar
438	8e3e9510-23b3-41c3-835c-fa74c6bd557f	0	0	2026-11-12 19:49:20.127693	0	t	f	functionality-editor-field-type	Editor - Funcionalidade - Campo - Tipo
439	64f6917a-c43f-4e19-9363-10651cea660b	0	0	2026-11-12 19:49:20.15104	0	t	f	functionality-editor-field-actions	Editor - Funcionalidade - Campo - Ações
440	98b09410-1273-4052-aaa6-af45e677e29b	0	0	2026-11-12 19:49:20.179302	0	t	f	functionality-editor-placeholder-add	Editor - Funcionalidade - Placeholder - Adicionar
441	972adaa1-0148-4cf9-9431-6d0388f91521	0	0	2026-11-12 19:49:20.203068	0	t	f	list-editor-field-type	Editor - Lista - Campo - Tipo
442	79d38918-deaa-4ff0-a2ac-3cc065d877d9	0	0	2026-11-12 19:49:20.222444	0	t	f	list-editor-field-actions	Editor - Lista - Campo - Ações
443	61c0fe81-221d-4ecc-8ffb-9e56250799e2	0	0	2026-11-12 19:49:20.241434	0	t	f	list-editor-placeholder-add	Editor - Lista - Placeholder - Adicionar
444	2fb6efe2-274c-4bb3-b2fa-aa1eb750b9f7	0	0	2026-11-12 19:49:20.259251	0	t	f	list-editor-button-new-item	Editor - Lista - Botão - Novo Item
445	38743674-f161-4944-8164-659953fe63ba	0	0	2026-11-12 19:49:20.280227	0	t	f	action-modal-notification-load-languages-fail	Ações - Modal - Notificação - Falha ao carregar idiomas
446	f0471bc4-43dd-4004-a2d7-4f13a8f68313	0	0	2026-11-12 19:49:20.302306	0	t	f	action-form-upload	Ações - Formulário - Botão Upload
447	c00204a7-d66d-4204-80eb-dce6499981b4	0	0	2026-11-12 19:49:20.323424	0	t	f	action-form-parameter	Ações - Formulário - Campo Parâmetro
448	bf182a71-e369-4c4f-9d72-acde25c99bf6	0	0	2026-11-12 19:49:20.345285	0	t	f	action-form-validate-message-required	Ações - Formulário - Mensagem Validação - Obrigatório
449	5c11dacc-bf78-4d8c-84e2-ac05194e800f	0	0	2026-11-12 19:49:20.365311	0	t	f	action-form-parameter-placeholder	Ações - Formulário - Placeholder - Selecionar Parâmetro
450	7475ef60-1e71-4c96-a86a-4efd329125bc	0	0	2026-11-12 19:49:20.385718	0	t	f	action-parameter-select-notification-load-fail	Ações - Parâmetro Select - Notificação - Falha ao carregar
451	972f62c3-c175-4fd5-8662-03216889be23	0	0	2026-11-12 19:49:20.406166	0	t	f	action-parameter-select-notification-fill-required	Ações - Parâmetro Select - Notificação - Preencher obrigatórios
452	7b5ee832-b6ca-4551-84d7-26ffbb20dc6c	0	0	2026-11-12 19:49:20.427377	0	t	f	action-parameter-select-notification-create-fail	Ações - Parâmetro Select - Notificação - Falha ao criar
453	3f04f2c0-fa89-467f-a542-b47de235e27d	0	0	2026-11-12 19:49:20.45327	0	t	f	action-parameter-select-notification-update-success	Ações - Parâmetro Select - Notificação - Sucesso ao atualizar
454	28c24161-7e6a-4034-9e10-4c250804021b	0	0	2026-11-12 19:49:20.473449	0	t	f	action-parameter-select-notification-update-fail	Ações - Parâmetro Select - Notificação - Falha ao atualizar
455	9bd988ea-1d6e-42a8-99b9-e2c91398f2dd	0	0	2026-11-12 19:49:20.495695	0	t	f	action-parameter-select-notification-delete-success	Ações - Parâmetro Select - Notificação - Sucesso ao apagar
456	8bb8f068-b8d9-4467-9da6-fde81d9612dc	0	0	2026-11-12 19:49:20.517071	0	t	f	action-parameter-select-notification-delete-fail	Ações - Parâmetro Select - Notificação - Falha ao apagar
457	0a2a374f-063b-489b-a5ae-d7f50f5063f8	0	0	2026-11-12 19:49:20.542662	0	t	f	action-parameter-select-empty	Ações - Parâmetro Select - Lista Vazia
458	4c60a59e-81a4-4f47-bf18-f8f65e912842	0	0	2026-11-12 19:49:20.566155	0	t	f	action-parameter-select-placeholder-code	Ações - Parâmetro Select - Placeholder - Código
459	df705371-3e9f-4c34-a8d2-a3d2e4f693f0	0	0	2026-11-12 19:49:20.5896	0	t	f	action-parameter-select-placeholder-description	Ações - Parâmetro Select - Placeholder - Descrição
460	85f58045-3d05-487d-bbf4-1dc891d98439	0	0	2026-11-12 19:49:20.612328	0	t	f	action-parameter-select-popconfirm-delete-title	Ações - Parâmetro Select - Popconfirm - Apagar
461	11a3a5da-f909-48a3-8765-417a780d09eb	0	0	2026-11-12 19:49:20.636477	0	t	f	action-parameter-select-button-save	Ações - Parâmetro Select - Botão - Salvar
462	9f7c832c-8370-4987-a907-b9d25ae377b0	0	0	2026-11-12 19:49:20.657985	0	t	f	action-parameter-select-button-cancel	Ações - Parâmetro Select - Botão - Cancelar
463	2b35861d-f9b0-4132-8d28-fa6900e02a2a	0	0	2026-11-12 19:49:20.682213	0	t	f	action-parameter-select-button-create	Ações - Parâmetro Select - Botão - Criar parâmetro
464	731a9b91-305b-47db-b5bf-a59b8cce981b	0	0	2026-11-12 19:49:20.706436	0	t	f	action-parameter-select-button-new	Ações - Parâmetro Select - Botão - Novo parâmetro
465	7a36a5c7-a781-4443-8567-43af5814c000	0	0	2026-11-12 19:49:20.728536	0	t	f	action-table-notification-load-fail	Ações - Tabela - Notificação - Falha ao carregar
466	ea20fbf7-e7ac-4d3d-95e2-c3aedce1213f	0	0	2026-11-12 19:49:20.751478	0	t	f	action-table-filter-active	Ações - Tabela - Filtro - Activo
467	305f9680-c815-4d48-ba5b-7e264dacc7ad	0	0	2026-11-12 19:49:20.774031	0	t	f	action-table-filter-inactive	Ações - Tabela - Filtro - Inactivo
468	9c22b8c6-d55c-40cc-ad61-2c7b59752171	0	0	2026-11-12 19:49:20.793363	0	t	f	action-table-parameter	Ações - Tabela - Coluna - Parâmetro
469	73a763c9-3d50-4fe9-b10a-02e6627b1776	0	0	2026-11-12 19:49:20.81731	0	t	f	action-table-button-edit	Ações - Tabela - Botão - Editar
470	2ba5aada-a2cb-48ae-b3f1-f20cdc9c380c	0	0	2026-11-12 19:49:20.840533	0	t	f	action-table-button-delete	Ações - Tabela - Botão - Apagar
471	e14b27fa-6b66-419f-9332-56f637c87e5c	0	0	2026-11-12 19:49:20.862187	0	t	f	monaco-editor-action-format-html	Editor - Monaco - Ação - Formatar HTML
472	fa5ee477-ff55-435b-a65d-895435bf77e9	0	0	2026-11-12 19:49:20.884406	0	t	f	action-table-popconfirm-delete-title	Ações - Tabela - Popconfirm - Apagar
473	ea375cf4-e4b0-4d20-b1b8-1ec8d03b099f	0	0	2026-11-12 19:49:20.906168	0	t	f	monaco-editor-shortcut-format	Editor - Monaco - Atalho - Formatar
474	1b863bd9-19ab-41af-9d67-c06e9a27d086	0	0	2026-11-12 19:49:20.925825	0	t	f	action-table-inactive-success-message	Ações - Tabela - Notificação - Sucesso ao desativar
475	9fa6b840-2d6d-4319-80a9-85c19ec64791	0	0	2026-11-12 19:49:20.949124	0	t	f	action-table-active-success-message	Ações - Tabela - Notificação - Sucesso ao ativar
476	61b7dfc8-2620-4682-a508-071ec3bce975	0	0	2026-11-12 19:49:20.9766	0	t	f	action-table-inactive-failed-message	Ações - Tabela - Notificação - Falha ao desativar
477	40d6de60-9860-46be-b3f0-696d3699f67d	0	0	2026-11-12 19:49:20.999926	0	t	f	action-table-active-failed-message	Ações - Tabela - Notificação - Falha ao ativar
478	7d9f1aab-fd72-47e6-a535-1da237d8b9a3	0	0	2026-11-12 19:49:21.024502	0	t	f	slider-editor-button-new-item	Editor - Slider - Botão - Novo Item
479	d16a7ed9-6bd3-4715-b62f-83770879da22	0	0	2026-11-12 19:49:21.044671	0	t	f	page-form-sorter-placeholder	Páginas - Formulário - Placeholder - Ordem
480	a95cab94-e4d3-4582-a739-1ca71254b0ae	0	0	2026-11-12 19:49:21.063355	0	t	f	page-configuration-tooltip-sorter	Páginas - Configuração - Dica - Ordem Automática
481	636ff747-27a7-46e4-b630-5d94b2cc1b56	0	0	2026-11-12 19:49:21.081391	0	t	f	configuration-form-parameter-placeholder	Configuração - Formulário - Placeholder - Selecionar Parâmetro
482	09efc30d-3f10-4678-ac71-066017b795ba	0	0	2026-11-12 19:49:21.101516	0	t	f	configuration-parameter-select-notification-fill-required	Configuração - Parâmetro Select - Notificação - Preencher obrigatórios
483	1f588ffb-950b-430c-9cdf-a271f0a010b4	0	0	2026-11-12 19:49:21.124877	0	t	f	configuration-parameter-select-notification-create-fail	Configuração - Parâmetro Select - Notificação - Falha ao criar
484	ff0066b4-1192-4787-9d7b-03a6543821c5	0	0	2026-11-12 19:49:21.150589	0	t	f	configuration-parameter-select-notification-update-success	Configuração - Parâmetro Select - Notificação - Sucesso ao atualizar
485	ba33078a-cb35-4988-8a93-93d3912ba5a2	0	0	2026-11-12 19:49:21.175148	0	t	f	configuration-parameter-select-notification-update-fail	Configuração - Parâmetro Select - Notificação - Falha ao atualizar
486	cd4c1235-2742-48ad-986a-642e7db46e8f	0	0	2026-11-12 19:49:21.196274	0	t	f	configuration-parameter-select-notification-delete-success	Configuração - Parâmetro Select - Notificação - Sucesso ao apagar
487	5cdde61d-dde0-467f-98f9-21b24d09394c	0	0	2026-11-12 19:49:21.21948	0	t	f	configuration-parameter-select-notification-delete-fail	Configuração - Parâmetro Select - Notificação - Falha ao apagar
488	42870057-1073-4182-bc02-82f9ffc4ecf0	0	0	2026-11-12 19:49:21.243106	0	t	f	configuration-parameter-select-empty	Configuração - Parâmetro Select - Lista Vazia
489	8b8619c0-6fa4-48ff-a2ec-ae18a98f268d	0	0	2026-11-12 19:49:21.265869	0	t	f	configuration-parameter-select-placeholder-code	Configuração - Parâmetro Select - Placeholder - Código
490	2c0718c2-9ff6-46b1-83f7-63078515b225	0	0	2026-11-12 19:49:21.293125	0	t	f	configuration-parameter-select-placeholder-description	Configuração - Parâmetro Select - Placeholder - Descrição
491	e9f7c28b-234d-44e6-9c88-d9a104e64126	0	0	2026-11-12 19:49:21.319542	0	t	f	configuration-parameter-select-placeholder-select	Configuração - Parâmetro Select - Placeholder - Selecione
492	8b4bd59d-317a-415e-8aec-db0a58f2eb4b	0	0	2026-11-12 19:49:21.342301	0	t	f	configuration-parameter-select-placeholder-select-type	Configuração - Parâmetro Select - Placeholder - Selecione um tipo
493	7a7887e7-d75e-4936-abc1-6ef600f5c3b1	0	0	2026-11-12 19:49:21.366936	0	t	f	configuration-parameter-select-popconfirm-delete-title	Configuração - Parâmetro Select - Popconfirm - Apagar
494	1159240f-ee51-4f9c-b0bc-0480c69ce81c	0	0	2026-11-12 19:49:21.395443	0	t	f	configuration-parameter-select-button-save	Configuração - Parâmetro Select - Botão - Salvar
495	2ee33790-8ba4-4914-9ffb-c3998718ad49	0	0	2026-11-12 19:49:21.424022	0	t	f	configuration-parameter-select-button-cancel	Configuração - Parâmetro Select - Botão - Cancelar
496	6e2a20d4-5c69-46b3-a3d3-6935104cf06f	0	0	2026-11-12 19:49:21.448367	0	t	f	configuration-parameter-select-button-create	Configuração - Parâmetro Select - Botão - Criar parâmetro
497	4a65fa9e-65a9-414f-a0bb-93dbc2e9ec7c	0	0	2026-11-12 19:49:21.475428	0	t	f	configuration-parameter-select-button-new	Configuração - Parâmetro Select - Botão - Novo parâmetro
498	3efecd39-3792-49b1-b457-5c351ad0bb4c	0	0	2026-11-12 19:49:21.500015	0	t	f	translation-form-entry-placeholder	Tradução - Formulário - Placeholder - Selecionar Entrada
499	3a363a13-f3a2-498c-b662-ae8e790086e7	0	0	2026-11-12 19:49:21.523162	0	t	f	translation-parameter-select-notification-fill-required	Tradução - Entrada Select - Notificação - Preencher obrigatórios
500	d8fe05c1-5ce3-46ca-84c4-fb364762636e	0	0	2026-11-12 19:49:21.551405	0	t	f	translation-parameter-select-notification-create-fail	Tradução - Entrada Select - Notificação - Falha ao criar
501	2c793e6e-afe4-43a5-bb0a-399be4810fc9	0	0	2026-11-12 19:49:21.580292	0	t	f	translation-parameter-select-notification-update-success	Tradução - Entrada Select - Notificação - Sucesso ao atualizar
502	559abdd7-50a7-489b-b58c-8dc00e118373	0	0	2026-11-12 19:49:21.602887	0	t	f	translation-parameter-select-notification-update-fail	Tradução - Entrada Select - Notificação - Falha ao atualizar
503	b60ad2b7-1e30-486f-8729-940631f2deb1	0	0	2026-11-12 19:49:21.623383	0	t	f	translation-parameter-select-notification-delete-success	Tradução - Entrada Select - Notificação - Sucesso ao apagar
504	c576b0ff-1458-47e3-8b72-4c78551a2dc2	0	0	2026-11-12 19:49:21.650021	0	t	f	translation-parameter-select-notification-delete-fail	Tradução - Entrada Select - Notificação - Falha ao apagar
505	dd0d8e40-10ee-4b0b-82c4-69413714ecf2	0	0	2026-11-12 19:49:21.673906	0	t	f	translation-parameter-select-empty	Tradução - Entrada Select - Lista Vazia
506	bf696fa8-7e96-4c0a-9491-f248925d2a58	0	0	2026-11-12 19:49:21.698132	0	t	f	translation-parameter-select-placeholder-code	Tradução - Entrada Select - Placeholder - Código
507	04198ffa-2750-4a30-b287-b659c5758bd1	0	0	2026-11-12 19:49:21.724068	0	t	f	translation-parameter-select-placeholder-description	Tradução - Entrada Select - Placeholder - Descrição
557	a4feb344-558d-4a10-b04a-4e9f93f391eb	0	0	2026-11-12 19:49:23.011307	0	t	f	toolbar-font	Editor - Barra de Ferramentas - Fonte
508	00e18c7f-472b-473e-8826-4d9219c7f2aa	0	0	2026-11-12 19:49:21.749403	0	t	f	translation-parameter-select-popconfirm-delete-title	Tradução - Entrada Select - Popconfirm - Apagar
509	681634a3-859a-4b04-8ad8-357f6e677b57	0	0	2026-11-12 19:49:21.773795	0	t	f	translation-parameter-select-button-save	Tradução - Entrada Select - Botão - Salvar
510	020cc138-ef59-4c8a-8955-2b48820df16c	0	0	2026-11-12 19:49:21.802302	0	t	f	translation-parameter-select-button-cancel	Tradução - Entrada Select - Botão - Cancelar
511	3230da41-5b24-4e6c-a4fd-c19cb8b0ca49	0	0	2026-11-12 19:49:21.835697	0	t	f	translation-parameter-select-button-create	Tradução - Entrada Select - Botão - Criar entrada
512	c75358f1-fedb-4d02-b58e-5a93801d2319	0	0	2026-11-12 19:49:21.862372	0	t	f	translation-parameter-select-button-new	Tradução - Entrada Select - Botão - Nova entrada
513	e1144c02-c368-41f6-8aad-dac32bbf9f76	0	0	2026-11-12 19:49:21.886813	0	t	f	action-table-delete-success-message	Ações - Tabela - Notificação - Sucesso ao apagar
514	ffceef8a-1bb3-453e-a302-de4678f4b182	0	0	2026-11-12 19:49:21.909582	0	t	f	side-menu-options-language	Menu Lateral - Opções - Trocar idioma
515	33ffe5d8-699f-4a67-9911-1e3937d1e8e1	0	0	2026-11-12 19:49:21.934267	0	t	f	action-table-delete-failed-message	Ações - Tabela - Notificação - Falha ao apagar
516	0188739f-0575-4081-8068-b0b6743bf704	0	0	2026-11-12 19:49:21.95535	0	t	f	page-table-delete-success-message	Tabela de Páginas - Notificação - Sucesso ao apagar
517	b6d8470c-563e-47ec-8e26-f852ad7b9b58	0	0	2026-11-12 19:49:21.976706	0	t	f	configuration-table-popconfirm-delete-title	Configuração - Tabela - Popconfirm - Apagar
518	51dfad1a-1874-4a6a-89e1-947c4edf60fd	0	0	2026-11-12 19:49:21.999764	0	t	f	configuration-table-delete-success-message	Configuração - Tabela - Notificação - Sucesso ao apagar
519	535b5894-c176-43b4-b2db-0d17bed12ac8	0	0	2026-11-12 19:49:22.023349	0	t	f	page-table-delete-failed-message	Tabela de Páginas - Notificação - Falha ao apagar
520	e3c0aa7a-d4e4-4138-ba71-2af17f946d14	0	0	2026-11-12 19:49:22.04679	0	t	f	configuration-table-delete-failed-message	Configuração - Tabela - Notificação - Falha ao apagar
521	cd6e1473-73c7-4c1d-a9a3-6a8dbd086d21	0	0	2026-11-12 19:49:22.069297	0	t	f	translation-table-popconfirm-delete-title	Tradução - Tabela - Popconfirm - Apagar
522	87262ca1-9f40-4595-ad51-f38bb2c441e9	0	0	2026-11-12 19:49:22.093684	0	t	f	page-table-popconfirm-delete-title	Tabela de Páginas - Popconfirm - Apagar
523	3b2f9158-c535-4931-ab93-3269d7fe8a8b	0	0	2026-11-12 19:49:22.115883	0	t	f	translation-table-delete-success-message	Tradução - Tabela - Notificação - Sucesso ao apagar
524	806cff53-2af2-433c-991e-5e04617af543	0	0	2026-11-12 19:49:22.137915	0	t	f	side-menu-options-theme-light	Menu Lateral - Opções - Alterar para Claro
525	d9308a24-be9d-4452-9939-f44a73b2e53a	0	0	2026-11-12 19:49:22.165016	0	t	f	translation-table-delete-failed-message	Tradução - Tabela - Notificação - Falha ao apagar
526	be16deb7-f25f-441c-8318-cff5a15b5d8d	0	0	2026-11-12 19:49:22.18611	0	t	f	side-menu-options-theme-dark	Menu Lateral - Opções - Alterar para Escuro
527	af58691c-306e-4054-a96b-f9f9f156171c	0	0	2026-11-12 19:49:22.210858	0	t	f	organization-table-load-failed	Tabela de Organizações - Carregar - Falha
528	7ac17ea5-f38e-4660-9d35-71b5f2c05988	0	0	2026-11-12 19:49:22.24156	0	t	f	page-configuration-validation-menu-title	Configuração de Páginas - Validação - Título do Menu
529	97a21ab1-d809-4130-ab97-4e0ae81ee458	0	0	2026-11-12 19:49:22.266969	0	t	f	page-form-edit-failed-message	Formulário de Páginas - Editar - Falha - Mensagem
530	cef22b2e-4e70-4ce9-bc89-be19c17a9355	0	0	2026-11-12 19:49:22.292804	0	t	f	page-form-edit-success-message	Formulário de Páginas - Editar - Sucesso - Mensagem
531	c3f6bb18-abad-4d80-9336-773a4972046b	0	0	2026-11-12 19:49:22.316993	0	t	f	page-form-save-failed-message	Formulário de Páginas - Guardar - Falha - Mensagem
532	2b7907b8-ab26-4d3b-b5f1-7423d4e2a4ac	0	0	2026-11-12 19:49:22.347815	0	t	f	page-form-save-success-message	Formulário de Páginas - Guardar - Sucesso - Mensagem
533	367bb6ae-6ce2-41eb-91a5-d6a9b0cff829	0	0	2026-11-12 19:49:22.377862	0	t	f	page-table-active-failed-message	Tabela de Páginas - Ativar - Falha - Mensagem
534	3caf9378-5069-421d-a759-ca2cbff57484	0	0	2026-11-12 19:49:22.403537	0	t	f	page-table-active-success-message	Tabela de Páginas - Ativar - Sucesso - Mensagem
535	3a248c34-a1ce-45d1-a02a-766ad99d43a1	0	0	2026-11-12 19:49:22.427367	0	t	f	page-table-inactive-failed-message	Tabela de Páginas - Desativar - Falha - Mensagem
536	760ffb25-7e62-47d9-9c06-9025d5fb69a1	0	0	2026-11-12 19:49:22.454608	0	t	f	page-table-inactive-success-message	Tabela de Páginas - Desativar - Sucesso - Mensagem
537	adb09df1-7213-4839-9e67-140d04691aa9	0	0	2026-11-12 19:49:22.477616	0	t	f	slider-editor-field-type	Editor de Slider - Campo - Tipo
538	883065e6-5d2e-45ac-b560-a6d52c5852dc	0	0	2026-11-12 19:49:22.507217	0	t	f	text-sub-banner	Texto do Sub-banner
539	d3469733-f858-4f5d-82fb-480cb59a0474	0	0	2026-11-12 19:49:22.537072	0	t	f	theme-switch-activate-dark	Alternador de Tema - Ativar - Escuro
540	e43d9a6f-aba0-4ac8-84e2-006447c26251	0	0	2026-11-12 19:49:22.55996	0	t	f	theme-switch-activate-light	Alternador de Tema - Ativar - Claro
541	840a16e9-66b9-43c8-97a4-14d739de6f36	0	0	2026-11-12 19:49:22.584927	0	t	f	organization-table-popconfirm-delete-title	Tabela de Organizações - Popconfirm - Apagar
542	6a5481c8-12bc-4295-af1c-5e66e78bca35	0	0	2026-11-12 19:49:22.61348	0	t	f	organization-table-button-edit	Organizações - Tabela - Botão - Editar
543	5fcb4b91-ca93-4669-aead-cdcc0c158fcb	0	0	2026-11-12 19:49:22.64127	0	t	f	organization-table-button-delete	Organizações - Tabela - Botão - Apagar
544	3176bd73-1186-4e14-8e03-19a6c0177332	0	0	2026-11-12 19:49:22.67105	0	t	f	organization-table-delete-success-message	Organizações - Tabela - Notificação - Sucesso ao apagar
545	ffb60988-3822-4e75-b4c0-a28ef9533dda	0	0	2026-11-12 19:49:22.694662	0	t	f	organization-table-delete-failed-message	Organizações - Tabela - Notificação - Falha ao apagar
546	02541532-5a3f-452a-9911-e9c380751cd7	0	0	2026-11-12 19:49:22.725563	0	t	f	user-table-popconfirm-delete-title	Tabela de Utilizadores - Popconfirm - Apagar
547	8699593f-c608-4db5-b41d-b6a0602f48d0	0	0	2026-11-12 19:49:22.753592	0	t	f	user-table-button-delete	Utilizadores - Tabela - Botão - Apagar
548	6e2cf569-5e2e-40d8-a513-a5f838c82cb1	0	0	2026-11-12 19:49:22.782571	0	t	f	user-table-delete-success-message	Utilizadores - Tabela - Notificação - Sucesso ao apagar
549	0b25904c-046b-4c71-8393-f491795e7fc2	0	0	2026-11-12 19:49:22.805794	0	t	f	user-table-delete-failed-message	Utilizadores - Tabela - Notificação - Falha ao apagar
550	412c856b-6e27-4559-a785-a53b7323343a	0	0	2026-11-12 19:49:22.832987	0	t	f	member-table-popconfirm-delete-title	Tabela de Membros - Popconfirm - Apagar
551	a3303f8a-8784-4f31-9080-951e851c0e9a	0	0	2026-11-12 19:49:22.861841	0	t	f	member-table-button-delete	Membros - Tabela - Botão - Apagar
552	c137c56d-7685-429d-9961-603c240ebeb7	0	0	2026-11-12 19:49:22.886015	0	t	f	member-table-delete-success-message	Membros - Tabela - Notificação - Sucesso ao apagar
553	f04bac84-d0e7-40da-9978-3540a45ffe19	0	0	2026-11-12 19:49:22.910111	0	t	f	member-table-delete-failed-message	Membros - Tabela - Notificação - Falha ao apagar
554	aa830e62-0fdc-4bfe-82f2-5796694fec18	0	0	2026-11-12 19:49:22.940188	0	t	f	toolbar-undo	Editor - Barra de Ferramentas - Desfazer
555	4792a672-4252-44dd-ae00-dd44c8859217	0	0	2026-11-12 19:49:22.965984	0	t	f	toolbar-redo	Editor - Barra de Ferramentas - Refazer
556	e92fbd95-a3f6-4f75-b8fd-c5740933421e	0	0	2026-11-12 19:49:22.987226	0	t	f	toolbar-styles	Editor - Barra de Ferramentas - Estilos
558	82373bbb-e815-47a4-b02b-618379a8e8ae	0	0	2026-11-12 19:49:23.03566	0	t	f	toolbar-font-size-decrease	Editor - Barra de Ferramentas - Diminuir tamanho da fonte
559	766994d8-1c42-49d9-998d-393551339c0b	0	0	2026-11-12 19:49:23.061602	0	t	f	toolbar-font-size-increase	Editor - Barra de Ferramentas - Aumentar tamanho da fonte
560	24cbea20-c6b4-4590-9138-2c994343d4b3	0	0	2026-11-12 19:49:23.094253	0	t	f	toolbar-bold	Editor - Barra de Ferramentas - Negrito
561	5cc65705-32e2-4d1d-b65b-f212874a33d7	0	0	2026-11-12 19:49:23.118886	0	t	f	toolbar-italic	Editor - Barra de Ferramentas - Itálico
562	392ca935-469a-4802-aefd-b836f6251831	0	0	2026-11-12 19:49:23.140292	0	t	f	toolbar-underline	Editor - Barra de Ferramentas - Sublinhado
563	33fb1dd8-0105-4103-83de-58b0a6dc3ec1	0	0	2026-11-12 19:49:23.16261	0	t	f	toolbar-link	Editor - Barra de Ferramentas - Inserir Link
564	37c56695-7d3e-40a1-9b87-a35ea25aa569	0	0	2026-11-12 19:49:23.18933	0	t	f	toolbar-html-mode	Editor - Barra de Ferramentas - Modo HTML
565	5e62ffea-d600-4e8c-9790-432878567165	0	0	2026-11-12 19:49:23.213385	0	t	f	toolbar-align-left	Editor - Barra de Ferramentas - Alinhar à Esquerda
566	6002c530-7da5-420a-911c-fa8eccbd262f	0	0	2026-11-12 19:49:23.238368	0	t	f	toolbar-align-center	Editor - Barra de Ferramentas - Alinhar ao Centro
567	2be6dbca-4f11-4b8f-8b8d-6d34907b7a80	0	0	2026-11-12 19:49:23.262221	0	t	f	toolbar-align-right	Editor - Barra de Ferramentas - Alinhar à Direita
568	b0f050d1-f67d-4a36-a5de-955e8b057b53	0	0	2026-11-12 19:49:23.285281	0	t	f	toolbar-insert-image	Editor - Barra de Ferramentas - Inserir Imagem
569	226fec6c-8aaa-4969-80dd-63d539b87940	0	0	2026-11-12 19:49:23.30954	0	t	f	toolbar-image-upload-label	Editor - Barra de Ferramentas - Formulário - Upload de Imagem
570	79cfe642-ddd6-47c9-bf69-fc0ab3d30d25	0	0	2026-11-12 19:49:23.33251	0	t	f	toolbar-image-url-label	Editor - Barra de Ferramentas - Formulário - URL da Imagem
571	39d09380-7076-493d-a6bf-6698cb0437ca	0	0	2026-11-12 19:49:23.354973	0	t	f	toolbar-insert-columns	Editor - Barra de Ferramentas - Inserir Colunas
572	c8d4f17b-40e5-4d94-bc8f-c05c33ddb19e	0	0	2026-11-12 19:49:23.378246	0	t	f	toolbar-columns-layout-label	Editor - Barra de Ferramentas - Formulário - Layout das Colunas
573	7a92af88-f11d-47df-9886-823b7e988cd3	0	0	2026-11-12 19:49:23.399381	0	t	f	image-editor-field-image	Secção - Editor de Imagem - Campo - Imagem
574	60dbcce5-edce-44ef-b39b-1269e924baae	0	0	2026-11-12 19:49:23.421398	0	t	f	image-editor-field-title	Secção - Editor de Imagem - Campo - Título da Imagem
575	131d22c9-d72e-40f6-a1f8-56fa80ceb4c0	0	0	2026-11-12 19:49:23.450207	0	t	f	image-editor-field-alt	Secção - Editor de Imagem - Campo - Título Alt
576	ce0ae486-1dc9-4fe1-a810-f3c4bb86ac01	0	0	2026-11-12 19:49:23.473435	0	t	f	page-section-new-section	Secção - Nova Secção
577	b2de3d3f-c960-4eac-9b53-07b38d4aa8d5	0	0	2026-11-12 19:49:23.499536	0	t	f	user-table-button-organizations	Tabela de Utilizadores - Botão - Organizações
578	bac966a4-b774-4e9a-8ab8-0619d4a6dedd	0	0	2026-11-12 19:49:23.528932	0	t	f	member-table-button-edit	Tabela de Membros - Botão - Editar
579	061eddaa-7e83-46b5-92ec-053ee71a8128	0	0	2026-11-12 19:49:23.558186	0	t	f	page-table-button-edit	Tabela de Páginas - Botão - Editar
580	ee53afe2-c5ed-4936-8c9b-5f33df124879	0	0	2026-11-12 19:49:23.582233	0	t	f	page-table-button-delete	Tabela de Páginas - Botão - Apagar
581	cf894945-f0b9-43df-b81b-535ff017620a	0	0	2026-11-12 19:49:23.608147	0	t	f	translation-table-button-edit	Tabela de Tradução - Botão - Editar
582	59b73150-bd27-4604-8613-fb524da13835	0	0	2026-11-12 19:49:23.636124	0	t	f	translation-table-button-delete	Tabela de Tradução - Botão - Apagar
583	be012dda-b531-4172-859a-f0a4c6ade1db	0	0	2026-11-12 19:49:23.661045	0	t	f	language-table-button-edit	Tabela de Idiomas - Botão - Editar
584	a58f30ba-8022-41a8-89b9-8cbd0a52385a	0	0	2026-11-12 19:49:23.689732	0	t	f	user-members-organizations-title	Utilizador - Membros - Título - Organizações do Utilizador
585	02538e46-43ab-42be-aa4d-f1b0da435438	0	0	2026-11-12 19:49:23.716869	0	t	f	organization-members-title	Organização - Membros - Título - Membros da Organização
586	32ce308f-83b1-4f7d-94c5-5430ad11f527	0	0	2026-11-12 19:49:23.74497	0	t	f	organization-table-button-members	Tabela de Organizações - Botão - Membros
587	70b54e5f-fd48-48db-8c93-4bd523e876e5	0	0	2026-11-12 19:49:23.775488	0	t	f	action-form-edit-success-message	Formulário de Ações - Editar - Sucesso
588	3da81f46-512a-465a-bda6-2aec1da81122	0	0	2026-11-12 19:49:23.799542	0	t	f	action-form-save-success-message	Formulário de Ações - Guardar - Sucesso
589	d5fdadee-35da-4860-96b9-0fe7430d490e	0	0	2026-11-12 19:49:23.826941	0	t	f	action-form-edit-failed-message	Formulário de Ações - Editar - Falha
590	3553e9ec-db61-41e4-86fd-88d6384f7e8d	0	0	2026-11-12 19:49:23.856471	0	t	f	action-form-save-failed-message	Formulário de Ações - Guardar - Falha
591	2de80f3a-4275-4eff-b908-1aee4e63136d	0	0	2026-11-12 19:49:23.889426	0	t	f	page-table-load-failed-message	Tabela de Páginas - Falha ao Carregar
592	194b6ffe-6289-47a0-98a7-5202f14410ec	0	0	2026-11-12 19:49:23.919335	0	t	f	page-page-new	Página de Páginas - Nova
593	6043fffd-088a-4465-8f78-c430bb9ccbc8	0	0	2026-11-12 19:49:23.944471	0	t	f	action-page-new	Página de Ações - Nova
594	9526a320-2b78-4007-8b20-a1c75df91c8e	0	0	2026-11-12 19:49:23.97051	0	t	f	user-form-organization	Formulário de Utilizadores - Organização
595	5ed5d89b-9838-4ea9-aa11-a741c1032c9d	0	0	2026-11-12 19:49:23.993519	0	t	f	organization-form-validation-hierarchy-breakdown	Formulário de Organizações - Validação - Quebra de Hierarquia
596	026be599-86dd-45ee-98a9-a5a815850056	0	0	2026-11-12 19:49:24.017073	0	t	f	entry-in-use	Erro - Entrada de tradução a ser usada
597	8c5034c3-b543-4ca0-8c2a-89c548e3238d	0	0	2026-11-12 19:49:24.040112	0	t	f	action-in-use	Erro - Ação a ser usada
598	da114dce-d928-42da-b418-12602ff3b2da	0	0	2026-11-12 19:49:24.069036	0	t	f	configuration-parameter-in-use	Erro - Parâmetro de configuração a ser usado
599	051aeacf-6866-4e10-8973-d6d6c7e79e7c	0	0	2026-11-12 19:49:24.093593	0	t	f	action-parameter-in-use	Erro - Parâmetro de ação a ser usado
600	8faf8a6b-b874-4e8e-a7ef-70081e4da875	0	0	2026-11-12 19:49:24.120118	0	t	f	action-not-found	Erro - Ação não encontrada
601	3b63ea23-4d23-4095-89e4-311b72f7e7f3	0	0	2026-11-12 19:49:24.14303	0	t	f	cannot-delete-self	Erro - O utilizador não pode remover-se a si próprio
602	2670550f-c708-46aa-bc9f-7909bda73e9b	0	0	2026-11-12 19:49:24.169884	0	t	f	code-already-in-use	Erro - Código já em uso
603	2ff2c00b-6972-414e-993f-5a0b0bfadd95	0	0	2026-11-12 19:49:24.192895	0	t	f	code-required	Erro - Código obrigatório
604	688f71af-6371-4573-921e-99bbcc86154d	0	0	2026-11-12 19:49:24.218371	0	t	f	configuration-not-found	Erro - Configuração não encontrada
605	0fbf6c3d-8ac4-456d-9a56-7987bd00dddf	0	0	2026-11-12 19:49:24.242116	0	t	f	description-required	Erro - Descrição obrigatória
606	1351f687-bdd7-4a76-8d77-ca5bb8676006	0	0	2026-11-12 19:49:24.269543	0	t	f	entry-code-already-exists	Erro - Código de entrada de tradução já existe
607	a044325c-551c-413c-bae3-54e3827d17e3	0	0	2026-11-12 19:49:24.296994	0	t	f	entry-not-found	Erro - Entrada de tradução não encontrada
608	1c458544-c5cc-4f7f-b1c0-9f8632c96beb	0	0	2026-11-12 19:49:24.322527	0	t	f	group-not-found	Erro - Grupo não encontrado
609	208c89a1-5684-4969-9008-e8676e41626b	0	0	2026-11-12 19:49:24.349225	0	t	f	hierarchy-breakdown	Erro - Quebra de hierarquia
610	2b1de0b7-221c-4ca7-81e4-5fc4e0a7b885	0	0	2026-11-12 19:49:24.375538	0	t	f	invalid-altcha-payload	Erro - Validação Altcha inválida
611	26fb6d14-4c7c-4a71-9410-7ffe02aba5cc	0	0	2026-11-12 19:49:24.398814	0	t	f	invalid-provider-data	Erro - Dados do provedor de autenticação inválidos
612	6b5dfc5c-bac4-48c0-8bcb-f80cff5bed30	0	0	2026-11-12 19:49:24.422298	0	t	f	invalid-user	Erro - Utilizador inválido
613	85db8aa4-a4af-4c06-8cff-da799a6ad24c	0	0	2026-11-12 19:49:24.447033	0	t	f	language-code-required	Erro - Código de idioma obrigatório
614	df3445d9-3c54-492f-b8a8-baa7441d66d6	0	0	2026-11-12 19:49:24.471132	0	t	f	language-exists	Erro - Idioma já existe
615	adcffe40-5b27-4fd3-81b9-d4e4c75bdfc6	0	0	2026-11-12 19:49:24.496354	0	t	f	language-not-found	Erro - Idioma não encontrado
616	40d16254-0323-42ec-bf70-edbdb5f17661	0	0	2026-11-12 19:49:24.521034	0	t	f	link-required	Erro - Link obrigatório
617	d11734f8-da9c-4efc-9a76-211495bc10f7	0	0	2026-11-12 19:49:24.548689	0	t	f	member-not-found	Erro - Membro não encontrado
618	db76a215-d819-4103-a4c8-57027960073e	0	0	2026-11-12 19:49:24.570667	0	t	f	membership-not-found	Erro - Associação não encontrada
619	099ae82b-7cf2-4de6-88ed-078181c69f78	0	0	2026-11-12 19:49:24.596341	0	t	f	openai-service-failed	Erro - Falha no serviço da IA
620	4d8e4631-01c2-4a91-9251-416b7b9ed2c1	0	0	2026-11-12 19:49:24.62064	0	t	f	organization-has-members	Erro - Organização com membros
621	7b3c887d-edde-4724-b53b-4b1863198cfe	0	0	2026-11-12 19:49:24.647708	0	t	f	organization-has-pages	Erro - Organização com páginas
622	611163cf-6600-4b46-a9ee-952f74a38e7d	0	0	2026-11-12 19:49:24.674643	0	t	f	organization-not-found	Erro - Organização não encontrada
623	bf88d2cd-abe2-4b8f-99f1-836c5ac27888	0	0	2026-11-12 19:49:24.703701	0	t	f	invalid-page-version-uid	Erro - Página com versão inválida
624	908e48bb-b481-4c91-8d39-b7da91220f8f	0	0	2026-11-12 19:49:24.733054	0	t	f	page-has-children	Erro - Página com filhos
625	706a85fc-35a9-4d73-8025-7c4fcba8986a	0	0	2026-11-12 19:49:24.756373	0	t	f	page-has-no-previous-version	Erro - Página sem versão anterior
626	55ededf2-d089-4781-89ad-61799a638c8c	0	0	2026-11-12 19:49:24.781411	0	t	f	page-has-no-published-version	Erro - Página sem versão publicada
627	0aba53cb-9962-4b19-adaf-9e8b3b131331	0	0	2026-11-12 19:49:24.803762	0	t	f	page-link-already-exists	Erro - Link de página já existe
628	e573579b-3f1b-4b6b-9940-cf419f5d60ac	0	0	2026-11-12 19:49:24.830862	0	t	f	page-menu-title-required	Erro - Título de menu da página obrigatório
629	ac2e0aa3-78c1-441f-81ee-1955287bbe14	0	0	2026-11-12 19:49:24.854795	0	t	f	page-not-found	Erro - Página não encontrada
630	ef205e89-cd81-4174-97d8-0a624c92b319	0	0	2026-11-12 19:49:24.88241	0	t	f	page-version-not-found	Erro - Versão de página não encontrada
631	e08a313b-17bb-4b7b-a7c1-01a2a0804339	0	0	2026-11-12 19:49:24.906957	0	t	f	page-version-uid-required	Erro - UID da versão de página obrigatório
632	415fa3c9-7bad-4b57-8593-40ca9570f2dd	0	0	2026-11-12 19:49:24.932637	0	t	f	parameter-code-already-exists	Erro - Código de parâmetro já existe
633	8c1d1cd8-b396-4155-8cf4-531b3a85e93b	0	0	2026-11-12 19:49:24.957929	0	t	f	parameter-not-found	Erro - Parâmetro não encontrado
634	07406a09-37a0-4b63-846a-671387b63126	0	0	2026-11-12 19:49:24.98397	0	t	f	parameter-type-not-found	Erro - Tipo de parâmetro não encontrado
635	dfd840d3-8324-4e96-b01e-fd9dd8e77d09	0	0	2026-11-12 19:49:25.010528	0	t	f	parent-organization-not-found	Erro - Organização pai não encontrada
636	b131602e-0fb8-4ae6-9523-2eb9671c558f	0	0	2026-11-12 19:49:25.037265	0	t	f	profile-already-member	Erro - Perfil já é membro
637	d1dfc66f-452f-434f-8f48-8be902e7c324	0	0	2026-11-12 19:49:25.066703	0	t	f	profile-not-found	Erro - Perfil não encontrado
638	de88ee4c-9b52-4a2c-98be-a2fec4938a74	0	0	2026-11-12 19:49:25.092276	0	t	f	prompt-required	Erro - Prompt obrigatório
639	587f14d8-69cb-49dc-9f33-1dbb5bbae49c	0	0	2026-11-12 19:49:25.119673	0	t	f	published-required	Erro - Campo publicado obrigatório
640	5bdfd949-db60-46c6-8718-1c8929a5baea	0	0	2026-11-12 19:49:25.147403	0	t	f	recaptcha-validation-failed	Erro - Falha na validação do reCAPTCHA
641	18468bc2-8493-4d68-84ae-fe2615b3bd92	0	0	2026-11-12 19:49:25.172812	0	t	f	source-page-not-found	Erro - Página de origem não encontrada
642	423c436b-40d0-4932-9fb3-4bf14cdeef9f	0	0	2026-11-12 19:49:25.198809	0	t	f	title-required	Erro - Título obrigatório
643	3160d36b-2426-41c4-a97a-832dd1058f47	0	0	2026-11-12 19:49:25.224491	0	t	f	translation-not-found	Erro - Tradução não encontrada
644	ef48ac50-31bc-452a-826c-cbce26dc0626	0	0	2026-11-12 19:49:25.251335	0	t	f	type-code-required	Erro - Código de tipo obrigatório
645	a99c3912-0b01-4ba0-b76d-95d6e23745c4	0	0	2026-11-12 19:49:25.27418	0	t	f	uid-required	Erro - UID obrigatório
646	ac6a7e82-b6a3-4c6d-9522-ab68fb12009f	0	0	2026-11-12 19:49:25.300741	0	t	f	user-exists	Erro - Utilizador já existe
647	32f85666-e87d-4c60-9068-5aaf1891248b	0	0	2026-11-12 19:49:25.328103	0	t	f	user-in-multiple-organizations	Erro - Utilizador em múltiplas organizações
648	47849b15-f87c-4495-a564-e5a5119b586b	0	0	2026-11-12 19:49:25.354503	0	t	f	user-needs-at-least-one-organization	Erro - Utilizador precisa de pelo menos uma organização
649	d098c134-597c-4db3-ab2e-e2f94a10a3ee	0	0	2026-11-12 19:49:25.381436	0	t	f	user-not-active	Erro - Utilizador não ativo
650	dc00017b-00bc-4f84-bca7-2f8fe420db0c	0	0	2026-11-12 19:49:25.404201	0	t	f	user-not-found	Erro - Utilizador não encontrado
651	72d01f94-7c53-468c-be4d-2453633e3f60	0	0	2026-11-12 19:49:25.432267	0	t	f	user-unauthorized	Erro - Utilizador não autorizado
652	5258ffcd-8083-4feb-b03f-c980e76f9084	0	0	2026-11-12 19:49:25.456077	0	t	f	email-already-exists	Erro - E-mail já existe
653	710258c2-d45c-41c1-8257-d3742941322b	0	0	2026-11-12 19:49:25.48665	0	t	f	user-already-exists	Erro - Nome de utilizador já existe
654	9bac2901-eea1-4ea1-8282-bc867f6b5d2d	0	0	2026-11-12 19:49:25.514115	0	t	f	contact-mail-subject	Formulário de Contato - Assunto do e-mail
655	1c6a8a0a-418e-4486-bee2-c8fc1d752452	0	0	2026-11-12 19:49:25.541087	0	t	f	page-table-button-organizations	Tabela de Páginas - Botão - Organizações
656	710fd503-f5c2-4a86-af31-5211960b3ff1	0	0	2026-11-12 19:49:25.567273	0	t	f	page-organizations-title	Tabela de Páginas - Modal - Organizações da Página
657	86602e94-9f47-4045-aca3-a0ab9681505c	0	0	2026-11-12 19:49:25.593039	0	t	f	page-organization-table-reassigned-message	Tabela de Páginas - Organizações - Notificação - Reatribuído
658	e1bd58e4-c032-4725-85e6-99a3a4fca4c4	2	2	2026-11-16 19:38:52.104425	2	t	f	button-orbit-github	Botão Orbita - GitHub
659	efc32801-d6b4-4995-8bdc-555477ac123a	2	2	2026-11-17 19:57:30.513697	2	t	f	features-step-1-title	Funcionalidades Etapa 1 - Titulo
660	129ac780-0340-405c-946f-f2b497843e54	2	2	2026-11-17 19:57:42.325195	2	t	f	features-step-1-body	Funcionalidades Etapa 1 - Descrição
661	e84c785b-f032-4a9d-af57-adc2b7c3d761	2	2	2026-11-17 19:57:52.646038	2	t	f	features-step-2-title	Funcionalidades Etapa 2 - Titulo
662	2ac2114d-59b4-4b00-98d1-17fb5caba1dd	2	2	2026-11-17 19:58:05.915157	2	t	f	features-step-2-body	Funcionalidades Etapa 2 - Descrição
663	ec0e113e-cb56-45b3-bf61-722a6ae57c86	2	2	2026-11-17 19:58:20.022953	2	t	f	features-step-3-title	Funcionalidades Etapa 3 - Titulo
664	9e7b5061-6f56-4f0c-bbdf-b212c5d07043	2	2	2026-11-17 19:58:26.552937	2	t	f	features-step-3-body	Funcionalidades Etapa 3 - Descrição
665	515822d2-52b6-4f19-b0ae-ef810a6838fa	2	2	2026-11-17 19:58:34.804801	2	t	f	features-step-4-title	Funcionalidades Etapa 4 - Titulo
666	a25c77e5-dc52-413a-b32d-097824b08d47	2	2	2026-11-17 19:58:41.589126	2	t	f	features-step-4-body	Funcionalidades Etapa 4 - Descrição
668	f5b04f1f-d28c-4166-8cab-7f3135b1bb6e	2	2	2026-11-17 19:58:48.110204	2	t	f	features-step-5-body	Funcionalidades Etapa 5 - Descrição
667	cdaf0cb8-78c0-4f88-93ed-a62cdec40b51	2	2	2026-11-17 19:58:55.732365	2	t	f	features-step-5-title	Funcionalidades Etapa 5 - Titulo
669	02622afe-3e36-4319-9ddb-6512a60cbe11	2	2	2026-11-17 20:00:00.398589	2	t	f	features-hint	Funcionalidades - Dica
670	935441e1-602c-41d4-8782-27c3d91904b1	2	2	2026-11-17 20:01:50.013966	2	t	f	features-step-1-cap	Funcionalidades Etapa 1 - Capa
671	36e76c68-c08f-41d3-89db-66099d0ec6be	2	2	2026-11-17 20:03:16.886589	2	t	f	features-step-2-cap	Funcionalidades Etapa 2 - Capa
672	b5c31639-3346-4253-9377-af2735d715bc	2	2	2026-11-17 20:04:52.192513	2	t	f	features-step-3-cap	Funcionalidades Etapa 3 - Capa
673	0581c0c3-9390-4100-b665-59efc037d172	2	2	2026-11-17 20:06:29.583792	2	t	f	features-step-4-cap	Funcionalidades Etapa 4 - Capa
674	2c917dd2-9370-4958-82be-d61cb256ae42	2	2	2026-11-17 20:07:47.510086	2	t	f	features-step-5-cap	Funcionalidades Etapa 5 - Capa
675	d38b8179-9f62-4288-b83f-fe9469db525b	2	2	2026-11-17 20:10:52.143401	2	t	f	features-step-1-kicker	Funcionalidades Etapa 1 - Elemento
676	157f4060-0af0-4289-bdf6-99cd8ac017cd	2	2	2026-11-17 20:12:03.919702	2	t	f	features-step-2-kicker	Funcionalidades Etapa 2 - Elemento
677	824b5851-bb80-4f44-b8c3-1c9575c2ac07	2	2	2026-11-17 20:16:00.402728	2	t	f	features-step-3-kicker	Funcionalidades Etapa 3 - Elemento
678	5b4c2f2e-d954-4e38-b30d-a110c4727d07	2	2	2026-11-17 20:19:03.411995	2	t	f	features-step-4-kicker	Funcionalidades Etapa 4 - Elemento
679	b2b58b48-6023-4b0b-879a-cf5a8dfd53ff	2	2	2026-11-17 20:20:11.448709	2	t	f	features-step-5-kicker	Funcionalidades Etapa 5 - Elemento
680	811c54b3-cb56-43fb-91bc-d7d4b547ebda	2	2	2026-11-17 20:22:52.000593	2	t	f	features-step-1-caption	Funcionalidades Etapa 1 - Legenda
681	b2a96d29-6259-4592-a65a-86d3ba631130	2	2	2026-11-17 20:23:59.755758	2	t	f	features-step-2-caption	Funcionalidades Etapa 2 - Legenda
682	29c4e513-c049-4844-80d5-a6a127e27813	2	2	2026-11-17 20:25:00.200959	2	t	f	features-step-3-caption	Funcionalidades Etapa 3 - Legenda
683	397b766b-0686-4da5-b43e-df8cdd584781	2	2	2026-11-17 20:26:01.203016	2	t	f	features-step-4-caption	Funcionalidades Etapa 4 - Legenda
684	d7be0ef8-2666-4663-92f6-a736fe22bce8	2	2	2026-11-17 20:27:12.587663	2	t	f	features-step-5-caption	Funcionalidades Etapa 5 - Legenda
685	e2bdc918-8bbb-4ab5-849c-77a5bf9357d2	2	2	2026-11-17 20:29:42.093981	2	t	f	polyglot-doc-link	Poliglota Documetação - Link
686	248e15e2-f7a7-4c95-8ae5-81019f4980dc	2	2	2026-11-17 20:32:22.869726	2	t	f	orbit-visual-data-bases	Órbita Visual - Base de Dados
687	18f38a9a-451c-48ff-a9f7-93ad730e1f1d	2	2	2026-11-17 20:33:35.278689	2	t	f	orbit-visual-languages	Órbita Visual - Linguagens
688	bf744d52-c521-47b9-8523-7a08bb1b4a5f	2	2	2026-11-17 20:34:50.643113	2	t	f	orbit-visual-integrations	Órbita Visual - Integrações
689	2fd155b7-0c86-4ae9-a585-e6e86fa47ccb	2	2	2026-11-17 20:35:54.491227	2	t	f	orbit-visual-frontend	Órbita Visual - Frontend
690	9dfc3a72-21e2-4d52-bff0-5378d2674034	2	2	2026-11-17 21:04:42.567187	2	t	f	cluar-badge	Cluar - Badge
691	29d4afd2-204d-4794-8cc0-7b697db73bfd	2	2	2026-11-17 21:17:31.927387	2	t	f	cluar-feature-content-editor	Cluar Recursos - Editor de Conteúdos
692	9c074f39-a0f2-4ebc-baf6-3e9478476c73	2	2	2026-11-18 20:43:04.080097	2	t	f	doc-panel-documentation	Painel Doc - Documentação
693	c4210a7d-08b2-4f2d-a7ab-808626efa662	2	2	2026-11-18 21:19:27.766125	2	t	f	doc-panel-youtube	Panel Doc - YouTube
694	97f876eb-5f5c-4007-be5a-ae78ea5432c8	2	2	2026-11-23 19:41:34.694209	2	t	f	low-code-polyglot	Low code e poliglota
695	b8547fde-197d-4b50-89a3-ffbe3eb60370	2	2	2026-11-23 19:44:51.184861	2	t	f	hero-open-source	Botão Hero - Open source
696	f3eec5f9-29ad-4f52-b20b-6631921658ca	2	2	2026-11-23 20:03:15.216479	2	t	f	ecosystem-title	Titulo - Ecossistema
697	0ebe60be-e35d-42cb-a48f-b95bcbb3b460	2	2	2026-11-23 20:30:11.779322	2	t	f	pillars-forms-fields	Pilares - Formulários e Campos
698	544640a8-1091-4bf2-aa82-064c7d674a7e	2	2	2026-11-23 20:31:39.542716	2	t	f	pillars-forms-body	Pilares - Formulário - Descrição
699	90c2bdd9-2ad9-435e-950f-447766180275	2	2	2026-11-23 20:33:15.95395	2	t	f	pillars-forms-more	Pilares - Formulários - Mais
700	e562aed5-7269-4e86-873f-6695020d84b0	2	2	2026-11-23 20:34:42.00079	2	t	f	pillars-frontend-title	Pilares - Frontend - Titulo
701	a695bb24-66ed-4d69-aa1a-fc6499d63951	2	2	2026-11-23 20:35:46.479887	2	t	f	pillars-frontend-body	Pilares - Frontend - Descrição
702	ae9ea4e7-258e-4859-814f-a87ffee4f7d1	2	2	2026-11-23 20:37:07.263187	2	t	f	pillars-frontend-more	Pilares - Frontend - Mais
703	d19bb00c-6492-4858-924a-c27ffd8f3b38	2	2	2026-11-23 20:42:13.377728	2	t	f	pillars-rest-title	Pilares - Rest - Titulo
704	adf06113-abf7-4aa1-a193-8e32a703848f	2	2	2026-11-23 20:43:06.081189	2	t	f	pillars-rest-body	Pilares - Rest - Descrição
705	b5511407-9006-4950-a0cf-54f247b08603	2	2	2026-11-23 20:44:06.949569	2	t	f	pillars-rest-more	Pilares - Rest - Mais
706	068253a8-e2fb-4d33-a060-b0dda14302ee	2	2	2026-11-23 20:46:41.513442	2	t	f	pillars-integrate-title	Pilares - Integração - Titulo
707	87949a6e-cc0a-4aed-8ea7-bd76c22b4362	2	2	2026-11-23 20:47:44.465636	2	t	f	pillars-integrate-body	Pilares - Integração - Descrição
708	a5b257e8-d507-47ee-a7d9-94d9ffe4f9ba	2	2	2026-11-23 20:49:09.954401	2	t	f	pillars-integrate-more	Pilares - Integração - Mais
709	8f474403-ecc8-42e3-8833-caf05e0da011	2	2	2026-11-24 19:14:59.306555	2	t	f	count-label-languages	Count Label - Linguagens
710	e531c0ae-64d0-45a3-839a-2f2202910416	2	2	2026-11-24 19:18:25.375495	2	t	f	count-label-databases	Count Label - Base de Dados
711	c279bbc9-7e62-4566-850a-4d3a881c2cb8	2	2	2026-11-24 19:23:41.572982	2	t	f	stat-card-title	Stat Card - Titulo
712	95fd1fa6-ee8d-48a1-a6be-6285ed615796	2	2	2026-11-24 19:26:20.53267	2	t	f	stat-card-body	Stat Card - Descrição
713	89871a19-61d4-49d2-8c99-54c1a5aa7eb2	2	2	2026-11-24 19:30:11.029577	2	t	f	stat-card-label	Stat Card - Label
714	3d068f74-70dd-4684-a3af-69bdc5c889f0	2	2	2026-11-24 19:31:11.460282	2	t	f	stat-card-note	Stat Card - Note
715	75171904-2bd4-4bbb-a112-ccdb65824a4e	2	2	2026-11-27 20:06:40.379	2	t	f	button-tool-card	Botão Tool Card - Saiba Mais
716	cbae3941-025e-40fb-84e1-f43f22fc61d4	2	2	2026-12-08 21:14:57.645314	2	t	f	cluar-button-repository	Cluar Botão - Repositório
717	fe549da0-d539-44f4-b6b6-176e17f7e50a	2	2	2026-12-08 21:23:41.991444	2	t	f	cluar-button-documentation	Cluar Botão - Documentação
\.


--
-- Data for Name: user_group; Type: TABLE DATA; Schema: public; Owner: new_netuno
--

COPY public.user_group (id, uid, user_id, group_id, lastchange_time, lastchange_user_id, active, lock, code, name) FROM stdin;
1	9644d669-972d-4102-a718-5901676f09dd	0	0	2026-11-12 19:49:12.005082	0	t	f	administrator	Administrador
2	1199fb35-1c3a-42aa-a0a0-1b3653faf28e	0	0	2026-11-12 19:49:12.022182	0	t	f	editor	Editor
\.


--
-- Name: action_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.action_id', 3, true);


--
-- Name: action_parameter_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.action_parameter_id', 4, true);


--
-- Name: configuration_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.configuration_id', 8, true);


--
-- Name: configuration_parameter_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.configuration_parameter_id', 14, true);


--
-- Name: configuration_parameter_type_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.configuration_parameter_type_id', 6, true);


--
-- Name: contact_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.contact_id', 1, false);


--
-- Name: language_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.language_id', 2, true);


--
-- Name: netuno_app_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_app_id', 1, true);


--
-- Name: netuno_app_meta_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_app_meta_id', 1, false);


--
-- Name: netuno_app_table_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_app_table_id', 1, false);


--
-- Name: netuno_auth_history_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_auth_history_id', 38, true);


--
-- Name: netuno_auth_jwt_token_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_auth_jwt_token_id', 18, true);


--
-- Name: netuno_auth_provider_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_auth_provider_id', 5, true);


--
-- Name: netuno_auth_provider_user_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_auth_provider_user_id', 1, false);


--
-- Name: netuno_client_hit_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_client_hit_id', 1, false);


--
-- Name: netuno_client_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_client_id', 1, false);


--
-- Name: netuno_design_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_design_id', 212, true);


--
-- Name: netuno_group_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_group_id', 3, true);


--
-- Name: netuno_group_rule_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_group_rule_id', 1, false);


--
-- Name: netuno_log_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_log_id', 2406, true);


--
-- Name: netuno_query_history_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_query_history_id', 1, false);


--
-- Name: netuno_query_stored_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_query_stored_id', 1, false);


--
-- Name: netuno_statistic_average_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_statistic_average_id', 1, false);


--
-- Name: netuno_statistic_average_type_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_statistic_average_type_id', 1, false);


--
-- Name: netuno_statistic_moment_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_statistic_moment_id', 1, false);


--
-- Name: netuno_statistic_type_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_statistic_type_id', 1, false);


--
-- Name: netuno_table_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_table_id', 31, true);


--
-- Name: netuno_user_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_user_id', 2, true);


--
-- Name: netuno_user_rule_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.netuno_user_rule_id', 1, false);


--
-- Name: organization_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.organization_id', 1, true);


--
-- Name: organization_profile_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.organization_profile_id', 1, true);


--
-- Name: page_banner_action_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_banner_action_id', 2, true);


--
-- Name: page_banner_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_banner_id', 20, true);


--
-- Name: page_content_action_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_content_action_id', 3, true);


--
-- Name: page_content_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_content_id', 35, true);


--
-- Name: page_functionality_action_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_functionality_action_id', 1, false);


--
-- Name: page_functionality_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_functionality_id', 1, false);


--
-- Name: page_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_id', 7, true);


--
-- Name: page_listing_action_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_listing_action_id', 1, false);


--
-- Name: page_listing_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_listing_id', 38, true);


--
-- Name: page_listing_item_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_listing_item_id', 49, true);


--
-- Name: page_organization_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_organization_id', 7, true);


--
-- Name: page_row_col_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_row_col_id', 1, false);


--
-- Name: page_row_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_row_id', 1, false);


--
-- Name: page_slider_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_slider_id', 1, false);


--
-- Name: page_slider_item_action_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_slider_item_action_id', 1, false);


--
-- Name: page_slider_item_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_slider_item_id', 1, false);


--
-- Name: page_status_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_status_id', 2, true);


--
-- Name: page_version_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.page_version_id', 36, true);


--
-- Name: profile_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.profile_id', 1, true);


--
-- Name: translation_entry_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.translation_entry_id', 717, true);


--
-- Name: translation_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.translation_id', 1370, true);


--
-- Name: user_group_id; Type: SEQUENCE SET; Schema: public; Owner: new_netuno
--

SELECT pg_catalog.setval('public.user_group_id', 2, true);


--
-- Name: action_parameter action_parameter_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.action_parameter
    ADD CONSTRAINT action_parameter_pkey PRIMARY KEY (id);


--
-- Name: action action_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.action
    ADD CONSTRAINT action_pkey PRIMARY KEY (id);


--
-- Name: configuration_parameter configuration_parameter_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.configuration_parameter
    ADD CONSTRAINT configuration_parameter_pkey PRIMARY KEY (id);


--
-- Name: configuration_parameter_type configuration_parameter_type_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.configuration_parameter_type
    ADD CONSTRAINT configuration_parameter_type_pkey PRIMARY KEY (id);


--
-- Name: configuration configuration_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.configuration
    ADD CONSTRAINT configuration_pkey PRIMARY KEY (id);


--
-- Name: contact contact_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.contact
    ADD CONSTRAINT contact_pkey PRIMARY KEY (id);


--
-- Name: language language_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.language
    ADD CONSTRAINT language_pkey PRIMARY KEY (id);


--
-- Name: netuno_app_meta netuno_app_meta_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_app_meta
    ADD CONSTRAINT netuno_app_meta_pkey PRIMARY KEY (id);


--
-- Name: netuno_app netuno_app_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_app
    ADD CONSTRAINT netuno_app_pkey PRIMARY KEY (id);


--
-- Name: netuno_app_table netuno_app_table_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_app_table
    ADD CONSTRAINT netuno_app_table_pkey PRIMARY KEY (id);


--
-- Name: netuno_auth_history netuno_auth_history_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_auth_history
    ADD CONSTRAINT netuno_auth_history_pkey PRIMARY KEY (id);


--
-- Name: netuno_auth_jwt_token netuno_auth_jwt_token_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_auth_jwt_token
    ADD CONSTRAINT netuno_auth_jwt_token_pkey PRIMARY KEY (id);


--
-- Name: netuno_auth_provider netuno_auth_provider_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_auth_provider
    ADD CONSTRAINT netuno_auth_provider_pkey PRIMARY KEY (id);


--
-- Name: netuno_auth_provider_user netuno_auth_provider_user_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_auth_provider_user
    ADD CONSTRAINT netuno_auth_provider_user_pkey PRIMARY KEY (id);


--
-- Name: netuno_client_hit netuno_client_hit_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_client_hit
    ADD CONSTRAINT netuno_client_hit_pkey PRIMARY KEY (id);


--
-- Name: netuno_client netuno_client_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_client
    ADD CONSTRAINT netuno_client_pkey PRIMARY KEY (id);


--
-- Name: netuno_design netuno_design_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_design
    ADD CONSTRAINT netuno_design_pkey PRIMARY KEY (id);


--
-- Name: netuno_group netuno_group_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_group
    ADD CONSTRAINT netuno_group_pkey PRIMARY KEY (id);


--
-- Name: netuno_group_rule netuno_group_rule_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_group_rule
    ADD CONSTRAINT netuno_group_rule_pkey PRIMARY KEY (id);


--
-- Name: netuno_log netuno_log_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_log
    ADD CONSTRAINT netuno_log_pkey PRIMARY KEY (id);


--
-- Name: netuno_query_history netuno_query_history_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_query_history
    ADD CONSTRAINT netuno_query_history_pkey PRIMARY KEY (id);


--
-- Name: netuno_query_stored netuno_query_stored_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_query_stored
    ADD CONSTRAINT netuno_query_stored_pkey PRIMARY KEY (id);


--
-- Name: netuno_statistic_average netuno_statistic_average_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_statistic_average
    ADD CONSTRAINT netuno_statistic_average_pkey PRIMARY KEY (id);


--
-- Name: netuno_statistic_average_type netuno_statistic_average_type_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_statistic_average_type
    ADD CONSTRAINT netuno_statistic_average_type_pkey PRIMARY KEY (id);


--
-- Name: netuno_statistic_moment netuno_statistic_moment_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_statistic_moment
    ADD CONSTRAINT netuno_statistic_moment_pkey PRIMARY KEY (id);


--
-- Name: netuno_statistic_type netuno_statistic_type_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_statistic_type
    ADD CONSTRAINT netuno_statistic_type_pkey PRIMARY KEY (id);


--
-- Name: netuno_table netuno_table_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_table
    ADD CONSTRAINT netuno_table_pkey PRIMARY KEY (id);


--
-- Name: netuno_user netuno_user_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_user
    ADD CONSTRAINT netuno_user_pkey PRIMARY KEY (id);


--
-- Name: netuno_user_rule netuno_user_rule_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.netuno_user_rule
    ADD CONSTRAINT netuno_user_rule_pkey PRIMARY KEY (id);


--
-- Name: organization organization_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.organization
    ADD CONSTRAINT organization_pkey PRIMARY KEY (id);


--
-- Name: organization_profile organization_profile_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.organization_profile
    ADD CONSTRAINT organization_profile_pkey PRIMARY KEY (id);


--
-- Name: page_banner_action page_banner_action_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_banner_action
    ADD CONSTRAINT page_banner_action_pkey PRIMARY KEY (id);


--
-- Name: page_banner page_banner_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_banner
    ADD CONSTRAINT page_banner_pkey PRIMARY KEY (id);


--
-- Name: page_content_action page_content_action_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_content_action
    ADD CONSTRAINT page_content_action_pkey PRIMARY KEY (id);


--
-- Name: page_content page_content_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_content
    ADD CONSTRAINT page_content_pkey PRIMARY KEY (id);


--
-- Name: page_functionality_action page_functionality_action_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_functionality_action
    ADD CONSTRAINT page_functionality_action_pkey PRIMARY KEY (id);


--
-- Name: page_functionality page_functionality_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_functionality
    ADD CONSTRAINT page_functionality_pkey PRIMARY KEY (id);


--
-- Name: page_listing_action page_listing_action_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_listing_action
    ADD CONSTRAINT page_listing_action_pkey PRIMARY KEY (id);


--
-- Name: page_listing_item page_listing_item_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_listing_item
    ADD CONSTRAINT page_listing_item_pkey PRIMARY KEY (id);


--
-- Name: page_listing page_listing_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_listing
    ADD CONSTRAINT page_listing_pkey PRIMARY KEY (id);


--
-- Name: page_organization page_organization_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_organization
    ADD CONSTRAINT page_organization_pkey PRIMARY KEY (id);


--
-- Name: page page_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page
    ADD CONSTRAINT page_pkey PRIMARY KEY (id);


--
-- Name: page_row_col page_row_col_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_row_col
    ADD CONSTRAINT page_row_col_pkey PRIMARY KEY (id);


--
-- Name: page_row page_row_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_row
    ADD CONSTRAINT page_row_pkey PRIMARY KEY (id);


--
-- Name: page_slider_item_action page_slider_item_action_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_slider_item_action
    ADD CONSTRAINT page_slider_item_action_pkey PRIMARY KEY (id);


--
-- Name: page_slider_item page_slider_item_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_slider_item
    ADD CONSTRAINT page_slider_item_pkey PRIMARY KEY (id);


--
-- Name: page_slider page_slider_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_slider
    ADD CONSTRAINT page_slider_pkey PRIMARY KEY (id);


--
-- Name: page_status page_status_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_status
    ADD CONSTRAINT page_status_pkey PRIMARY KEY (id);


--
-- Name: page_version page_version_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.page_version
    ADD CONSTRAINT page_version_pkey PRIMARY KEY (id);


--
-- Name: profile profile_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.profile
    ADD CONSTRAINT profile_pkey PRIMARY KEY (id);


--
-- Name: translation_entry translation_entry_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.translation_entry
    ADD CONSTRAINT translation_entry_pkey PRIMARY KEY (id);


--
-- Name: translation translation_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.translation
    ADD CONSTRAINT translation_pkey PRIMARY KEY (id);


--
-- Name: user_group user_group_pkey; Type: CONSTRAINT; Schema: public; Owner: new_netuno
--

ALTER TABLE ONLY public.user_group
    ADD CONSTRAINT user_group_pkey PRIMARY KEY (id);


--
-- Name: action_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX action_group_id_idx ON public.action USING btree (group_id);


--
-- Name: action_language_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX action_language_id_idx ON public.action USING btree (language_id);


--
-- Name: action_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX action_lastchange_user_id_idx ON public.action USING btree (lastchange_user_id);


--
-- Name: action_parameter_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX action_parameter_group_id_idx ON public.action_parameter USING btree (group_id);


--
-- Name: action_parameter_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX action_parameter_id_idx ON public.action USING btree (parameter_id);


--
-- Name: action_parameter_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX action_parameter_lastchange_user_id_idx ON public.action_parameter USING btree (lastchange_user_id);


--
-- Name: action_parameter_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX action_parameter_user_id_idx ON public.action_parameter USING btree (user_id);


--
-- Name: action_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX action_user_id_idx ON public.action USING btree (user_id);


--
-- Name: configuration_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_group_id_idx ON public.configuration USING btree (group_id);


--
-- Name: configuration_language_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_language_id_idx ON public.configuration USING btree (language_id);


--
-- Name: configuration_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_lastchange_user_id_idx ON public.configuration USING btree (lastchange_user_id);


--
-- Name: configuration_parameter_configuration_parameter_type_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_parameter_configuration_parameter_type_id_idx ON public.configuration_parameter USING btree (configuration_parameter_type_id);


--
-- Name: configuration_parameter_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_parameter_group_id_idx ON public.configuration_parameter USING btree (group_id);


--
-- Name: configuration_parameter_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_parameter_id_idx ON public.configuration USING btree (parameter_id);


--
-- Name: configuration_parameter_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_parameter_lastchange_user_id_idx ON public.configuration_parameter USING btree (lastchange_user_id);


--
-- Name: configuration_parameter_type_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_parameter_type_group_id_idx ON public.configuration_parameter_type USING btree (group_id);


--
-- Name: configuration_parameter_type_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_parameter_type_lastchange_user_id_idx ON public.configuration_parameter_type USING btree (lastchange_user_id);


--
-- Name: configuration_parameter_type_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_parameter_type_user_id_idx ON public.configuration_parameter_type USING btree (user_id);


--
-- Name: configuration_parameter_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_parameter_user_id_idx ON public.configuration_parameter USING btree (user_id);


--
-- Name: configuration_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX configuration_user_id_idx ON public.configuration USING btree (user_id);


--
-- Name: contact_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX contact_group_id_idx ON public.contact USING btree (group_id);


--
-- Name: contact_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX contact_lastchange_user_id_idx ON public.contact USING btree (lastchange_user_id);


--
-- Name: contact_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX contact_user_id_idx ON public.contact USING btree (user_id);


--
-- Name: language_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX language_group_id_idx ON public.language USING btree (group_id);


--
-- Name: language_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX language_lastchange_user_id_idx ON public.language USING btree (lastchange_user_id);


--
-- Name: language_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX language_user_id_idx ON public.language USING btree (user_id);


--
-- Name: netuno_app_table_app_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_app_table_app_id_idx ON public.netuno_app_table USING btree (app_id);


--
-- Name: netuno_app_table_table_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_app_table_table_id_idx ON public.netuno_app_table USING btree (table_id);


--
-- Name: netuno_auth_history_ip_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_auth_history_ip_idx ON public.netuno_auth_history USING btree (ip);


--
-- Name: netuno_auth_history_moment_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_auth_history_moment_idx ON public.netuno_auth_history USING btree (moment);


--
-- Name: netuno_auth_history_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_auth_history_user_id_idx ON public.netuno_auth_history USING btree (user_id);


--
-- Name: netuno_auth_provider_user_provider_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_auth_provider_user_provider_id_idx ON public.netuno_auth_provider_user USING btree (provider_id);


--
-- Name: netuno_auth_provider_user_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_auth_provider_user_user_id_idx ON public.netuno_auth_provider_user USING btree (user_id);


--
-- Name: netuno_client_hit_client_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_client_hit_client_id_idx ON public.netuno_client_hit USING btree (client_id);


--
-- Name: netuno_client_hit_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_client_hit_user_id_idx ON public.netuno_client_hit USING btree (user_id);


--
-- Name: netuno_design_table_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_design_table_id_idx ON public.netuno_design USING btree (table_id);


--
-- Name: netuno_group_rule_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_group_rule_group_id_idx ON public.netuno_group_rule USING btree (group_id);


--
-- Name: netuno_group_rule_table_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_group_rule_table_id_idx ON public.netuno_group_rule USING btree (table_id);


--
-- Name: netuno_log_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_log_group_id_idx ON public.netuno_log USING btree (group_id);


--
-- Name: netuno_log_item_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_log_item_id_idx ON public.netuno_log USING btree (item_id);


--
-- Name: netuno_log_table_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_log_table_id_idx ON public.netuno_log USING btree (table_id);


--
-- Name: netuno_log_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_log_user_id_idx ON public.netuno_log USING btree (user_id);


--
-- Name: netuno_statistic_average_type_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_statistic_average_type_id_idx ON public.netuno_statistic_average USING btree (type_id);


--
-- Name: netuno_statistic_moment_type_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_statistic_moment_type_id_idx ON public.netuno_statistic_moment USING btree (type_id);


--
-- Name: netuno_table_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_table_group_id_idx ON public.netuno_table USING btree (group_id);


--
-- Name: netuno_table_parent_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_table_parent_id_idx ON public.netuno_table USING btree (parent_id);


--
-- Name: netuno_user_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_user_group_id_idx ON public.netuno_user USING btree (group_id);


--
-- Name: netuno_user_rule_table_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_user_rule_table_id_idx ON public.netuno_user_rule USING btree (table_id);


--
-- Name: netuno_user_rule_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX netuno_user_rule_user_id_idx ON public.netuno_user_rule USING btree (user_id);


--
-- Name: organization_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX organization_group_id_idx ON public.organization USING btree (group_id);


--
-- Name: organization_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX organization_lastchange_user_id_idx ON public.organization USING btree (lastchange_user_id);


--
-- Name: organization_parent_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX organization_parent_id_idx ON public.organization USING btree (parent_id);


--
-- Name: organization_profile_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX organization_profile_group_id_idx ON public.organization_profile USING btree (group_id);


--
-- Name: organization_profile_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX organization_profile_lastchange_user_id_idx ON public.organization_profile USING btree (lastchange_user_id);


--
-- Name: organization_profile_organization_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX organization_profile_organization_id_idx ON public.organization_profile USING btree (organization_id);


--
-- Name: organization_profile_profile_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX organization_profile_profile_id_idx ON public.organization_profile USING btree (profile_id);


--
-- Name: organization_profile_user_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX organization_profile_user_group_id_idx ON public.organization_profile USING btree (user_group_id);


--
-- Name: organization_profile_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX organization_profile_user_id_idx ON public.organization_profile USING btree (user_id);


--
-- Name: organization_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX organization_user_id_idx ON public.organization USING btree (user_id);


--
-- Name: page_banner_action_action_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_banner_action_action_id_idx ON public.page_banner_action USING btree (action_id);


--
-- Name: page_banner_action_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_banner_action_group_id_idx ON public.page_banner_action USING btree (group_id);


--
-- Name: page_banner_action_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_banner_action_lastchange_user_id_idx ON public.page_banner_action USING btree (lastchange_user_id);


--
-- Name: page_banner_action_page_banner_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_banner_action_page_banner_id_idx ON public.page_banner_action USING btree (page_banner_id);


--
-- Name: page_banner_action_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_banner_action_user_id_idx ON public.page_banner_action USING btree (user_id);


--
-- Name: page_banner_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_banner_group_id_idx ON public.page_banner USING btree (group_id);


--
-- Name: page_banner_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_banner_lastchange_user_id_idx ON public.page_banner USING btree (lastchange_user_id);


--
-- Name: page_banner_page_row_col_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_banner_page_row_col_id_idx ON public.page_banner USING btree (page_row_col_id);


--
-- Name: page_banner_page_version_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_banner_page_version_id_idx ON public.page_banner USING btree (page_version_id);


--
-- Name: page_banner_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_banner_user_id_idx ON public.page_banner USING btree (user_id);


--
-- Name: page_content_action_action_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_content_action_action_id_idx ON public.page_content_action USING btree (action_id);


--
-- Name: page_content_action_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_content_action_group_id_idx ON public.page_content_action USING btree (group_id);


--
-- Name: page_content_action_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_content_action_lastchange_user_id_idx ON public.page_content_action USING btree (lastchange_user_id);


--
-- Name: page_content_action_page_content_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_content_action_page_content_id_idx ON public.page_content_action USING btree (page_content_id);


--
-- Name: page_content_action_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_content_action_user_id_idx ON public.page_content_action USING btree (user_id);


--
-- Name: page_content_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_content_group_id_idx ON public.page_content USING btree (group_id);


--
-- Name: page_content_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_content_lastchange_user_id_idx ON public.page_content USING btree (lastchange_user_id);


--
-- Name: page_content_page_row_col_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_content_page_row_col_id_idx ON public.page_content USING btree (page_row_col_id);


--
-- Name: page_content_page_version_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_content_page_version_id_idx ON public.page_content USING btree (page_version_id);


--
-- Name: page_content_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_content_user_id_idx ON public.page_content USING btree (user_id);


--
-- Name: page_functionality_action_action_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_functionality_action_action_id_idx ON public.page_functionality_action USING btree (action_id);


--
-- Name: page_functionality_action_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_functionality_action_group_id_idx ON public.page_functionality_action USING btree (group_id);


--
-- Name: page_functionality_action_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_functionality_action_lastchange_user_id_idx ON public.page_functionality_action USING btree (lastchange_user_id);


--
-- Name: page_functionality_action_page_functionality_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_functionality_action_page_functionality_id_idx ON public.page_functionality_action USING btree (page_functionality_id);


--
-- Name: page_functionality_action_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_functionality_action_user_id_idx ON public.page_functionality_action USING btree (user_id);


--
-- Name: page_functionality_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_functionality_group_id_idx ON public.page_functionality USING btree (group_id);


--
-- Name: page_functionality_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_functionality_lastchange_user_id_idx ON public.page_functionality USING btree (lastchange_user_id);


--
-- Name: page_functionality_page_row_col_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_functionality_page_row_col_id_idx ON public.page_functionality USING btree (page_row_col_id);


--
-- Name: page_functionality_page_version_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_functionality_page_version_id_idx ON public.page_functionality USING btree (page_version_id);


--
-- Name: page_functionality_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_functionality_user_id_idx ON public.page_functionality USING btree (user_id);


--
-- Name: page_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_group_id_idx ON public.page USING btree (group_id);


--
-- Name: page_language_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_language_id_idx ON public.page USING btree (language_id);


--
-- Name: page_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_lastchange_user_id_idx ON public.page USING btree (lastchange_user_id);


--
-- Name: page_listing_action_action_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_action_action_id_idx ON public.page_listing_action USING btree (action_id);


--
-- Name: page_listing_action_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_action_group_id_idx ON public.page_listing_action USING btree (group_id);


--
-- Name: page_listing_action_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_action_lastchange_user_id_idx ON public.page_listing_action USING btree (lastchange_user_id);


--
-- Name: page_listing_action_page_listing_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_action_page_listing_id_idx ON public.page_listing_action USING btree (page_listing_id);


--
-- Name: page_listing_action_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_action_user_id_idx ON public.page_listing_action USING btree (user_id);


--
-- Name: page_listing_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_group_id_idx ON public.page_listing USING btree (group_id);


--
-- Name: page_listing_item_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_item_group_id_idx ON public.page_listing_item USING btree (group_id);


--
-- Name: page_listing_item_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_item_lastchange_user_id_idx ON public.page_listing_item USING btree (lastchange_user_id);


--
-- Name: page_listing_item_page_listing_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_item_page_listing_id_idx ON public.page_listing_item USING btree (page_listing_id);


--
-- Name: page_listing_item_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_item_user_id_idx ON public.page_listing_item USING btree (user_id);


--
-- Name: page_listing_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_lastchange_user_id_idx ON public.page_listing USING btree (lastchange_user_id);


--
-- Name: page_listing_page_row_col_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_page_row_col_id_idx ON public.page_listing USING btree (page_row_col_id);


--
-- Name: page_listing_page_version_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_page_version_id_idx ON public.page_listing USING btree (page_version_id);


--
-- Name: page_listing_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_listing_user_id_idx ON public.page_listing USING btree (user_id);


--
-- Name: page_organization_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_organization_group_id_idx ON public.page_organization USING btree (group_id);


--
-- Name: page_organization_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_organization_id_idx ON public.page USING btree (organization_id);


--
-- Name: page_organization_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_organization_lastchange_user_id_idx ON public.page_organization USING btree (lastchange_user_id);


--
-- Name: page_organization_organization_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_organization_organization_id_idx ON public.page_organization USING btree (organization_id);


--
-- Name: page_organization_page_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_organization_page_id_idx ON public.page_organization USING btree (page_id);


--
-- Name: page_organization_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_organization_user_id_idx ON public.page_organization USING btree (user_id);


--
-- Name: page_parent_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_parent_id_idx ON public.page USING btree (parent_id);


--
-- Name: page_row_col_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_row_col_group_id_idx ON public.page_row_col USING btree (group_id);


--
-- Name: page_row_col_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_row_col_lastchange_user_id_idx ON public.page_row_col USING btree (lastchange_user_id);


--
-- Name: page_row_col_page_row_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_row_col_page_row_id_idx ON public.page_row_col USING btree (page_row_id);


--
-- Name: page_row_col_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_row_col_user_id_idx ON public.page_row_col USING btree (user_id);


--
-- Name: page_row_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_row_group_id_idx ON public.page_row USING btree (group_id);


--
-- Name: page_row_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_row_lastchange_user_id_idx ON public.page_row USING btree (lastchange_user_id);


--
-- Name: page_row_page_row_col_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_row_page_row_col_id_idx ON public.page_row USING btree (page_row_col_id);


--
-- Name: page_row_page_version_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_row_page_version_id_idx ON public.page_row USING btree (page_version_id);


--
-- Name: page_row_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_row_user_id_idx ON public.page_row USING btree (user_id);


--
-- Name: page_slider_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_group_id_idx ON public.page_slider USING btree (group_id);


--
-- Name: page_slider_item_action_action_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_item_action_action_id_idx ON public.page_slider_item_action USING btree (action_id);


--
-- Name: page_slider_item_action_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_item_action_group_id_idx ON public.page_slider_item_action USING btree (group_id);


--
-- Name: page_slider_item_action_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_item_action_lastchange_user_id_idx ON public.page_slider_item_action USING btree (lastchange_user_id);


--
-- Name: page_slider_item_action_page_slider_item_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_item_action_page_slider_item_id_idx ON public.page_slider_item_action USING btree (page_slider_item_id);


--
-- Name: page_slider_item_action_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_item_action_user_id_idx ON public.page_slider_item_action USING btree (user_id);


--
-- Name: page_slider_item_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_item_group_id_idx ON public.page_slider_item USING btree (group_id);


--
-- Name: page_slider_item_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_item_lastchange_user_id_idx ON public.page_slider_item USING btree (lastchange_user_id);


--
-- Name: page_slider_item_page_slider_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_item_page_slider_id_idx ON public.page_slider_item USING btree (page_slider_id);


--
-- Name: page_slider_item_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_item_user_id_idx ON public.page_slider_item USING btree (user_id);


--
-- Name: page_slider_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_lastchange_user_id_idx ON public.page_slider USING btree (lastchange_user_id);


--
-- Name: page_slider_page_row_col_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_page_row_col_id_idx ON public.page_slider USING btree (page_row_col_id);


--
-- Name: page_slider_page_version_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_page_version_id_idx ON public.page_slider USING btree (page_version_id);


--
-- Name: page_slider_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_slider_user_id_idx ON public.page_slider USING btree (user_id);


--
-- Name: page_status_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_status_group_id_idx ON public.page_status USING btree (group_id);


--
-- Name: page_status_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_status_id_idx ON public.page USING btree (status_id);


--
-- Name: page_status_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_status_lastchange_user_id_idx ON public.page_status USING btree (lastchange_user_id);


--
-- Name: page_status_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_status_user_id_idx ON public.page_status USING btree (user_id);


--
-- Name: page_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_user_id_idx ON public.page USING btree (user_id);


--
-- Name: page_version_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_version_group_id_idx ON public.page_version USING btree (group_id);


--
-- Name: page_version_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_version_lastchange_user_id_idx ON public.page_version USING btree (lastchange_user_id);


--
-- Name: page_version_page_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_version_page_id_idx ON public.page_version USING btree (page_id);


--
-- Name: page_version_profile_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_version_profile_id_idx ON public.page_version USING btree (profile_id);


--
-- Name: page_version_status_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_version_status_id_idx ON public.page_version USING btree (status_id);


--
-- Name: page_version_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX page_version_user_id_idx ON public.page_version USING btree (user_id);


--
-- Name: profile_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX profile_group_id_idx ON public.profile USING btree (group_id);


--
-- Name: profile_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX profile_lastchange_user_id_idx ON public.profile USING btree (lastchange_user_id);


--
-- Name: profile_profile_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX profile_profile_user_id_idx ON public.profile USING btree (profile_user_id);


--
-- Name: profile_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX profile_user_id_idx ON public.profile USING btree (user_id);


--
-- Name: translation_entry_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX translation_entry_group_id_idx ON public.translation_entry USING btree (group_id);


--
-- Name: translation_entry_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX translation_entry_id_idx ON public.translation USING btree (entry_id);


--
-- Name: translation_entry_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX translation_entry_lastchange_user_id_idx ON public.translation_entry USING btree (lastchange_user_id);


--
-- Name: translation_entry_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX translation_entry_user_id_idx ON public.translation_entry USING btree (user_id);


--
-- Name: translation_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX translation_group_id_idx ON public.translation USING btree (group_id);


--
-- Name: translation_language_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX translation_language_id_idx ON public.translation USING btree (language_id);


--
-- Name: translation_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX translation_lastchange_user_id_idx ON public.translation USING btree (lastchange_user_id);


--
-- Name: translation_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX translation_user_id_idx ON public.translation USING btree (user_id);


--
-- Name: user_group_group_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX user_group_group_id_idx ON public.user_group USING btree (group_id);


--
-- Name: user_group_lastchange_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX user_group_lastchange_user_id_idx ON public.user_group USING btree (lastchange_user_id);


--
-- Name: user_group_user_id_idx; Type: INDEX; Schema: public; Owner: new_netuno
--

CREATE INDEX user_group_user_id_idx ON public.user_group USING btree (user_id);


--
-- PostgreSQL database dump complete
--

\unrestrict inPMxn6j2c3XwpUDkGWikbVLqCQ2w6aqZYmIy1zlWWEd8ZOG3yMzEXamTczAz7I

