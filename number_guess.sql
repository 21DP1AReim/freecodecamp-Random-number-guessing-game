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
    guesses integer NOT NULL,
    user_id integer NOT NULL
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

INSERT INTO public.games VALUES (1, 8, 1);
INSERT INTO public.games VALUES (2, 11, 1);
INSERT INTO public.games VALUES (3, 968, 86);
INSERT INTO public.games VALUES (4, 960, 86);
INSERT INTO public.games VALUES (5, 77, 87);
INSERT INTO public.games VALUES (6, 229, 87);
INSERT INTO public.games VALUES (7, 623, 86);
INSERT INTO public.games VALUES (8, 335, 86);
INSERT INTO public.games VALUES (9, 441, 86);
INSERT INTO public.games VALUES (10, 481, 88);
INSERT INTO public.games VALUES (11, 635, 88);
INSERT INTO public.games VALUES (12, 661, 89);
INSERT INTO public.games VALUES (13, 322, 89);
INSERT INTO public.games VALUES (14, 572, 88);
INSERT INTO public.games VALUES (15, 334, 88);
INSERT INTO public.games VALUES (16, 514, 88);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'art');
INSERT INTO public.users VALUES (79, 'user_1771229831949');
INSERT INTO public.users VALUES (3, 'tra');
INSERT INTO public.users VALUES (81, 'user_1771229831948');
INSERT INTO public.users VALUES (8, 'user_1771226279333');
INSERT INTO public.users VALUES (10, 'user_1771226279332');
INSERT INTO public.users VALUES (86, 'user_1771229866640');
INSERT INTO public.users VALUES (87, 'user_1771229866639');
INSERT INTO public.users VALUES (88, 'user_1771230108704');
INSERT INTO public.users VALUES (15, 'user_1771226335687');
INSERT INTO public.users VALUES (89, 'user_1771230108703');
INSERT INTO public.users VALUES (17, 'user_1771226335686');
INSERT INTO public.users VALUES (22, 'user_1771227299765');
INSERT INTO public.users VALUES (24, 'user_1771227299764');
INSERT INTO public.users VALUES (29, 'user_1771227683848');
INSERT INTO public.users VALUES (31, 'user_1771227683847');
INSERT INTO public.users VALUES (36, 'user_1771227703900');
INSERT INTO public.users VALUES (38, 'user_1771227703899');
INSERT INTO public.users VALUES (43, 'a');
INSERT INTO public.users VALUES (44, 'user_1771229000383');
INSERT INTO public.users VALUES (46, 'user_1771229000382');
INSERT INTO public.users VALUES (51, 'user_1771229074369');
INSERT INTO public.users VALUES (53, 'user_1771229074368');
INSERT INTO public.users VALUES (58, 'user_1771229256460');
INSERT INTO public.users VALUES (60, 'user_1771229256459');
INSERT INTO public.users VALUES (65, 'user_1771229588524');
INSERT INTO public.users VALUES (67, 'user_1771229588523');
INSERT INTO public.users VALUES (72, 'user_1771229778107');
INSERT INTO public.users VALUES (74, 'user_1771229778106');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 16, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 89, true);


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

