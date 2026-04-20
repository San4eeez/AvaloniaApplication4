--
-- PostgreSQL database dump
--

\restrict 5phf9isT2A2Rr4bCDudaNoST3ju2jrpWftokTa2hwMQAdVbgZbdyVEjQAYwaXeI

-- Dumped from database version 17.8
-- Dumped by pg_dump version 17.8

-- Started on 2026-04-20 14:05:51

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 222 (class 1259 OID 16414)
-- Name: User; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."User" (
    iduser integer NOT NULL,
    login text NOT NULL,
    "Password" text NOT NULL,
    idrole integer NOT NULL
);


ALTER TABLE public."User" OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16413)
-- Name: User_iduser_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."User_iduser_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."User_iduser_seq" OWNER TO postgres;

--
-- TOC entry 4836 (class 0 OID 0)
-- Dependencies: 221
-- Name: User_iduser_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."User_iduser_seq" OWNED BY public."User".iduser;


--
-- TOC entry 224 (class 1259 OID 16428)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    idorder integer NOT NULL,
    iduser integer
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16427)
-- Name: orders_idorder_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_idorder_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_idorder_seq OWNER TO postgres;

--
-- TOC entry 4837 (class 0 OID 0)
-- Dependencies: 223
-- Name: orders_idorder_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_idorder_seq OWNED BY public.orders.idorder;


--
-- TOC entry 218 (class 1259 OID 16396)
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    idproduct integer NOT NULL,
    nameproduct text,
    "Cost" numeric NOT NULL,
    imagepath text
);


ALTER TABLE public.product OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16395)
-- Name: product_idproduct_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.product_idproduct_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_idproduct_seq OWNER TO postgres;

--
-- TOC entry 4838 (class 0 OID 0)
-- Dependencies: 217
-- Name: product_idproduct_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.product_idproduct_seq OWNED BY public.product.idproduct;


--
-- TOC entry 225 (class 1259 OID 16434)
-- Name: product_orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_orders (
    idorder integer NOT NULL,
    idproduct integer NOT NULL
);


ALTER TABLE public.product_orders OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16405)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    idrole integer NOT NULL,
    namerole text NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16404)
-- Name: roles_idrole_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_idrole_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_idrole_seq OWNER TO postgres;

--
-- TOC entry 4839 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_idrole_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_idrole_seq OWNED BY public.roles.idrole;


--
-- TOC entry 4662 (class 2604 OID 16417)
-- Name: User iduser; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User" ALTER COLUMN iduser SET DEFAULT nextval('public."User_iduser_seq"'::regclass);


--
-- TOC entry 4663 (class 2604 OID 16431)
-- Name: orders idorder; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN idorder SET DEFAULT nextval('public.orders_idorder_seq'::regclass);


--
-- TOC entry 4660 (class 2604 OID 16399)
-- Name: product idproduct; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product ALTER COLUMN idproduct SET DEFAULT nextval('public.product_idproduct_seq'::regclass);


--
-- TOC entry 4661 (class 2604 OID 16408)
-- Name: roles idrole; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN idrole SET DEFAULT nextval('public.roles_idrole_seq'::regclass);


--
-- TOC entry 4827 (class 0 OID 16414)
-- Dependencies: 222
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."User" VALUES (1, '1', '1', 1);
INSERT INTO public."User" VALUES (2, '2', '2', 2);


--
-- TOC entry 4829 (class 0 OID 16428)
-- Dependencies: 224
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.orders VALUES (1, 1);


--
-- TOC entry 4823 (class 0 OID 16396)
-- Dependencies: 218
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.product VALUES (3, 'Orange', 1500, '123.png');
INSERT INTO public.product VALUES (2, '212121', 1000, '222.png');


--
-- TOC entry 4830 (class 0 OID 16434)
-- Dependencies: 225
-- Data for Name: product_orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.product_orders VALUES (1, 2);
INSERT INTO public.product_orders VALUES (1, 3);


--
-- TOC entry 4825 (class 0 OID 16405)
-- Dependencies: 220
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.roles VALUES (1, 'Admin');
INSERT INTO public.roles VALUES (2, 'Client');


--
-- TOC entry 4840 (class 0 OID 0)
-- Dependencies: 221
-- Name: User_iduser_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."User_iduser_seq"', 2, true);


--
-- TOC entry 4841 (class 0 OID 0)
-- Dependencies: 223
-- Name: orders_idorder_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_idorder_seq', 1, true);


--
-- TOC entry 4842 (class 0 OID 0)
-- Dependencies: 217
-- Name: product_idproduct_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.product_idproduct_seq', 4, true);


--
-- TOC entry 4843 (class 0 OID 0)
-- Dependencies: 219
-- Name: roles_idrole_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_idrole_seq', 2, true);


--
-- TOC entry 4671 (class 2606 OID 16433)
-- Name: orders orders_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pk PRIMARY KEY (idorder);


--
-- TOC entry 4673 (class 2606 OID 16438)
-- Name: product_orders product_orders_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_orders
    ADD CONSTRAINT product_orders_pk PRIMARY KEY (idorder, idproduct);


--
-- TOC entry 4665 (class 2606 OID 16403)
-- Name: product product_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_pk PRIMARY KEY (idproduct);


--
-- TOC entry 4667 (class 2606 OID 16412)
-- Name: roles roles_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pk PRIMARY KEY (idrole);


--
-- TOC entry 4669 (class 2606 OID 16421)
-- Name: User user_pk; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT user_pk PRIMARY KEY (iduser);


--
-- TOC entry 4675 (class 2606 OID 16439)
-- Name: product_orders product_orders_orders_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_orders
    ADD CONSTRAINT product_orders_orders_fk FOREIGN KEY (idorder) REFERENCES public.orders(idorder);


--
-- TOC entry 4676 (class 2606 OID 16444)
-- Name: product_orders product_orders_product_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_orders
    ADD CONSTRAINT product_orders_product_fk FOREIGN KEY (idproduct) REFERENCES public.product(idproduct);


--
-- TOC entry 4674 (class 2606 OID 16422)
-- Name: User user_roles_fk; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT user_roles_fk FOREIGN KEY (idrole) REFERENCES public.roles(idrole);


-- Completed on 2026-04-20 14:05:51

--
-- PostgreSQL database dump complete
--

\unrestrict 5phf9isT2A2Rr4bCDudaNoST3ju2jrpWftokTa2hwMQAdVbgZbdyVEjQAYwaXeI

