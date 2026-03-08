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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
    year integer NOT NULL,
    round character varying(30) NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL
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
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    team_id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (33, 2018, 'Final', 4, 2, 337, 339);
INSERT INTO public.games VALUES (34, 2018, 'Third Place', 2, 0, 338, 340);
INSERT INTO public.games VALUES (35, 2018, 'Semi-Final', 2, 1, 339, 340);
INSERT INTO public.games VALUES (36, 2018, 'Semi-Final', 1, 0, 337, 338);
INSERT INTO public.games VALUES (37, 2018, 'Quarter-Final', 3, 2, 339, 343);
INSERT INTO public.games VALUES (38, 2018, 'Quarter-Final', 2, 0, 340, 341);
INSERT INTO public.games VALUES (39, 2018, 'Quarter-Final', 2, 1, 338, 342);
INSERT INTO public.games VALUES (40, 2018, 'Quarter-Final', 2, 0, 337, 344);
INSERT INTO public.games VALUES (41, 2018, 'Eighth-Final', 2, 1, 340, 348);
INSERT INTO public.games VALUES (42, 2018, 'Eighth-Final', 1, 0, 341, 350);
INSERT INTO public.games VALUES (43, 2018, 'Eighth-Final', 3, 2, 338, 351);
INSERT INTO public.games VALUES (44, 2018, 'Eighth-Final', 2, 0, 342, 352);
INSERT INTO public.games VALUES (45, 2018, 'Eighth-Final', 2, 1, 339, 353);
INSERT INTO public.games VALUES (46, 2018, 'Eighth-Final', 2, 1, 343, 354);
INSERT INTO public.games VALUES (47, 2018, 'Eighth-Final', 2, 1, 344, 355);
INSERT INTO public.games VALUES (48, 2018, 'Eighth-Final', 4, 3, 337, 347);
INSERT INTO public.games VALUES (49, 2014, 'Final', 1, 0, 345, 347);
INSERT INTO public.games VALUES (50, 2014, 'Third Place', 3, 0, 346, 342);
INSERT INTO public.games VALUES (51, 2014, 'Semi-Final', 1, 0, 347, 346);
INSERT INTO public.games VALUES (52, 2014, 'Semi-Final', 7, 1, 345, 342);
INSERT INTO public.games VALUES (53, 2014, 'Quarter-Final', 1, 0, 346, 349);
INSERT INTO public.games VALUES (54, 2014, 'Quarter-Final', 1, 0, 347, 338);
INSERT INTO public.games VALUES (55, 2014, 'Quarter-Final', 2, 1, 342, 348);
INSERT INTO public.games VALUES (56, 2014, 'Quarter-Final', 1, 0, 345, 337);
INSERT INTO public.games VALUES (57, 2014, 'Eighth-Final', 2, 1, 342, 356);
INSERT INTO public.games VALUES (58, 2014, 'Eighth-Final', 2, 0, 348, 344);
INSERT INTO public.games VALUES (59, 2014, 'Eighth-Final', 2, 0, 337, 357);
INSERT INTO public.games VALUES (60, 2014, 'Eighth-Final', 2, 1, 345, 358);
INSERT INTO public.games VALUES (61, 2014, 'Eighth-Final', 2, 1, 346, 352);
INSERT INTO public.games VALUES (62, 2014, 'Eighth-Final', 2, 1, 349, 359);
INSERT INTO public.games VALUES (63, 2014, 'Eighth-Final', 1, 0, 347, 350);
INSERT INTO public.games VALUES (64, 2014, 'Eighth-Final', 2, 1, 338, 360);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES (337, 'France');
INSERT INTO public.teams VALUES (338, 'Belgium');
INSERT INTO public.teams VALUES (339, 'Croatia');
INSERT INTO public.teams VALUES (340, 'England');
INSERT INTO public.teams VALUES (341, 'Sweden');
INSERT INTO public.teams VALUES (342, 'Brazil');
INSERT INTO public.teams VALUES (343, 'Russia');
INSERT INTO public.teams VALUES (344, 'Uruguay');
INSERT INTO public.teams VALUES (345, 'Germany');
INSERT INTO public.teams VALUES (346, 'Netherlands');
INSERT INTO public.teams VALUES (347, 'Argentina');
INSERT INTO public.teams VALUES (348, 'Colombia');
INSERT INTO public.teams VALUES (349, 'Costa Rica');
INSERT INTO public.teams VALUES (350, 'Switzerland');
INSERT INTO public.teams VALUES (351, 'Japan');
INSERT INTO public.teams VALUES (352, 'Mexico');
INSERT INTO public.teams VALUES (353, 'Denmark');
INSERT INTO public.teams VALUES (354, 'Spain');
INSERT INTO public.teams VALUES (355, 'Portugal');
INSERT INTO public.teams VALUES (356, 'Chile');
INSERT INTO public.teams VALUES (357, 'Nigeria');
INSERT INTO public.teams VALUES (358, 'Algeria');
INSERT INTO public.teams VALUES (359, 'Greece');
INSERT INTO public.teams VALUES (360, 'United States');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 64, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 360, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

