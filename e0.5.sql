CREATE TABLE public.order_cart (
    id integer NOT NULL,
    fk_order_id integer NOT NULL,
    fk_articule character varying NOT NULL,
    count integer NOT NULL
);


ALTER TABLE public.order_cart OWNER TO padmin;


CREATE SEQUENCE public.order_cart_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_cart_id_seq OWNER TO padmin;


ALTER SEQUENCE public.order_cart_id_seq OWNED BY public.order_cart.id;



CREATE TABLE public.order_status (
    id integer NOT NULL,
    name character varying(16) NOT NULL
);


ALTER TABLE public.order_status OWNER TO padmin;


CREATE SEQUENCE public.order_status_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_status_id_seq OWNER TO padmin;


ALTER SEQUENCE public.order_status_id_seq OWNED BY public.order_status.id;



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


CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO padmin;


ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;



CREATE TABLE public.pickup_points (
    id integer NOT NULL,
    adress character varying NOT NULL
);


ALTER TABLE public.pickup_points OWNER TO padmin;


CREATE SEQUENCE public.pickup_points_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pickup_points_id_seq OWNER TO padmin;


ALTER SEQUENCE public.pickup_points_id_seq OWNED BY public.pickup_points.id;



CREATE TABLE public.product_type (
    id integer NOT NULL,
    type character varying(128) NOT NULL
);


ALTER TABLE public.product_type OWNER TO padmin;


CREATE SEQUENCE public."product type_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."product type_id_seq" OWNER TO padmin;


ALTER SEQUENCE public."product type_id_seq" OWNED BY public.product_type.id;



CREATE TABLE public.product_category (
    id integer NOT NULL,
    name character varying NOT NULL
);


ALTER TABLE public.product_category OWNER TO padmin;


CREATE SEQUENCE public.product_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_category_id_seq OWNER TO padmin;


ALTER SEQUENCE public.product_category_id_seq OWNED BY public.product_category.id;



CREATE TABLE public.product_manufacturers (
    id integer NOT NULL,
    name character varying(128) NOT NULL
);


ALTER TABLE public.product_manufacturers OWNER TO padmin;


CREATE SEQUENCE public.product_manufacturers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_manufacturers_id_seq OWNER TO padmin;


ALTER SEQUENCE public.product_manufacturers_id_seq OWNED BY public.product_manufacturers.id;



CREATE TABLE public.product_supplyers (
    id integer NOT NULL,
    name character varying(128) NOT NULL
);


ALTER TABLE public.product_supplyers OWNER TO padmin;


CREATE SEQUENCE public.product_supplyers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_supplyers_id_seq OWNER TO padmin;


ALTER SEQUENCE public.product_supplyers_id_seq OWNED BY public.product_supplyers.id;



CREATE TABLE public.product_units (
    id bigint NOT NULL,
    name character varying(16) NOT NULL
);


ALTER TABLE public.product_units OWNER TO padmin;


CREATE SEQUENCE public.product_units_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.product_units_id_seq OWNER TO padmin;


ALTER SEQUENCE public.product_units_id_seq OWNED BY public.product_units.id;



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


CREATE TABLE public.user_roles (
    id integer NOT NULL,
    role character varying(32) NOT NULL
);


ALTER TABLE public.user_roles OWNER TO padmin;


CREATE SEQUENCE public.user_roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_roles_id_seq OWNER TO padmin;


ALTER SEQUENCE public.user_roles_id_seq OWNED BY public.user_roles.id;



CREATE TABLE public.users (
    id integer NOT NULL,
    fk_role_id integer NOT NULL,
    full_name character varying(256) NOT NULL,
    login character varying(256) NOT NULL,
    password character varying NOT NULL
);


ALTER TABLE public.users OWNER TO padmin;


CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO padmin;


ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;



ALTER TABLE ONLY public.order_cart ALTER COLUMN id SET DEFAULT nextval('public.order_cart_id_seq'::regclass);



ALTER TABLE ONLY public.order_status ALTER COLUMN id SET DEFAULT nextval('public.order_status_id_seq'::regclass);



ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);



ALTER TABLE ONLY public.pickup_points ALTER COLUMN id SET DEFAULT nextval('public.pickup_points_id_seq'::regclass);



ALTER TABLE ONLY public.product_category ALTER COLUMN id SET DEFAULT nextval('public.product_category_id_seq'::regclass);



ALTER TABLE ONLY public.product_manufacturers ALTER COLUMN id SET DEFAULT nextval('public.product_manufacturers_id_seq'::regclass);



ALTER TABLE ONLY public.product_supplyers ALTER COLUMN id SET DEFAULT nextval('public.product_supplyers_id_seq'::regclass);



ALTER TABLE ONLY public.product_type ALTER COLUMN id SET DEFAULT nextval('public."product type_id_seq"'::regclass);



ALTER TABLE ONLY public.product_units ALTER COLUMN id SET DEFAULT nextval('public.product_units_id_seq'::regclass);



ALTER TABLE ONLY public.user_roles ALTER COLUMN id SET DEFAULT nextval('public.user_roles_id_seq'::regclass);



ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);



ALTER TABLE ONLY public.order_cart
    ADD CONSTRAINT order_cart_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.order_status
    ADD CONSTRAINT order_status_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pickup_points_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.product_category
    ADD CONSTRAINT product_category_name_key UNIQUE (name);



ALTER TABLE ONLY public.product_category
    ADD CONSTRAINT product_category_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.product_manufacturers
    ADD CONSTRAINT product_manufacturers_name_key UNIQUE (name);



ALTER TABLE ONLY public.product_manufacturers
    ADD CONSTRAINT product_manufacturers_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.product_supplyers
    ADD CONSTRAINT product_supplyers_name_key UNIQUE (name);



ALTER TABLE ONLY public.product_supplyers
    ADD CONSTRAINT product_supplyers_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.product_type
    ADD CONSTRAINT product_type_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.product_units
    ADD CONSTRAINT product_units_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (articule);



ALTER TABLE ONLY public.product_units
    ADD CONSTRAINT un_name UNIQUE (name);



ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT un_role UNIQUE (role);



ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);



ALTER TABLE ONLY public.users
    ADD CONSTRAINT fk_roles_id FOREIGN KEY (fk_role_id) REFERENCES public.user_roles(id) NOT VALID;



ALTER TABLE ONLY public.order_cart
    ADD CONSTRAINT order_cart_fk_articule_fkey FOREIGN KEY (fk_articule) REFERENCES public.products(articule);



ALTER TABLE ONLY public.order_cart
    ADD CONSTRAINT order_cart_fk_order_id_fkey FOREIGN KEY (fk_order_id) REFERENCES public.orders(id) NOT VALID;



ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_fk_adress_fkey FOREIGN KEY (fk_adress) REFERENCES public.pickup_points(id) NOT VALID;



ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_fk_status_fkey FOREIGN KEY (fk_status) REFERENCES public.order_status(id) NOT VALID;



ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_fk_user_fkey FOREIGN KEY (fk_user) REFERENCES public.users(id) NOT VALID;



ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_category_fkey FOREIGN KEY (fk_category) REFERENCES public.product_category(id) NOT VALID;



ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_manufacturer_fkey FOREIGN KEY (fk_manufacturer) REFERENCES public.product_manufacturers(id) NOT VALID;



ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_name_fkey FOREIGN KEY (fk_name) REFERENCES public.product_type(id) NOT VALID;



ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_supplyer_fkey FOREIGN KEY (fk_supplyer) REFERENCES public.product_supplyers(id) NOT VALID;



ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_fk_units_fkey FOREIGN KEY (fk_units) REFERENCES public.product_units(id) NOT VALID;