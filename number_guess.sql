--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: userstats; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.userstats (
    user_id integer NOT NULL,
    username character varying(22),
    games_played integer,
    best_game integer
);


ALTER TABLE public.userstats OWNER TO freecodecamp;

--
-- Name: userstats_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.userstats_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.userstats_user_id_seq OWNER TO freecodecamp;

--
-- Name: userstats_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.userstats_user_id_seq OWNED BY public.userstats.user_id;


--
-- Name: userstats user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.userstats ALTER COLUMN user_id SET DEFAULT nextval('public.userstats_user_id_seq'::regclass);


--
-- Data for Name: userstats; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.userstats VALUES (24, 'user_1764647160438', 2, 74);
INSERT INTO public.userstats VALUES (23, 'user_1764647160439', 5, 389);
INSERT INTO public.userstats VALUES (22, 'Colton', 2, 1);
INSERT INTO public.userstats VALUES (26, 'user_1764647203248', 2, 151);
INSERT INTO public.userstats VALUES (25, 'user_1764647203249', 5, 22);
INSERT INTO public.userstats VALUES (28, 'user_1764647294357', 2, 199);
INSERT INTO public.userstats VALUES (27, 'user_1764647294358', 5, 114);


--
-- Name: userstats_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.userstats_user_id_seq', 28, true);


--
-- Name: userstats userstats_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.userstats
    ADD CONSTRAINT userstats_pkey PRIMARY KEY (user_id);


--
-- PostgreSQL database dump complete
--

