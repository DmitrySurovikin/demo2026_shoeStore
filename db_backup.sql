--
-- PostgreSQL database dump
--

-- Dumped from database version 17.2
-- Dumped by pg_dump version 17.2

-- Started on 2026-02-06 18:59:51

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

--
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA public;


--
-- TOC entry 4966 (class 0 OID 0)
-- Dependencies: 4
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS 'standard public schema';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 237 (class 1259 OID 28931)
-- Name: accounts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.accounts (
    id integer NOT NULL,
    role_id integer,
    full_name character varying(100),
    login character varying(50),
    password character varying(50)
);


--
-- TOC entry 238 (class 1259 OID 28934)
-- Name: accounts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.accounts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4967 (class 0 OID 0)
-- Dependencies: 238
-- Name: accounts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.accounts_id_seq OWNED BY public.accounts.id;


--
-- TOC entry 228 (class 1259 OID 28912)
-- Name: categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name character varying(100)
);


--
-- TOC entry 229 (class 1259 OID 28915)
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4968 (class 0 OID 0)
-- Dependencies: 229
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 217 (class 1259 OID 28889)
-- Name: customer_orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customer_orders (
    id integer NOT NULL,
    date_of_order date,
    date_of_delivery date,
    point_of_delivery_id integer,
    user_id integer,
    code character varying(50),
    order_status_id integer
);


--
-- TOC entry 218 (class 1259 OID 28892)
-- Name: customer_orders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.customer_orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4969 (class 0 OID 0)
-- Dependencies: 218
-- Name: customer_orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.customer_orders_id_seq OWNED BY public.customer_orders.id;


--
-- TOC entry 226 (class 1259 OID 28908)
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.manufacturers (
    id integer NOT NULL,
    name character varying(100)
);


--
-- TOC entry 227 (class 1259 OID 28911)
-- Name: manufacturers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.manufacturers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4970 (class 0 OID 0)
-- Dependencies: 227
-- Name: manufacturers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.manufacturers_id_seq OWNED BY public.manufacturers.id;


--
-- TOC entry 221 (class 1259 OID 28897)
-- Name: order_details; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_details (
    oder_id integer NOT NULL,
    tovar_id character varying(100) NOT NULL,
    quantity integer
);


--
-- TOC entry 222 (class 1259 OID 28900)
-- Name: pickup_points; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pickup_points (
    id integer NOT NULL,
    name character varying(100)
);


--
-- TOC entry 223 (class 1259 OID 28903)
-- Name: pickup_points_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pickup_points_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4971 (class 0 OID 0)
-- Dependencies: 223
-- Name: pickup_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pickup_points_id_seq OWNED BY public.pickup_points.id;


--
-- TOC entry 230 (class 1259 OID 28916)
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    article character varying(50) NOT NULL,
    tovar_type_id integer,
    unitofmeasure_id integer,
    cost integer,
    postavshik_id integer,
    proizvoditel_id integer,
    tovar_cathegory_id integer,
    discount integer,
    count integer,
    descryption character varying(200),
    photo character varying(100)
);


--
-- TOC entry 235 (class 1259 OID 28927)
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name character varying(100)
);


--
-- TOC entry 236 (class 1259 OID 28930)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4972 (class 0 OID 0)
-- Dependencies: 236
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 231 (class 1259 OID 28919)
-- Name: shoe_types; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.shoe_types (
    id integer NOT NULL,
    name character varying(100)
);


--
-- TOC entry 232 (class 1259 OID 28922)
-- Name: shoe_types_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.shoe_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4973 (class 0 OID 0)
-- Dependencies: 232
-- Name: shoe_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.shoe_types_id_seq OWNED BY public.shoe_types.id;


--
-- TOC entry 219 (class 1259 OID 28893)
-- Name: statuses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.statuses (
    id integer NOT NULL,
    name character varying(100)
);


--
-- TOC entry 220 (class 1259 OID 28896)
-- Name: statuses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.statuses_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4974 (class 0 OID 0)
-- Dependencies: 220
-- Name: statuses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.statuses_id_seq OWNED BY public.statuses.id;


--
-- TOC entry 224 (class 1259 OID 28904)
-- Name: suppliers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.suppliers (
    id integer NOT NULL,
    name character varying(100)
);


--
-- TOC entry 225 (class 1259 OID 28907)
-- Name: suppliers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.suppliers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4975 (class 0 OID 0)
-- Dependencies: 225
-- Name: suppliers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.suppliers_id_seq OWNED BY public.suppliers.id;


--
-- TOC entry 233 (class 1259 OID 28923)
-- Name: units; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.units (
    id integer NOT NULL,
    name character varying(50)
);


--
-- TOC entry 234 (class 1259 OID 28926)
-- Name: units_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.units_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4976 (class 0 OID 0)
-- Dependencies: 234
-- Name: units_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.units_id_seq OWNED BY public.units.id;


--
-- TOC entry 4757 (class 2604 OID 29038)
-- Name: accounts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.accounts ALTER COLUMN id SET DEFAULT nextval('public.accounts_id_seq'::regclass);


--
-- TOC entry 4753 (class 2604 OID 29034)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 4748 (class 2604 OID 29029)
-- Name: customer_orders id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_orders ALTER COLUMN id SET DEFAULT nextval('public.customer_orders_id_seq'::regclass);


--
-- TOC entry 4752 (class 2604 OID 29033)
-- Name: manufacturers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.manufacturers ALTER COLUMN id SET DEFAULT nextval('public.manufacturers_id_seq'::regclass);


--
-- TOC entry 4750 (class 2604 OID 29031)
-- Name: pickup_points id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pickup_points ALTER COLUMN id SET DEFAULT nextval('public.pickup_points_id_seq'::regclass);


--
-- TOC entry 4756 (class 2604 OID 29037)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 4754 (class 2604 OID 29035)
-- Name: shoe_types id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shoe_types ALTER COLUMN id SET DEFAULT nextval('public.shoe_types_id_seq'::regclass);


--
-- TOC entry 4749 (class 2604 OID 29030)
-- Name: statuses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.statuses ALTER COLUMN id SET DEFAULT nextval('public.statuses_id_seq'::regclass);


--
-- TOC entry 4751 (class 2604 OID 29032)
-- Name: suppliers id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN id SET DEFAULT nextval('public.suppliers_id_seq'::regclass);


--
-- TOC entry 4755 (class 2604 OID 29036)
-- Name: units id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.units ALTER COLUMN id SET DEFAULT nextval('public.units_id_seq'::regclass);


--
-- TOC entry 4959 (class 0 OID 28931)
-- Dependencies: 237
-- Data for Name: accounts; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.accounts VALUES (1, 1, 'Никифорова Весения Николаевна', '94d5ous@gmail.com', 'uzWC67');
INSERT INTO public.accounts VALUES (2, 1, 'Сазонов Руслан Германович', 'uth4iz@mail.com', '2L6KZG');
INSERT INTO public.accounts VALUES (3, 1, 'Одинцов Серафим Артёмович', 'yzls62@outlook.com', 'JlFRCZ');
INSERT INTO public.accounts VALUES (4, 2, 'Степанов Михаил Артёмович', '1diph5e@tutanota.com', '8ntwUp');
INSERT INTO public.accounts VALUES (5, 2, 'Ворсин Петр Евгеньевич', 'tjde7c@yahoo.com', 'YOyhfR');
INSERT INTO public.accounts VALUES (6, 2, 'Старикова Елена Павловна', 'wpmrc3do@tutanota.com', 'RSbvHv');
INSERT INTO public.accounts VALUES (7, 3, 'Михайлюк Анна Вячеславовна', '5d4zbu@tutanota.com', 'rwVDh9');
INSERT INTO public.accounts VALUES (8, 3, 'Ситдикова Елена Анатольевна', 'ptec8ym@yahoo.com', 'LdNyos');
INSERT INTO public.accounts VALUES (9, 3, 'Ворсин Петр Евгеньевич', '1qz4kw@mail.com', 'gynQMT');
INSERT INTO public.accounts VALUES (10, 3, 'Старикова Елена Павловна', '4np6se@mail.com', 'AtnDjr');


--
-- TOC entry 4950 (class 0 OID 28912)
-- Dependencies: 228
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.categories VALUES (1, 'Женская обувь');
INSERT INTO public.categories VALUES (2, 'Мужская обувь');


--
-- TOC entry 4939 (class 0 OID 28889)
-- Dependencies: 217
-- Data for Name: customer_orders; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.customer_orders VALUES (2, '2022-09-28', '2025-04-21', 11, 1, '902', 1);
INSERT INTO public.customer_orders VALUES (3, '2025-03-21', '2025-04-22', 2, 2, '903', 1);
INSERT INTO public.customer_orders VALUES (4, '2025-02-20', '2025-04-23', 11, 3, '904', 1);
INSERT INTO public.customer_orders VALUES (5, '2025-03-17', '2025-04-24', 2, 4, '905', 1);
INSERT INTO public.customer_orders VALUES (6, '2025-03-01', '2025-04-25', 15, 1, '906', 1);
INSERT INTO public.customer_orders VALUES (7, '2025-03-02', '2025-04-26', 3, 2, '907', 1);
INSERT INTO public.customer_orders VALUES (9, '2025-04-02', '2025-04-28', 5, 4, '909', 2);
INSERT INTO public.customer_orders VALUES (10, '2025-04-03', '2025-04-30', 19, 4, '910', 2);
INSERT INTO public.customer_orders VALUES (8, '2025-03-31', '2025-04-27', 19, 3, '908', 1);
INSERT INTO public.customer_orders VALUES (1, '2025-02-27', '2025-04-29', 1, 4, '901', 2);


--
-- TOC entry 4948 (class 0 OID 28908)
-- Dependencies: 226
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.manufacturers VALUES (1, 'Kari');
INSERT INTO public.manufacturers VALUES (2, 'Marco Tozzi');
INSERT INTO public.manufacturers VALUES (3, 'Рос');
INSERT INTO public.manufacturers VALUES (4, 'Rieker');
INSERT INTO public.manufacturers VALUES (5, 'Alessio Nesca');
INSERT INTO public.manufacturers VALUES (6, 'CROSBY');


--
-- TOC entry 4943 (class 0 OID 28897)
-- Dependencies: 221
-- Data for Name: order_details; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.order_details VALUES (1, 'А112Т4', 2);
INSERT INTO public.order_details VALUES (1, 'F635R4', 2);
INSERT INTO public.order_details VALUES (2, 'H782T5', 1);
INSERT INTO public.order_details VALUES (2, 'G783F5', 1);
INSERT INTO public.order_details VALUES (3, 'J384T6', 10);
INSERT INTO public.order_details VALUES (3, 'D572U8', 10);
INSERT INTO public.order_details VALUES (4, 'F572H7', 5);
INSERT INTO public.order_details VALUES (4, 'D329H3', 4);
INSERT INTO public.order_details VALUES (5, 'А112Т4', 2);
INSERT INTO public.order_details VALUES (5, 'F635R4', 2);
INSERT INTO public.order_details VALUES (6, 'H782T5', 1);
INSERT INTO public.order_details VALUES (6, 'G783F5', 1);
INSERT INTO public.order_details VALUES (7, 'J384T6', 10);
INSERT INTO public.order_details VALUES (7, 'D572U8', 10);
INSERT INTO public.order_details VALUES (8, 'F572H7', 5);
INSERT INTO public.order_details VALUES (8, 'D329H3', 4);
INSERT INTO public.order_details VALUES (9, 'B320R5', 5);
INSERT INTO public.order_details VALUES (9, 'G432E4', 1);
INSERT INTO public.order_details VALUES (10, 'S213E3', 5);
INSERT INTO public.order_details VALUES (10, 'E482R4', 5);


--
-- TOC entry 4944 (class 0 OID 28900)
-- Dependencies: 222
-- Data for Name: pickup_points; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.pickup_points VALUES (1, '420151, г. Лесной, ул. Вишневая, 32');
INSERT INTO public.pickup_points VALUES (2, '125061, г. Лесной, ул. Подгорная, 8');
INSERT INTO public.pickup_points VALUES (3, '630370, г. Лесной, ул. Шоссейная, 24');
INSERT INTO public.pickup_points VALUES (4, '400562, г. Лесной, ул. Зеленая, 32');
INSERT INTO public.pickup_points VALUES (5, '614510, г. Лесной, ул. Маяковского, 47');
INSERT INTO public.pickup_points VALUES (6, '410542, г. Лесной, ул. Светлая, 46');
INSERT INTO public.pickup_points VALUES (7, '620839, г. Лесной, ул. Цветочная, 8');
INSERT INTO public.pickup_points VALUES (8, '443890, г. Лесной, ул. Коммунистическая, 1');
INSERT INTO public.pickup_points VALUES (9, '603379, г. Лесной, ул. Спортивная, 46');
INSERT INTO public.pickup_points VALUES (10, '603721, г. Лесной, ул. Гоголя, 41');
INSERT INTO public.pickup_points VALUES (11, '410172, г. Лесной, ул. Северная, 13');
INSERT INTO public.pickup_points VALUES (12, '614611, г. Лесной, ул. Молодежная, 50');
INSERT INTO public.pickup_points VALUES (13, '454311, г.Лесной, ул. Новая, 19');
INSERT INTO public.pickup_points VALUES (14, '660007, г.Лесной, ул. Октябрьская, 19');
INSERT INTO public.pickup_points VALUES (15, '603036, г. Лесной, ул. Садовая, 4');
INSERT INTO public.pickup_points VALUES (16, '394060, г.Лесной, ул. Фрунзе, 43');
INSERT INTO public.pickup_points VALUES (17, '410661, г. Лесной, ул. Школьная, 50');
INSERT INTO public.pickup_points VALUES (18, '625590, г. Лесной, ул. Коммунистическая, 20');
INSERT INTO public.pickup_points VALUES (19, '625683, г. Лесной, ул. 8 Марта');
INSERT INTO public.pickup_points VALUES (20, '450983, г.Лесной, ул. Комсомольская, 26');
INSERT INTO public.pickup_points VALUES (21, '394782, г. Лесной, ул. Чехова, 3');
INSERT INTO public.pickup_points VALUES (22, '603002, г. Лесной, ул. Дзержинского, 28');
INSERT INTO public.pickup_points VALUES (23, '450558, г. Лесной, ул. Набережная, 30');
INSERT INTO public.pickup_points VALUES (24, '344288, г. Лесной, ул. Чехова, 1');
INSERT INTO public.pickup_points VALUES (25, '614164, г.Лесной,  ул. Степная, 30');
INSERT INTO public.pickup_points VALUES (26, '394242, г. Лесной, ул. Коммунистическая, 43');
INSERT INTO public.pickup_points VALUES (27, '660540, г. Лесной, ул. Солнечная, 25');
INSERT INTO public.pickup_points VALUES (28, '125837, г. Лесной, ул. Шоссейная, 40');
INSERT INTO public.pickup_points VALUES (29, '125703, г. Лесной, ул. Партизанская, 49');
INSERT INTO public.pickup_points VALUES (30, '625283, г. Лесной, ул. Победы, 46');
INSERT INTO public.pickup_points VALUES (31, '614753, г. Лесной, ул. Полевая, 35');
INSERT INTO public.pickup_points VALUES (32, '426030, г. Лесной, ул. Маяковского, 44');
INSERT INTO public.pickup_points VALUES (33, '450375, г. Лесной ул. Клубная, 44');
INSERT INTO public.pickup_points VALUES (34, '625560, г. Лесной, ул. Некрасова, 12');
INSERT INTO public.pickup_points VALUES (35, '630201, г. Лесной, ул. Комсомольская, 17');
INSERT INTO public.pickup_points VALUES (36, '190949, г. Лесной, ул. Мичурина, 26');


--
-- TOC entry 4952 (class 0 OID 28916)
-- Dependencies: 230
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.products VALUES ('H782T5', 2, 1, 4499, 1, 1, 1, 4, 5, 'Туфли kari мужские классика MYZ21AW-450A, размер 43, цвет: черный', '3.jpg');
INSERT INTO public.products VALUES ('G783F5', 1, 1, 5900, 1, 3, 2, 2, 8, 'Мужские ботинки Рос-Обувь кожаные с натуральным мехом', '4.jpg');
INSERT INTO public.products VALUES ('J384T6', 1, 1, 3800, 2, 4, 2, 2, 16, 'B3430/14 Полуботинки мужские Rieker', '5.jpg');
INSERT INTO public.products VALUES ('D572U8', 3, 1, 4100, 2, 3, 2, 3, 6, '129615-4 Кроссовки мужские', '6.jpg');
INSERT INTO public.products VALUES ('F572H7', 2, 1, 2700, 1, 2, 1, 2, 14, 'Туфли Marco Tozzi женские летние, размер 39, цвет черный', '7.jpg');
INSERT INTO public.products VALUES ('D329H3', 4, 1, 1890, 2, 5, 1, 4, 4, 'Полуботинки Alessio Nesca женские 3-30797-47, размер 37, цвет: бордовый', '8.jpg');
INSERT INTO public.products VALUES ('B320R5', 2, 1, 4300, 1, 4, 1, 2, 6, 'Туфли Rieker женские демисезонные, размер 41, цвет коричневый', '9.jpg');
INSERT INTO public.products VALUES ('G432E4', 2, 1, 2800, 1, 1, 1, 3, 15, 'Туфли kari женские TR-YR-413017, размер 37, цвет: черный', '10.jpg');
INSERT INTO public.products VALUES ('S213E3', 4, 1, 2156, 2, 6, 2, 3, 6, '407700/01-01 Полуботинки мужские CROSBY', NULL);
INSERT INTO public.products VALUES ('E482R4', 4, 1, 1800, 1, 1, 1, 2, 14, 'Полуботинки kari женские MYZ20S-149, размер 41, цвет: черный', NULL);
INSERT INTO public.products VALUES ('S634B5', 5, 1, 5500, 2, 6, 2, 3, 0, 'Кеды Caprice мужские демисезонные, размер 42, цвет черный', NULL);
INSERT INTO public.products VALUES ('K345R4', 4, 1, 2100, 2, 6, 2, 2, 3, '407700/01-02 Полуботинки мужские CROSBY', NULL);
INSERT INTO public.products VALUES ('O754F4', 2, 1, 5400, 2, 4, 1, 4, 18, 'Туфли женские демисезонные Rieker артикул 55073-68/37', NULL);
INSERT INTO public.products VALUES ('G531F4', 1, 1, 6600, 1, 1, 1, 12, 9, 'Ботинки женские зимние ROMER арт. 893167-01 Черный', NULL);
INSERT INTO public.products VALUES ('J542F5', 6, 1, 500, 1, 1, 2, 13, 0, 'Тапочки мужские Арт.70701-55-67син р.41', NULL);
INSERT INTO public.products VALUES ('B431R5', 1, 1, 2700, 2, 4, 2, 2, 5, 'Мужские кожаные ботинки/мужские ботинки', NULL);
INSERT INTO public.products VALUES ('P764G4', 2, 1, 6800, 1, 6, 1, 15, 15, 'Туфли женские, ARGO, размер 38', NULL);
INSERT INTO public.products VALUES ('C436G5', 1, 1, 10200, 1, 5, 1, 15, 9, 'Ботинки женские, ARGO, размер 40', NULL);
INSERT INTO public.products VALUES ('F427R5', 1, 1, 11800, 2, 4, 1, 15, 11, 'Ботинки на молнии с декоративной пряжкой FRAU', NULL);
INSERT INTO public.products VALUES ('N457T5', 4, 1, 4600, 1, 6, 1, 3, 13, 'Полуботинки Ботинки черные зимние, мех', NULL);
INSERT INTO public.products VALUES ('D364R4', 2, 1, 12400, 1, 1, 1, 16, 5, 'Туфли Luiza Belly женские Kate-lazo черные из натуральной замши', NULL);
INSERT INTO public.products VALUES ('S326R5', 6, 1, 9900, 2, 6, 2, 17, 15, 'Мужские кожаные тапочки Профиль С.Дали ', NULL);
INSERT INTO public.products VALUES ('L754R4', 4, 1, 1700, 1, 1, 1, 2, 7, 'Полуботинки kari женские WB2020SS-26, размер 38, цвет: черный', NULL);
INSERT INTO public.products VALUES ('M542T5', 3, 1, 2800, 2, 4, 2, 18, 3, 'Кроссовки мужские TOFA', NULL);
INSERT INTO public.products VALUES ('D268G5', 2, 1, 4399, 2, 4, 1, 3, 12, 'Туфли Rieker женские демисезонные, размер 36, цвет коричневый', NULL);
INSERT INTO public.products VALUES ('T324F5', 7, 1, 4699, 1, 6, 1, 2, 5, 'Сапоги замша Цвет: синий', NULL);
INSERT INTO public.products VALUES ('K358H6', 6, 1, 599, 1, 4, 2, 20, 2, 'Тапочки мужские син р.41', NULL);
INSERT INTO public.products VALUES ('H535R5', 1, 1, 2300, 2, 4, 1, 2, 7, 'Женские Ботинки демисезонные', NULL);
INSERT INTO public.products VALUES ('F635R4', 1, 1, 3244, 2, 2, 1, 2, 13, 'Ботинки Marco Tozzi женские демисезонные, размер 39, цвет бежевый', '2.jpg');
INSERT INTO public.products VALUES ('А112Т4', 2, 1, 4988, 1, 1, 1, 3, 5, 'Женские Ботинки демисезонные kari', '1.jpg');


--
-- TOC entry 4957 (class 0 OID 28927)
-- Dependencies: 235
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.roles VALUES (1, 'Админитратор');
INSERT INTO public.roles VALUES (2, 'Менеджер');
INSERT INTO public.roles VALUES (3, 'Авторизированный клиент');


--
-- TOC entry 4953 (class 0 OID 28919)
-- Dependencies: 231
-- Data for Name: shoe_types; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.shoe_types VALUES (1, 'Ботинки');
INSERT INTO public.shoe_types VALUES (2, 'Туфли');
INSERT INTO public.shoe_types VALUES (3, 'Кроссовки');
INSERT INTO public.shoe_types VALUES (4, 'Полуботинки');
INSERT INTO public.shoe_types VALUES (5, 'Кеды');
INSERT INTO public.shoe_types VALUES (6, 'Тапочки');
INSERT INTO public.shoe_types VALUES (7, 'Сапоги');


--
-- TOC entry 4941 (class 0 OID 28893)
-- Dependencies: 219
-- Data for Name: statuses; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.statuses VALUES (2, 'Новый ');
INSERT INTO public.statuses VALUES (1, 'Завершен');


--
-- TOC entry 4946 (class 0 OID 28904)
-- Dependencies: 224
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.suppliers VALUES (1, 'Kari');
INSERT INTO public.suppliers VALUES (2, 'Обувь для вас');


--
-- TOC entry 4955 (class 0 OID 28923)
-- Dependencies: 233
-- Data for Name: units; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.units VALUES (1, 'шт.');


--
-- TOC entry 4977 (class 0 OID 0)
-- Dependencies: 238
-- Name: accounts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.accounts_id_seq', 10, true);


--
-- TOC entry 4978 (class 0 OID 0)
-- Dependencies: 229
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.categories_id_seq', 1, false);


--
-- TOC entry 4979 (class 0 OID 0)
-- Dependencies: 218
-- Name: customer_orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.customer_orders_id_seq', 1, false);


--
-- TOC entry 4980 (class 0 OID 0)
-- Dependencies: 227
-- Name: manufacturers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.manufacturers_id_seq', 1, false);


--
-- TOC entry 4981 (class 0 OID 0)
-- Dependencies: 223
-- Name: pickup_points_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pickup_points_id_seq', 1, false);


--
-- TOC entry 4982 (class 0 OID 0)
-- Dependencies: 236
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.roles_id_seq', 1, false);


--
-- TOC entry 4983 (class 0 OID 0)
-- Dependencies: 232
-- Name: shoe_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.shoe_types_id_seq', 1, false);


--
-- TOC entry 4984 (class 0 OID 0)
-- Dependencies: 220
-- Name: statuses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.statuses_id_seq', 1, false);


--
-- TOC entry 4985 (class 0 OID 0)
-- Dependencies: 225
-- Name: suppliers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.suppliers_id_seq', 1, false);


--
-- TOC entry 4986 (class 0 OID 0)
-- Dependencies: 234
-- Name: units_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.units_id_seq', 1, false);


--
-- TOC entry 4759 (class 2606 OID 28946)
-- Name: customer_orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 4761 (class 2606 OID 28948)
-- Name: statuses orderstatus_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.statuses
    ADD CONSTRAINT orderstatus_pkey PRIMARY KEY (id);


--
-- TOC entry 4763 (class 2606 OID 28950)
-- Name: order_details ordertovars_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT ordertovars_pkey PRIMARY KEY (oder_id, tovar_id);


--
-- TOC entry 4765 (class 2606 OID 28952)
-- Name: pickup_points pointofdeliverys_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pointofdeliverys_pkey PRIMARY KEY (id);


--
-- TOC entry 4767 (class 2606 OID 28954)
-- Name: suppliers postavshiks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT postavshiks_pkey PRIMARY KEY (id);


--
-- TOC entry 4769 (class 2606 OID 28956)
-- Name: manufacturers proizvoditels_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT proizvoditels_pkey PRIMARY KEY (id);


--
-- TOC entry 4771 (class 2606 OID 28958)
-- Name: categories tovarcathegories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT tovarcathegories_pkey PRIMARY KEY (id);


--
-- TOC entry 4773 (class 2606 OID 28960)
-- Name: products tovars_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT tovars_pkey PRIMARY KEY (article);


--
-- TOC entry 4775 (class 2606 OID 28962)
-- Name: shoe_types tovartypes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.shoe_types
    ADD CONSTRAINT tovartypes_pkey PRIMARY KEY (id);


--
-- TOC entry 4777 (class 2606 OID 28964)
-- Name: units unitofmeasure_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT unitofmeasure_pkey PRIMARY KEY (id);


--
-- TOC entry 4779 (class 2606 OID 28966)
-- Name: roles userroles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT userroles_pkey PRIMARY KEY (id);


--
-- TOC entry 4781 (class 2606 OID 28968)
-- Name: accounts users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.accounts
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4782 (class 2606 OID 28969)
-- Name: customer_orders orders_order_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_orders
    ADD CONSTRAINT orders_order_status_id_fkey FOREIGN KEY (order_status_id) REFERENCES public.statuses(id) NOT VALID;


--
-- TOC entry 4783 (class 2606 OID 28974)
-- Name: customer_orders orders_point_of_delivery_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_orders
    ADD CONSTRAINT orders_point_of_delivery_id_fkey FOREIGN KEY (point_of_delivery_id) REFERENCES public.pickup_points(id) NOT VALID;


--
-- TOC entry 4784 (class 2606 OID 28979)
-- Name: customer_orders orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customer_orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.accounts(id) NOT VALID;


--
-- TOC entry 4785 (class 2606 OID 28984)
-- Name: order_details ordertovars_oder_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT ordertovars_oder_id_fkey FOREIGN KEY (oder_id) REFERENCES public.customer_orders(id) NOT VALID;


--
-- TOC entry 4786 (class 2606 OID 28989)
-- Name: order_details ordertovars_tovar_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT ordertovars_tovar_id_fkey FOREIGN KEY (tovar_id) REFERENCES public.products(article) NOT VALID;


--
-- TOC entry 4787 (class 2606 OID 28994)
-- Name: products tovars_postavshik_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT tovars_postavshik_id_fkey FOREIGN KEY (postavshik_id) REFERENCES public.suppliers(id) NOT VALID;


--
-- TOC entry 4788 (class 2606 OID 28999)
-- Name: products tovars_postavshik_id_fkey1; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT tovars_postavshik_id_fkey1 FOREIGN KEY (postavshik_id) REFERENCES public.suppliers(id) NOT VALID;


--
-- TOC entry 4789 (class 2606 OID 29004)
-- Name: products tovars_proizvoditel_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT tovars_proizvoditel_id_fkey FOREIGN KEY (proizvoditel_id) REFERENCES public.manufacturers(id) NOT VALID;


--
-- TOC entry 4790 (class 2606 OID 29009)
-- Name: products tovars_tovar_cathegory_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT tovars_tovar_cathegory_id_fkey FOREIGN KEY (tovar_cathegory_id) REFERENCES public.categories(id) NOT VALID;


--
-- TOC entry 4791 (class 2606 OID 29014)
-- Name: products tovars_tovar_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT tovars_tovar_type_id_fkey FOREIGN KEY (tovar_type_id) REFERENCES public.shoe_types(id) NOT VALID;


--
-- TOC entry 4792 (class 2606 OID 29019)
-- Name: products tovars_unitofmeasure_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT tovars_unitofmeasure_id_fkey FOREIGN KEY (unitofmeasure_id) REFERENCES public.units(id) NOT VALID;


--
-- TOC entry 4793 (class 2606 OID 29024)
-- Name: accounts users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.accounts
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id) NOT VALID;


-- Completed on 2026-02-06 18:59:51

--
-- PostgreSQL database dump complete
--

