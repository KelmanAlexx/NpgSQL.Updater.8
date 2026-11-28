--
-- PostgreSQL database dump
--

\restrict ghQ3LNKVdpYxchMwTSBVMtKRN11i3lldRph0clKcM29BUTY5WsoO10x9T2YhC6U

-- Dumped from database version 16.14
-- Dumped by pg_dump version 18.3

-- Started on 2026-11-28 00:56:30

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
-- TOC entry 233 (class 1259 OID 26547)
-- Name: order_cart; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.order_cart (
    id integer NOT NULL,
    fk_order_id integer NOT NULL,
    fk_articule character varying NOT NULL,
    count integer NOT NULL
);


ALTER TABLE public.order_cart OWNER TO padmin;

--
-- TOC entry 232 (class 1259 OID 26546)
-- Name: order_cart_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public.order_cart_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_cart_id_seq OWNER TO padmin;

--
-- TOC entry 5016 (class 0 OID 0)
-- Dependencies: 232
-- Name: order_cart_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.order_cart_id_seq OWNED BY public.order_cart.id;


--
-- TOC entry 231 (class 1259 OID 26540)
-- Name: order_status; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.order_status (
    id integer NOT NULL,
    name character varying(16) NOT NULL
);


ALTER TABLE public.order_status OWNER TO padmin;

--
-- TOC entry 230 (class 1259 OID 26539)
-- Name: order_status_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public.order_status_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_status_id_seq OWNER TO padmin;

--
-- TOC entry 5017 (class 0 OID 0)
-- Dependencies: 230
-- Name: order_status_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.order_status_id_seq OWNED BY public.order_status.id;


--
-- TOC entry 235 (class 1259 OID 26561)
-- Name: orders; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    order_date date NOT NULL,
    delivery_date date NOT NULL,
    fk_adress integer NOT NULL,
    fk_user integer NOT NULL,
    code integer NOT NULL,
    fk_status integer NOT NULL
);


ALTER TABLE public.orders OWNER TO padmin;

--
-- TOC entry 234 (class 1259 OID 26560)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO padmin;

--
-- TOC entry 5018 (class 0 OID 0)
-- Dependencies: 234
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 237 (class 1259 OID 26578)
-- Name: pickup_points; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.pickup_points (
    id integer NOT NULL,
    adress character varying NOT NULL
);


ALTER TABLE public.pickup_points OWNER TO padmin;

--
-- TOC entry 236 (class 1259 OID 26577)
-- Name: pickup_points_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public.pickup_points_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pickup_points_id_seq OWNER TO padmin;

--
-- TOC entry 5019 (class 0 OID 0)
-- Dependencies: 236
-- Name: pickup_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.pickup_points_id_seq OWNED BY public.pickup_points.id;


--
-- TOC entry 222 (class 1259 OID 26471)
-- Name: product_type; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.product_type (
    id integer NOT NULL,
    type character varying(128) NOT NULL
);


ALTER TABLE public.product_type OWNER TO padmin;

--
-- TOC entry 221 (class 1259 OID 26470)
-- Name: product type_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public."product type_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."product type_id_seq" OWNER TO padmin;

--
-- TOC entry 5020 (class 0 OID 0)
-- Dependencies: 221
-- Name: product type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public."product type_id_seq" OWNED BY public.product_type.id;


--
-- TOC entry 228 (class 1259 OID 26495)
-- Name: product_category; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.product_category (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.product_category OWNER TO padmin;

--
-- TOC entry 227 (class 1259 OID 26494)
-- Name: product_category_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public.product_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_category_id_seq OWNER TO padmin;

--
-- TOC entry 5021 (class 0 OID 0)
-- Dependencies: 227
-- Name: product_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.product_category_id_seq OWNED BY public.product_category.id;


--
-- TOC entry 226 (class 1259 OID 26486)
-- Name: product_manufacturers; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.product_manufacturers (
    id integer NOT NULL,
    name character varying(128) NOT NULL
);


ALTER TABLE public.product_manufacturers OWNER TO padmin;

--
-- TOC entry 225 (class 1259 OID 26485)
-- Name: product_manufacturers_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public.product_manufacturers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_manufacturers_id_seq OWNER TO padmin;

--
-- TOC entry 5022 (class 0 OID 0)
-- Dependencies: 225
-- Name: product_manufacturers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.product_manufacturers_id_seq OWNED BY public.product_manufacturers.id;


--
-- TOC entry 224 (class 1259 OID 26477)
-- Name: product_supplyers; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.product_supplyers (
    id integer NOT NULL,
    name character varying(128) NOT NULL
);


ALTER TABLE public.product_supplyers OWNER TO padmin;

--
-- TOC entry 223 (class 1259 OID 26476)
-- Name: product_supplyers_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public.product_supplyers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_supplyers_id_seq OWNER TO padmin;

--
-- TOC entry 5023 (class 0 OID 0)
-- Dependencies: 223
-- Name: product_supplyers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.product_supplyers_id_seq OWNED BY public.product_supplyers.id;


--
-- TOC entry 220 (class 1259 OID 26462)
-- Name: product_units; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.product_units (
    id bigint NOT NULL,
    name character varying(16) NOT NULL
);


ALTER TABLE public.product_units OWNER TO padmin;

--
-- TOC entry 219 (class 1259 OID 26461)
-- Name: product_units_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public.product_units_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_units_id_seq OWNER TO padmin;

--
-- TOC entry 5024 (class 0 OID 0)
-- Dependencies: 219
-- Name: product_units_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.product_units_id_seq OWNED BY public.product_units.id;


--
-- TOC entry 229 (class 1259 OID 26505)
-- Name: products; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.products (
    "Artcule" character varying NOT NULL,
    fk_name integer NOT NULL,
    fk_units integer NOT NULL,
    price integer NOT NULL,
    fk_supplyer integer NOT NULL,
    fk_manufacturer integer NOT NULL,
    fk_category integer NOT NULL,
    discount integer NOT NULL,
    in_sock integer NOT NULL,
    description character varying(512) NOT NULL,
    photo character varying
);


ALTER TABLE public.products OWNER TO padmin;

--
-- TOC entry 218 (class 1259 OID 26446)
-- Name: user_roles; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.user_roles (
    id integer NOT NULL,
    role character varying(32) NOT NULL
);


ALTER TABLE public.user_roles OWNER TO padmin;

--
-- TOC entry 217 (class 1259 OID 26445)
-- Name: user_roles_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public.user_roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_roles_id_seq OWNER TO padmin;

--
-- TOC entry 5025 (class 0 OID 0)
-- Dependencies: 217
-- Name: user_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.user_roles_id_seq OWNED BY public.user_roles.id;


--
-- TOC entry 216 (class 1259 OID 26434)
-- Name: users; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.users (
    id integer NOT NULL,
    fk_role_id integer NOT NULL,
    full_name character varying(256) NOT NULL,
    login character varying(256) NOT NULL,
    password character varying NOT NULL
);


ALTER TABLE public.users OWNER TO padmin;

--
-- TOC entry 215 (class 1259 OID 26433)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: padmin
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO padmin;

--
-- TOC entry 5026 (class 0 OID 0)
-- Dependencies: 215
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4797 (class 2604 OID 26550)
-- Name: order_cart id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_cart ALTER COLUMN id SET DEFAULT nextval('public.order_cart_id_seq'::regclass);


--
-- TOC entry 4796 (class 2604 OID 26543)
-- Name: order_status id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_status ALTER COLUMN id SET DEFAULT nextval('public.order_status_id_seq'::regclass);


--
-- TOC entry 4798 (class 2604 OID 26564)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 4799 (class 2604 OID 26581)
-- Name: pickup_points id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.pickup_points ALTER COLUMN id SET DEFAULT nextval('public.pickup_points_id_seq'::regclass);


--
-- TOC entry 4795 (class 2604 OID 26498)
-- Name: product_category id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_category ALTER COLUMN id SET DEFAULT nextval('public.product_category_id_seq'::regclass);


--
-- TOC entry 4794 (class 2604 OID 26489)
-- Name: product_manufacturers id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_manufacturers ALTER COLUMN id SET DEFAULT nextval('public.product_manufacturers_id_seq'::regclass);


--
-- TOC entry 4793 (class 2604 OID 26480)
-- Name: product_supplyers id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_supplyers ALTER COLUMN id SET DEFAULT nextval('public.product_supplyers_id_seq'::regclass);


--
-- TOC entry 4792 (class 2604 OID 26474)
-- Name: product_type id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_type ALTER COLUMN id SET DEFAULT nextval('public."product type_id_seq"'::regclass);


--
-- TOC entry 4791 (class 2604 OID 26465)
-- Name: product_units id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_units ALTER COLUMN id SET DEFAULT nextval('public.product_units_id_seq'::regclass);


--
-- TOC entry 4790 (class 2604 OID 26449)
-- Name: user_roles id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.user_roles ALTER COLUMN id SET DEFAULT nextval('public.user_roles_id_seq'::regclass);


--
-- TOC entry 4789 (class 2604 OID 26437)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 5006 (class 0 OID 26547)
-- Dependencies: 233
-- Data for Name: order_cart; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (21, 1, 'PMEZMH', 2);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (22, 2, 'JVL42J', 1);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (23, 3, '3XBOTN', 10);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (24, 4, 'S72AM3', 5);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (25, 5, 'MIO8YV', 2);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (26, 6, 'ZR70B4', 1);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (27, 7, 'LQ48MW', 10);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (28, 8, 'M26EXW', 5);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (29, 9, 'ASPXSG', 5);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (30, 10, '4WZEOT', 5);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (31, 1, 'BPV4MM', 2);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (32, 2, 'F895RB', 1);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (33, 3, '3L7RCZ', 10);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (34, 4, '2G3280', 4);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (35, 5, 'UER2QD', 2);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (36, 6, 'LPDDM4', 1);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (37, 7, 'O43COU', 10);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (38, 8, 'K0YACK', 4);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (39, 9, 'ZKQ5FF', 1);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (40, 10, '4JR1HN', 5);


--
-- TOC entry 5004 (class 0 OID 26540)
-- Dependencies: 231
-- Data for Name: order_status; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.order_status (id, name) VALUES (1, 'Новый');
INSERT INTO public.order_status (id, name) VALUES (2, 'Завершён');


--
-- TOC entry 5008 (class 0 OID 26561)
-- Dependencies: 235
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (1, '2025-02-27', '2025-04-20', 1, 8, 901, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (2, '2024-09-28', '2025-04-21', 11, 9, 902, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (3, '2025-03-21', '2025-04-22', 2, 3, 903, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (4, '2025-02-20', '2025-04-23', 11, 4, 904, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (5, '2025-03-17', '2025-04-24', 2, 8, 905, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (6, '2025-03-01', '2025-04-25', 15, 9, 906, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (7, '2025-02-28', '2025-04-26', 3, 3, 907, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (8, '2025-03-31', '2025-04-27', 19, 4, 908, 1);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (9, '2025-04-02', '2025-04-28', 5, 3, 909, 1);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (10, '2025-04-03', '2025-04-29', 19, 4, 910, 1);


--
-- TOC entry 5010 (class 0 OID 26578)
-- Dependencies: 237
-- Data for Name: pickup_points; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.pickup_points (id, adress) VALUES (1, '420151, г. Лесной, ул. Вишневая, 32');
INSERT INTO public.pickup_points (id, adress) VALUES (2, '125061, г. Лесной, ул. Подгорная, 8');
INSERT INTO public.pickup_points (id, adress) VALUES (3, '630370, г. Лесной, ул. Шоссейная, 24');
INSERT INTO public.pickup_points (id, adress) VALUES (4, '400562, г. Лесной, ул. Зеленая, 32');
INSERT INTO public.pickup_points (id, adress) VALUES (5, '614510, г. Лесной, ул. Маяковского, 47');
INSERT INTO public.pickup_points (id, adress) VALUES (6, '410542, г. Лесной, ул. Светлая, 46');
INSERT INTO public.pickup_points (id, adress) VALUES (7, '620839, г. Лесной, ул. Цветочная, 8');
INSERT INTO public.pickup_points (id, adress) VALUES (8, '443890, г. Лесной, ул. Коммунистическая, 1');
INSERT INTO public.pickup_points (id, adress) VALUES (9, '603379, г. Лесной, ул. Спортивная, 46');
INSERT INTO public.pickup_points (id, adress) VALUES (10, '603721, г. Лесной, ул. Гоголя, 41');
INSERT INTO public.pickup_points (id, adress) VALUES (11, '410172, г. Лесной, ул. Северная, 13');
INSERT INTO public.pickup_points (id, adress) VALUES (12, '614611, г. Лесной, ул. Молодежная, 50');
INSERT INTO public.pickup_points (id, adress) VALUES (13, '454311, г. Лесной, ул. Новая, 19');
INSERT INTO public.pickup_points (id, adress) VALUES (14, '660007, г. Лесной, ул. Октябрьская, 19');
INSERT INTO public.pickup_points (id, adress) VALUES (15, '603036, г. Лесной, ул. Садовая, 4');
INSERT INTO public.pickup_points (id, adress) VALUES (16, '394060, г. Лесной, ул. Фрунзе, 43');
INSERT INTO public.pickup_points (id, adress) VALUES (17, '410661, г. Лесной, ул. Школьная, 50');
INSERT INTO public.pickup_points (id, adress) VALUES (18, '625590, г. Лесной, ул. Коммунистическая, 20');
INSERT INTO public.pickup_points (id, adress) VALUES (19, '625683, г. Лесной, ул. Марта, 8');
INSERT INTO public.pickup_points (id, adress) VALUES (20, '450983, г. Лесной, ул. Комсомольская, 26');
INSERT INTO public.pickup_points (id, adress) VALUES (21, '394782, г. Лесной, ул. Чехова, 3');
INSERT INTO public.pickup_points (id, adress) VALUES (22, '603002, г. Лесной, ул. Дзержинского, 28');
INSERT INTO public.pickup_points (id, adress) VALUES (23, '450558, г. Лесной, ул. Набережная, 30');
INSERT INTO public.pickup_points (id, adress) VALUES (24, '344288, г. Лесной, ул. Чехова, 1');
INSERT INTO public.pickup_points (id, adress) VALUES (25, '614164, г. Лесной, ул. Степная, 30');
INSERT INTO public.pickup_points (id, adress) VALUES (26, '394242, г. Лесной, ул. Коммунистическая, 43');
INSERT INTO public.pickup_points (id, adress) VALUES (27, '660540, г. Лесной, ул. Солнечная, 25');
INSERT INTO public.pickup_points (id, adress) VALUES (28, '125837, г. Лесной, ул. Шоссейная, 40');
INSERT INTO public.pickup_points (id, adress) VALUES (29, '125703, г. Лесной, ул. Партизанская, 49');
INSERT INTO public.pickup_points (id, adress) VALUES (30, '625283, г. Лесной, ул. Победы, 46');
INSERT INTO public.pickup_points (id, adress) VALUES (31, '614753, г. Лесной, ул. Полевая, 35');
INSERT INTO public.pickup_points (id, adress) VALUES (32, '426030, г. Лесной, ул. Маяковского, 44');
INSERT INTO public.pickup_points (id, adress) VALUES (33, '450375, г. Лесной, ул. Клубная, 44');
INSERT INTO public.pickup_points (id, adress) VALUES (34, '625560, г. Лесной, ул. Некрасова, 12');
INSERT INTO public.pickup_points (id, adress) VALUES (35, '630201, г. Лесной, ул. Комсомольская, 17');
INSERT INTO public.pickup_points (id, adress) VALUES (36, '190949, г. Лесной, ул. Мичурина, 26');


--
-- TOC entry 5001 (class 0 OID 26495)
-- Dependencies: 228
-- Data for Name: product_category; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.product_category (id, name) VALUES (1, 'Общестроительные материалы');
INSERT INTO public.product_category (id, name) VALUES (2, 'Стеновые и фасадные материалы');
INSERT INTO public.product_category (id, name) VALUES (3, 'Сухие строительные смеси и гидроизоляция');
INSERT INTO public.product_category (id, name) VALUES (4, 'Ручной инструмент');
INSERT INTO public.product_category (id, name) VALUES (5, 'Защита лица, глаз, головы');


--
-- TOC entry 4999 (class 0 OID 26486)
-- Dependencies: 226
-- Data for Name: product_manufacturers; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.product_manufacturers (id, name) VALUES (1, 'М500');
INSERT INTO public.product_manufacturers (id, name) VALUES (2, 'Изостронг');
INSERT INTO public.product_manufacturers (id, name) VALUES (3, 'Knauf');
INSERT INTO public.product_manufacturers (id, name) VALUES (4, 'MixMaster');
INSERT INTO public.product_manufacturers (id, name) VALUES (5, 'ЛСР');
INSERT INTO public.product_manufacturers (id, name) VALUES (6, 'ВОЛМА');
INSERT INTO public.product_manufacturers (id, name) VALUES (7, 'Vinylon');
INSERT INTO public.product_manufacturers (id, name) VALUES (8, 'Павловский завод ');
INSERT INTO public.product_manufacturers (id, name) VALUES (9, 'Weber');
INSERT INTO public.product_manufacturers (id, name) VALUES (10, 'Hesler');
INSERT INTO public.product_manufacturers (id, name) VALUES (11, 'Armero');
INSERT INTO public.product_manufacturers (id, name) VALUES (12, 'Wenzo Roma');
INSERT INTO public.product_manufacturers (id, name) VALUES (13, 'KILIMGRIN');
INSERT INTO public.product_manufacturers (id, name) VALUES (14, 'Исток');
INSERT INTO public.product_manufacturers (id, name) VALUES (15, 'RUIZ');
INSERT INTO public.product_manufacturers (id, name) VALUES (16, 'Husqvarna');
INSERT INTO public.product_manufacturers (id, name) VALUES (17, 'Delta');


--
-- TOC entry 4997 (class 0 OID 26477)
-- Dependencies: 224
-- Data for Name: product_supplyers; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.product_supplyers (id, name) VALUES (1, 'М500');
INSERT INTO public.product_supplyers (id, name) VALUES (2, 'Изостронг');
INSERT INTO public.product_supplyers (id, name) VALUES (3, 'Knauf');
INSERT INTO public.product_supplyers (id, name) VALUES (4, 'MixMaster');
INSERT INTO public.product_supplyers (id, name) VALUES (5, 'ЛСР');
INSERT INTO public.product_supplyers (id, name) VALUES (6, 'ВОЛМА');
INSERT INTO public.product_supplyers (id, name) VALUES (7, 'Vinylon');
INSERT INTO public.product_supplyers (id, name) VALUES (8, 'Павловский завод ');
INSERT INTO public.product_supplyers (id, name) VALUES (9, 'Weber');
INSERT INTO public.product_supplyers (id, name) VALUES (10, 'Hesler');
INSERT INTO public.product_supplyers (id, name) VALUES (11, 'Armero');
INSERT INTO public.product_supplyers (id, name) VALUES (12, 'Wenzo Roma');
INSERT INTO public.product_supplyers (id, name) VALUES (13, 'KILIMGRIN');
INSERT INTO public.product_supplyers (id, name) VALUES (14, 'Исток');
INSERT INTO public.product_supplyers (id, name) VALUES (15, 'RUIZ');
INSERT INTO public.product_supplyers (id, name) VALUES (16, 'Husqvarna');
INSERT INTO public.product_supplyers (id, name) VALUES (17, 'Delta');


--
-- TOC entry 4995 (class 0 OID 26471)
-- Dependencies: 222
-- Data for Name: product_type; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.product_type (id, type) VALUES (1, 'Цемент');
INSERT INTO public.product_type (id, type) VALUES (2, 'Пленка техническая');
INSERT INTO public.product_type (id, type) VALUES (3, 'Песок строительный');
INSERT INTO public.product_type (id, type) VALUES (4, 'Керамзит фракция');
INSERT INTO public.product_type (id, type) VALUES (5, 'Газобетон');
INSERT INTO public.product_type (id, type) VALUES (6, 'Пазогребневая плита ');
INSERT INTO public.product_type (id, type) VALUES (7, 'Угол наружный');
INSERT INTO public.product_type (id, type) VALUES (8, 'Кирпич');
INSERT INTO public.product_type (id, type) VALUES (9, 'Скоба для пазогребневой плиты');
INSERT INTO public.product_type (id, type) VALUES (10, 'Штукатурка гипсовая');
INSERT INTO public.product_type (id, type) VALUES (11, 'Шпаклевка');
INSERT INTO public.product_type (id, type) VALUES (12, 'Клей для плитки, керамогранита и камня');
INSERT INTO public.product_type (id, type) VALUES (13, 'Смесь цементно-песчаная');
INSERT INTO public.product_type (id, type) VALUES (14, 'Ровнитель');
INSERT INTO public.product_type (id, type) VALUES (15, 'Лезвие для ножа ');
INSERT INTO public.product_type (id, type) VALUES (16, 'Шпатель');
INSERT INTO public.product_type (id, type) VALUES (17, 'Нож строительный ');
INSERT INTO public.product_type (id, type) VALUES (18, 'Валик');
INSERT INTO public.product_type (id, type) VALUES (19, 'Кисть');
INSERT INTO public.product_type (id, type) VALUES (20, 'Очки защитные');
INSERT INTO public.product_type (id, type) VALUES (21, 'Каска защитная');
INSERT INTO public.product_type (id, type) VALUES (22, 'Маска защитная');
INSERT INTO public.product_type (id, type) VALUES (23, 'Подшлемник');


--
-- TOC entry 4993 (class 0 OID 26462)
-- Dependencies: 220
-- Data for Name: product_units; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.product_units (id, name) VALUES (1, 'шт.');


--
-- TOC entry 5002 (class 0 OID 26505)
-- Dependencies: 229
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('PMEZMH', 1, 1, 440, 1, 1, 1, 8, 34, 'Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг', 'PMEZMH.jpg');
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('BPV4MM', 2, 1, 8, 2, 2, 1, 8, 2, 'Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м', 'BPV4MM.jpg');
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('JVL42J', 2, 1, 13, 2, 2, 1, 4, 34, 'Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м', 'JVL42J.jpg');
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('F895RB', 3, 1, 102, 3, 3, 1, 6, 7, 'Песок строительный 50 кг', 'F895RB.jpg');
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('3XBOTN', 4, 1, 110, 4, 4, 1, 5, 21, 'Керамзит фракция 10-20 мм 0,05 куб.м', '3XBOTN.jpg');
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('3L7RCZ', 5, 1, 7400, 5, 5, 2, 2, 20, 'Газобетон ЛСР 100х250х625 мм D400', '3L7RCZ.jpg');
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('S72AM3', 6, 1, 500, 6, 6, 2, 5, 35, 'Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая', 'S72AM3.jpg');
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('2G3280', 7, 1, 795, 7, 7, 2, 9, 20, 'Угол наружный Vinylon 3050 мм серо-голубой', '2G3280.jpg');
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('MIO8YV', 8, 1, 30, 6, 6, 2, 9, 31, 'Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF', 'MIO8YV.jpg');
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('UER2QD', 9, 1, 25, 3, 3, 2, 8, 27, 'Скоба для пазогребневой плиты Knauf С1 120х100 мм', 'UER2QD.jpg');
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('ZR70B4', 8, 1, 16, 8, 8, 2, 3, 0, 'Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('LPDDM4', 10, 1, 500, 3, 3, 3, 6, 38, 'Штукатурка гипсовая Knauf Ротбанд 30 кг', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('LQ48MW', 10, 1, 462, 9, 9, 3, 6, 33, 'Штукатурка гипсовая Knauf МП-75 машинная 30 кг', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('O43COU', 11, 1, 750, 6, 6, 3, 1, 16, 'Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('M26EXW', 12, 1, 340, 3, 3, 3, 8, 0, 'Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('K0YACK', 13, 1, 160, 4, 4, 3, 8, 19, 'Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('ASPXSG', 14, 1, 711, 9, 9, 3, 10, 20, 'Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('ZKQ5FF', 15, 1, 65, 10, 10, 4, 6, 6, 'Лезвие для ножа Hesler 18 мм прямое (10 шт.)', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('4WZEOT', 15, 1, 110, 11, 11, 4, 6, 17, 'Лезвие для ножа Armero 18 мм прямое (10 шт.)', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('4JR1HN', 16, 1, 26, 10, 10, 4, 6, 7, 'Шпатель малярный 100 мм с пластиковой ручкой', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('Z3XFSP', 17, 1, 63, 10, 10, 4, 8, 5, 'Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('I6MH89', 18, 1, 326, 12, 12, 4, 12, 3, 'Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('83M5ME', 19, 1, 122, 11, 11, 4, 9, 26, 'Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('61PGH3', 20, 1, 184, 13, 13, 5, 6, 25, 'Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('GN6ICZ', 21, 1, 154, 14, 14, 5, 15, 8, 'Каска защитная Исток (КАС001О) оранжевая', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('Z3LO0U', 20, 1, 228, 15, 15, 5, 9, 11, 'Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('QHNOKR', 22, 1, 251, 14, 14, 5, 2, 22, 'Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('EQ6RKO', 23, 1, 36, 16, 16, 5, 17, 22, 'Подшлемник для каски одноразовый', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('81F1WG', 21, 1, 1500, 17, 17, 5, 2, 13, 'Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая', NULL);
INSERT INTO public.products ("Artcule", fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_sock, description, photo) VALUES ('0YGHZ7', 20, 1, 700, 16, 16, 5, 9, 36, 'Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами', NULL);


--
-- TOC entry 4991 (class 0 OID 26446)
-- Dependencies: 218
-- Data for Name: user_roles; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.user_roles (id, role) VALUES (1, 'Администратор');
INSERT INTO public.user_roles (id, role) VALUES (2, 'Менеджер');
INSERT INTO public.user_roles (id, role) VALUES (3, 'Авторизированный клиент');


--
-- TOC entry 4989 (class 0 OID 26434)
-- Dependencies: 216
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (1, 1, 'Ворсин Петр Евгеньевич', '94d5ous@gmail.com', 'uzWC67');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (2, 1, 'Старикова Елена Павловна', 'uth4iz@mail.com', '2L6KZG');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (3, 1, 'Одинцов Серафим Артёмович', 'yzls62@outlook.com', 'JlFRCZ');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (4, 2, 'Степанов Михаил Артёмович', '1diph5e@tutanota.com', '8ntwUp');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (5, 2, 'Ворсин Петр Евгеньевич', 'tjde7c@yahoo.com', 'YOyhfR');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (6, 2, 'Старикова Елена Павловна', 'wpmrc3do@tutanota.com', 'RSbvHv');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (7, 3, 'Михайлюк Анна Вячеславовна', '5d4zbu@tutanota.com', 'rwVDh9');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (8, 3, 'Ситдикова Елена Анатольевна', 'ptec8ym@yahoo.com', 'LdNyos');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (9, 3, 'Никифорова Весения Николаевна', '1qz4kw@mail.com', 'gynQMT');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (10, 3, 'Сазонов Руслан Германович', '4np6se@mail.com', 'AtnDjr');


--
-- TOC entry 5027 (class 0 OID 0)
-- Dependencies: 232
-- Name: order_cart_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.order_cart_id_seq', 40, true);


--
-- TOC entry 5028 (class 0 OID 0)
-- Dependencies: 230
-- Name: order_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.order_status_id_seq', 1, false);


--
-- TOC entry 5029 (class 0 OID 0)
-- Dependencies: 234
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.orders_id_seq', 1, false);


--
-- TOC entry 5030 (class 0 OID 0)
-- Dependencies: 236
-- Name: pickup_points_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.pickup_points_id_seq', 36, true);


--
-- TOC entry 5031 (class 0 OID 0)
-- Dependencies: 221
-- Name: product type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public."product type_id_seq"', 1, false);


--
-- TOC entry 5032 (class 0 OID 0)
-- Dependencies: 227
-- Name: product_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.product_category_id_seq', 1, false);


--
-- TOC entry 5033 (class 0 OID 0)
-- Dependencies: 225
-- Name: product_manufacturers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.product_manufacturers_id_seq', 1, false);


--
-- TOC entry 5034 (class 0 OID 0)
-- Dependencies: 223
-- Name: product_supplyers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.product_supplyers_id_seq', 1, false);


--
-- TOC entry 5035 (class 0 OID 0)
-- Dependencies: 219
-- Name: product_units_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.product_units_id_seq', 1, false);


--
-- TOC entry 5036 (class 0 OID 0)
-- Dependencies: 217
-- Name: user_roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.user_roles_id_seq', 1, false);


--
-- TOC entry 5037 (class 0 OID 0)
-- Dependencies: 215
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.users_id_seq', 1, false);


--
-- TOC entry 4829 (class 2606 OID 26554)
-- Name: order_cart order_cart_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_cart
    ADD CONSTRAINT order_cart_pkey PRIMARY KEY (id);


--
-- TOC entry 4827 (class 2606 OID 26545)
-- Name: order_status order_status_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_status
    ADD CONSTRAINT order_status_pkey PRIMARY KEY (id);


--
-- TOC entry 4831 (class 2606 OID 26566)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 4833 (class 2606 OID 26585)
-- Name: pickup_points pickup_points_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pickup_points_pkey PRIMARY KEY (id);


--
-- TOC entry 4821 (class 2606 OID 26504)
-- Name: product_category product_category_name_key; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_category
    ADD CONSTRAINT product_category_name_key UNIQUE (name);


--
-- TOC entry 4823 (class 2606 OID 26502)
-- Name: product_category product_category_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_category
    ADD CONSTRAINT product_category_pkey PRIMARY KEY (id);


--
-- TOC entry 4817 (class 2606 OID 26493)
-- Name: product_manufacturers product_manufacturers_name_key; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_manufacturers
    ADD CONSTRAINT product_manufacturers_name_key UNIQUE (name);


--
-- TOC entry 4819 (class 2606 OID 26491)
-- Name: product_manufacturers product_manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_manufacturers
    ADD CONSTRAINT product_manufacturers_pkey PRIMARY KEY (id);


--
-- TOC entry 4813 (class 2606 OID 26484)
-- Name: product_supplyers product_supplyers_name_key; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_supplyers
    ADD CONSTRAINT product_supplyers_name_key UNIQUE (name);


--
-- TOC entry 4815 (class 2606 OID 26482)
-- Name: product_supplyers product_supplyers_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_supplyers
    ADD CONSTRAINT product_supplyers_pkey PRIMARY KEY (id);


--
-- TOC entry 4811 (class 2606 OID 26533)
-- Name: product_type product_type_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_type
    ADD CONSTRAINT product_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4807 (class 2606 OID 26467)
-- Name: product_units product_units_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_units
    ADD CONSTRAINT product_units_pkey PRIMARY KEY (id);


--
-- TOC entry 4825 (class 2606 OID 26511)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY ("Artcule");


--
-- TOC entry 4809 (class 2606 OID 26469)
-- Name: product_units un_name; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_units
    ADD CONSTRAINT un_name UNIQUE (name);


--
-- TOC entry 4803 (class 2606 OID 26453)
-- Name: user_roles un_role; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT un_role UNIQUE (role);


--
-- TOC entry 4805 (class 2606 OID 26455)
-- Name: user_roles user_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_pkey PRIMARY KEY (id);


--
-- TOC entry 4801 (class 2606 OID 26441)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4834 (class 2606 OID 26456)
-- Name: users fk_roles_id; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT fk_roles_id FOREIGN KEY (fk_role_id) REFERENCES public.user_roles(id) NOT VALID;


--
-- TOC entry 4840 (class 2606 OID 26555)
-- Name: order_cart order_cart_fk_articule_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_cart
    ADD CONSTRAINT order_cart_fk_articule_fkey FOREIGN KEY (fk_articule) REFERENCES public.products("Artcule");


--
-- TOC entry 4841 (class 2606 OID 34606)
-- Name: order_cart order_cart_fk_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_cart
    ADD CONSTRAINT order_cart_fk_order_id_fkey FOREIGN KEY (fk_order_id) REFERENCES public.orders(id) NOT VALID;


--
-- TOC entry 4842 (class 2606 OID 26586)
-- Name: orders orders_fk_adress_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_fk_adress_fkey FOREIGN KEY (fk_adress) REFERENCES public.pickup_points(id) NOT VALID;


--
-- TOC entry 4843 (class 2606 OID 26572)
-- Name: orders orders_fk_status_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_fk_status_fkey FOREIGN KEY (fk_status) REFERENCES public.order_status(id) NOT VALID;


--
-- TOC entry 4844 (class 2606 OID 26567)
-- Name: orders orders_fk_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_fk_user_fkey FOREIGN KEY (fk_user) REFERENCES public.users(id) NOT VALID;


--
-- TOC entry 4835 (class 2606 OID 26527)
-- Name: products products_fk_category_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_category_fkey FOREIGN KEY (fk_category) REFERENCES public.product_category(id) NOT VALID;


--
-- TOC entry 4836 (class 2606 OID 26522)
-- Name: products products_fk_manufacturer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_manufacturer_fkey FOREIGN KEY (fk_manufacturer) REFERENCES public.product_manufacturers(id) NOT VALID;


--
-- TOC entry 4837 (class 2606 OID 26534)
-- Name: products products_fk_name_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_name_fkey FOREIGN KEY (fk_name) REFERENCES public.product_type(id) NOT VALID;


--
-- TOC entry 4838 (class 2606 OID 26517)
-- Name: products products_fk_supplyer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_supplyer_fkey FOREIGN KEY (fk_supplyer) REFERENCES public.product_supplyers(id) NOT VALID;


--
-- TOC entry 4839 (class 2606 OID 26512)
-- Name: products products_fk_units_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_units_fkey FOREIGN KEY (fk_units) REFERENCES public.product_units(id) NOT VALID;


-- Completed on 2026-11-28 00:56:31

--
-- PostgreSQL database dump complete
--

\unrestrict ghQ3LNKVdpYxchMwTSBVMtKRN11i3lldRph0clKcM29BUTY5WsoO10x9T2YhC6U

