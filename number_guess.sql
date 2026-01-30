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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer NOT NULL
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

COPY public.games (game_id, user_id, guesses) FROM stdin;
1	1	13
2	1	12
3	2	207
4	2	14
5	3	861
6	3	690
7	2	170
8	2	816
9	2	968
10	1	21
11	4	392
12	4	181
13	5	861
14	5	690
15	4	163
16	4	760
17	4	770
18	6	775
19	6	418
20	7	533
21	7	955
22	6	760
23	6	526
24	6	232
25	8	691
26	8	484
27	9	220
28	9	393
29	8	746
30	8	127
31	8	914
32	10	135
33	10	562
34	11	630
35	11	584
36	10	761
37	10	826
38	10	474
39	12	855
40	12	948
41	13	512
42	13	532
43	12	295
44	12	828
45	12	409
46	14	13
47	15	552
48	15	148
49	16	123
50	16	614
51	15	94
52	15	75
53	15	148
54	17	848
55	17	64
56	18	981
57	18	515
58	17	876
59	17	824
60	17	276
61	19	518
62	19	626
63	20	355
64	20	145
65	19	445
66	19	80
67	19	231
68	21	301
69	21	639
70	22	383
71	22	115
72	21	792
73	21	124
74	21	276
75	23	11
76	24	627
77	24	889
78	25	131
79	25	602
80	24	159
81	24	303
82	24	791
83	26	13
84	27	945
85	27	397
86	28	623
87	28	557
88	27	623
89	27	609
90	27	856
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.users (user_id, username) FROM stdin;
1	Jose
2	user_1769732031688
3	user_1769732031687
4	user_1769732246668
5	user_1769732246667
6	user_1769732336890
7	user_1769732336889
8	user_1769732397765
9	user_1769732397764
10	user_1769732406875
11	user_1769732406874
12	user_1769732410815
13	user_1769732410814
14	Jota
15	user_1769732489758
16	user_1769732489757
17	user_1769732609194
18	user_1769732609193
19	user_1769732707178
20	user_1769732707177
21	user_1769732773638
22	user_1769732773637
23	Jotinha
24	user_1769732813576
25	user_1769732813575
26	Jota2
27	user_1769732935147
28	user_1769732935146
\.


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 90, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 28, true);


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

