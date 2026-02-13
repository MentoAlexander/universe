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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(8,1),
    distance_from_earth integer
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(8,1),
    distance_from_earth integer,
    planet_id integer NOT NULL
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(8,1),
    distance_from_earth integer,
    star_id integer NOT NULL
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
-- Name: rings; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.rings (
    rings_id integer NOT NULL,
    planet_id integer NOT NULL,
    has_rings boolean,
    name character varying(30)
);


ALTER TABLE public.rings OWNER TO freecodecamp;

--
-- Name: rings_ring_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.rings_ring_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rings_ring_id_seq OWNER TO freecodecamp;

--
-- Name: rings_ring_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.rings_ring_id_seq OWNED BY public.rings.rings_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years numeric(8,1),
    distance_from_earth integer,
    galaxy_id integer NOT NULL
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
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: rings rings_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rings ALTER COLUMN rings_id SET DEFAULT nextval('public.rings_ring_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'A barred spiral galaxy containing our Solar System. It has a central bulge, spiral arms, and a supermassive black hole (Sagittarius A*) at its center.', true, false, 13600.0, 26000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy (M31)', 'The closest large galaxy to the Milky Way. It is also a spiral galaxy and is on a collision course with our galaxy (in about 4–5 billion years).', false, false, 11500.0, 2500000);
INSERT INTO public.galaxy VALUES (3, 'Messier 87 (M87)', 'A massive elliptical galaxy in the Virgo Cluster. Famous for containing one of the largest known supermassive black holes — the first black hole ever imaged.', false, false, 13000.0, 54000000);
INSERT INTO public.galaxy VALUES (5, 'M33 Triangulum Galaxy', 'A relatively small spiral galaxy in the Local Group. It is a satellite galaxy of Andromeda and contains many active star-forming regions.', false, false, 10000.0, 2730000);
INSERT INTO public.galaxy VALUES (6, 'Sombrero Galaxy M104', 'A bright spiral galaxy with a large central bulge and a distinctive dust lane that gives it the appearance of a sombrero hat.', false, false, 13000.0, 31000000);
INSERT INTO public.galaxy VALUES (7, 'Large Magellanic Cloud LMC', 'A dwarf irregular galaxy and satellite of the Milky Way. It is visible to the naked eye from the Southern Hemisphere and contains active star-forming regions like the Tarantula Nebula.', false, false, 13000.0, 163000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth’s only natural satellite, tidally locked to the planet.', false, true, 4500.0, 0, 1);
INSERT INTO public.moon VALUES (2, 'Titan', 'Saturn’s largest moon with a thick atmosphere and lakes of methane.', false, true, 4500.0, 10, 2);
INSERT INTO public.moon VALUES (3, 'Rhea', 'Icy moon of Saturn, second largest after Titan.', false, true, 4500.0, 10, 2);
INSERT INTO public.moon VALUES (4, 'Iapetus', 'Moon with a two-tone surface, notable for its ridge.', false, true, 4500.0, 10, 2);
INSERT INTO public.moon VALUES (5, 'Dione', 'Icy moon with bright wispy terrain and craters.', false, true, 4500.0, 10, 2);
INSERT INTO public.moon VALUES (6, 'Tethys', 'Icy moon with a giant canyon called Ithaca Chasma.', false, true, 4500.0, 10, 2);
INSERT INTO public.moon VALUES (7, 'Enceladus', 'Small moon with geysers and subsurface ocean.', false, true, 4500.0, 10, 2);
INSERT INTO public.moon VALUES (8, 'Mimas', 'Small, heavily cratered icy moon with “Death Star” crater.', false, true, 4500.0, 10, 2);
INSERT INTO public.moon VALUES (9, 'Hyperion', 'Irregular, sponge-like moon.', false, true, 4500.0, 10, 2);
INSERT INTO public.moon VALUES (10, 'Phoebe', 'Retrograde moon with dark surface.', false, true, 4500.0, 10, 2);
INSERT INTO public.moon VALUES (11, 'Triton', 'Largest moon of Neptune, geologically active with cryovolcanism.', false, true, 4500.0, 30, 3);
INSERT INTO public.moon VALUES (12, 'Nereid', 'Moon with a very eccentric orbit around Neptune.', false, true, 4500.0, 30, 3);
INSERT INTO public.moon VALUES (13, 'Proteus', 'Second largest Neptunian moon, irregular and dark.', false, true, 4500.0, 30, 3);
INSERT INTO public.moon VALUES (14, 'Larissa', 'Irregularly shaped inner moon of Neptune.', false, true, 4500.0, 30, 3);
INSERT INTO public.moon VALUES (15, 'Galatea', 'Small inner moon of Neptune, shepherding ring arcs.', false, true, 4500.0, 30, 3);
INSERT INTO public.moon VALUES (16, 'Despina', 'Small moon of Neptune, close to the planet.', false, true, 4500.0, 30, 3);
INSERT INTO public.moon VALUES (17, 'Thalassa', 'Inner moon of Neptune, irregular shape.', false, true, 4500.0, 30, 3);
INSERT INTO public.moon VALUES (18, 'Naiad', 'Closest moon to Neptune, fast orbit.', false, true, 4500.0, 30, 3);
INSERT INTO public.moon VALUES (19, 'Hippocamp', 'Tiny moon recently discovered, near Neptune’s rings.', false, true, 4500.0, 30, 3);
INSERT INTO public.moon VALUES (20, 'Proxima Luna', 'A small rocky moon orbiting the exoplanet Proxima Centauri b.', false, true, 4500.0, 4, 4);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'The only known planet with life', true, true, 4500.0, 0, 1);
INSERT INTO public.planet VALUES (2, 'Saturn', 'A gas giant', false, true, 4500.0, 10, 1);
INSERT INTO public.planet VALUES (3, 'Neptune', '
ice giant', false, true, 4500.0, 30, 1);
INSERT INTO public.planet VALUES (4, 'Proxima centauri b', 'Rocky Exoplanet', false, true, 4800.0, 4, 2);
INSERT INTO public.planet VALUES (5, 'Proxima centauri C', 'Rocky Exoplanet', false, true, 4800.0, 4, 2);
INSERT INTO public.planet VALUES (6, 'Sirus I', 'Gas Gaint', false, true, 200.0, 9, 3);
INSERT INTO public.planet VALUES (7, 'Sirus II', 'Rocky World', false, true, 200.0, 9, 3);
INSERT INTO public.planet VALUES (8, 'Betel Prime', 'Gas giant', false, true, 8.0, 643, 4);
INSERT INTO public.planet VALUES (9, 'Betel Minor', 'Rocky World', false, true, 8.0, 643, 4);
INSERT INTO public.planet VALUES (10, 'Vega I', 'Hot Exoplanet', false, true, 450.0, 25, 5);
INSERT INTO public.planet VALUES (11, 'Vega II', 'Cold Gas Giant', false, true, 450.0, 25, 5);
INSERT INTO public.planet VALUES (12, 'Regel Alpha I', 'Gas Giant', false, true, 8.0, 860, 6);


--
-- Data for Name: rings; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.rings VALUES (1, 2, true, NULL);
INSERT INTO public.rings VALUES (2, 3, true, NULL);
INSERT INTO public.rings VALUES (3, 5, true, NULL);
INSERT INTO public.rings VALUES (4, 6, true, NULL);
INSERT INTO public.rings VALUES (5, 11, true, NULL);
INSERT INTO public.rings VALUES (6, 1, false, NULL);
INSERT INTO public.rings VALUES (7, 4, false, NULL);
INSERT INTO public.rings VALUES (8, 7, false, NULL);
INSERT INTO public.rings VALUES (9, 8, false, NULL);
INSERT INTO public.rings VALUES (10, 9, false, NULL);
INSERT INTO public.rings VALUES (11, 10, false, NULL);
INSERT INTO public.rings VALUES (12, 12, false, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star at the center of our Solar System.', true, true, 4600.0, 0, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'The closest known star to the Sun, a small red dwarf.', false, true, 4500.0, 4, 1);
INSERT INTO public.star VALUES (3, 'Sirus', 'The brightest star visible in Earth’s night sky.', false, true, 242.0, 9, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'a massive red supergiant star nearing the end of its life', false, true, 8.0, 643, 1);
INSERT INTO public.star VALUES (5, 'Vega', 'A bright white main-sequence star in the constellation Lyra', false, true, 455.0, 25, 1);
INSERT INTO public.star VALUES (6, 'Riegel', 'A luminous blue supergiant star in the constellation Orion', false, true, 8.0, 860, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: rings_ring_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.rings_ring_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: rings rings_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rings
    ADD CONSTRAINT rings_name_key UNIQUE (name);


--
-- Name: rings rings_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rings
    ADD CONSTRAINT rings_pkey PRIMARY KEY (rings_id);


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
-- Name: rings rings_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rings
    ADD CONSTRAINT rings_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

