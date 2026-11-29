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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    number_of_guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 1);
INSERT INTO public.games VALUES (2, 6, 1);
INSERT INTO public.games VALUES (3, 1, 1);
INSERT INTO public.games VALUES (4, 1, 1);
INSERT INTO public.games VALUES (5, 7, 705);
INSERT INTO public.games VALUES (6, 7, 977);
INSERT INTO public.games VALUES (7, 8, 776);
INSERT INTO public.games VALUES (8, 8, 154);
INSERT INTO public.games VALUES (9, 7, 177);
INSERT INTO public.games VALUES (10, 7, 836);
INSERT INTO public.games VALUES (11, 7, 87);
INSERT INTO public.games VALUES (12, 1, 11);
INSERT INTO public.games VALUES (13, 9, 240);
INSERT INTO public.games VALUES (14, 9, 6);
INSERT INTO public.games VALUES (15, 10, 545);
INSERT INTO public.games VALUES (16, 10, 188);
INSERT INTO public.games VALUES (17, 9, 473);
INSERT INTO public.games VALUES (18, 9, 786);
INSERT INTO public.games VALUES (19, 9, 730);
INSERT INTO public.games VALUES (20, 11, 550);
INSERT INTO public.games VALUES (21, 11, 635);
INSERT INTO public.games VALUES (22, 12, 891);
INSERT INTO public.games VALUES (23, 12, 735);
INSERT INTO public.games VALUES (24, 11, 370);
INSERT INTO public.games VALUES (25, 11, 521);
INSERT INTO public.games VALUES (26, 11, 479);
INSERT INTO public.games VALUES (27, 13, 511);
INSERT INTO public.games VALUES (28, 13, 688);
INSERT INTO public.games VALUES (29, 14, 185);
INSERT INTO public.games VALUES (30, 14, 3);
INSERT INTO public.games VALUES (31, 13, 786);
INSERT INTO public.games VALUES (32, 13, 81);
INSERT INTO public.games VALUES (33, 13, 171);
INSERT INTO public.games VALUES (34, 15, 835);
INSERT INTO public.games VALUES (35, 15, 183);
INSERT INTO public.games VALUES (36, 16, 234);
INSERT INTO public.games VALUES (37, 16, 193);
INSERT INTO public.games VALUES (38, 15, 151);
INSERT INTO public.games VALUES (39, 15, 356);
INSERT INTO public.games VALUES (40, 15, 267);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Yao');
INSERT INTO public.users VALUES (2, 'user_1795925706273');
INSERT INTO public.users VALUES (3, 'user_1795925706272');
INSERT INTO public.users VALUES (4, 'user_1795926647845');
INSERT INTO public.users VALUES (5, 'user_1795926647844');
INSERT INTO public.users VALUES (6, '26');
INSERT INTO public.users VALUES (7, 'user_1795928364386');
INSERT INTO public.users VALUES (8, 'user_1795928364385');
INSERT INTO public.users VALUES (9, 'user_1795928525575');
INSERT INTO public.users VALUES (10, 'user_1795928525574');
INSERT INTO public.users VALUES (11, 'user_1795928795685');
INSERT INTO public.users VALUES (12, 'user_1795928795684');
INSERT INTO public.users VALUES (13, 'user_1795928843080');
INSERT INTO public.users VALUES (14, 'user_1795928843079');
INSERT INTO public.users VALUES (15, 'user_1795929271440');
INSERT INTO public.users VALUES (16, 'user_1795929271439');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 40, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 16, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

