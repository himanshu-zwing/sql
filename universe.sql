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
    name character varying(60) NOT NULL,
    age integer NOT NULL,
    size integer,
    is_ours boolean DEFAULT false
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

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
    name character varying(60) NOT NULL,
    color character varying(30),
    description text,
    planet_id integer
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
    name character varying(60) NOT NULL,
    has_moon boolean,
    moon_count integer NOT NULL,
    description text,
    star_id integer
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
    name character varying(60) NOT NULL,
    count numeric NOT NULL,
    description text,
    galaxy_id integer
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
-- Name: sun; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.sun (
    sun_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age integer NOT NULL,
    size integer
);


ALTER TABLE public.sun OWNER TO freecodecamp;

--
-- Name: sun_sun_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.sun_sun_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.sun_sun_id_seq OWNER TO freecodecamp;

--
-- Name: sun_sun_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.sun_sun_id_seq OWNED BY public.sun.sun_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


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
-- Name: sun sun_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun ALTER COLUMN sun_id SET DEFAULT nextval('public.sun_sun_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 14, 105700, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10, 220000, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12, 60000, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 0, 76000, false);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 13, 50000, false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 13, 240000, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Gray', 'Earths natural satellite', 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Dark Gray', 'Largest moon of Mars', 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Brown', 'Small outer moon of Mars', 2);
INSERT INTO public.moon VALUES (5, 'Io', 'Yellow', 'Volcanically active moon of Jupiter', 3);
INSERT INTO public.moon VALUES (6, 'Europa', 'White', 'Icy moon of Jupiter', 3);
INSERT INTO public.moon VALUES (7, 'Ganymede', 'Gray', 'Largest moon in the Solar System', 3);
INSERT INTO public.moon VALUES (8, 'Callisto', 'Dark Gray', 'Heavily cratered moon of Jupiter', 3);
INSERT INTO public.moon VALUES (9, 'Titan', 'Orange', 'Largest moon of Saturn', 3);
INSERT INTO public.moon VALUES (10, 'Enceladus', 'White', 'Moon with icy geysers', 3);
INSERT INTO public.moon VALUES (11, 'Mimas', 'Gray', 'Small moon of Saturn', 3);
INSERT INTO public.moon VALUES (12, 'Rhea', 'Gray', 'Second-largest moon of Saturn', 3);
INSERT INTO public.moon VALUES (13, 'Dione', 'White', 'Icy moon of Saturn', 3);
INSERT INTO public.moon VALUES (14, 'Tethys', 'Light Gray', 'Moon with a large impact crater', 3);
INSERT INTO public.moon VALUES (15, 'Iapetus', 'Black and White', 'Two-toned moon of Saturn', 3);
INSERT INTO public.moon VALUES (16, 'Hyperion', 'Brown', 'Irregular moon of Saturn', 3);
INSERT INTO public.moon VALUES (17, 'Titania', 'Gray', 'Largest moon of Uranus', 3);
INSERT INTO public.moon VALUES (18, 'Oberon', 'Dark Gray', 'Outer moon of Uranus', 3);
INSERT INTO public.moon VALUES (19, 'Ariel', 'White', 'Bright moon of Uranus', 3);
INSERT INTO public.moon VALUES (20, 'Umbriel', 'Dark Gray', 'Dark moon of Uranus', 3);
INSERT INTO public.moon VALUES (21, 'Miranda', 'Gray', 'Small moon of Uranus', 3);
INSERT INTO public.moon VALUES (22, 'Proteus', 'Gray', 'Moon of Neptune', 3);
INSERT INTO public.moon VALUES (23, 'Nereid', 'Gray', 'Irregular moon of Neptune', 3);
INSERT INTO public.moon VALUES (24, 'Charon', 'Brown', 'Largest moon of Pluto', 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', true, 1, 'Home planet with abundant life', 1);
INSERT INTO public.planet VALUES (2, 'Mars', true, 2, 'Known as the Red Planet', 2);
INSERT INTO public.planet VALUES (3, 'Venus', false, 0, 'Hottest planet in the Solar System', 3);
INSERT INTO public.planet VALUES (4, 'Mercury', false, 0, 'Closest planet to the Sun', 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', true, 95, 'Largest planet in the Solar System', 1);
INSERT INTO public.planet VALUES (6, 'Saturn', true, 146, 'Known for its prominent rings', 1);
INSERT INTO public.planet VALUES (7, 'Uranus', true, 28, 'Ice giant with a tilted axis', 1);
INSERT INTO public.planet VALUES (8, 'Neptune', true, 16, 'Farthest known planet from the Sun', 1);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', false, 0, 'Confirmed exoplanet in the habitable zone', 2);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri b', false, 0, 'Exoplanet orbiting Proxima Centauri', 2);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1e', false, 0, 'Rocky exoplanet in the TRAPPIST-1 system', 3);
INSERT INTO public.planet VALUES (12, 'Gliese 667 Cc', false, 0, 'Potentially habitable exoplanet', 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'Star at the center of the Solar System', 1);
INSERT INTO public.star VALUES (2, 'Sirius', 2, 'Brightest star in the night sky', 2);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 3, 'Red supergiant star', 3);
INSERT INTO public.star VALUES (4, 'Rigel', 4, 'Blue supergiant star', 4);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 5, 'Closest known star to the Sun', 5);
INSERT INTO public.star VALUES (6, 'Vega', 6, 'Bright star in the Lyra constellation', 6);


--
-- Data for Name: sun; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.sun VALUES (1, 'Sun', 5, 1392700);
INSERT INTO public.sun VALUES (2, 'Alpha Centauri A', 5, 1700000);
INSERT INTO public.sun VALUES (3, 'Sirius A', 0, 2380000);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: sun_sun_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.sun_sun_id_seq', 3, true);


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
-- Name: sun sun_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun
    ADD CONSTRAINT sun_name_key UNIQUE (name);


--
-- Name: sun sun_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.sun
    ADD CONSTRAINT sun_pkey PRIMARY KEY (sun_id);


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

