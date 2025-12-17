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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying NOT NULL,
    has_life boolean
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying NOT NULL,
    description text,
    has_life boolean,
    age_in_millions_of_years integer,
    distance_to_earth_in_lightyears numeric
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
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
    name character varying NOT NULL,
    description text,
    has_life boolean,
    age_in_millions_of_years integer,
    distance_to_earth_in_lightyears numeric,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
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
    name character varying NOT NULL,
    description text,
    has_life boolean,
    age_in_millions_of_years integer,
    distance_to_earth_in_lightyears numeric,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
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
    name character varying NOT NULL,
    description text,
    has_life boolean,
    age_in_millions_of_years integer,
    distance_to_earth_in_lightyears numeric,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', false);
INSERT INTO public.asteroid VALUES (2, 'Vesta', false);
INSERT INTO public.asteroid VALUES (3, 'Pallas', false);
INSERT INTO public.asteroid VALUES (4, 'Hygiea', false);
INSERT INTO public.asteroid VALUES (5, 'Bennu', false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home barred spiral galaxy, containing our solar system and billions of stars.', true, 13600, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'The closest major spiral galaxy to ours; it is visible to the naked eye in dark skies.', NULL, 10000, 2537000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'A spiral galaxy and the third-largest member of the Local Group.', NULL, 12000, 2730000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'A lenticular galaxy with a bright nucleus and a large, dark dust lane in its disk.', NULL, 13200, 29000000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'A classic spiral galaxy known for its well-defined arms and interaction with a smaller neighbor.', NULL, 400, 23000000);
INSERT INTO public.galaxy VALUES (6, 'Bodes Galaxy', 'A bright, grand design spiral galaxy located in the constellation Ursa Major.', NULL, 13000, 11800000);
INSERT INTO public.galaxy VALUES (7, 'Centaurus A', 'A prominent lenticular galaxy known for its central supermassive black hole and dust lane.', NULL, 13000, 11000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 'Earth''s natural satellite; stabilizes our planet''s wobble and creates tides.', false, 4530, 0.00000004, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'The larger of the two Martian moons; it orbits closer to its planet than any other moon.', false, 4500, 0.0000238, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smallest moon of Mars; it has a very smooth surface due to a thick layer of regolith.', false, 4500, 0.0000238, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Jupiter''s moon; the most volcanically active world in the solar system.', false, 4500, 0.0000822, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Jupiter''s moon; contains a subsurface salt-water ocean and is a top candidate for life.', NULL, 4500, 0.0000822, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'The largest moon in the solar system; it has its own magnetic field.', false, 4500, 0.0000822, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'The most heavily cratered object in the solar system; an ancient icy world.', false, 4500, 0.0000822, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Saturn''s largest moon; has a thick atmosphere and lakes of liquid methane.', NULL, 4000, 0.0001480, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Saturn''s moon; known for icy geysers that spray water into space.', NULL, 4500, 0.0001480, 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Saturn''s moon; characterized by the massive Herschel crater, making it look like the Death Star.', false, 4500, 0.0001480, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', 'Saturn''s second-largest moon; a highly cratered, icy body.', false, 4500, 0.0001480, 6);
INSERT INTO public.moon VALUES (12, 'Iapetus', 'Saturn''s moon; famous for its "yin-yang" appearance with one dark and one light side.', false, 4500, 0.0001480, 6);
INSERT INTO public.moon VALUES (13, 'Dione', 'Saturn''s moon; features bright ice cliffs and likely a global subsurface ocean.', false, 4500, 0.0001480, 6);
INSERT INTO public.moon VALUES (14, 'Tethys', 'Saturn''s moon; composed almost entirely of water ice with a giant impact trench.', false, 4500, 0.0001480, 6);
INSERT INTO public.moon VALUES (15, 'Hyperion', 'Saturn''s moon; possesses a strange, sponge-like appearance and chaotic rotation.', false, 4500, 0.0001480, 6);
INSERT INTO public.moon VALUES (16, 'Miranda', 'Uranus''s moon; has the most extreme and varied topography in the solar system.', false, 4500, 0.0003065, 7);
INSERT INTO public.moon VALUES (17, 'Ariel', 'Uranus''s brightest moon; surface is covered in deep rift valleys and scarps.', false, 4500, 0.0003065, 7);
INSERT INTO public.moon VALUES (18, 'Umbriel', 'The darkest of Uranus''s large moons; consists mainly of water ice with some rock.', false, 4500, 0.0003065, 7);
INSERT INTO public.moon VALUES (19, 'Titania', 'The largest moon of Uranus; marked by massive canyons and rocky plains.', false, 4500, 0.0003065, 7);
INSERT INTO public.moon VALUES (20, 'Oberon', 'Uranus''s outermost major moon; heavily cratered and geologically stable.', false, 4500, 0.0003065, 7);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest planet, closest to Sun, no atmosphere, extreme temperature fluctuations.', false, 4503, 0.0000096, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Hottest planet due to thick toxic atmosphere and runaway greenhouse effect.', false, 4503, 0.0000043, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'The only known planet to harbor life; surface is 70% liquid water.', true, 4543, 0.0000000, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Red Planet with iron oxide dust; has polar ice caps and evidence of past water.', false, 4603, 0.0000238, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas giant, largest planet in solar system, has a Great Red Spot storm.', false, 4603, 0.0000822, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas giant famous for its extensive, bright ring system of ice and rock.', false, 4503, 0.0001480, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant that rotates on its side; likely due to a massive ancient collision.', false, 4503, 0.0003065, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Farthest major planet, ice giant with supersonic winds and dark storms.', false, 4503, 0.0004651, 1);
INSERT INTO public.planet VALUES (9, 'Pluto', 'Dwarf planet in the Kuiper Belt; has a heart-shaped glacier of nitrogen ice.', false, 4503, 0.0005285, 1);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri b', 'Earth-mass exoplanet in the habitable zone of the nearest star to the Sun.', NULL, 4853, 4.2400000, 2);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1e', 'Rocky exoplanet in a system with 7 Earth-sized worlds; potential for water.', NULL, 7600, 39.4600000, 2);
INSERT INTO public.planet VALUES (12, 'Kepler-186f', 'First Earth-size planet found in the habitable zone of another star.', NULL, 4000, 582.0000000, 2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'The Sun', 'A G-type main-sequence star that provides the energy necessary for life on Earth.', false, 4603, 0.0000158, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'A red dwarf star and the closest known star to our Solar System.', false, 4850, 4.246, 1);
INSERT INTO public.star VALUES (3, 'Sirius A', 'The brightest star in Earth''s night sky, also known as the Dog Star.', false, 242, 8.6, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'A massive red supergiant star in the constellation Orion nearing the end of its life.', false, 10, 642.5, 1);
INSERT INTO public.star VALUES (5, 'Vega', 'A relatively young, blue-white star that was the first star ever to be photographed.', false, 455, 25.04, 1);
INSERT INTO public.star VALUES (6, 'Rigel', 'The most luminous star in our local region of the Milky Way, a blue supergiant.', false, 8, 864.3, 1);
INSERT INTO public.star VALUES (7, 'Alpha Centauri A', 'A solar-type star that is part of the closest star system to Earth.', false, 5400, 4.37, 1);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 5, true);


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
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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

