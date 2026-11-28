--
-- PostgreSQL database dump
--

\restrict ZeYBr4uaLSWOixiF5bnpBJQf3nxucwgoxoL4J0yord2aiOfhe43BNOGyuKxPs51

-- Dumped from database version 16.14
-- Dumped by pg_dump version 18.3

-- Started on 2026-11-28 06:08:38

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
-- TOC entry 215 (class 1259 OID 42957)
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
-- TOC entry 216 (class 1259 OID 42962)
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
-- Dependencies: 216
-- Name: order_cart_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.order_cart_id_seq OWNED BY public.order_cart.id;


--
-- TOC entry 217 (class 1259 OID 42963)
-- Name: order_status; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.order_status (
    id integer NOT NULL,
    name character varying(16) NOT NULL
);


ALTER TABLE public.order_status OWNER TO padmin;

--
-- TOC entry 218 (class 1259 OID 42966)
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
-- Dependencies: 218
-- Name: order_status_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.order_status_id_seq OWNED BY public.order_status.id;


--
-- TOC entry 219 (class 1259 OID 42967)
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
-- TOC entry 220 (class 1259 OID 42970)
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
-- Dependencies: 220
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 221 (class 1259 OID 42971)
-- Name: pickup_points; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.pickup_points (
    id integer NOT NULL,
    adress character varying NOT NULL
);


ALTER TABLE public.pickup_points OWNER TO padmin;

--
-- TOC entry 222 (class 1259 OID 42976)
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
-- Dependencies: 222
-- Name: pickup_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.pickup_points_id_seq OWNED BY public.pickup_points.id;


--
-- TOC entry 223 (class 1259 OID 42977)
-- Name: product_type; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.product_type (
    id integer NOT NULL,
    type character varying(128) NOT NULL
);


ALTER TABLE public.product_type OWNER TO padmin;

--
-- TOC entry 224 (class 1259 OID 42980)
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
-- Dependencies: 224
-- Name: product type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public."product type_id_seq" OWNED BY public.product_type.id;


--
-- TOC entry 225 (class 1259 OID 42981)
-- Name: product_category; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.product_category (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.product_category OWNER TO padmin;

--
-- TOC entry 226 (class 1259 OID 42986)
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
-- Dependencies: 226
-- Name: product_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.product_category_id_seq OWNED BY public.product_category.id;


--
-- TOC entry 227 (class 1259 OID 42987)
-- Name: product_manufacturers; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.product_manufacturers (
    id integer NOT NULL,
    name character varying(128) NOT NULL
);


ALTER TABLE public.product_manufacturers OWNER TO padmin;

--
-- TOC entry 228 (class 1259 OID 42990)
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
-- Dependencies: 228
-- Name: product_manufacturers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.product_manufacturers_id_seq OWNED BY public.product_manufacturers.id;


--
-- TOC entry 229 (class 1259 OID 42991)
-- Name: product_supplyers; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.product_supplyers (
    id integer NOT NULL,
    name character varying(128) NOT NULL
);


ALTER TABLE public.product_supplyers OWNER TO padmin;

--
-- TOC entry 230 (class 1259 OID 42994)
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
-- Dependencies: 230
-- Name: product_supplyers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.product_supplyers_id_seq OWNED BY public.product_supplyers.id;


--
-- TOC entry 231 (class 1259 OID 42995)
-- Name: product_units; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.product_units (
    id bigint NOT NULL,
    name character varying(16) NOT NULL
);


ALTER TABLE public.product_units OWNER TO padmin;

--
-- TOC entry 232 (class 1259 OID 42998)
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
-- Dependencies: 232
-- Name: product_units_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.product_units_id_seq OWNED BY public.product_units.id;


--
-- TOC entry 233 (class 1259 OID 42999)
-- Name: products; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.products (
    articule character varying NOT NULL,
    fk_name integer NOT NULL,
    fk_units integer NOT NULL,
    price integer NOT NULL,
    fk_supplyer integer NOT NULL,
    fk_manufacturer integer NOT NULL,
    fk_category integer NOT NULL,
    discount integer NOT NULL,
    in_stock integer NOT NULL,
    description character varying(512) NOT NULL,
    photo character varying
);


ALTER TABLE public.products OWNER TO padmin;

--
-- TOC entry 234 (class 1259 OID 43004)
-- Name: user_roles; Type: TABLE; Schema: public; Owner: padmin
--

CREATE TABLE public.user_roles (
    id integer NOT NULL,
    role character varying(32) NOT NULL
);


ALTER TABLE public.user_roles OWNER TO padmin;

--
-- TOC entry 235 (class 1259 OID 43007)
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
-- Dependencies: 235
-- Name: user_roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.user_roles_id_seq OWNED BY public.user_roles.id;


--
-- TOC entry 236 (class 1259 OID 43008)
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
-- TOC entry 237 (class 1259 OID 43013)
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
-- Dependencies: 237
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: padmin
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4789 (class 2604 OID 43014)
-- Name: order_cart id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_cart ALTER COLUMN id SET DEFAULT nextval('public.order_cart_id_seq'::regclass);


--
-- TOC entry 4790 (class 2604 OID 43015)
-- Name: order_status id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_status ALTER COLUMN id SET DEFAULT nextval('public.order_status_id_seq'::regclass);


--
-- TOC entry 4791 (class 2604 OID 43016)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 4792 (class 2604 OID 43017)
-- Name: pickup_points id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.pickup_points ALTER COLUMN id SET DEFAULT nextval('public.pickup_points_id_seq'::regclass);


--
-- TOC entry 4794 (class 2604 OID 43018)
-- Name: product_category id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_category ALTER COLUMN id SET DEFAULT nextval('public.product_category_id_seq'::regclass);


--
-- TOC entry 4795 (class 2604 OID 43019)
-- Name: product_manufacturers id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_manufacturers ALTER COLUMN id SET DEFAULT nextval('public.product_manufacturers_id_seq'::regclass);


--
-- TOC entry 4796 (class 2604 OID 43020)
-- Name: product_supplyers id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_supplyers ALTER COLUMN id SET DEFAULT nextval('public.product_supplyers_id_seq'::regclass);


--
-- TOC entry 4793 (class 2604 OID 43021)
-- Name: product_type id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_type ALTER COLUMN id SET DEFAULT nextval('public."product type_id_seq"'::regclass);


--
-- TOC entry 4797 (class 2604 OID 43022)
-- Name: product_units id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_units ALTER COLUMN id SET DEFAULT nextval('public.product_units_id_seq'::regclass);


--
-- TOC entry 4798 (class 2604 OID 43023)
-- Name: user_roles id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.user_roles ALTER COLUMN id SET DEFAULT nextval('public.user_roles_id_seq'::regclass);


--
-- TOC entry 4799 (class 2604 OID 43024)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4988 (class 0 OID 42957)
-- Dependencies: 215
-- Data for Name: order_cart; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (1, 1, 'А112Т4', 2);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (2, 2, 'G843H5', 1);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (3, 3, 'D325D4', 10);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (4, 4, 'F325D4', 5);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (5, 5, 'G432G6', 20);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (6, 6, 'А112Т4', 2);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (7, 7, 'G843H5', 1);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (8, 8, 'D325D4', 10);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (9, 9, 'F325D4', 5);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (10, 10, 'G432G6', 20);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (11, 1, 'G843H5', 2);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (12, 2, 'А112Т4', 1);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (13, 3, 'S432T5', 10);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (14, 4, 'D325D4', 4);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (15, 5, 'H542F5', 20);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (16, 6, 'G843H5', 2);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (17, 7, 'А112Т4', 1);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (18, 8, 'S432T5', 10);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (19, 9, 'D325D4', 4);
INSERT INTO public.order_cart (id, fk_order_id, fk_articule, count) VALUES (20, 10, 'H542F5', 20);


--
-- TOC entry 4990 (class 0 OID 42963)
-- Dependencies: 217
-- Data for Name: order_status; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.order_status (id, name) VALUES (1, 'Новый ');
INSERT INTO public.order_status (id, name) VALUES (2, 'Завершен');


--
-- TOC entry 4992 (class 0 OID 42967)
-- Dependencies: 219
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (1, '2024-02-27', '2024-04-20', 1, 7, 901, 1);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (2, '2024-09-28', '2024-04-21', 11, 8, 902, 1);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (3, '2024-03-21', '2024-04-22', 2, 9, 903, 1);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (4, '2024-02-20', '2024-04-23', 11, 10, 904, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (5, '2024-03-17', '2024-04-24', 2, 7, 905, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (6, '2024-03-01', '2024-04-25', 15, 8, 906, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (7, '2024-02-28', '2024-04-26', 3, 9, 907, 2);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (8, '2024-03-31', '2024-04-27', 19, 10, 908, 1);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (9, '2024-04-02', '2024-04-28', 5, 9, 909, 1);
INSERT INTO public.orders (id, order_date, delivery_date, fk_adress, fk_user, code, fk_status) VALUES (10, '2024-04-03', '2024-04-29', 19, 10, 910, 1);


--
-- TOC entry 4994 (class 0 OID 42971)
-- Dependencies: 221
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
-- TOC entry 4998 (class 0 OID 42981)
-- Dependencies: 225
-- Data for Name: product_category; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.product_category (id, name) VALUES (1, 'Прихожая');
INSERT INTO public.product_category (id, name) VALUES (2, 'Диван');
INSERT INTO public.product_category (id, name) VALUES (3, 'Обувница');
INSERT INTO public.product_category (id, name) VALUES (4, 'Пуф');
INSERT INTO public.product_category (id, name) VALUES (5, 'Полка');
INSERT INTO public.product_category (id, name) VALUES (6, 'Стул');


--
-- TOC entry 5000 (class 0 OID 42987)
-- Dependencies: 227
-- Data for Name: product_manufacturers; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.product_manufacturers (id, name) VALUES (1, 'SVМЕБЕЛЬ');
INSERT INTO public.product_manufacturers (id, name) VALUES (2, 'Мебелони');
INSERT INTO public.product_manufacturers (id, name) VALUES (3, 'Инвуд');
INSERT INTO public.product_manufacturers (id, name) VALUES (4, 'RIDBERG');


--
-- TOC entry 5002 (class 0 OID 42991)
-- Dependencies: 229
-- Data for Name: product_supplyers; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.product_supplyers (id, name) VALUES (1, 'Стройландия');
INSERT INTO public.product_supplyers (id, name) VALUES (2, 'Кромма');
INSERT INTO public.product_supplyers (id, name) VALUES (3, 'ЗолотоеРуно');
INSERT INTO public.product_supplyers (id, name) VALUES (4, 'KRYLOVMANUFACTURA');


--
-- TOC entry 4996 (class 0 OID 42977)
-- Dependencies: 223
-- Data for Name: product_type; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.product_type (id, type) VALUES (1, 'Прихожая Фаворит 1 1420х2056х352ммм Дуб Делано/Цемент Светлый SV-М 1 шт');
INSERT INTO public.product_type (id, type) VALUES (2, 'Прихожая в коридор Твист с зеркалом мебель со шкафами, 120х37х202 см');
INSERT INTO public.product_type (id, type) VALUES (3, 'Угловой диван Кромма Инвуд Лайт, серый двухместный диван, Velutto 32');
INSERT INTO public.product_type (id, type) VALUES (4, 'Обувница RIDBERG, с вешалкой, стальная, 170x60x26 см, 5 полок, вместимость до 15 пар');
INSERT INTO public.product_type (id, type) VALUES (5, 'Диван, Прямой диван, Диван-кровать Сити темно-коричневый. Квест-33');
INSERT INTO public.product_type (id, type) VALUES (6, 'Пуф трансформер кровать раскладушка светло-коричневый велюр');
INSERT INTO public.product_type (id, type) VALUES (7, 'Диван, Прямой диван, диван кровать, Рио симпл механизм Пантограф. Симпл-16');
INSERT INTO public.product_type (id, type) VALUES (8, 'Полка настенная ромб Лофт, черная, 40 см');
INSERT INTO public.product_type (id, type) VALUES (9, 'Стулья для кухни');
INSERT INTO public.product_type (id, type) VALUES (10, 'Магнитная полка, для холодильника, металл, 3шт, универсальная, чёрная');


--
-- TOC entry 5004 (class 0 OID 42995)
-- Dependencies: 231
-- Data for Name: product_units; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.product_units (id, name) VALUES (1, 'шт.');


--
-- TOC entry 5006 (class 0 OID 42999)
-- Dependencies: 233
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) VALUES ('А112Т4', 1, 1, 9577, 1, 1, 1, 10, 0, 'Удивительно функциональная и практичная прихожая Фаворит 1, обладая характерными чертами Скандинавского стиля, выглядит эффектно и способна задать тон интерьеру дома, встречая вас и ваших гостей. ', '1.jpg');
INSERT INTO public.products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) VALUES ('G843H5', 2, 1, 8803, 1, 2, 1, 25, 9, 'Этот стеллаж со шкафом в прихожую комнату станет отличным элементом для вашего интерьера. Мебель для дома обеспечивает удобное хранение перчаток, шапок, зонтов, сумок и других аксессуаров. ', '2.jpg');
INSERT INTO public.products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) VALUES ('D325D4', 3, 1, 29125, 2, 3, 2, 5, 12, 'Угловой диван Инвуд Лайт 2 - стильный и комфортный диван подойдет для комнаты любого размера.', '3.jpg');
INSERT INTO public.products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) VALUES ('S432T5', 4, 1, 885, 2, 4, 3, 15, 15, 'Обувница Ridberg с 5 полками и вешалкой - идеальное решение для организации хранения обуви в прихожей или гардеробной. ', '4.jpg');
INSERT INTO public.products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) VALUES ('F325D4', 5, 1, 14322, 3, 3, 2, 18, 3, '
Прямой диван-кровать Сити - это современное и функциональное решение для вашего дома.', '5.jpg');
INSERT INTO public.products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) VALUES ('G432G6', 6, 1, 6149, 4, 3, 4, 22, 3, 'Пуф трансформер 5в1 представляет собой уникальное сочетание функций, выступая в качестве пуфика, столика, кресла, шезлонга и дополнительного спального места. ', '6.jpg');
INSERT INTO public.products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) VALUES ('H542F5', 7, 1, 20708, 3, 3, 2, 4, 5, 'Диван Рио симпл от Золотое Руно - это сочетание комфорта, функциональности и стильного дизайна.', '7.jpg');
INSERT INTO public.products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) VALUES ('C346F5', 8, 1, 2843, 4, 4, 5, 5, 4, 'Полочки для цветов в стиле лофт. Подойдут как для цветов, так и в качестве декоративного элемента. Полки подойдут для дома, офиса, кафе, ресторана. ​', '8.jpg');
INSERT INTO public.products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) VALUES ('F256G6', 9, 1, 4760, 4, 4, 6, 6, 2, 'Набор из четырех стульев в лофт-дизайне станет любимой мебелью для отдыха и подойдет для взрослых и детей. ', '9.jpg');
INSERT INTO public.products (articule, fk_name, fk_units, price, fk_supplyer, fk_manufacturer, fk_category, discount, in_stock, description, photo) VALUES ('J532V5', 10, 1, 1387, 4, 4, 5, 8, 6, 'Магнитная полка для холодильника - это удобный и практичный аксессуар, который поможет организовать пространство в вашем доме.', '10.jpg');


--
-- TOC entry 5007 (class 0 OID 43004)
-- Dependencies: 234
-- Data for Name: user_roles; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.user_roles (id, role) VALUES (1, 'Администратор');
INSERT INTO public.user_roles (id, role) VALUES (2, 'Менеджер');
INSERT INTO public.user_roles (id, role) VALUES (3, 'Авторизированный клиент');


--
-- TOC entry 5009 (class 0 OID 43008)
-- Dependencies: 236
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: padmin
--

INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (1, 1, 'Никифорова Анна Семеновна', '94d5ous@gmail.com', 'uzWC67');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (2, 1, 'Стелина Евгения Петровна', 'uth4iz@mail.com', '2L6KZG');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (3, 1, 'Никифорова Весения Николаевна', '5d4zbu@tutanota.com', 'rwVDh9');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (4, 2, 'Сазонов Руслан Германович', 'ptec8ym@yahoo.com', 'LdNyos');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (5, 2, 'Одинцов Серафим Артёмович', '1qz4kw@mail.com', 'gynQMT');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (6, 2, 'Старикова Елена Павловна', '4np6se@mail.com', 'AtnDjr');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (7, 3, 'Степанов Михаил Артёмович', 'yzls62@outlook.com', 'JlFRCZ');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (8, 3, 'Михайлюк Анна Вячеславовна', '1diph5e@tutanota.com', '8ntwUp');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (9, 3, 'Ситдикова Елена Анатольевна', 'tjde7c@yahoo.com', 'YOyhfR');
INSERT INTO public.users (id, fk_role_id, full_name, login, password) VALUES (10, 3, 'Ворсин Петр Евгеньевич', 'wpmrc3do@tutanota.com', 'RSbvHv');


--
-- TOC entry 5027 (class 0 OID 0)
-- Dependencies: 216
-- Name: order_cart_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.order_cart_id_seq', 20, true);


--
-- TOC entry 5028 (class 0 OID 0)
-- Dependencies: 218
-- Name: order_status_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.order_status_id_seq', 1, false);


--
-- TOC entry 5029 (class 0 OID 0)
-- Dependencies: 220
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.orders_id_seq', 1, false);


--
-- TOC entry 5030 (class 0 OID 0)
-- Dependencies: 222
-- Name: pickup_points_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.pickup_points_id_seq', 36, true);


--
-- TOC entry 5031 (class 0 OID 0)
-- Dependencies: 224
-- Name: product type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public."product type_id_seq"', 1, false);


--
-- TOC entry 5032 (class 0 OID 0)
-- Dependencies: 226
-- Name: product_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.product_category_id_seq', 1, false);


--
-- TOC entry 5033 (class 0 OID 0)
-- Dependencies: 228
-- Name: product_manufacturers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.product_manufacturers_id_seq', 1, false);


--
-- TOC entry 5034 (class 0 OID 0)
-- Dependencies: 230
-- Name: product_supplyers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.product_supplyers_id_seq', 1, false);


--
-- TOC entry 5035 (class 0 OID 0)
-- Dependencies: 232
-- Name: product_units_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.product_units_id_seq', 1, false);


--
-- TOC entry 5036 (class 0 OID 0)
-- Dependencies: 235
-- Name: user_roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.user_roles_id_seq', 1, false);


--
-- TOC entry 5037 (class 0 OID 0)
-- Dependencies: 237
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: padmin
--

SELECT pg_catalog.setval('public.users_id_seq', 1, false);


--
-- TOC entry 4801 (class 2606 OID 43026)
-- Name: order_cart order_cart_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_cart
    ADD CONSTRAINT order_cart_pkey PRIMARY KEY (id);


--
-- TOC entry 4803 (class 2606 OID 43028)
-- Name: order_status order_status_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_status
    ADD CONSTRAINT order_status_pkey PRIMARY KEY (id);


--
-- TOC entry 4805 (class 2606 OID 43030)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 4807 (class 2606 OID 43032)
-- Name: pickup_points pickup_points_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pickup_points_pkey PRIMARY KEY (id);


--
-- TOC entry 4811 (class 2606 OID 43034)
-- Name: product_category product_category_name_key; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_category
    ADD CONSTRAINT product_category_name_key UNIQUE (name);


--
-- TOC entry 4813 (class 2606 OID 43036)
-- Name: product_category product_category_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_category
    ADD CONSTRAINT product_category_pkey PRIMARY KEY (id);


--
-- TOC entry 4815 (class 2606 OID 43038)
-- Name: product_manufacturers product_manufacturers_name_key; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_manufacturers
    ADD CONSTRAINT product_manufacturers_name_key UNIQUE (name);


--
-- TOC entry 4817 (class 2606 OID 43040)
-- Name: product_manufacturers product_manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_manufacturers
    ADD CONSTRAINT product_manufacturers_pkey PRIMARY KEY (id);


--
-- TOC entry 4819 (class 2606 OID 43042)
-- Name: product_supplyers product_supplyers_name_key; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_supplyers
    ADD CONSTRAINT product_supplyers_name_key UNIQUE (name);


--
-- TOC entry 4821 (class 2606 OID 43044)
-- Name: product_supplyers product_supplyers_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_supplyers
    ADD CONSTRAINT product_supplyers_pkey PRIMARY KEY (id);


--
-- TOC entry 4809 (class 2606 OID 43046)
-- Name: product_type product_type_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_type
    ADD CONSTRAINT product_type_pkey PRIMARY KEY (id);


--
-- TOC entry 4823 (class 2606 OID 43048)
-- Name: product_units product_units_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_units
    ADD CONSTRAINT product_units_pkey PRIMARY KEY (id);


--
-- TOC entry 4827 (class 2606 OID 43050)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (articule);


--
-- TOC entry 4825 (class 2606 OID 43052)
-- Name: product_units un_name; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.product_units
    ADD CONSTRAINT un_name UNIQUE (name);


--
-- TOC entry 4829 (class 2606 OID 43054)
-- Name: user_roles un_role; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT un_role UNIQUE (role);


--
-- TOC entry 4831 (class 2606 OID 43056)
-- Name: user_roles user_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_pkey PRIMARY KEY (id);


--
-- TOC entry 4833 (class 2606 OID 43058)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4844 (class 2606 OID 43059)
-- Name: users fk_roles_id; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT fk_roles_id FOREIGN KEY (fk_role_id) REFERENCES public.user_roles(id) NOT VALID;


--
-- TOC entry 4834 (class 2606 OID 43064)
-- Name: order_cart order_cart_fk_articule_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_cart
    ADD CONSTRAINT order_cart_fk_articule_fkey FOREIGN KEY (fk_articule) REFERENCES public.products(articule);


--
-- TOC entry 4835 (class 2606 OID 43069)
-- Name: order_cart order_cart_fk_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.order_cart
    ADD CONSTRAINT order_cart_fk_order_id_fkey FOREIGN KEY (fk_order_id) REFERENCES public.orders(id) NOT VALID;


--
-- TOC entry 4836 (class 2606 OID 43074)
-- Name: orders orders_fk_adress_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_fk_adress_fkey FOREIGN KEY (fk_adress) REFERENCES public.pickup_points(id) NOT VALID;


--
-- TOC entry 4837 (class 2606 OID 43079)
-- Name: orders orders_fk_status_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_fk_status_fkey FOREIGN KEY (fk_status) REFERENCES public.order_status(id) NOT VALID;


--
-- TOC entry 4838 (class 2606 OID 43084)
-- Name: orders orders_fk_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_fk_user_fkey FOREIGN KEY (fk_user) REFERENCES public.users(id) NOT VALID;


--
-- TOC entry 4839 (class 2606 OID 43089)
-- Name: products products_fk_category_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_category_fkey FOREIGN KEY (fk_category) REFERENCES public.product_category(id) NOT VALID;


--
-- TOC entry 4840 (class 2606 OID 43094)
-- Name: products products_fk_manufacturer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_manufacturer_fkey FOREIGN KEY (fk_manufacturer) REFERENCES public.product_manufacturers(id) NOT VALID;


--
-- TOC entry 4841 (class 2606 OID 43099)
-- Name: products products_fk_name_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_name_fkey FOREIGN KEY (fk_name) REFERENCES public.product_type(id) NOT VALID;


--
-- TOC entry 4842 (class 2606 OID 43104)
-- Name: products products_fk_supplyer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_supplyer_fkey FOREIGN KEY (fk_supplyer) REFERENCES public.product_supplyers(id) NOT VALID;


--
-- TOC entry 4843 (class 2606 OID 43109)
-- Name: products products_fk_units_fkey; Type: FK CONSTRAINT; Schema: public; Owner: padmin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_units_fkey FOREIGN KEY (fk_units) REFERENCES public.product_units(id) NOT VALID;


-- Completed on 2026-11-28 06:08:39

--
-- PostgreSQL database dump complete
--

\unrestrict ZeYBr4uaLSWOixiF5bnpBJQf3nxucwgoxoL4J0yord2aiOfhe43BNOGyuKxPs51

