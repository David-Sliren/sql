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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100),
    age_in_millions_of_years integer,
    distance_from_earth numeric(8,4),
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    galaxy_type text NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_explorer; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_explorer (
    galaxy_explorer_id integer NOT NULL,
    name character varying(50) NOT NULL,
    is_human boolean NOT NULL,
    exploration_date date,
    budget_millions numeric(8,2),
    galaxy_id integer
);


ALTER TABLE public.galaxy_explorer OWNER TO freecodecamp;

--
-- Name: galaxy_explorer_explorer_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_explorer_explorer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_explorer_explorer_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_explorer_explorer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_explorer_explorer_id_seq OWNED BY public.galaxy_explorer.galaxy_explorer_id;


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100),
    age_in_millions_of_years integer,
    distance_from_earth numeric(15,4),
    planet_id integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100),
    age_in_millions_of_years integer,
    distance_from_earth numeric(15,4),
    star_id integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100),
    age_in_millions_of_years integer,
    distance_from_earth numeric(15,4),
    galaxy_id integer NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_explorer galaxy_explorer_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_explorer ALTER COLUMN galaxy_explorer_id SET DEFAULT nextval('public.galaxy_explorer_explorer_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 10000, 2.5400, false, false, 'Spiral');
INSERT INTO public.galaxy VALUES (2, 'Triangulum', 12000, 2.7300, false, false, 'Spiral');
INSERT INTO public.galaxy VALUES (3, 'Messier 87', 13200, 53.5000, false, true, 'Elliptical');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 13250, 29.3000, false, false, 'Lenticular');
INSERT INTO public.galaxy VALUES (5, 'Cigar Galaxy', 13000, 12.1000, false, false, 'Irregular');
INSERT INTO public.galaxy VALUES (6, 'Via Lactea', 13600, 0.0000, true, false, 'Barred Spiral');


--
-- Data for Name: galaxy_explorer; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_explorer VALUES (1, 'Voyager 1', false, '1977-09-05', 250.00, 1);
INSERT INTO public.galaxy_explorer VALUES (2, 'Hubble Telescope', false, '1990-04-24', 1500.00, 2);
INSERT INTO public.galaxy_explorer VALUES (3, 'Neil Armstrong', true, '1969-07-20', 355.50, 1);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (2, 'Luna', 4500, 0.0000, 10, false, true);
INSERT INTO public.moon VALUES (3, 'Fobos', 4000, 0.0000, 11, false, false);
INSERT INTO public.moon VALUES (4, 'Deimos', 4001, 0.0000, 11, false, false);
INSERT INTO public.moon VALUES (5, 'Io', 4502, 0.0001, 12, false, true);
INSERT INTO public.moon VALUES (6, 'Europa', 4503, 0.0001, 12, false, true);
INSERT INTO public.moon VALUES (7, 'Ganimedes', 4504, 0.0001, 12, false, true);
INSERT INTO public.moon VALUES (8, 'Calisto', 4505, 0.0001, 12, false, true);
INSERT INTO public.moon VALUES (9, 'Titan', 4506, 0.0001, 13, false, true);
INSERT INTO public.moon VALUES (10, 'Encelado', 4507, 0.0001, 13, false, true);
INSERT INTO public.moon VALUES (11, 'Mimas', 4508, 0.0001, 13, false, true);
INSERT INTO public.moon VALUES (12, 'Triton', 4509, 0.0004, 16, false, true);
INSERT INTO public.moon VALUES (13, 'Proteo', 4510, 0.0004, 16, false, false);
INSERT INTO public.moon VALUES (14, 'Sirius-Moon', 200, 8.6001, 15, false, true);
INSERT INTO public.moon VALUES (15, 'Belte-Moon1', 8, 642.5001, 17, false, false);
INSERT INTO public.moon VALUES (16, 'Belte-Moon2', 7, 642.5001, 17, false, false);
INSERT INTO public.moon VALUES (17, 'Exo1-Sat1', 100, 2500000.1000, 18, false, true);
INSERT INTO public.moon VALUES (18, 'Exo1-Sat2', 99, 2500000.1000, 18, false, false);
INSERT INTO public.moon VALUES (19, 'Exo2-Moon', 101, 2500000.2000, 20, false, true);
INSERT INTO public.moon VALUES (20, 'Tri-Moon', 300, 2730000.1000, 21, false, true);
INSERT INTO public.moon VALUES (21, 'M82-Sat', 18, 12000000.1000, 22, false, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (10, 'Tierra', 4540, 0.0000, 2, true, true);
INSERT INTO public.planet VALUES (11, 'Marte', 4600, 0.0000, 2, false, true);
INSERT INTO public.planet VALUES (12, 'Jupiter', 4600, 0.0000, 2, false, true);
INSERT INTO public.planet VALUES (13, 'Saturno', 4600, 0.0000, 2, false, true);
INSERT INTO public.planet VALUES (15, 'Serius b-1', 4850, 8.6001, 3, false, true);
INSERT INTO public.planet VALUES (16, 'Neptuno', 4501, 0.0004, 2, false, true);
INSERT INTO public.planet VALUES (17, 'Belte-Alpha', 9, 642.5001, 4, false, true);
INSERT INTO public.planet VALUES (18, 'M31-Exo1', 101, 2500000.1000, 5, false, true);
INSERT INTO public.planet VALUES (19, 'Venus', 4500, 0.0000, 2, false, true);
INSERT INTO public.planet VALUES (20, 'M31-Exo2', 102, 2500000.2000, 5, false, true);
INSERT INTO public.planet VALUES (21, 'M33-Tri1', 305, 2730000.1000, 6, false, true);
INSERT INTO public.planet VALUES (22, 'M82-Planet', 19, 12000000.1000, 1, false, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'M82-V1', 20, 12000000.0000, 5, false, true);
INSERT INTO public.star VALUES (2, 'Sol', 4600, 0.0000, 6, true, true);
INSERT INTO public.star VALUES (3, 'Sirius', 242, 8.6000, 6, false, true);
INSERT INTO public.star VALUES (4, 'Beltegeuse', 10, 642.5000, 6, false, true);
INSERT INTO public.star VALUES (5, 'M31-V1', 100, 2500000.0000, 1, false, true);
INSERT INTO public.star VALUES (6, 'M33-01', 300, 2730000.0000, 2, false, true);


--
-- Name: galaxy_explorer_explorer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_explorer_explorer_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 22, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy_explorer galaxy_explorer_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_explorer
    ADD CONSTRAINT galaxy_explorer_name_key UNIQUE (name);


--
-- Name: galaxy_explorer galaxy_explorer_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_explorer
    ADD CONSTRAINT galaxy_explorer_pkey PRIMARY KEY (galaxy_explorer_id);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy_explorer galaxy_explorer_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_explorer
    ADD CONSTRAINT galaxy_explorer_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

