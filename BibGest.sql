--
-- PostgreSQL database dump
--

\restrict lYviCVyms14TapyEIX9NcNxbm5eGyID52NhrfHEsHKTgleZXfZiIwvGaK0qU86y

-- Dumped from database version 15.19
-- Dumped by pg_dump version 15.19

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
-- Name: lectores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lectores (
    id integer NOT NULL,
    nombre character varying(120) NOT NULL,
    documento character varying(30) NOT NULL,
    correo character varying(120) NOT NULL
);


--
-- Name: lectores_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lectores_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lectores_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lectores_id_seq OWNED BY public.lectores.id;


--
-- Name: libros; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.libros (
    id integer NOT NULL,
    titulo character varying(120) NOT NULL,
    autor character varying(100) NOT NULL,
    estado character varying(20) DEFAULT 'Disponible'::character varying NOT NULL
);


--
-- Name: libros_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.libros_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: libros_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.libros_id_seq OWNED BY public.libros.id;


--
-- Name: prestamos; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.prestamos (
    id integer NOT NULL,
    libro_id integer NOT NULL,
    lector_id integer NOT NULL,
    fecha_prestamo date NOT NULL,
    fecha_limite date NOT NULL,
    fecha_devolucion_real date,
    estado character varying(20) DEFAULT 'Activo'::character varying NOT NULL,
    CONSTRAINT fecha_devolucion_valida CHECK (((fecha_devolucion_real IS NULL) OR (fecha_devolucion_real >= fecha_prestamo))),
    CONSTRAINT fechas_prestamo_validas CHECK ((fecha_limite >= fecha_prestamo)),
    CONSTRAINT prestamos_estado_check CHECK (((estado)::text = ANY ((ARRAY['Activo'::character varying, 'Devuelto'::character varying])::text[])))
);


--
-- Name: prestamos_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.prestamos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: prestamos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.prestamos_id_seq OWNED BY public.prestamos.id;


--
-- Name: lectores id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lectores ALTER COLUMN id SET DEFAULT nextval('public.lectores_id_seq'::regclass);


--
-- Name: libros id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.libros ALTER COLUMN id SET DEFAULT nextval('public.libros_id_seq'::regclass);


--
-- Name: prestamos id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prestamos ALTER COLUMN id SET DEFAULT nextval('public.prestamos_id_seq'::regclass);


--
-- Data for Name: lectores; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.lectores (id, nombre, documento, correo) FROM stdin;
1	jhon	1234567890	lector1@gmail.com
3	gabin	6542138795	lector2@gmail.com
4	Jorge Alberto	65421387952	lector3@gmail.com
\.


--
-- Data for Name: libros; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.libros (id, titulo, autor, estado) FROM stdin;
3	aurora	desconocido	Disponible
1	El principito	Antoine de Saint-Exupéry	Prestado
4	Satanas	Mario Mendoza	Prestado
5	Cien años de soledad	Gabriel García Márquez	Disponible
6	Rayuela	Julio Cortázar	Disponible
7	Ficciones	Jorge Luis Borges	Disponible
8	Pedro Páramo	Juan Rulfo	Disponible
9	La casa de los espíritus	Isabel Allende	Disponible
10	1984	George Orwell	Disponible
11	Orgullo y prejuicio	Jane Austen	Disponible
12	Crimen y castigo	Fiódor Dostoievski	Disponible
\.


--
-- Data for Name: prestamos; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.prestamos (id, libro_id, lector_id, fecha_prestamo, fecha_limite, fecha_devolucion_real, estado) FROM stdin;
1	1	1	2026-11-09	2026-11-20	2026-11-09	Devuelto
2	3	1	2026-11-09	2026-11-10	2026-11-09	Devuelto
3	1	1	2026-11-09	2026-11-09	\N	Activo
4	4	3	2026-11-09	2026-11-12	\N	Activo
\.


--
-- Name: lectores_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lectores_id_seq', 4, true);


--
-- Name: libros_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.libros_id_seq', 12, true);


--
-- Name: prestamos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.prestamos_id_seq', 4, true);


--
-- Name: lectores lectores_documento_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lectores
    ADD CONSTRAINT lectores_documento_key UNIQUE (documento);


--
-- Name: lectores lectores_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lectores
    ADD CONSTRAINT lectores_pkey PRIMARY KEY (id);


--
-- Name: libros libros_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.libros
    ADD CONSTRAINT libros_pkey PRIMARY KEY (id);


--
-- Name: prestamos prestamos_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prestamos
    ADD CONSTRAINT prestamos_pkey PRIMARY KEY (id);


--
-- Name: prestamos_un_lector_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX prestamos_un_lector_activo ON public.prestamos USING btree (lector_id) WHERE ((estado)::text = 'Activo'::text);


--
-- Name: prestamos_un_libro_activo; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX prestamos_un_libro_activo ON public.prestamos USING btree (libro_id) WHERE ((estado)::text = 'Activo'::text);


--
-- Name: prestamos prestamos_lector_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prestamos
    ADD CONSTRAINT prestamos_lector_id_fkey FOREIGN KEY (lector_id) REFERENCES public.lectores(id) ON DELETE RESTRICT;


--
-- Name: prestamos prestamos_libro_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prestamos
    ADD CONSTRAINT prestamos_libro_id_fkey FOREIGN KEY (libro_id) REFERENCES public.libros(id) ON DELETE RESTRICT;


--
-- PostgreSQL database dump complete
--

\unrestrict lYviCVyms14TapyEIX9NcNxbm5eGyID52NhrfHEsHKTgleZXfZiIwvGaK0qU86y

