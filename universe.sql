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
-- Name: celestial_object; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.celestial_object (
    object_id integer NOT NULL,
    name character varying(100) NOT NULL,
    type character varying(50) NOT NULL,
    parent_id integer,
    ra numeric,
    "dec" numeric,
    magnitude numeric,
    distance_light_years numeric,
    mass numeric,
    radius numeric,
    has_life boolean,
    discovery_date text,
    discovered_by character varying(100)
);


ALTER TABLE public.celestial_object OWNER TO freecodecamp;

--
-- Name: celestial_object_object_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.celestial_object_object_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.celestial_object_object_id_seq OWNER TO freecodecamp;

--
-- Name: celestial_object_object_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.celestial_object_object_id_seq OWNED BY public.celestial_object.object_id;


--
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    orbital_period_years numeric,
    is_periodic boolean NOT NULL,
    tail_length_km integer
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_type text,
    age_in_millions_of_years numeric,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    radius_km numeric,
    has_water boolean NOT NULL,
    orbital_period_days integer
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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type text,
    population bigint,
    has_life boolean NOT NULL,
    distance_from_earth bigint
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type text,
    age_in_millions_of_years numeric,
    is_main_sequence boolean NOT NULL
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
-- Name: celestial_object object_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_object ALTER COLUMN object_id SET DEFAULT nextval('public.celestial_object_object_id_seq'::regclass);


--
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: celestial_object; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.celestial_object VALUES (1, 'Milky Way', 'galaxy', NULL, -0.027, -89.568, 0.24, NULL, NULL, NULL, true, NULL, NULL);
INSERT INTO public.celestial_object VALUES (2, 'Andromeda', 'galaxy', NULL, 0.458, -86.209, 2.79, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (3, 'Triangulum', 'galaxy', NULL, 1.087, -82.499, 3.07, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (4, 'Sombrero', 'galaxy', NULL, 1.458, -78.354, -0.93, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (5, 'Whirlpool', 'galaxy', NULL, 2.010, -75.090, 4.92, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (6, 'Messier 87', 'galaxy', NULL, 2.531, -70.675, 1.83, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (7, 'Sun', 'star', 1, 2.999, -67.455, 4.47, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (8, 'Sirius', 'star', 1, 3.492, -63.705, -0.89, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (9, 'Betelgeuse', 'star', 1, 4.122, -58.765, 3.39, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (10, 'Proxima Centauri', 'star', 1, 4.495, -56.298, 0.00, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (11, 'Andromeda Star 1', 'star', 2, 5.043, -52.062, -0.15, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (34, 'Tethys', 'moon', 16, 16.882, 35.809, 2.18, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (35, 'Dione', 'moon', 16, 17.403, 40.644, 4.53, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (36, 'Rhea', 'moon', 16, 17.960, 44.205, 2.12, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (37, 'Titan', 'moon', 16, 18.359, 48.418, 3.93, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (38, 'Iapetus', 'moon', 16, 18.939, 51.310, 2.26, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (39, 'Mercury Moon 1', 'moon', 18, 19.347, 55.046, 3.05, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (40, 'Mercury Moon 2', 'moon', 18, 19.913, 60.085, 1.66, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (41, 'Proxima b Moon 1', 'moon', 19, 20.376, 62.574, 0.87, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (42, 'Andromeda Planet 1 Moon 1', 'moon', 20, 21.020, 66.959, 3.77, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (43, 'Andromeda Planet 2 Moon 1', 'moon', 21, 21.471, 70.156, 3.89, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (44, 'Triangulum Planet 1 Moon 1', 'moon', 22, 21.945, 74.115, 4.92, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (45, 'Halley', 'comet', NULL, 22.516, 77.755, 3.72, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (46, 'Hale-Bopp', 'comet', NULL, 23.055, 82.840, -0.96, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (47, 'Encke', 'comet', NULL, 23.444, 85.945, 4.29, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (12, 'Triangulum Star 1', 'star', 3, 5.522, -48.565, 4.58, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (13, 'Earth', 'planet', 7, 6.064, -43.962, 0.99, NULL, NULL, NULL, true, NULL, NULL);
INSERT INTO public.celestial_object VALUES (14, 'Mars', 'planet', 7, 6.627, -40.958, 0.31, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (15, 'Jupiter', 'planet', 7, 7.175, -36.263, 0.58, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (16, 'Saturn', 'planet', 7, 7.595, -33.039, 1.23, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (17, 'Venus', 'planet', 7, 8.152, -28.699, 0.69, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (18, 'Mercury', 'planet', 7, 8.595, -24.371, 3.37, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (19, 'Proxima b', 'planet', 10, 9.141, -21.048, 1.15, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (20, 'Andromeda Planet 1', 'planet', 11, 9.735, -17.116, 0.76, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (21, 'Andromeda Planet 2', 'planet', 11, 10.127, -13.172, 1.62, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (22, 'Triangulum Planet 1', 'planet', 12, 10.693, -10.248, -0.06, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (23, 'Triangulum Planet 2', 'planet', 12, 11.255, -5.647, 3.37, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (24, 'Triangulum Planet 3', 'planet', 12, 11.746, -2.533, -0.05, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (25, 'Moon', 'moon', 13, 12.225, 1.252, 0.11, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (26, 'Phobos', 'moon', 14, 12.787, 5.480, 2.71, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (27, 'Deimos', 'moon', 14, 13.324, 10.292, 4.88, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (28, 'Io', 'moon', 15, 13.756, 13.851, 0.82, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (29, 'Europa', 'moon', 15, 14.341, 17.007, 0.05, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (30, 'Ganymede', 'moon', 15, 14.856, 20.588, 1.66, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (31, 'Callisto', 'moon', 15, 15.325, 24.572, 3.16, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (32, 'Mimas', 'moon', 16, 15.737, 28.223, 3.52, NULL, NULL, NULL, false, NULL, NULL);
INSERT INTO public.celestial_object VALUES (33, 'Enceladus', 'moon', 16, 16.250, 31.926, 1.33, NULL, NULL, NULL, false, NULL, NULL);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 75.3, true, 24);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 2533, false, 50);
INSERT INTO public.comet VALUES (3, 'Encke', 3.3, true, 10);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 13600, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, false, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 12000, false, true);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Elliptical', 9000, false, true);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 11000, false, true);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Elliptical', 13000, false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, 1737.1, true, 27);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 11.27, false, 0);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 6.2, false, 1);
INSERT INTO public.moon VALUES (4, 'Io', 3, 1821.6, false, 2);
INSERT INTO public.moon VALUES (5, 'Europa', 3, 1560.8, true, 4);
INSERT INTO public.moon VALUES (6, 'Ganymede', 3, 2634.1, true, 7);
INSERT INTO public.moon VALUES (7, 'Callisto', 3, 2410.3, false, 17);
INSERT INTO public.moon VALUES (8, 'Mimas', 4, 198.2, false, 1);
INSERT INTO public.moon VALUES (9, 'Enceladus', 4, 252.1, true, 1);
INSERT INTO public.moon VALUES (10, 'Tethys', 4, 531.1, false, 2);
INSERT INTO public.moon VALUES (11, 'Dione', 4, 561.4, false, 3);
INSERT INTO public.moon VALUES (12, 'Rhea', 4, 763.8, false, 5);
INSERT INTO public.moon VALUES (13, 'Titan', 4, 2574.7, true, 16);
INSERT INTO public.moon VALUES (14, 'Iapetus', 4, 734.5, false, 79);
INSERT INTO public.moon VALUES (15, 'Mercury Moon 1', 6, 10, false, 10);
INSERT INTO public.moon VALUES (16, 'Mercury Moon 2', 6, 15, false, 12);
INSERT INTO public.moon VALUES (17, 'Proxima b Moon 1', 7, 100, false, 20);
INSERT INTO public.moon VALUES (18, 'Andromeda Planet 1 Moon 1', 8, 200, false, 30);
INSERT INTO public.moon VALUES (19, 'Andromeda Planet 2 Moon 1', 9, 150, false, 40);
INSERT INTO public.moon VALUES (20, 'Triangulum Planet 1 Moon 1', 10, 180, false, 50);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 'Terrestrial', 8000000000, true, 0);
INSERT INTO public.planet VALUES (2, 'Mars', 1, 'Terrestrial', 0, false, 225);
INSERT INTO public.planet VALUES (3, 'Jupiter', 1, 'Gas Giant', 0, false, 778);
INSERT INTO public.planet VALUES (4, 'Saturn', 1, 'Gas Giant', 0, false, 1427);
INSERT INTO public.planet VALUES (5, 'Venus', 1, 'Terrestrial', 0, false, 108);
INSERT INTO public.planet VALUES (6, 'Mercury', 1, 'Terrestrial', 0, false, 58);
INSERT INTO public.planet VALUES (7, 'Proxima b', 4, 'Terrestrial', 0, false, 4);
INSERT INTO public.planet VALUES (8, 'Andromeda Planet 1', 5, 'Gas Giant', 0, false, 2500000);
INSERT INTO public.planet VALUES (9, 'Andromeda Planet 2', 5, 'Terrestrial', 0, false, 2500000);
INSERT INTO public.planet VALUES (10, 'Triangulum Planet 1', 6, 'Gas Giant', 0, false, 3000000);
INSERT INTO public.planet VALUES (11, 'Triangulum Planet 2', 6, 'Terrestrial', 0, false, 3000000);
INSERT INTO public.planet VALUES (12, 'Triangulum Planet 3', 6, 'Terrestrial', 0, false, 3000000);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G-type', 4600, true);
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'A-type', 242, true);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'Red Supergiant', 8, false);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 1, 'M-type', 4850, true);
INSERT INTO public.star VALUES (5, 'Andromeda Star 1', 2, 'G-type', 5000, true);
INSERT INTO public.star VALUES (6, 'Triangulum Star 1', 3, 'K-type', 7000, true);


--
-- Name: celestial_object_object_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.celestial_object_object_id_seq', 47, true);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: celestial_object celestial_object_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_object
    ADD CONSTRAINT celestial_object_name_key UNIQUE (name);


--
-- Name: celestial_object celestial_object_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_object
    ADD CONSTRAINT celestial_object_pkey PRIMARY KEY (object_id);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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
-- Name: celestial_object celestial_object_parent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.celestial_object
    ADD CONSTRAINT celestial_object_parent_id_fkey FOREIGN KEY (parent_id) REFERENCES public.celestial_object(object_id);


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

