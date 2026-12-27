--
-- PostgreSQL database dump
--

\restrict 8mCzVdHGW6H9sM25p9e8ejBfUTL2g9fRibSlBg12zqFejkdPXju7No1H1dtDI4m

-- Dumped from database version 16.16
-- Dumped by pg_dump version 16.16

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: backup_test; Type: TABLE; Schema: public; Owner: appuser
--

CREATE TABLE public.backup_test (
    id integer NOT NULL,
    message character varying(100)
);


ALTER TABLE public.backup_test OWNER TO appuser;

--
-- Name: backup_test_id_seq; Type: SEQUENCE; Schema: public; Owner: appuser
--

CREATE SEQUENCE public.backup_test_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.backup_test_id_seq OWNER TO appuser;

--
-- Name: backup_test_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: appuser
--

ALTER SEQUENCE public.backup_test_id_seq OWNED BY public.backup_test.id;


--
-- Name: backup_test id; Type: DEFAULT; Schema: public; Owner: appuser
--

ALTER TABLE ONLY public.backup_test ALTER COLUMN id SET DEFAULT nextval('public.backup_test_id_seq'::regclass);


--
-- Data for Name: backup_test; Type: TABLE DATA; Schema: public; Owner: appuser
--

COPY public.backup_test (id, message) FROM stdin;
1	Backup Test Successful
2	Restore Test Successful
\.


--
-- Name: backup_test_id_seq; Type: SEQUENCE SET; Schema: public; Owner: appuser
--

SELECT pg_catalog.setval('public.backup_test_id_seq', 2, true);


--
-- Name: backup_test backup_test_pkey; Type: CONSTRAINT; Schema: public; Owner: appuser
--

ALTER TABLE ONLY public.backup_test
    ADD CONSTRAINT backup_test_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict 8mCzVdHGW6H9sM25p9e8ejBfUTL2g9fRibSlBg12zqFejkdPXju7No1H1dtDI4m

