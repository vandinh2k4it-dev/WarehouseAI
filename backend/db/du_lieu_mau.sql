-- ============================================================
-- DỮ LIỆU MẪU ĐỂ TEST — Hệ thống Quản lý Kho hàng Thông minh
-- Dữ liệu MÔ PHỎNG (không phải dữ liệu thật), sinh bằng:
--     python -m db.seed_realistic --yes --no-images
-- mô phỏng 84 ngày hoạt động kho (11/09/2026 -> 04/12/2026): 61 sản phẩm,
-- 127 phiếu nhập, 853 phiên đếm camera, 3454 giao dịch kho, 597 cảnh báo.
-- Gồm cả CẤU TRÚC BẢNG lẫn DỮ LIỆU, khớp app/models.py tại thời điểm xuất.
--
-- CÁCH NẠP (xem HUONG_DAN_CAI_DAT.md mục 4.4), trong thư mục backend/:
--     psql -U postgres -d warehouse_db -f db/du_lieu_mau.sql
--
-- ⚠️ XOÁ SẠCH toàn bộ bảng và dữ liệu đang có trong warehouse_db rồi tạo lại.
-- Cần PostgreSQL 18 trở lên. Không có ảnh phiếu / video đi kèm.
-- Tạo lại file này sau khi đổi models.py:
--     pg_dump -U postgres -d <db_chứa_dữ_liệu_mẫu> --clean --if-exists --no-owner --no-privileges -f db/du_lieu_mau.sql
-- ============================================================

--
-- PostgreSQL database dump
--

\restrict ebcymft97bAtX442GigdL0Y3mmmk2YyTLzgi7VEqc1sR99DwV6K447xnE9oVCHG

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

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

ALTER TABLE IF EXISTS ONLY public.reconciliations DROP CONSTRAINT IF EXISTS reconciliations_session_id_fkey;
ALTER TABLE IF EXISTS ONLY public.reconciliations DROP CONSTRAINT IF EXISTS reconciliations_receipt_line_item_id_fkey;
ALTER TABLE IF EXISTS ONLY public.reconciliations DROP CONSTRAINT IF EXISTS reconciliations_receipt_id_fkey;
ALTER TABLE IF EXISTS ONLY public.reconciliations DROP CONSTRAINT IF EXISTS reconciliations_product_id_fkey;
ALTER TABLE IF EXISTS ONLY public.receipt_line_items DROP CONSTRAINT IF EXISTS receipt_line_items_receipt_id_fkey;
ALTER TABLE IF EXISTS ONLY public.receipt_line_items DROP CONSTRAINT IF EXISTS receipt_line_items_product_id_fkey;
ALTER TABLE IF EXISTS ONLY public.inventory_transactions DROP CONSTRAINT IF EXISTS inventory_transactions_inventory_id_fkey;
ALTER TABLE IF EXISTS ONLY public.inventory DROP CONSTRAINT IF EXISTS inventory_product_id_fkey;
ALTER TABLE IF EXISTS ONLY public.camera_count_sessions DROP CONSTRAINT IF EXISTS camera_count_sessions_receipt_line_item_id_fkey;
ALTER TABLE IF EXISTS ONLY public.camera_count_sessions DROP CONSTRAINT IF EXISTS camera_count_sessions_product_id_fkey;
ALTER TABLE IF EXISTS ONLY public.camera_count_sessions DROP CONSTRAINT IF EXISTS camera_count_sessions_linked_receipt_id_fkey;
ALTER TABLE IF EXISTS ONLY public.alerts DROP CONSTRAINT IF EXISTS alerts_reconciliation_id_fkey;
ALTER TABLE IF EXISTS ONLY public.alerts DROP CONSTRAINT IF EXISTS alerts_inventory_id_fkey;
ALTER TABLE IF EXISTS ONLY public.inventory DROP CONSTRAINT IF EXISTS uq_inventory_product_batch;
ALTER TABLE IF EXISTS ONLY public.reconciliations DROP CONSTRAINT IF EXISTS reconciliations_pkey;
ALTER TABLE IF EXISTS ONLY public.receipt_line_items DROP CONSTRAINT IF EXISTS receipt_line_items_pkey;
ALTER TABLE IF EXISTS ONLY public.push_subscriptions DROP CONSTRAINT IF EXISTS push_subscriptions_pkey;
ALTER TABLE IF EXISTS ONLY public.push_subscriptions DROP CONSTRAINT IF EXISTS push_subscriptions_endpoint_key;
ALTER TABLE IF EXISTS ONLY public.products DROP CONSTRAINT IF EXISTS products_sku_key;
ALTER TABLE IF EXISTS ONLY public.products DROP CONSTRAINT IF EXISTS products_pkey;
ALTER TABLE IF EXISTS ONLY public.inventory_transactions DROP CONSTRAINT IF EXISTS inventory_transactions_pkey;
ALTER TABLE IF EXISTS ONLY public.inventory DROP CONSTRAINT IF EXISTS inventory_pkey;
ALTER TABLE IF EXISTS ONLY public.import_receipts DROP CONSTRAINT IF EXISTS import_receipts_receipt_code_key;
ALTER TABLE IF EXISTS ONLY public.import_receipts DROP CONSTRAINT IF EXISTS import_receipts_pkey;
ALTER TABLE IF EXISTS ONLY public.camera_count_sessions DROP CONSTRAINT IF EXISTS camera_count_sessions_session_code_key;
ALTER TABLE IF EXISTS ONLY public.camera_count_sessions DROP CONSTRAINT IF EXISTS camera_count_sessions_pkey;
ALTER TABLE IF EXISTS ONLY public.alerts DROP CONSTRAINT IF EXISTS alerts_pkey;
ALTER TABLE IF EXISTS public.reconciliations ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.receipt_line_items ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.push_subscriptions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.products ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.inventory_transactions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.inventory ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.import_receipts ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.camera_count_sessions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.alerts ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS public.reconciliations_id_seq;
DROP TABLE IF EXISTS public.reconciliations;
DROP SEQUENCE IF EXISTS public.receipt_line_items_id_seq;
DROP TABLE IF EXISTS public.receipt_line_items;
DROP SEQUENCE IF EXISTS public.push_subscriptions_id_seq;
DROP TABLE IF EXISTS public.push_subscriptions;
DROP SEQUENCE IF EXISTS public.products_id_seq;
DROP TABLE IF EXISTS public.products;
DROP SEQUENCE IF EXISTS public.inventory_transactions_id_seq;
DROP TABLE IF EXISTS public.inventory_transactions;
DROP SEQUENCE IF EXISTS public.inventory_id_seq;
DROP TABLE IF EXISTS public.inventory;
DROP SEQUENCE IF EXISTS public.import_receipts_id_seq;
DROP TABLE IF EXISTS public.import_receipts;
DROP SEQUENCE IF EXISTS public.camera_count_sessions_id_seq;
DROP TABLE IF EXISTS public.camera_count_sessions;
DROP SEQUENCE IF EXISTS public.alerts_id_seq;
DROP TABLE IF EXISTS public.alerts;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: alerts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alerts (
    id integer NOT NULL,
    alert_type character varying(30) NOT NULL,
    severity character varying(10) NOT NULL,
    inventory_id integer,
    reconciliation_id integer,
    message text NOT NULL,
    status character varying(20) NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    resolved_at timestamp with time zone
);


--
-- Name: alerts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.alerts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alerts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.alerts_id_seq OWNED BY public.alerts.id;


--
-- Name: camera_count_sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.camera_count_sessions (
    id integer NOT NULL,
    session_code character varying(64),
    camera_id character varying(64),
    linked_receipt_id integer,
    video_path character varying(512),
    counted_quantity integer,
    avg_detection_confidence numeric(5,4),
    model_version character varying(64),
    started_at timestamp with time zone,
    ended_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now(),
    direction character varying(10) NOT NULL,
    receipt_line_item_id integer,
    product_id integer,
    expected_quantity numeric(12,2),
    status character varying(20) NOT NULL,
    CONSTRAINT ck_camera_direction CHECK (((direction)::text = ANY ((ARRAY['import'::character varying, 'export'::character varying])::text[]))),
    CONSTRAINT ck_camera_status CHECK (((status)::text = ANY ((ARRAY['counting'::character varying, 'completed'::character varying, 'needs_review'::character varying, 'resolved_override'::character varying, 'superseded'::character varying])::text[])))
);


--
-- Name: camera_count_sessions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.camera_count_sessions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: camera_count_sessions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.camera_count_sessions_id_seq OWNED BY public.camera_count_sessions.id;


--
-- Name: import_receipts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.import_receipts (
    id integer NOT NULL,
    receipt_code character varying(64),
    store_location character varying(255),
    image_path character varying(512),
    ocr_raw_text text,
    ocr_confidence numeric(5,4),
    status character varying(20) NOT NULL,
    received_at timestamp with time zone,
    receipt_date date,
    created_at timestamp with time zone DEFAULT now(),
    source_type character varying(20) NOT NULL,
    CONSTRAINT ck_receipt_source_type CHECK (((source_type)::text = ANY ((ARRAY['ocr'::character varying, 'manual'::character varying])::text[]))),
    CONSTRAINT ck_receipt_status CHECK (((status)::text = ANY ((ARRAY['pending_ocr'::character varying, 'ocr_done'::character varying, 'reconciled'::character varying, 'flagged'::character varying])::text[])))
);


--
-- Name: import_receipts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.import_receipts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: import_receipts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.import_receipts_id_seq OWNED BY public.import_receipts.id;


--
-- Name: inventory; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inventory (
    id integer NOT NULL,
    product_id integer NOT NULL,
    batch_code character varying(64) NOT NULL,
    quantity numeric(12,2) NOT NULL,
    expiry_date date,
    last_updated timestamp with time zone DEFAULT now(),
    location character varying(50)
);


--
-- Name: inventory_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inventory_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inventory_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inventory_id_seq OWNED BY public.inventory.id;


--
-- Name: inventory_transactions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.inventory_transactions (
    id integer NOT NULL,
    inventory_id integer NOT NULL,
    change_qty numeric(12,2) NOT NULL,
    transaction_type character varying(20) NOT NULL,
    reference_type character varying(20),
    reference_id integer,
    note text,
    created_at timestamp with time zone DEFAULT now()
);


--
-- Name: inventory_transactions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.inventory_transactions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: inventory_transactions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.inventory_transactions_id_seq OWNED BY public.inventory_transactions.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    id integer NOT NULL,
    sku character varying(64),
    name character varying(255) NOT NULL,
    category character varying(100),
    unit character varying(32) NOT NULL,
    low_stock_threshold numeric(12,2),
    created_at timestamp with time zone DEFAULT now()
);


--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: push_subscriptions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.push_subscriptions (
    id integer NOT NULL,
    endpoint text NOT NULL,
    p256dh text NOT NULL,
    auth text NOT NULL,
    label character varying(100),
    created_at timestamp with time zone DEFAULT now()
);


--
-- Name: push_subscriptions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.push_subscriptions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: push_subscriptions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.push_subscriptions_id_seq OWNED BY public.push_subscriptions.id;


--
-- Name: receipt_line_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.receipt_line_items (
    id integer NOT NULL,
    receipt_id integer NOT NULL,
    line_no integer NOT NULL,
    product_name_raw character varying(255) NOT NULL,
    product_id integer,
    quantity numeric(12,2) NOT NULL,
    batch_code character varying(64),
    expiry_date date,
    match_score numeric(5,4),
    field_confidence json,
    created_at timestamp with time zone DEFAULT now()
);


--
-- Name: receipt_line_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.receipt_line_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: receipt_line_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.receipt_line_items_id_seq OWNED BY public.receipt_line_items.id;


--
-- Name: reconciliations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reconciliations (
    id integer NOT NULL,
    receipt_id integer,
    receipt_line_item_id integer,
    product_id integer,
    session_id integer NOT NULL,
    receipt_total numeric(12,2) NOT NULL,
    camera_total integer NOT NULL,
    confirmed_quantity integer,
    difference numeric(12,2) NOT NULL,
    threshold_used numeric(5,4) NOT NULL,
    status character varying(20) NOT NULL,
    resolved_by character varying(100),
    resolved_note text,
    resolved_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now(),
    CONSTRAINT reconciliations_status_check CHECK (((status)::text = ANY ((ARRAY['matched'::character varying, 'flagged'::character varying, 'resolved_manual'::character varying, 'resolved_override'::character varying, 'superseded'::character varying])::text[])))
);


--
-- Name: reconciliations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.reconciliations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: reconciliations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.reconciliations_id_seq OWNED BY public.reconciliations.id;


--
-- Name: alerts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alerts ALTER COLUMN id SET DEFAULT nextval('public.alerts_id_seq'::regclass);


--
-- Name: camera_count_sessions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.camera_count_sessions ALTER COLUMN id SET DEFAULT nextval('public.camera_count_sessions_id_seq'::regclass);


--
-- Name: import_receipts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.import_receipts ALTER COLUMN id SET DEFAULT nextval('public.import_receipts_id_seq'::regclass);


--
-- Name: inventory id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory ALTER COLUMN id SET DEFAULT nextval('public.inventory_id_seq'::regclass);


--
-- Name: inventory_transactions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_transactions ALTER COLUMN id SET DEFAULT nextval('public.inventory_transactions_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: push_subscriptions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.push_subscriptions ALTER COLUMN id SET DEFAULT nextval('public.push_subscriptions_id_seq'::regclass);


--
-- Name: receipt_line_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.receipt_line_items ALTER COLUMN id SET DEFAULT nextval('public.receipt_line_items_id_seq'::regclass);


--
-- Name: reconciliations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reconciliations ALTER COLUMN id SET DEFAULT nextval('public.reconciliations_id_seq'::regclass);


--
-- Data for Name: alerts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.alerts (id, alert_type, severity, inventory_id, reconciliation_id, message, status, created_at, resolved_at) FROM stdin;
1	low_stock	medium	15	\N	Sản phẩm 'Coca-Cola chai 390ml' (lô L260318A) chỉ còn 2.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-11 13:59:17+07	\N
3	low_stock	medium	60	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L260319A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-12 15:59:49+07	\N
13	low_stock	medium	66	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L260316A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-14 14:40:13+07	\N
2	low_stock	medium	44	\N	Sản phẩm 'Mì 3 Miền gà' (lô L260530A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-11 16:14:08+07	\N
9	low_stock	high	51	\N	Sản phẩm 'Gạo thơm Jasmine bao 10kg' (lô L260318A) chỉ còn 0.00 bao — dưới ngưỡng 5.00.	acknowledged	2026-09-14 10:17:54+07	\N
10	low_stock	high	4	\N	Sản phẩm 'Sữa tươi TH True Milk ít đường 1L' (lô L260616A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-14 10:51:42+07	\N
12	low_stock	medium	68	\N	Sản phẩm 'Bột giặt Ariel 3kg' (lô L250714A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-14 14:12:48+07	\N
19	discrepancy	high	\N	25	[IMPORT] Lệch -1 khi đếm 'Bột giặt oriel 3kg' — camera đếm 11, cần 12 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #25).	acknowledged	2026-09-16 09:41:28+07	\N
8	low_stock	medium	70	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L250415A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-14 10:14:54+07	\N
20	discrepancy	high	\N	26	[IMPORT] Lệch -1 khi đếm 'Nuoc xa Comfort 1.5L' — camera đếm 9, cần 10 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #26).	acknowledged	2026-09-16 09:49:57+07	\N
5	low_stock	medium	72	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L251213A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-14 09:04:35+07	\N
14	low_stock	medium	75	\N	Sản phẩm 'Dầu gội Sunsilk 650g' (lô L250527A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-15 10:14:32+07	\N
22	discrepancy	high	\N	32	[IMPORT] Lệch -1 khi đếm 'Sữa tắm Lifebuoy 850g' — camera đếm 7, cần 8 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #32).	acknowledged	2026-09-16 10:16:20+07	\N
6	low_stock	medium	13	\N	Sản phẩm 'Coca-Cola lon 330ml' (lô L260312A) chỉ còn 15.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-09-14 09:31:21+07	\N
4	low_stock	medium	41	\N	Sản phẩm 'Mì Kokomi tôm chua cay' (lô L260607A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-14 08:50:35+07	\N
25	low_stock	medium	52	\N	Sản phẩm 'Gạo thơm Jasmine bao 10kg' (lô L260610A) chỉ còn 4.00 bao — dưới ngưỡng 5.00.	acknowledged	2026-09-16 16:23:35+07	\N
30	discrepancy	high	\N	41	[IMPORT] Lệch -2 khi đếm 'Mì Kokorni tôm chua cay' — camera đếm 18, cần 20 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #41).	acknowledged	2026-09-17 09:20:28+07	\N
21	low_stock	high	33	\N	Sản phẩm 'Snack Lay's vị tự nhiên' (lô L260519A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-16 10:04:54+07	\N
24	low_stock	medium	75	\N	Sản phẩm 'Dầu gội Sunsilk 650g' (lô L250527A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-16 14:52:08+07	\N
32	low_stock	medium	10	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L251116A) chỉ còn 7.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-17 09:33:46+07	\N
29	low_stock	medium	16	\N	Sản phẩm 'Pepsi lon 330ml' (lô L260227A) chỉ còn 3.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-17 09:11:17+07	\N
7	low_stock	medium	7	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L250801A) chỉ còn 15.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-09-14 09:42:32+07	\N
31	low_stock	medium	70	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L250415A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-17 09:20:46+07	\N
33	low_stock	high	66	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L260316A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-17 09:46:33+07	\N
35	low_stock	medium	72	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L251213A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-17 14:16:56+07	\N
37	low_stock	medium	52	\N	Sản phẩm 'Gạo thơm Jasmine bao 10kg' (lô L260610A) chỉ còn 2.00 bao — dưới ngưỡng 5.00.	acknowledged	2026-09-17 14:26:56+07	\N
26	low_stock	medium	59	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L251230A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-16 16:25:35+07	\N
46	discrepancy	high	\N	59	[IMPORT] Lệch +2 khi đếm 'Hạt nêm Knorr thịt thăn xương ống 900g' — camera đếm 16, cần 14 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #59).	acknowledged	2026-09-19 08:43:43+07	\N
11	low_stock	medium	40	\N	Sản phẩm 'Mì Omachi sốt bò hầm' (lô L260517A) chỉ còn 7.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-14 11:10:55+07	\N
44	low_stock	medium	77	\N	Sản phẩm 'Kem đánh răng P/S 230g' (lô L260107A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-18 09:55:15+07	\N
42	low_stock	medium	48	\N	Sản phẩm 'Cháo ăn liền Gấu Đỏ' (lô L260406A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-18 09:27:25+07	\N
16	low_stock	medium	50	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L260323A) chỉ còn 10.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-09-15 14:53:01+07	\N
53	discrepancy	high	\N	69	[IMPORT] Lệch +2 khi đếm 'Sữa đậu nành Fami' — camera đếm 22, cần 20 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #69).	acknowledged	2026-09-21 09:48:36+07	\N
17	low_stock	medium	36	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L260627A) chỉ còn 19.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-09-15 15:01:41+07	\N
23	low_stock	medium	45	\N	Sản phẩm 'Mì ly Modern lẩu thái' (lô L260721A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-16 11:02:55+07	\N
27	low_stock	medium	2	\N	Sản phẩm 'Sữa tươi Vinamilk 100% có đường 1L' (lô L260717A) chỉ còn 9.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-17 08:47:55+07	\N
38	low_stock	medium	31	\N	Sản phẩm 'Snack Oishi khoai tây' (lô L260521A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-17 14:31:51+07	\N
40	low_stock	medium	42	\N	Sản phẩm 'Mì Kokomi tôm chua cay' (lô L260711A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-17 14:53:29+07	\N
41	low_stock	medium	35	\N	Sản phẩm 'Bánh Chocopie hộp 12 cái' (lô L260727A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-18 09:23:25+07	\N
45	low_stock	medium	8	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L250912A) chỉ còn 14.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-09-18 16:24:52+07	\N
59	discrepancy	high	\N	74	[IMPORT] Lệch +1 khi đếm 'Dầu ăn Neptune 1L' — camera đếm 16, cần 15 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #74).	acknowledged	2026-09-22 09:16:06+07	\N
18	low_stock	medium	14	\N	Sản phẩm 'Coca-Cola chai 390ml' (lô L260628A) chỉ còn 7.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-15 15:04:41+07	\N
28	low_stock	medium	30	\N	Sản phẩm 'Kẹo Cool Air bạc hà' (lô L260402A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-17 08:49:55+07	\N
34	low_stock	medium	68	\N	Sản phẩm 'Bột giặt Ariel 3kg' (lô L250714A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-17 10:48:26+07	\N
48	low_stock	medium	43	\N	Sản phẩm 'Mì 3 Miền gà' (lô L260809A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-21 08:55:49+07	\N
51	low_stock	medium	10	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L251116A) chỉ còn 2.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-21 09:12:46+07	\N
52	low_stock	medium	11	\N	Sản phẩm 'Nước khoáng Vĩnh Hảo 500ml' (lô L251111A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-21 09:20:46+07	\N
54	low_stock	high	59	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L251230A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-21 09:56:08+07	\N
55	low_stock	medium	78	\N	Sản phẩm 'Giấy vệ sinh Pulppy 10 cuộn' (lô L260819A) chỉ còn 5.00 lốc — dưới ngưỡng 5.00.	acknowledged	2026-09-21 10:58:50+07	\N
56	low_stock	medium	3	\N	Sản phẩm 'Sữa tươi TH True Milk ít đường 1L' (lô L260629A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-21 11:08:50+07	\N
39	low_stock	medium	29	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L260612A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-17 14:46:51+07	\N
50	low_stock	medium	27	\N	Sản phẩm 'Bánh gạo One One' (lô L260715A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-21 09:01:49+07	\N
47	low_stock	medium	87	\N	Sản phẩm 'Snack Lay's vị tự nhiên' (lô L260814A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-19 09:37:26+07	\N
43	low_stock	medium	34	\N	Sản phẩm 'Sô-cô-la KitKat 4 finger' (lô L260527A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-18 09:34:11+07	\N
67	low_stock	medium	67	\N	Sản phẩm 'Bột giặt Omo 3kg' (lô L260227A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-22 14:42:11+07	\N
64	low_stock	medium	91	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L260824A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-22 11:06:39+07	\N
61	low_stock	medium	92	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L260814A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-22 10:01:12+07	\N
74	discrepancy	high	\N	97	[IMPORT] Lệch -2 khi đếm 'Bot giat Surf huong nuoc hoa 3kg' — camera đếm 6, cần 8 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #97).	acknowledged	2026-09-23 09:11:36+07	\N
73	discrepancy	high	\N	96	[IMPORT] Lệch -1 khi đếm 'Nuoc rua chen Sunlight 750g' — camera đếm 13, cần 14 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #96).	acknowledged	2026-09-23 09:04:25+07	\N
60	low_stock	medium	8	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L250912A) chỉ còn 11.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-09-22 09:55:26+07	\N
65	low_stock	medium	9	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L260420A) chỉ còn 10.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-22 11:10:39+07	\N
68	low_stock	high	50	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L260323A) chỉ còn 0.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-09-22 14:54:44+07	\N
70	low_stock	medium	58	\N	Sản phẩm 'Nước mắm Nam Ngư 500ml' (lô L250710A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-22 16:27:08+07	\N
71	low_stock	medium	46	\N	Sản phẩm 'Phở bò ăn liền Vifon' (lô L260727A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-23 08:49:50+07	\N
86	discrepancy	high	\N	109	[IMPORT] Lệch +1 khi đếm 'Phở bò ăn liền Vifon' — camera đếm 17, cần 16 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #109).	acknowledged	2026-09-24 09:58:07+07	\N
84	low_stock	medium	37	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L260720A) chỉ còn 15.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-09-24 09:25:34+07	\N
66	low_stock	medium	53	\N	Sản phẩm 'Miến dong Phú Hương' (lô L260202A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-22 14:09:47+07	\N
87	discrepancy	high	\N	115	[IMPORT] Lệch +1 khi đếm 'Miến dong Phú Hương' — camera đếm 11, cần 10 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #115).	acknowledged	2026-09-24 10:21:35+07	\N
36	low_stock	medium	60	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L260319A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-17 14:20:56+07	\N
49	low_stock	medium	61	\N	Sản phẩm 'Tương ớt Chinsu 250g' (lô L251120A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-21 08:59:49+07	\N
58	low_stock	medium	64	\N	Sản phẩm 'Muối i-ốt Bạc Liêu 500g' (lô L241204A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-21 16:17:31+07	\N
62	low_stock	medium	62	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L251230A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-22 10:02:24+07	\N
63	low_stock	medium	76	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L250602A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-22 10:52:39+07	\N
72	low_stock	medium	65	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L260502A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-23 08:52:50+07	\N
75	low_stock	medium	24	\N	Sản phẩm 'Bánh Cosy quy bơ' (lô L260507A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-23 09:41:27+07	\N
92	low_stock	medium	80	\N	Sản phẩm 'Khăn giấy rút Bless You' (lô L260712A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-24 13:51:36+07	\N
93	low_stock	medium	84	\N	Sản phẩm 'Coca-Cola chai 390ml' (lô L260808A) chỉ còn 7.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-24 14:14:46+07	\N
81	low_stock	medium	6	\N	Sản phẩm 'Sữa đậu nành Fami 200ml' (lô L260704A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-24 08:36:41+07	\N
85	low_stock	medium	21	\N	Sản phẩm 'Trà xanh không độ 455ml' (lô L260411A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-24 09:38:54+07	\N
88	low_stock	high	46	\N	Sản phẩm 'Phở bò ăn liền Vifon' (lô L260727A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-24 11:22:44+07	\N
94	low_stock	medium	97	\N	Sản phẩm 'Mì Kokomi tôm chua cay' (lô L260815A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-24 14:21:46+07	\N
76	low_stock	medium	57	\N	Sản phẩm 'Nước mắm Nam Ngư 500ml' (lô L260428A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-23 14:00:13+07	\N
78	low_stock	medium	63	\N	Sản phẩm 'Bột ngọt Ajinomoto 400g' (lô L251205A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-23 16:26:27+07	\N
57	low_stock	medium	17	\N	Sản phẩm 'Pepsi lon 330ml' (lô L260425A) chỉ còn 9.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-21 14:53:25+07	\N
80	low_stock	medium	54	\N	Sản phẩm 'Dầu ăn Simply 1L' (lô L260607A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-23 16:40:27+07	\N
89	low_stock	medium	37	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L260720A) chỉ còn 10.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-09-24 11:30:37+07	\N
95	low_stock	high	67	\N	Sản phẩm 'Bột giặt Omo 3kg' (lô L260227A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-24 15:26:33+07	\N
101	low_stock	medium	28	\N	Sản phẩm 'Kẹo Mentos bạc hà' (lô L260426A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-25 15:37:32+07	\N
102	low_stock	medium	79	\N	Sản phẩm 'Giấy vệ sinh Pulppy 10 cuộn' (lô L260819B) chỉ còn 4.00 lốc — dưới ngưỡng 5.00.	acknowledged	2026-09-25 16:45:35+07	\N
103	low_stock	medium	106	\N	Sản phẩm 'Muối i-ốt Bạc Liêu 500g' (lô L260816A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-26 09:46:47+07	\N
104	discrepancy	high	\N	136	[IMPORT] Lệch -1 khi đếm 'Muoi i-ot Bac Lieu 500g' — camera đếm 9, cần 10 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #136).	acknowledged	2026-09-26 10:28:28+07	\N
91	low_stock	medium	71	\N	Sản phẩm 'Nước rửa chén Sunlight 750g' (lô L250209A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-24 11:39:37+07	\N
97	low_stock	medium	89	\N	Sản phẩm 'Bột giặt Ariel 3kg' (lô L260809A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-25 10:27:14+07	\N
98	low_stock	medium	1	\N	Sản phẩm 'Sữa tươi Vinamilk 100% có đường 1L' (lô L260816A) chỉ còn 9.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-25 10:36:14+07	\N
100	low_stock	medium	84	\N	Sản phẩm 'Coca-Cola chai 390ml' (lô L260808A) chỉ còn 4.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-25 15:29:32+07	\N
105	low_stock	high	91	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L260824A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-26 11:30:38+07	\N
69	low_stock	medium	22	\N	Sản phẩm 'Cà phê hòa tan G7 3in1' (lô L260202A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-22 16:24:08+07	\N
90	low_stock	medium	56	\N	Sản phẩm 'Dầu ăn Tường An Cooking 1L' (lô L251208A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-24 11:33:39+07	\N
96	low_stock	medium	47	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L260630A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-24 16:29:31+07	\N
110	low_stock	high	57	\N	Sản phẩm 'Nước mắm Nam Ngư 500ml' (lô L260428A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-28 09:52:24+07	\N
111	low_stock	medium	90	\N	Sản phẩm 'Kem đánh răng P/S 230g' (lô L260826A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-28 09:54:17+07	\N
121	low_stock	medium	32	\N	Sản phẩm 'Snack Oishi khoai tây' (lô L260705A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-29 15:12:21+07	\N
82	low_stock	medium	25	\N	Sản phẩm 'Bánh Solite hộp' (lô L260713A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-24 09:03:54+07	\N
122	low_stock	medium	88	\N	Sản phẩm 'Kẹo Cool Air bạc hà' (lô L260820A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-29 16:10:44+07	\N
123	discrepancy	high	\N	164	[IMPORT] Lệch +2 khi đếm 'Banh AFC dinh duong' — camera đếm 10, cần 8 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #164).	acknowledged	2026-09-30 08:19:59+07	\N
118	low_stock	medium	122	\N	Sản phẩm 'Giấy vệ sinh Pulppy 10 cuộn' (lô L260825A) chỉ còn 2.00 lốc — dưới ngưỡng 5.00.	acknowledged	2026-09-29 10:45:16+07	\N
108	low_stock	medium	93	\N	Sản phẩm 'Dầu gội Sunsilk 650g' (lô L260820A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-28 08:36:47+07	\N
113	low_stock	medium	94	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L260823A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-28 14:34:56+07	\N
77	low_stock	medium	34	\N	Sản phẩm 'Sô-cô-la KitKat 4 finger' (lô L260527A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-23 15:25:03+07	\N
83	low_stock	medium	12	\N	Sản phẩm 'Coca-Cola lon 330ml' (lô L260403A) chỉ còn 8.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-09-24 09:13:42+07	\N
107	low_stock	medium	48	\N	Sản phẩm 'Cháo ăn liền Gấu Đỏ' (lô L260406A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-26 16:07:43+07	\N
116	low_stock	medium	20	\N	Sản phẩm 'Trà xanh không độ 455ml' (lô L260630A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-29 10:16:48+07	\N
117	low_stock	high	87	\N	Sản phẩm 'Snack Lay's vị tự nhiên' (lô L260814A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-29 10:40:16+07	\N
119	low_stock	high	27	\N	Sản phẩm 'Bánh gạo One One' (lô L260715A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-29 11:19:07+07	\N
125	low_stock	medium	110	\N	Sản phẩm 'Sữa đậu nành Fami 200ml' (lô L260906A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 09:00:11+07	\N
129	low_stock	medium	134	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L260919A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 13:58:01+07	\N
99	low_stock	medium	53	\N	Sản phẩm 'Miến dong Phú Hương' (lô L260202A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-25 14:35:16+07	\N
106	low_stock	medium	80	\N	Sản phẩm 'Khăn giấy rút Bless You' (lô L260712A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-26 15:57:43+07	\N
109	low_stock	medium	39	\N	Sản phẩm 'Mì Omachi sốt bò hầm' (lô L260627A) chỉ còn 9.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-28 08:41:43+07	\N
112	low_stock	medium	49	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L260617A) chỉ còn 8.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-09-28 13:54:59+07	\N
114	low_stock	medium	63	\N	Sản phẩm 'Bột ngọt Ajinomoto 400g' (lô L251205A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-28 14:45:56+07	\N
115	low_stock	medium	55	\N	Sản phẩm 'Dầu ăn Neptune 1L' (lô L260529A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-29 10:15:45+07	\N
124	low_stock	medium	88	\N	Sản phẩm 'Kẹo Cool Air bạc hà' (lô L260820A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 08:50:29+07	\N
127	low_stock	medium	95	\N	Sản phẩm 'Sữa tươi TH True Milk ít đường 1L' (lô L260823A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 09:13:32+07	\N
128	low_stock	medium	73	\N	Sản phẩm 'Nước tẩy bồn cầu Vim 880ml' (lô L250731A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 13:37:56+07	\N
131	low_stock	medium	82	\N	Sản phẩm 'Tương ớt Chinsu 250g' (lô L260818A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 16:17:46+07	\N
132	low_stock	high	93	\N	Sản phẩm 'Dầu gội Sunsilk 650g' (lô L260820A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 16:19:46+07	\N
140	low_stock	medium	102	\N	Sản phẩm 'Cà phê hòa tan G7 3in1' (lô L260825A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-01 10:17:14+07	\N
138	low_stock	medium	120	\N	Sản phẩm 'Bột giặt Omo 3kg' (lô L260916A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-01 10:12:50+07	\N
146	low_stock	medium	98	\N	Sản phẩm 'Nước khoáng Vĩnh Hảo 500ml' (lô L260814A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 09:08:26+07	\N
143	low_stock	medium	157	\N	Sản phẩm 'Nước tẩy bồn cầu Vim 880ml' (lô L260911A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-01 15:06:50+07	\N
136	low_stock	high	99	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L260820A) chỉ còn 0.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-01 09:30:10+07	\N
120	low_stock	medium	19	\N	Sản phẩm 'Nước tăng lực Sting dâu 330ml' (lô L260311A) chỉ còn 8.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-09-29 11:19:38+07	\N
15	low_stock	medium	74	\N	Sản phẩm 'Dầu gội Clear men 630g' (lô L250204A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-15 10:59:08+07	\N
134	low_stock	high	32	\N	Sản phẩm 'Snack Oishi khoai tây' (lô L260705A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 16:28:46+07	\N
137	low_stock	high	25	\N	Sản phẩm 'Bánh Solite hộp' (lô L260713A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-01 10:06:50+07	\N
141	low_stock	medium	26	\N	Sản phẩm 'Bánh AFC dinh dưỡng' (lô L260725A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-01 11:06:09+07	\N
142	low_stock	medium	128	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L260905A) chỉ còn 19.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-10-01 11:18:54+07	\N
144	low_stock	medium	145	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L260913A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-01 16:02:21+07	\N
133	low_stock	medium	105	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L260826A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 16:24:46+07	\N
126	low_stock	medium	85	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L260817A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 09:01:00+07	\N
156	low_stock	medium	103	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L260907A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 15:15:39+07	\N
145	low_stock	medium	117	\N	Sản phẩm 'Snack Lay's vị tự nhiên' (lô L260828A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 09:05:12+07	\N
157	low_stock	high	98	\N	Sản phẩm 'Nước khoáng Vĩnh Hảo 500ml' (lô L260814A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 15:25:39+07	\N
160	discrepancy	high	\N	214	[IMPORT] Lệch -1 khi đếm 'Bột ngọt Ajinomot0 400g' — camera đếm 11, cần 12 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #214).	acknowledged	2026-10-03 11:09:29+07	\N
155	low_stock	medium	127	\N	Sản phẩm 'Phở bò ăn liền Vifon' (lô L260830A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 14:33:10+07	\N
159	low_stock	medium	108	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L260916A) chỉ còn 10.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-10-03 10:09:27+07	\N
130	low_stock	medium	5	\N	Sản phẩm 'Sữa đặc Ông Thọ lon 380g' (lô L260428A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-30 15:31:25+07	\N
148	low_stock	medium	118	\N	Sản phẩm 'Bánh Cosy quy bơ' (lô L260823A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 10:12:51+07	\N
149	low_stock	medium	125	\N	Sản phẩm 'Nước rửa chén Sunlight 750g' (lô L260825A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 10:15:29+07	\N
162	low_stock	medium	113	\N	Sản phẩm 'Dầu ăn Neptune 1L' (lô L260907A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-05 08:37:46+07	\N
152	low_stock	medium	102	\N	Sản phẩm 'Cà phê hòa tan G7 3in1' (lô L260825A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 11:12:21+07	\N
161	low_stock	medium	103	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L260907A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-03 15:07:31+07	\N
164	low_stock	high	104	\N	Sản phẩm 'Dầu ăn Simply 1L' (lô L260830A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-05 09:29:15+07	\N
166	low_stock	medium	38	\N	Sản phẩm 'Mì Hảo Hảo sa tế hành' (lô L260717A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-05 09:41:15+07	\N
168	low_stock	high	19	\N	Sản phẩm 'Nước tăng lực Sting dâu 330ml' (lô L260311A) chỉ còn 0.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-05 09:46:56+07	\N
169	low_stock	medium	105	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L260826A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-05 10:48:03+07	\N
171	low_stock	medium	121	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L260905A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-05 14:16:04+07	\N
147	low_stock	medium	81	\N	Sản phẩm 'Dầu gội Clear men 630g' (lô L260811A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 09:51:07+07	\N
172	low_stock	medium	116	\N	Sản phẩm 'Bánh gạo One One' (lô L260828A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-05 14:22:13+07	\N
177	low_stock	medium	115	\N	Sản phẩm 'Bánh Chocopie hộp 12 cái' (lô L260820A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-07 08:47:15+07	\N
154	low_stock	medium	151	\N	Sản phẩm 'Bánh AFC dinh dưỡng' (lô L260901A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 11:20:21+07	\N
174	low_stock	medium	114	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L260911A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-06 15:27:18+07	\N
170	low_stock	medium	150	\N	Sản phẩm 'Kẹo Cool Air bạc hà' (lô L260918A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-05 14:09:44+07	\N
79	low_stock	medium	92	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L260814A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-09-23 16:31:27+07	\N
150	low_stock	medium	107	\N	Sản phẩm 'Cháo ăn liền Gấu Đỏ' (lô L260830A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 10:18:29+07	\N
158	low_stock	medium	111	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L260915A) chỉ còn 13.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-10-03 08:35:22+07	\N
165	low_stock	medium	100	\N	Sản phẩm 'Pepsi lon 330ml' (lô L260820A) chỉ còn 8.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-05 09:35:15+07	\N
186	discrepancy	high	\N	252	[IMPORT] Lệch -2 khi đếm 'Sua tuoi TH True Milk it duong 1L' — camera đếm 23, cần 25 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #252).	acknowledged	2026-10-08 08:12:29+07	\N
189	discrepancy	high	\N	257	[IMPORT] Lệch -2 khi đếm 'Mì Kokomi tôm chua cay' — camera đếm 18, cần 20 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #257).	acknowledged	2026-10-08 09:29:07+07	\N
188	discrepancy	high	\N	256	[IMPORT] Lệch -3 khi đếm 'Mì Omachi sốt bò hầm' — camera đếm 32, cần 35 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #256).	acknowledged	2026-10-08 09:20:21+07	\N
135	low_stock	medium	69	\N	Sản phẩm 'Bột giặt Surf hương nước hoa 3kg' (lô L250913A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-01 09:26:10+07	\N
139	low_stock	medium	106	\N	Sản phẩm 'Muối i-ốt Bạc Liêu 500g' (lô L260816A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-01 10:14:14+07	\N
184	low_stock	medium	115	\N	Sản phẩm 'Bánh Chocopie hộp 12 cái' (lô L260820A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-07 11:12:23+07	\N
194	low_stock	medium	124	\N	Sản phẩm 'Bột giặt Surf hương nước hoa 3kg' (lô L260903A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-08 11:48:41+07	\N
187	low_stock	medium	123	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L260819A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-08 09:10:19+07	\N
199	discrepancy	high	\N	268	[IMPORT] Lệch -2 khi đếm 'Pepsi lon 330ml' — camera đếm 38, cần 40 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #268).	acknowledged	2026-10-09 09:58:08+07	\N
173	low_stock	medium	112	\N	Sản phẩm 'Dầu ăn Tường An Cooking 1L' (lô L260826A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-06 09:27:22+07	\N
179	low_stock	medium	137	\N	Sản phẩm 'Coca-Cola chai 390ml' (lô L260910A) chỉ còn 8.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-07 09:08:01+07	\N
192	low_stock	high	121	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L260905A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-08 11:33:41+07	\N
195	low_stock	high	161	\N	Sản phẩm 'Cháo ăn liền Gấu Đỏ' (lô L260910A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-08 15:37:15+07	\N
204	low_stock	medium	171	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L260910A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-09 13:57:54+07	\N
197	low_stock	medium	142	\N	Sản phẩm 'Muối i-ốt Bạc Liêu 500g' (lô L260916A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-09 09:13:49+07	\N
191	low_stock	medium	185	\N	Sản phẩm 'Dầu ăn Neptune 1L' (lô L260910A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-08 11:23:11+07	\N
151	low_stock	medium	94	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L260823A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 10:23:29+07	\N
163	low_stock	medium	126	\N	Sản phẩm 'Mì 3 Miền gà' (lô L260830A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-05 08:42:15+07	\N
178	low_stock	medium	139	\N	Sản phẩm 'Nước mắm Nam Ngư 500ml' (lô L260822A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-07 08:50:15+07	\N
190	low_stock	medium	147	\N	Sản phẩm 'Kẹo Mentos bạc hà' (lô L260916A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-08 11:18:11+07	\N
193	low_stock	medium	160	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L260826A) chỉ còn 18.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-10-08 11:37:41+07	\N
198	low_stock	medium	119	\N	Sản phẩm 'Sô-cô-la KitKat 4 finger' (lô L260913A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-09 09:14:02+07	\N
200	low_stock	medium	143	\N	Sản phẩm 'Sữa đặc Ông Thọ lon 380g' (lô L260917A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-09 10:08:26+07	\N
167	low_stock	medium	130	\N	Sản phẩm 'Sữa tươi Vinamilk 100% có đường 1L' (lô L260901A) chỉ còn 9.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-05 09:45:53+07	\N
175	low_stock	medium	127	\N	Sản phẩm 'Phở bò ăn liền Vifon' (lô L260830A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-06 15:27:41+07	\N
176	low_stock	medium	120	\N	Sản phẩm 'Bột giặt Omo 3kg' (lô L260916A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-06 15:51:13+07	\N
180	low_stock	medium	101	\N	Sản phẩm 'Coca-Cola lon 330ml' (lô L260908A) chỉ còn 12.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-10-07 10:47:28+07	\N
181	low_stock	medium	151	\N	Sản phẩm 'Bánh AFC dinh dưỡng' (lô L260901A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-07 10:49:08+07	\N
182	low_stock	medium	85	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L260817A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-07 10:49:28+07	\N
185	low_stock	medium	114	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L260911A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-07 13:58:28+07	\N
203	low_stock	medium	109	\N	Sản phẩm 'Mì Omachi sốt bò hầm' (lô L260902A) chỉ còn 10.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-09 13:33:27+07	\N
216	low_stock	medium	168	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L260925A) chỉ còn 14.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-10-12 11:10:30+07	\N
217	low_stock	medium	138	\N	Sản phẩm 'Trà xanh không độ 455ml' (lô L260918A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-12 13:56:15+07	\N
220	discrepancy	high	\N	306	[IMPORT] Lệch -1 khi đếm 'Tra xanh khong do 455ml' — camera đếm 34, cần 35 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #306).	acknowledged	2026-10-13 09:04:22+07	\N
223	discrepancy	high	\N	311	[IMPORT] Lệch -1 khi đếm 'Cà phê hòa tan G7 3in1' — camera đếm 11, cần 12 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #311).	acknowledged	2026-10-13 09:25:13+07	\N
183	low_stock	medium	159	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L260902A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-07 10:53:08+07	\N
206	low_stock	medium	185	\N	Sản phẩm 'Dầu ăn Neptune 1L' (lô L260910A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-10 10:12:46+07	\N
208	low_stock	medium	149	\N	Sản phẩm 'Bánh Solite hộp' (lô L260915A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-10 15:51:34+07	\N
214	low_stock	high	116	\N	Sản phẩm 'Bánh gạo One One' (lô L260828A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-12 10:19:05+07	\N
218	low_stock	medium	133	\N	Sản phẩm 'Mì Hảo Hảo sa tế hành' (lô L260913A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-12 14:35:26+07	\N
215	low_stock	medium	148	\N	Sản phẩm 'Snack Oishi khoai tây' (lô L260822A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-12 11:05:22+07	\N
212	low_stock	medium	187	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L260929A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-12 09:55:59+07	\N
153	low_stock	medium	167	\N	Sản phẩm 'Nước tẩy bồn cầu Vim 880ml' (lô L260904A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-02 11:17:21+07	\N
205	low_stock	medium	83	\N	Sản phẩm 'Mì ly Modern lẩu thái' (lô L260805A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-10 09:33:44+07	\N
207	low_stock	medium	171	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L260910A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-10 10:18:46+07	\N
210	low_stock	medium	131	\N	Sản phẩm 'Sữa tươi TH True Milk ít đường 1L' (lô L260817A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-12 08:45:02+07	\N
211	low_stock	medium	177	\N	Sản phẩm 'Bột ngọt Ajinomoto 400g' (lô L260915A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-12 08:56:56+07	\N
213	low_stock	medium	129	\N	Sản phẩm 'Mì Kokomi tôm chua cay' (lô L260831A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-12 10:00:59+07	\N
219	low_stock	medium	140	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L260817A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-13 09:00:17+07	\N
225	low_stock	medium	173	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L260928A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-13 14:28:29+07	\N
221	low_stock	medium	134	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L260919A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-13 09:14:23+07	\N
236	low_stock	medium	96	\N	Sản phẩm 'Gạo thơm Jasmine bao 10kg' (lô L260811A) chỉ còn 4.00 bao — dưới ngưỡng 5.00.	acknowledged	2026-10-14 13:47:26+07	\N
235	low_stock	medium	180	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L260911A) chỉ còn 7.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-10-14 13:34:26+07	\N
249	discrepancy	high	\N	347	[EXPORT] Lệch -2 khi đếm 'Nước suối Lavie 500ml' — camera đếm 2, cần 4 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #347).	acknowledged	2026-10-15 14:44:46+07	\N
196	low_stock	medium	23	\N	Sản phẩm 'Bánh Oreo hộp 133g' (lô L260710A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-09 09:08:02+07	\N
201	low_stock	medium	81	\N	Sản phẩm 'Dầu gội Clear men 630g' (lô L260811A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-09 10:15:27+07	\N
202	low_stock	medium	136	\N	Sản phẩm 'Kem đánh răng P/S 230g' (lô L260827A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-09 10:19:27+07	\N
228	low_stock	medium	141	\N	Sản phẩm 'Bột ngọt Ajinomoto 400g' (lô L260914A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-14 08:44:45+07	\N
229	low_stock	medium	187	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L260929A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-14 08:50:45+07	\N
230	low_stock	medium	168	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L260925A) chỉ còn 6.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-10-14 09:08:19+07	\N
232	low_stock	medium	220	\N	Sản phẩm 'Cà phê hòa tan G7 3in1' (lô L260904A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-14 11:10:13+07	\N
233	low_stock	medium	197	\N	Sản phẩm 'Kẹo Mentos bạc hà' (lô L260923A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-14 11:35:48+07	\N
239	low_stock	high	194	\N	Sản phẩm 'Bánh AFC dinh dưỡng' (lô L260916A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-14 16:21:31+07	\N
242	low_stock	medium	155	\N	Sản phẩm 'Kem đánh răng P/S 230g' (lô L260917A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-15 09:33:00+07	\N
237	low_stock	medium	188	\N	Sản phẩm 'Dầu gội Clear men 630g' (lô L260917A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-14 14:24:09+07	\N
222	low_stock	medium	186	\N	Sản phẩm 'Tương ớt Chinsu 250g' (lô L260911A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-13 09:16:17+07	\N
224	low_stock	medium	135	\N	Sản phẩm 'Khăn giấy rút Bless You' (lô L260812A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-13 10:49:03+07	\N
227	low_stock	medium	196	\N	Sản phẩm 'Kẹo Cool Air bạc hà' (lô L260915A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-14 08:44:08+07	\N
240	low_stock	medium	180	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L260911A) chỉ còn 1.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-10-15 08:40:36+07	\N
245	low_stock	high	148	\N	Sản phẩm 'Snack Oishi khoai tây' (lô L260822A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-15 10:56:10+07	\N
247	low_stock	medium	169	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L260920A) chỉ còn 7.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-15 13:53:22+07	\N
248	low_stock	high	203	\N	Sản phẩm 'Mì Omachi sốt bò hầm' (lô L260904A) chỉ còn 0.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-15 13:59:08+07	\N
250	low_stock	medium	123	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L260819A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-15 15:15:23+07	\N
244	low_stock	medium	172	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L260825A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-15 10:52:10+07	\N
255	low_stock	medium	146	\N	Sản phẩm 'Tương ớt Chinsu 250g' (lô L260920A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-16 11:15:27+07	\N
238	low_stock	medium	156	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L260830A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-14 15:24:58+07	\N
241	low_stock	medium	18	\N	Sản phẩm 'Nước tăng lực Sting dâu 330ml' (lô L260623A) chỉ còn 8.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-15 09:05:29+07	\N
251	low_stock	medium	150	\N	Sản phẩm 'Kẹo Cool Air bạc hà' (lô L260918A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-16 09:13:49+07	\N
234	low_stock	medium	153	\N	Sản phẩm 'Giấy vệ sinh Pulppy 10 cuộn' (lô L260726A) chỉ còn 5.00 lốc — dưới ngưỡng 5.00.	acknowledged	2026-10-14 11:37:48+07	\N
243	low_stock	medium	208	\N	Sản phẩm 'Pepsi lon 330ml' (lô L261003A) chỉ còn 8.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-15 10:48:10+07	\N
254	low_stock	medium	192	\N	Sản phẩm 'Bánh Chocopie hộp 12 cái' (lô L260906A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-16 11:08:39+07	\N
252	low_stock	medium	206	\N	Sản phẩm 'Khăn giấy rút Bless You' (lô L260910A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-16 10:19:55+07	\N
253	low_stock	medium	241	\N	Sản phẩm 'Bột giặt Surf hương nước hoa 3kg' (lô L260917A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-16 10:37:47+07	\N
259	low_stock	medium	211	\N	Sản phẩm 'Dầu ăn Neptune 1L' (lô L260905A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-17 10:08:42+07	\N
260	low_stock	medium	175	\N	Sản phẩm 'Dầu ăn Simply 1L' (lô L260928A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-19 10:35:08+07	\N
256	low_stock	medium	191	\N	Sản phẩm 'Bánh gạo One One' (lô L260922A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-16 11:27:27+07	\N
274	discrepancy	high	\N	394	[IMPORT] Lệch +1 khi đếm 'Kẹo Mentos bạc hà' — camera đếm 15, cần 14 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #394).	acknowledged	2026-10-21 09:17:56+07	\N
272	low_stock	medium	204	\N	Sản phẩm 'Bột giặt Surf hương nước hoa 3kg' (lô L260921A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-20 16:32:06+07	\N
275	low_stock	medium	193	\N	Sản phẩm 'Bánh Oreo hộp 133g' (lô L260915A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-21 09:25:01+07	\N
267	low_stock	medium	195	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L260917A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-20 10:18:19+07	\N
277	discrepancy	high	\N	401	[IMPORT] Lệch -2 khi đếm 'Kẹo Alpenliebe' — camera đếm 10, cần 12 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #401).	acknowledged	2026-10-21 09:39:35+07	\N
276	low_stock	medium	228	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L260926A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-21 09:34:48+07	\N
271	low_stock	high	172	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L260825A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-20 16:12:54+07	\N
264	low_stock	medium	178	\N	Sản phẩm 'Phở bò ăn liền Vifon' (lô L260906A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-20 10:05:32+07	\N
226	low_stock	medium	86	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L260810A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-13 16:34:24+07	\N
246	low_stock	medium	108	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L260916A) chỉ còn 7.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-10-15 11:21:42+07	\N
257	low_stock	medium	179	\N	Sản phẩm 'Mì 3 Miền gà' (lô L260826A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-16 13:47:41+07	\N
258	low_stock	medium	174	\N	Sản phẩm 'Dầu ăn Tường An Cooking 1L' (lô L260910A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-17 10:00:42+07	\N
265	low_stock	medium	158	\N	Sản phẩm 'Sữa đậu nành Fami 200ml' (lô L260918A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-20 10:10:19+07	\N
279	low_stock	medium	217	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L261006A) chỉ còn 15.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-10-22 10:53:17+07	\N
286	discrepancy	high	\N	421	[IMPORT] Lệch -4 khi đếm 'Nước suối Lavie 500ml' — camera đếm 56, cần 60 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #421).	acknowledged	2026-10-23 08:59:48+07	\N
268	low_stock	medium	219	\N	Sản phẩm 'Nước khoáng Vĩnh Hảo 500ml' (lô L260907A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-20 10:30:19+07	\N
287	discrepancy	high	\N	422	[IMPORT] Lệch +2 khi đếm 'Nước khoáng Vĩnh Hảo 500ml' — camera đếm 22, cần 20 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #422).	acknowledged	2026-10-23 09:04:31+07	\N
209	low_stock	medium	132	\N	Sản phẩm 'Miến dong Phú Hương' (lô L260830A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-10 15:53:34+07	\N
261	low_stock	medium	215	\N	Sản phẩm 'Nước mắm Nam Ngư 500ml' (lô L260913A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-19 10:44:08+07	\N
273	low_stock	medium	162	\N	Sản phẩm 'Cà phê hòa tan G7 3in1' (lô L260905A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-20 16:43:06+07	\N
282	low_stock	medium	216	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L260925A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-22 13:29:18+07	\N
266	low_stock	medium	210	\N	Sản phẩm 'Muối i-ốt Bạc Liêu 500g' (lô L260926A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-20 10:16:32+07	\N
291	discrepancy	high	\N	429	[IMPORT] Lệch -2 khi đếm 'Nước mắm Nam Ngư 500ml' — camera đếm 18, cần 20 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #429).	acknowledged	2026-10-24 08:10:45+07	\N
293	low_stock	high	235	\N	Sản phẩm 'Mì 3 Miền gà' (lô L260921A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-24 11:07:30+07	\N
270	low_stock	medium	113	\N	Sản phẩm 'Dầu ăn Neptune 1L' (lô L260907A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-20 11:25:49+07	\N
278	low_stock	medium	191	\N	Sản phẩm 'Bánh gạo One One' (lô L260922A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-22 10:49:17+07	\N
284	low_stock	medium	193	\N	Sản phẩm 'Bánh Oreo hộp 133g' (lô L260915A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-22 14:20:52+07	\N
300	low_stock	medium	170	\N	Sản phẩm 'Nước tăng lực Sting dâu 330ml' (lô L260914A) chỉ còn 5.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-26 15:40:58+07	\N
296	low_stock	medium	249	\N	Sản phẩm 'Dầu ăn Tường An Cooking 1L' (lô L260924A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-26 10:43:10+07	\N
297	low_stock	medium	244	\N	Sản phẩm 'Bột ngọt Ajinomoto 400g' (lô L261006A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-26 10:48:34+07	\N
280	low_stock	medium	231	\N	Sản phẩm 'Mì Omachi sốt bò hầm' (lô L260912A) chỉ còn 7.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-22 10:59:17+07	\N
294	low_stock	medium	217	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L261006A) chỉ còn 10.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-10-24 11:15:30+07	\N
298	low_stock	medium	184	\N	Sản phẩm 'Coca-Cola lon 330ml' (lô L260923A) chỉ còn 11.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-10-26 10:53:34+07	\N
299	low_stock	high	204	\N	Sản phẩm 'Bột giặt Surf hương nước hoa 3kg' (lô L260921A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-26 15:35:58+07	\N
304	low_stock	medium	271	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L260921A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-26 16:30:06+07	\N
288	low_stock	medium	269	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L260915A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-23 10:11:45+07	\N
311	low_stock	medium	223	\N	Sản phẩm 'Snack Oishi khoai tây' (lô L260922A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-27 15:35:18+07	\N
301	low_stock	medium	258	\N	Sản phẩm 'Kẹo Mentos bạc hà' (lô L261014A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-26 15:45:58+07	\N
306	low_stock	medium	222	\N	Sản phẩm 'Bánh Solite hộp' (lô L260911A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-27 11:02:16+07	\N
263	low_stock	medium	198	\N	Sản phẩm 'Sữa đặc Ông Thọ lon 380g' (lô L260923A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-19 11:37:59+07	\N
281	low_stock	medium	181	\N	Sản phẩm 'Mì ly Modern lẩu thái' (lô L260901A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-22 11:33:47+07	\N
289	low_stock	medium	188	\N	Sản phẩm 'Dầu gội Clear men 630g' (lô L260917A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-23 10:22:34+07	\N
305	low_stock	high	178	\N	Sản phẩm 'Phở bò ăn liền Vifon' (lô L260906A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-27 10:46:16+07	\N
310	low_stock	high	249	\N	Sản phẩm 'Dầu ăn Tường An Cooking 1L' (lô L260924A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-27 14:50:07+07	\N
309	low_stock	medium	237	\N	Sản phẩm 'Sữa đậu nành Fami 200ml' (lô L260910A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-27 14:46:42+07	\N
303	low_stock	medium	202	\N	Sản phẩm 'Miến dong Phú Hương' (lô L260902A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-26 16:15:06+07	\N
314	low_stock	medium	229	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L260906A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-28 16:07:12+07	\N
292	low_stock	medium	232	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L260906A) chỉ còn 20.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-10-24 09:54:08+07	\N
269	low_stock	medium	209	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L260913A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-20 10:56:17+07	\N
285	low_stock	medium	164	\N	Sản phẩm 'Bột giặt Omo 3kg' (lô L260923A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-22 15:02:33+07	\N
307	low_stock	medium	254	\N	Sản phẩm 'Pepsi lon 330ml' (lô L260912A) chỉ còn 6.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-27 11:20:35+07	\N
315	low_stock	medium	238	\N	Sản phẩm 'Coca-Cola chai 390ml' (lô L260913A) chỉ còn 6.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-29 08:34:56+07	\N
316	low_stock	medium	264	\N	Sản phẩm 'Bột giặt Surf hương nước hoa 3kg' (lô L260925A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-29 09:45:43+07	\N
318	low_stock	medium	224	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L261002A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-29 14:07:24+07	\N
324	discrepancy	high	\N	479	[IMPORT] Lệch -2 khi đếm 'Dau goi Clear men 630g' — camera đếm 6, cần 8 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #479).	acknowledged	2026-10-30 09:34:27+07	\N
312	low_stock	medium	170	\N	Sản phẩm 'Nước tăng lực Sting dâu 330ml' (lô L260914A) chỉ còn 2.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-28 09:29:56+07	\N
317	low_stock	medium	229	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L260906A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-29 10:04:39+07	\N
319	low_stock	high	232	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L260906A) chỉ còn 0.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-10-29 14:58:39+07	\N
320	low_stock	high	223	\N	Sản phẩm 'Snack Oishi khoai tây' (lô L260922A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-29 16:20:37+07	\N
321	low_stock	medium	245	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L261008A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-30 08:59:26+07	\N
231	low_stock	medium	154	\N	Sản phẩm 'Dầu gội Sunsilk 650g' (lô L260908A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-14 09:27:36+07	\N
290	low_stock	medium	190	\N	Sản phẩm 'Snack Lay's vị tự nhiên' (lô L260829A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-23 11:11:33+07	\N
322	low_stock	medium	205	\N	Sản phẩm 'Giấy vệ sinh Pulppy 10 cuộn' (lô L260724A) chỉ còn 4.00 lốc — dưới ngưỡng 5.00.	acknowledged	2026-10-30 09:01:26+07	\N
326	low_stock	medium	183	\N	Sản phẩm 'Coca-Cola chai 390ml' (lô L260908A) chỉ còn 4.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-30 10:20:30+07	\N
327	low_stock	high	237	\N	Sản phẩm 'Sữa đậu nành Fami 200ml' (lô L260910A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-30 11:15:50+07	\N
330	low_stock	high	219	\N	Sản phẩm 'Nước khoáng Vĩnh Hảo 500ml' (lô L260907A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-30 13:34:32+07	\N
332	low_stock	medium	240	\N	Sản phẩm 'Cà phê hòa tan G7 3in1' (lô L260925A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-30 16:35:20+07	\N
325	low_stock	medium	202	\N	Sản phẩm 'Miến dong Phú Hương' (lô L260902A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-30 09:47:22+07	\N
334	low_stock	medium	252	\N	Sản phẩm 'Sữa đặc Ông Thọ lon 380g' (lô L261005A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-31 08:58:20+07	\N
341	low_stock	medium	233	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L260928A) chỉ còn 6.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-11-02 09:25:56+07	\N
343	discrepancy	high	\N	502	[IMPORT] Lệch +2 khi đếm 'GẠO THƠM JASMINE BAO 10KG' — camera đếm 22, cần 20 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #502).	acknowledged	2026-11-02 09:41:05+07	\N
295	low_stock	medium	182	\N	Sản phẩm 'Sữa tươi Vinamilk 100% có đường 1L' (lô L260912A) chỉ còn 7.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-26 09:58:08+07	\N
302	low_stock	medium	152	\N	Sản phẩm 'Bột giặt Ariel 3kg' (lô L260827A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-26 16:09:06+07	\N
313	low_stock	medium	214	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L260922A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-28 14:18:45+07	\N
336	low_stock	medium	253	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L260913A) chỉ còn 7.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-31 14:56:37+07	\N
346	discrepancy	high	\N	507	[IMPORT] Lệch -4 khi đếm 'NƯỚC SUỐI AQUAFINA 500ML' — camera đếm 46, cần 50 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #507).	acknowledged	2026-11-03 07:50:07+07	\N
339	low_stock	medium	246	\N	Sản phẩm 'Tương ớt Chinsu 250g' (lô L260928A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-02 08:47:37+07	\N
283	low_stock	medium	207	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L260911A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-22 14:12:52+07	\N
308	low_stock	medium	236	\N	Sản phẩm 'Mì Kokomi tôm chua cay' (lô L260914A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-27 14:43:42+07	\N
328	low_stock	medium	110	\N	Sản phẩm 'Sữa đậu nành Fami 200ml' (lô L260906A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-30 11:15:50+07	\N
331	low_stock	medium	165	\N	Sản phẩm 'Nước khoáng Vĩnh Hảo 500ml' (lô L260903A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-30 13:34:32+07	\N
335	low_stock	medium	222	\N	Sản phẩm 'Bánh Solite hộp' (lô L260911A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-31 14:53:37+07	\N
344	low_stock	medium	267	\N	Sản phẩm 'Snack Lay's vị tự nhiên' (lô L261008A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-02 10:57:26+07	\N
329	low_stock	medium	257	\N	Sản phẩm 'Bánh AFC dinh dưỡng' (lô L260919A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-30 13:32:32+07	\N
354	low_stock	medium	260	\N	Sản phẩm 'Bánh Chocopie hộp 12 cái' (lô L261016A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-03 15:56:07+07	\N
338	low_stock	medium	239	\N	Sản phẩm 'Kem đánh răng P/S 230g' (lô L261004A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-31 16:09:35+07	\N
333	low_stock	medium	266	\N	Sản phẩm 'Bột giặt Omo 3kg' (lô L261012A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-30 16:38:20+07	\N
352	low_stock	medium	293	\N	Sản phẩm 'Bánh Solite hộp' (lô L261016A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-03 11:18:47+07	\N
342	low_stock	medium	202	\N	Sản phẩm 'Miến dong Phú Hương' (lô L260902A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-02 09:34:56+07	\N
353	low_stock	medium	250	\N	Sản phẩm 'Dầu ăn Neptune 1L' (lô L260924A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-03 15:51:07+07	\N
347	low_stock	medium	234	\N	Sản phẩm 'Mì ly Modern lẩu thái' (lô L260910A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-03 09:06:10+07	\N
367	low_stock	medium	273	\N	Sản phẩm 'Phở bò ăn liền Vifon' (lô L261002A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 09:20:11+07	\N
262	low_stock	medium	163	\N	Sản phẩm 'Nước rửa chén Sunlight 750g' (lô L260905A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-19 11:26:13+07	\N
345	low_stock	medium	233	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L260928A) chỉ còn 3.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-11-02 11:01:26+07	\N
349	low_stock	medium	253	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L260913A) chỉ còn 2.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-03 10:19:04+07	\N
357	low_stock	medium	263	\N	Sản phẩm 'Bánh Cosy quy bơ' (lô L260914A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-04 09:12:40+07	\N
358	low_stock	high	257	\N	Sản phẩm 'Bánh AFC dinh dưỡng' (lô L260919A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-04 09:16:40+07	\N
359	low_stock	medium	264	\N	Sản phẩm 'Bột giặt Surf hương nước hoa 3kg' (lô L260925A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-04 09:18:03+07	\N
373	low_stock	medium	275	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L261008A) chỉ còn 15.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-11-05 14:48:15+07	\N
361	low_stock	medium	268	\N	Sản phẩm 'Bột giặt Ariel 3kg' (lô L260917A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-04 14:30:09+07	\N
379	discrepancy	high	\N	549	[EXPORT] Lệch -1 khi đếm 'Pepsi lon 330ml' — camera đếm 4, cần 5 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #549).	acknowledged	2026-11-06 15:36:25+07	\N
323	low_stock	medium	166	\N	Sản phẩm 'Pepsi lon 330ml' (lô L260927A) chỉ còn 9.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-10-30 09:06:55+07	\N
355	low_stock	medium	271	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L260921A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-03 16:12:41+07	\N
360	low_stock	medium	144	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L260922A) chỉ còn 8.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-04 10:12:29+07	\N
363	low_stock	high	167	\N	Sản phẩm 'Nước tẩy bồn cầu Vim 880ml' (lô L260904A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 08:48:55+07	\N
364	low_stock	medium	252	\N	Sản phẩm 'Sữa đặc Ông Thọ lon 380g' (lô L261005A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 08:54:55+07	\N
370	low_stock	medium	293	\N	Sản phẩm 'Bánh Solite hộp' (lô L261016A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 09:36:05+07	\N
371	low_stock	medium	200	\N	Sản phẩm 'Sữa tươi TH True Milk ít đường 1L' (lô L260922A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 14:28:50+07	\N
372	low_stock	high	234	\N	Sản phẩm 'Mì ly Modern lẩu thái' (lô L260910A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 14:40:15+07	\N
365	low_stock	medium	251	\N	Sản phẩm 'Sữa tươi TH True Milk ít đường 1L' (lô L260909A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 08:59:16+07	\N
368	low_stock	medium	266	\N	Sản phẩm 'Bột giặt Omo 3kg' (lô L261012A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 09:22:05+07	\N
369	low_stock	medium	265	\N	Sản phẩm 'Bánh Oreo hộp 133g' (lô L261007A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 09:22:11+07	\N
377	low_stock	high	210	\N	Sản phẩm 'Muối i-ốt Bạc Liêu 500g' (lô L260926A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-06 09:52:34+07	\N
383	discrepancy	high	\N	556	[IMPORT] Lệch -2 khi đếm 'Miến dong Phú Hương' — camera đếm 6, cần 8 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #556).	acknowledged	2026-11-09 09:47:46+07	\N
337	low_stock	medium	213	\N	Sản phẩm 'Mì Hảo Hảo sa tế hành' (lô L261005A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-10-31 15:03:15+07	\N
340	low_stock	medium	199	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L260928A) chỉ còn 16.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-11-02 09:15:29+07	\N
350	low_stock	medium	284	\N	Sản phẩm 'Dầu ăn Tường An Cooking 1L' (lô L261015A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-03 10:42:12+07	\N
351	low_stock	medium	280	\N	Sản phẩm 'Nước mắm Nam Ngư 500ml' (lô L261001A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-03 11:04:47+07	\N
386	low_stock	medium	273	\N	Sản phẩm 'Phở bò ăn liền Vifon' (lô L261002A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-09 10:54:03+07	\N
366	low_stock	medium	189	\N	Sản phẩm 'Bánh Cosy quy bơ' (lô L260925A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 09:09:38+07	\N
387	low_stock	medium	289	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L260928A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-09 10:59:03+07	\N
394	low_stock	medium	288	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L261001A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-11 09:01:37+07	\N
381	low_stock	medium	296	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L261023A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-07 09:15:52+07	\N
382	low_stock	medium	201	\N	Sản phẩm 'Mì Kokomi tôm chua cay' (lô L260916A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-07 15:00:10+07	\N
390	low_stock	high	176	\N	Sản phẩm 'Nước mắm Nam Ngư 500ml' (lô L260921A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-10 11:32:58+07	\N
401	discrepancy	high	\N	581	[IMPORT] Lệch +1 khi đếm 'Sua tuoi Vinamilk 100% co duong 1L' — camera đếm 31, cần 30 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #581).	acknowledged	2026-11-12 08:44:44+07	\N
396	low_stock	medium	297	\N	Sản phẩm 'Mì Hảo Hảo sa tế hành' (lô L261024A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-11 09:39:11+07	\N
389	low_stock	medium	310	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L261005A) chỉ còn 10.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-11-10 11:01:00+07	\N
384	low_stock	medium	277	\N	Sản phẩm 'Giấy vệ sinh Pulppy 10 cuộn' (lô L260929A) chỉ còn 5.00 lốc — dưới ngưỡng 5.00.	acknowledged	2026-11-09 09:48:13+07	\N
385	low_stock	medium	301	\N	Sản phẩm 'Cà phê hòa tan G7 3in1' (lô L261001A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-09 10:24:10+07	\N
388	low_stock	medium	285	\N	Sản phẩm 'Trà xanh không độ 455ml' (lô L260922A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-10 10:38:15+07	\N
391	low_stock	medium	246	\N	Sản phẩm 'Tương ớt Chinsu 250g' (lô L260928A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-10 11:37:58+07	\N
392	low_stock	medium	242	\N	Sản phẩm 'Coca-Cola lon 330ml' (lô L260923B) chỉ còn 10.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-11-10 11:39:58+07	\N
393	low_stock	medium	342	\N	Sản phẩm 'Nước khoáng Vĩnh Hảo 500ml' (lô L261010B) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-11 08:53:15+07	\N
397	low_stock	medium	274	\N	Sản phẩm 'Mì Omachi sốt bò hầm' (lô L261016A) chỉ còn 4.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-11 09:44:11+07	\N
398	low_stock	high	268	\N	Sản phẩm 'Bột giặt Ariel 3kg' (lô L260917A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-11 10:07:44+07	\N
408	discrepancy	high	\N	599	[IMPORT] Lệch +2 khi đếm 'Bột giặt Surf hương nước hoa 3kg' — camera đếm 10, cần 8 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #599).	acknowledged	2026-11-13 08:23:31+07	\N
348	low_stock	medium	244	\N	Sản phẩm 'Bột ngọt Ajinomoto 400g' (lô L261006A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-03 09:40:53+07	\N
356	low_stock	medium	270	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L260912A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-04 09:02:03+07	\N
362	low_stock	medium	261	\N	Sản phẩm 'Bánh gạo One One' (lô L261004A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 08:48:11+07	\N
400	low_stock	medium	306	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L261002A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-11 10:50:15+07	\N
403	low_stock	medium	317	\N	Sản phẩm 'Bánh Chocopie hộp 12 cái' (lô L261025A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-12 09:43:27+07	\N
407	low_stock	medium	282	\N	Sản phẩm 'Mì 3 Miền gà' (lô L261010A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-12 14:26:44+07	\N
406	low_stock	medium	245	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L261008A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-12 14:05:43+07	\N
417	low_stock	medium	313	\N	Sản phẩm 'Dầu ăn Tường An Cooking 1L' (lô L261014A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-13 10:21:36+07	\N
399	low_stock	medium	287	\N	Sản phẩm 'Dầu ăn Simply 1L' (lô L260927A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-11 10:10:44+07	\N
422	low_stock	medium	278	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L260923A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-13 15:28:57+07	\N
425	discrepancy	high	\N	614	[IMPORT] Lệch -3 khi đếm 'Đường cát trắng Biên Hòa 1kg' — camera đếm 27, cần 30 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #614).	acknowledged	2026-11-14 08:48:52+07	\N
380	low_stock	medium	300	\N	Sản phẩm 'Coca-Cola chai 390ml' (lô L261002A) chỉ còn 10.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-06 15:40:25+07	\N
404	low_stock	medium	308	\N	Sản phẩm 'Miến dong Phú Hương' (lô L261027A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-12 10:41:24+07	\N
405	low_stock	medium	298	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L261023A) chỉ còn 15.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-11-12 13:56:50+07	\N
409	low_stock	medium	326	\N	Sản phẩm 'Phở bò ăn liền Vifon' (lô L261015A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-13 08:41:19+07	\N
410	low_stock	medium	310	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L261005A) chỉ còn 2.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-11-13 08:58:56+07	\N
411	low_stock	medium	260	\N	Sản phẩm 'Bánh Chocopie hộp 12 cái' (lô L261016A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-13 09:03:56+07	\N
418	low_stock	medium	324	\N	Sản phẩm 'Bánh Oreo hộp 133g' (lô L261016A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-13 10:34:36+07	\N
419	low_stock	medium	338	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L260930A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-13 10:34:42+07	\N
420	low_stock	high	189	\N	Sản phẩm 'Bánh Cosy quy bơ' (lô L260925A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-13 10:45:42+07	\N
424	low_stock	medium	311	\N	Sản phẩm 'Gạo thơm Jasmine bao 10kg' (lô L261007A) chỉ còn 4.00 bao — dưới ngưỡng 5.00.	acknowledged	2026-11-14 08:48:41+07	\N
428	discrepancy	high	\N	620	[IMPORT] Lệch +1 khi đếm 'Phở bò ăn liền Vifon' — camera đếm 19, cần 18 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #620).	acknowledged	2026-11-16 08:00:29+07	\N
374	low_stock	medium	226	\N	Sản phẩm 'Nước tẩy bồn cầu Vim 880ml' (lô L260908A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-05 16:16:12+07	\N
378	low_stock	medium	142	\N	Sản phẩm 'Muối i-ốt Bạc Liêu 500g' (lô L260916A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-06 09:52:34+07	\N
416	low_stock	medium	312	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L261021A) chỉ còn 9.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-13 09:39:11+07	\N
423	low_stock	high	289	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L260928A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-14 08:43:41+07	\N
431	low_stock	high	336	\N	Sản phẩm 'Cà phê hòa tan G7 3in1' (lô L261001B) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-16 09:51:58+07	\N
414	low_stock	medium	332	\N	Sản phẩm 'Nước tăng lực Sting dâu 330ml' (lô L260928A) chỉ còn 8.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-13 09:21:11+07	\N
439	discrepancy	high	\N	634	[IMPORT] Lệch -2 khi đếm 'Coca-Cola lon 330ml' — camera đếm 58, cần 60 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #634).	acknowledged	2026-11-17 08:43:19+07	\N
430	low_stock	medium	279	\N	Sản phẩm 'Muối i-ốt Bạc Liêu 500g' (lô L261013A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-16 08:51:56+07	\N
426	low_stock	medium	247	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L261010A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-14 10:10:55+07	\N
437	low_stock	medium	337	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L260929A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-16 11:42:21+07	\N
412	low_stock	medium	305	\N	Sản phẩm 'Dầu ăn Neptune 1L' (lô L261007A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-13 09:13:56+07	\N
415	low_stock	medium	272	\N	Sản phẩm 'Sữa tươi Vinamilk 100% có đường 1L' (lô L261010A) chỉ còn 7.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-13 09:35:56+07	\N
427	low_stock	medium	218	\N	Sản phẩm 'Trà xanh không độ 455ml' (lô L261008A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-14 13:47:16+07	\N
433	low_stock	medium	292	\N	Sản phẩm 'Kẹo Mentos bạc hà' (lô L260927A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-16 10:04:39+07	\N
436	low_stock	high	311	\N	Sản phẩm 'Gạo thơm Jasmine bao 10kg' (lô L261007A) chỉ còn 0.00 bao — dưới ngưỡng 5.00.	acknowledged	2026-11-16 11:08:19+07	\N
438	low_stock	high	287	\N	Sản phẩm 'Dầu ăn Simply 1L' (lô L260927A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-16 15:13:40+07	\N
413	low_stock	medium	346	\N	Sản phẩm 'Bánh AFC dinh dưỡng' (lô L261030A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-13 09:17:56+07	\N
435	low_stock	medium	157	\N	Sản phẩm 'Nước tẩy bồn cầu Vim 880ml' (lô L260911A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-16 11:04:19+07	\N
421	low_stock	medium	321	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L261026A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-13 11:13:39+07	\N
451	discrepancy	high	\N	649	[IMPORT] Lệch -2 khi đếm 'Keo Mentos bac ha' — camera đếm 10, cần 12 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #649).	acknowledged	2026-11-18 08:35:12+07	\N
432	low_stock	medium	318	\N	Sản phẩm 'Kem đánh răng P/S 230g' (lô L261015A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-16 10:01:39+07	\N
448	low_stock	medium	259	\N	Sản phẩm 'Sô-cô-la KitKat 4 finger' (lô L260929A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-17 14:32:32+07	\N
444	low_stock	medium	350	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L261005A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-17 11:19:51+07	\N
453	discrepancy	high	\N	656	[IMPORT] Lệch +1 khi đếm 'Sô-cô-la KitKat 4 finger' — camera đếm 11, cần 10 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #656).	acknowledged	2026-11-18 08:50:34+07	\N
452	discrepancy	high	\N	651	[IMPORT] Lệch -3 khi đếm 'Kẹo olpenliebe' — camera đếm 7, cần 10 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #651).	acknowledged	2026-11-18 08:41:39+07	\N
395	low_stock	medium	294	\N	Sản phẩm 'Sữa đậu nành Fami 200ml' (lô L260920A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-11 09:07:37+07	\N
402	low_stock	medium	146	\N	Sản phẩm 'Tương ớt Chinsu 250g' (lô L260920A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-12 09:15:07+07	\N
440	low_stock	medium	230	\N	Sản phẩm 'Gạo thơm Jasmine bao 10kg' (lô L261002A) chỉ còn 4.00 bao — dưới ngưỡng 5.00.	acknowledged	2026-11-17 09:30:30+07	\N
441	low_stock	medium	332	\N	Sản phẩm 'Nước tăng lực Sting dâu 330ml' (lô L260928A) chỉ còn 2.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-17 09:33:30+07	\N
442	low_stock	medium	283	\N	Sản phẩm 'Nước tăng lực Sting dâu 330ml' (lô L261010A) chỉ còn 4.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-17 09:36:52+07	\N
447	low_stock	medium	247	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L261010A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-17 11:32:29+07	\N
450	low_stock	medium	262	\N	Sản phẩm 'Khăn giấy rút Bless You' (lô L260803A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-17 16:05:31+07	\N
459	low_stock	medium	341	\N	Sản phẩm 'Miến dong Phú Hương' (lô L261024A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 10:33:04+07	\N
429	low_stock	medium	331	\N	Sản phẩm 'Bột giặt Ariel 3kg' (lô L261019A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-16 08:48:56+07	\N
446	low_stock	medium	316	\N	Sản phẩm 'Snack Lay's vị tự nhiên' (lô L261007A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-17 11:24:51+07	\N
456	low_stock	high	278	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L260923A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 10:06:19+07	\N
461	low_stock	high	157	\N	Sản phẩm 'Nước tẩy bồn cầu Vim 880ml' (lô L260911A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 13:55:30+07	\N
464	low_stock	high	350	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L261005A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 16:26:17+07	\N
467	low_stock	medium	330	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L261008B) chỉ còn 15.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-11-19 15:01:15+07	\N
434	low_stock	medium	245	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L261008A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-16 10:06:58+07	\N
443	low_stock	medium	313	\N	Sản phẩm 'Dầu ăn Tường An Cooking 1L' (lô L261014A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-17 09:41:04+07	\N
449	low_stock	medium	335	\N	Sản phẩm 'Coca-Cola lon 330ml' (lô L261014A) chỉ còn 10.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-11-17 16:01:31+07	\N
457	low_stock	medium	216	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L260925A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 10:06:19+07	\N
460	low_stock	medium	321	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L261026A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 13:53:30+07	\N
462	low_stock	medium	319	\N	Sản phẩm 'Bột giặt Omo 3kg' (lô L260928A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 14:01:30+07	\N
463	low_stock	high	258	\N	Sản phẩm 'Kẹo Mentos bạc hà' (lô L261014A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 14:23:54+07	\N
469	low_stock	medium	345	\N	Sản phẩm 'Nước mắm Nam Ngư 500ml' (lô L261023A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-20 15:32:24+07	\N
470	low_stock	medium	286	\N	Sản phẩm 'Bột ngọt Ajinomoto 400g' (lô L261012A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-20 15:37:24+07	\N
445	low_stock	medium	248	\N	Sản phẩm 'Dầu ăn Simply 1L' (lô L260930A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-17 11:22:51+07	\N
454	low_stock	medium	358	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L261020A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 09:38:04+07	\N
465	low_stock	medium	325	\N	Sản phẩm 'Mì ly Modern lẩu thái' (lô L260930A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-19 11:07:30+07	\N
468	low_stock	medium	330	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L261008B) chỉ còn 3.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-11-20 14:11:49+07	\N
472	low_stock	medium	337	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L260929A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-20 16:16:44+07	\N
473	low_stock	medium	299	\N	Sản phẩm 'Pepsi lon 330ml' (lô L260924A) chỉ còn 4.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-20 16:28:42+07	\N
475	low_stock	medium	339	\N	Sản phẩm 'Sữa tươi TH True Milk ít đường 1L' (lô L261104A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-21 10:14:16+07	\N
479	low_stock	medium	328	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L261028A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-21 11:21:45+07	\N
471	low_stock	medium	348	\N	Sản phẩm 'Snack Oishi khoai tây' (lô L261018A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-20 16:11:44+07	\N
476	low_stock	medium	318	\N	Sản phẩm 'Kem đánh răng P/S 230g' (lô L261015A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-21 10:20:16+07	\N
488	low_stock	medium	314	\N	Sản phẩm 'Tương ớt Chinsu 250g' (lô L260926A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-23 10:43:26+07	\N
376	low_stock	medium	224	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L261002A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-06 09:46:34+07	\N
474	low_stock	medium	275	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L261008A) chỉ còn 14.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-11-20 16:43:42+07	\N
477	low_stock	medium	353	\N	Sản phẩm 'Sữa tươi Vinamilk 100% có đường 1L' (lô L261014A) chỉ còn 8.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-21 11:10:45+07	\N
478	low_stock	medium	286	\N	Sản phẩm 'Bột ngọt Ajinomoto 400g' (lô L261012A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-21 11:15:45+07	\N
486	low_stock	high	279	\N	Sản phẩm 'Muối i-ốt Bạc Liêu 500g' (lô L261013A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-23 10:37:13+07	\N
490	low_stock	high	339	\N	Sản phẩm 'Sữa tươi TH True Milk ít đường 1L' (lô L261104A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-23 11:22:43+07	\N
491	low_stock	medium	349	\N	Sản phẩm 'Snack Lay's vị tự nhiên' (lô L261028A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-23 14:57:08+07	\N
492	low_stock	medium	340	\N	Sản phẩm 'Sữa đậu nành Fami 200ml' (lô L261024A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-23 15:54:15+07	\N
500	low_stock	medium	291	\N	Sản phẩm 'Snack Oishi khoai tây' (lô L261017A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-24 11:35:17+07	\N
480	low_stock	medium	389	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L261012A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-21 16:00:12+07	\N
489	low_stock	medium	320	\N	Sản phẩm 'Bánh Solite hộp' (lô L261011A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-23 10:44:13+07	\N
501	low_stock	medium	322	\N	Sản phẩm 'Bánh gạo One One' (lô L261007A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-24 15:50:56+07	\N
496	low_stock	medium	386	\N	Sản phẩm 'Kẹo Mentos bạc hà' (lô L261110A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-24 09:43:03+07	\N
485	low_stock	medium	360	\N	Sản phẩm 'Bột giặt Ariel 3kg' (lô L261103A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-23 10:31:13+07	\N
494	low_stock	medium	303	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L261023A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-24 09:26:07+07	\N
483	low_stock	medium	385	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L261104A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-23 09:43:38+07	\N
504	discrepancy	high	\N	724	[IMPORT] Lệch -2 khi đếm 'Nước lau sàn Suhlight 1L' — camera đếm 8, cần 10 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #724).	acknowledged	2026-11-25 10:36:24+07	\N
482	low_stock	medium	392	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L261105A) chỉ còn 17.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-11-23 09:34:40+07	\N
499	low_stock	medium	288	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L261001A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-24 11:20:57+07	\N
507	low_stock	medium	369	\N	Sản phẩm 'Gạo thơm Jasmine bao 10kg' (lô L261028A) chỉ còn 5.00 bao — dưới ngưỡng 5.00.	acknowledged	2026-11-25 14:34:52+07	\N
493	low_stock	medium	354	\N	Sản phẩm 'Mì Hảo Hảo sa tế hành' (lô L261025A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-24 09:19:05+07	\N
512	discrepancy	high	\N	739	[IMPORT] Lệch -3 khi đếm 'Sữa đậu nành Fami 200ml' — camera đếm 27, cần 30 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #739).	acknowledged	2026-11-26 10:14:43+07	\N
466	low_stock	medium	259	\N	Sản phẩm 'Sô-cô-la KitKat 4 finger' (lô L260929A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-19 11:13:30+07	\N
481	low_stock	medium	333	\N	Sản phẩm 'Giấy vệ sinh Pulppy 10 cuộn' (lô L260913A) chỉ còn 5.00 lốc — dưới ngưỡng 5.00.	acknowledged	2026-11-23 09:19:20+07	\N
503	low_stock	medium	309	\N	Sản phẩm 'Sữa đặc Ông Thọ lon 380g' (lô L261014A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-25 10:24:39+07	\N
505	low_stock	high	228	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L260926A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-25 13:46:01+07	\N
506	low_stock	medium	327	\N	Sản phẩm 'Mì Kokomi tôm chua cay' (lô L260929A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-25 14:31:52+07	\N
519	low_stock	medium	397	\N	Sản phẩm 'Nước suối Lavie 500ml' (lô L261101A) chỉ còn 10.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-11-26 14:41:20+07	\N
375	low_stock	medium	243	\N	Sản phẩm 'Dầu gội Clear men 630g' (lô L261003A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-06 09:24:37+07	\N
455	low_stock	medium	323	\N	Sản phẩm 'Dầu gội Sunsilk 650g' (lô L260929A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 09:44:04+07	\N
458	low_stock	medium	302	\N	Sản phẩm 'Bột giặt Surf hương nước hoa 3kg' (lô L261014A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-18 10:13:39+07	\N
498	low_stock	medium	225	\N	Sản phẩm 'Nước rửa chén Sunlight 750g' (lô L260926A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-24 10:44:26+07	\N
509	low_stock	high	320	\N	Sản phẩm 'Bánh Solite hộp' (lô L261011A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-26 09:26:39+07	\N
510	low_stock	medium	376	\N	Sản phẩm 'Coca-Cola lon 330ml' (lô L261109A) chỉ còn 15.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-11-26 09:30:39+07	\N
511	low_stock	medium	351	\N	Sản phẩm 'Khăn giấy rút Bless You' (lô L260826A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-26 10:06:06+07	\N
518	low_stock	medium	291	\N	Sản phẩm 'Snack Oishi khoai tây' (lô L261017A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-26 14:30:29+07	\N
517	low_stock	medium	366	\N	Sản phẩm 'Dầu ăn Tường An Cooking 1L' (lô L261018A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-26 11:07:56+07	\N
520	low_stock	medium	378	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L261010B) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-26 14:46:20+07	\N
484	low_stock	medium	371	\N	Sản phẩm 'Mì ly Modern lẩu thái' (lô L261019A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-23 10:28:13+07	\N
495	low_stock	medium	375	\N	Sản phẩm 'Nước tăng lực Sting dâu 330ml' (lô L261022A) chỉ còn 10.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-24 09:34:07+07	\N
508	low_stock	medium	255	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L261007A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-25 15:28:25+07	\N
522	low_stock	medium	403	\N	Sản phẩm 'Mì Hảo Hảo sa tế hành' (lô L261109A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-26 14:53:56+07	\N
524	low_stock	medium	416	\N	Sản phẩm 'Kẹo Mentos bạc hà' (lô L261020A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-27 09:17:40+07	\N
528	low_stock	high	389	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L261012A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-27 10:40:57+07	\N
529	low_stock	medium	347	\N	Sản phẩm 'Bánh Cosy quy bơ' (lô L261005A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-27 11:27:39+07	\N
534	low_stock	high	400	\N	Sản phẩm 'Sữa tươi TH True Milk ít đường 1L' (lô L261111A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-28 10:16:41+07	\N
535	low_stock	medium	390	\N	Sản phẩm 'Sữa tươi Vinamilk 100% có đường 1L' (lô L261026A) chỉ còn 10.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-28 10:33:08+07	\N
523	low_stock	medium	401	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L261015A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-27 09:01:40+07	\N
539	low_stock	medium	370	\N	Sản phẩm 'Mì Kokomi tôm chua cay' (lô L261031A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-28 13:56:39+07	\N
545	discrepancy	high	\N	786	[IMPORT] Lệch +2 khi đếm 'MÌ KOKOMI TÔM CHUA CAY' — camera đếm 32, cần 30 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #786).	acknowledged	2026-11-30 10:13:52+07	\N
516	low_stock	medium	391	\N	Sản phẩm 'Mì Omachi sốt bò hầm' (lô L261013B) chỉ còn 10.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-26 10:42:31+07	\N
530	low_stock	medium	423	\N	Sản phẩm 'Mì 3 Miền gà' (lô L261101A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-27 13:37:22+07	\N
548	discrepancy	high	\N	792	[IMPORT] Lệch -2 khi đếm 'Mi 3 Mien ga' — camera đếm 13, cần 15 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #792).	acknowledged	2026-11-30 10:31:11+07	\N
551	low_stock	medium	393	\N	Sản phẩm 'Miến dong Phú Hương' (lô L261027B) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	open	2026-11-30 16:06:34+07	\N
502	low_stock	medium	276	\N	Sản phẩm 'Nước khoáng Vĩnh Hảo 500ml' (lô L261010A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-25 08:57:41+07	\N
514	low_stock	medium	369	\N	Sản phẩm 'Gạo thơm Jasmine bao 10kg' (lô L261028A) chỉ còn 2.00 bao — dưới ngưỡng 5.00.	acknowledged	2026-11-26 10:33:09+07	\N
515	low_stock	medium	322	\N	Sản phẩm 'Bánh gạo One One' (lô L261007A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-26 10:35:31+07	\N
537	low_stock	medium	410	\N	Sản phẩm 'Coca-Cola lon 330ml' (lô L261104A) chỉ còn 12.00 thùng — dưới ngưỡng 15.00.	acknowledged	2026-11-28 13:37:53+07	\N
538	low_stock	medium	365	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L261031A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-28 13:53:39+07	\N
540	low_stock	medium	396	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L261024A) chỉ còn 10.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-28 14:02:39+07	\N
550	low_stock	medium	395	\N	Sản phẩm 'Pepsi lon 330ml' (lô L261115A) chỉ còn 9.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-30 14:53:49+07	\N
544	low_stock	medium	407	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L261016A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-30 09:33:39+07	\N
557	low_stock	medium	436	\N	Sản phẩm 'Nước tương Maggi 300ml' (lô L261120A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	open	2026-12-01 10:27:04+07	\N
565	low_stock	medium	359	\N	Sản phẩm 'Bột giặt Omo 3kg' (lô L261010A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	open	2026-12-01 11:23:55+07	\N
532	low_stock	medium	386	\N	Sản phẩm 'Kẹo Mentos bạc hà' (lô L261110A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-28 08:45:00+07	\N
541	low_stock	medium	352	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L261007A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-28 14:24:27+07	\N
546	low_stock	medium	290	\N	Sản phẩm 'Kẹo Cool Air bạc hà' (lô L261001A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-30 10:16:18+07	\N
547	low_stock	medium	363	\N	Sản phẩm 'Trà xanh không độ 455ml' (lô L261022A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-30 10:29:18+07	\N
554	low_stock	medium	401	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L261015A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-30 16:17:21+07	\N
562	low_stock	medium	417	\N	Sản phẩm 'Bánh Cosy quy bơ' (lô L261113A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-01 11:14:13+07	\N
521	low_stock	medium	381	\N	Sản phẩm 'Bánh Chocopie hộp 12 cái' (lô L261010A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-26 14:50:20+07	\N
549	low_stock	medium	413	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L261022A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-30 10:38:25+07	\N
513	low_stock	medium	382	\N	Sản phẩm 'Bánh AFC dinh dưỡng' (lô L261017A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-26 10:14:52+07	\N
531	low_stock	medium	380	\N	Sản phẩm 'Bánh Oreo hộp 133g' (lô L261023A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-27 14:40:31+07	\N
568	discrepancy	high	\N	809	[IMPORT] Lệch -3 khi đếm 'Kẹo Mentos bạc hà' — camera đếm 11, cần 14 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #809).	acknowledged	2026-12-02 08:02:45+07	\N
555	low_stock	medium	387	\N	Sản phẩm 'Kem đánh răng P/S 230g' (lô L261015B) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-01 08:37:15+07	\N
569	low_stock	medium	239	\N	Sản phẩm 'Kem đánh răng P/S 230g' (lô L261004A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-02 08:51:45+07	\N
556	low_stock	medium	361	\N	Sản phẩm 'Giấy vệ sinh Pulppy 10 cuộn' (lô L261011A) chỉ còn 4.00 lốc — dưới ngưỡng 5.00.	acknowledged	2026-12-01 09:50:57+07	\N
564	low_stock	medium	384	\N	Sản phẩm 'Nước rửa chén Sunlight 750g' (lô L261017A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-01 11:20:56+07	\N
533	low_stock	medium	383	\N	Sản phẩm 'Nước tẩy bồn cầu Vim 880ml' (lô L261021A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-28 10:03:48+07	\N
525	low_stock	medium	227	\N	Sản phẩm 'Dầu gội Sunsilk 650g' (lô L261003A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-27 09:22:32+07	\N
566	low_stock	medium	428	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L261029A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-01 14:29:12+07	\N
573	discrepancy	high	\N	825	[IMPORT] Lệch -1 khi đếm 'Bột giặt Surf hương nước h0a 3kg' — camera đếm 7, cần 8 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #825).	acknowledged	2026-12-02 10:40:28+07	\N
487	low_stock	medium	212	\N	Sản phẩm 'Cháo ăn liền Gấu Đỏ' (lô L260929A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-23 10:40:26+07	\N
497	low_stock	medium	314	\N	Sản phẩm 'Tương ớt Chinsu 250g' (lô L260926A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-24 10:30:26+07	\N
526	low_stock	medium	408	\N	Sản phẩm 'Coca-Cola chai 390ml' (lô L261017A) chỉ còn 8.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-27 09:25:32+07	\N
527	low_stock	medium	357	\N	Sản phẩm 'Mì Hảo Hảo tôm chua cay' (lô L261030A) chỉ còn 19.00 thùng — dưới ngưỡng 20.00.	acknowledged	2026-11-27 09:28:32+07	\N
552	low_stock	medium	303	\N	Sản phẩm 'Nước xả Comfort 1.5L' (lô L261023A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-30 16:08:34+07	\N
553	low_stock	medium	344	\N	Sản phẩm 'Dầu ăn Neptune 1L' (lô L261016A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-30 16:13:21+07	\N
558	low_stock	medium	378	\N	Sản phẩm 'Hạt nêm Knorr thịt thăn xương ống 900g' (lô L261010B) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-01 10:36:37+07	\N
559	low_stock	medium	370	\N	Sản phẩm 'Mì Kokomi tôm chua cay' (lô L261031A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-01 10:52:49+07	\N
560	low_stock	high	423	\N	Sản phẩm 'Mì 3 Miền gà' (lô L261101A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-01 11:03:32+07	\N
563	low_stock	medium	398	\N	Sản phẩm 'Nước mắm Nam Ngư 500ml' (lô L261024A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-01 11:18:56+07	\N
574	low_stock	medium	334	\N	Sản phẩm 'Coca-Cola chai 390ml' (lô L261101A) chỉ còn 10.00 thùng — dưới ngưỡng 10.00.	open	2026-12-02 11:10:31+07	\N
575	low_stock	medium	362	\N	Sản phẩm 'Bột giặt Surf hương nước hoa 3kg' (lô L261020A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	open	2026-12-02 11:34:06+07	\N
577	low_stock	medium	394	\N	Sản phẩm 'Khăn giấy rút Bless You' (lô L260909A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	open	2026-12-02 15:00:24+07	\N
578	low_stock	medium	428	\N	Sản phẩm 'Sữa tắm Lifebuoy 850g' (lô L261029A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	open	2026-12-02 15:04:24+07	\N
579	low_stock	medium	411	\N	Sản phẩm 'Snack Lay's vị tự nhiên' (lô L261109A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	open	2026-12-02 15:51:35+07	\N
571	low_stock	medium	405	\N	Sản phẩm 'Cháo ăn liền Gấu Đỏ' (lô L261104A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-02 09:28:54+07	\N
582	low_stock	medium	414	\N	Sản phẩm 'Bánh Solite hộp' (lô L261027A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	open	2026-12-03 09:24:44+07	\N
585	low_stock	medium	372	\N	Sản phẩm 'Phở bò ăn liền Vifon' (lô L261017A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	open	2026-12-03 10:50:45+07	\N
542	low_stock	medium	404	\N	Sản phẩm 'Gạo ST25 túi 5kg' (lô L261014A) chỉ còn 10.00 bao — dưới ngưỡng 10.00.	acknowledged	2026-11-28 15:19:07+07	\N
543	low_stock	medium	390	\N	Sản phẩm 'Sữa tươi Vinamilk 100% có đường 1L' (lô L261026A) chỉ còn 7.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-11-30 09:28:39+07	\N
561	low_stock	medium	391	\N	Sản phẩm 'Mì Omachi sốt bò hầm' (lô L261013B) chỉ còn 4.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-12-01 11:03:49+07	\N
572	low_stock	medium	343	\N	Sản phẩm 'Nước suối Aquafina 500ml' (lô L261020A) chỉ còn 10.00 thùng — dưới ngưỡng 10.00.	acknowledged	2026-12-02 10:05:39+07	\N
586	low_stock	high	227	\N	Sản phẩm 'Dầu gội Sunsilk 650g' (lô L261003A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	open	2026-12-03 11:00:08+07	\N
588	low_stock	medium	380	\N	Sản phẩm 'Bánh Oreo hộp 133g' (lô L261023A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	open	2026-12-03 14:41:08+07	\N
589	discrepancy	high	\N	840	[EXPORT] Lệch -1 khi đếm 'Gạo ST25 túi 5kg' — camera đếm 4, cần 5 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #840).	open	2026-12-04 09:13:13+07	\N
590	low_stock	medium	329	\N	Sản phẩm 'Mì Omachi sốt bò hầm' (lô L261013A) chỉ còn 5.00 thùng — dưới ngưỡng 10.00.	open	2026-12-04 10:44:10+07	\N
591	low_stock	high	356	\N	Sản phẩm 'Mì 3 Miền gà' (lô L261030A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	open	2026-12-04 10:53:10+07	\N
592	low_stock	high	382	\N	Sản phẩm 'Bánh AFC dinh dưỡng' (lô L261017A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	open	2026-12-04 11:27:15+07	\N
593	low_stock	medium	434	\N	Sản phẩm 'Dầu ăn Neptune 1L' (lô L261103A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	open	2026-12-04 11:29:15+07	\N
594	low_stock	medium	402	\N	Sản phẩm 'Mì ly Modern lẩu thái' (lô L261115A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	open	2026-12-04 11:35:48+07	\N
595	low_stock	medium	420	\N	Sản phẩm 'Nước lau sàn Sunlight 1L' (lô L261024A) chỉ còn 3.00 thùng — dưới ngưỡng 5.00.	open	2026-12-04 14:39:00+07	\N
596	low_stock	medium	433	\N	Sản phẩm 'Dầu ăn Simply 1L' (lô L261025A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	open	2026-12-04 15:08:25+07	\N
576	low_stock	medium	429	\N	Sản phẩm 'Trà xanh không độ 455ml' (lô L261112A) chỉ còn 2.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-02 14:44:56+07	\N
597	discrepancy	high	\N	853	[IMPORT] Lệch -2 khi đếm 'Coca-Cola chai 390ml' — camera đếm 33, cần 35 (vượt ngưỡng 0.0%). Chưa cập nhật tồn kho cho loại này — cần kiểm tra lại (phiên #853).	open	2026-12-04 18:16:29.622284+07	\N
536	low_stock	medium	374	\N	Sản phẩm 'Cà phê hòa tan G7 3in1' (lô L261018A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-11-28 11:11:14+07	\N
567	low_stock	medium	379	\N	Sản phẩm 'Nước mắm Chinsu 500ml' (lô L261020A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-01 15:34:05+07	\N
570	low_stock	high	328	\N	Sản phẩm 'Hủ tiếu Nam Vang Vifon' (lô L261028A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-02 09:06:30+07	\N
580	low_stock	high	413	\N	Sản phẩm 'Kẹo Alpenliebe' (lô L261022A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-03 08:34:47+07	\N
581	low_stock	medium	364	\N	Sản phẩm 'Nước khoáng Vĩnh Hảo 500ml' (lô L261016A) chỉ còn 5.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-03 08:41:47+07	\N
583	low_stock	medium	368	\N	Sản phẩm 'Đường cát trắng Biên Hòa 1kg' (lô L261005A) chỉ còn 4.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-03 10:39:53+07	\N
584	low_stock	medium	381	\N	Sản phẩm 'Bánh Chocopie hộp 12 cái' (lô L261010A) chỉ còn 1.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-03 10:43:53+07	\N
587	low_stock	high	239	\N	Sản phẩm 'Kem đánh răng P/S 230g' (lô L261004A) chỉ còn 0.00 thùng — dưới ngưỡng 5.00.	acknowledged	2026-12-03 13:52:52+07	\N
\.


--
-- Data for Name: camera_count_sessions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.camera_count_sessions (id, session_code, camera_id, linked_receipt_id, video_path, counted_quantity, avg_detection_confidence, model_version, started_at, ended_at, created_at, direction, receipt_line_item_id, product_id, expected_quantity, status) FROM stdin;
1	DEM0001	cam-01	1	\N	8	0.9440	yolov8s-bytetrack-v1	2026-09-11 08:46:07+07	2026-09-11 08:48:47+07	2026-09-11 08:46:07+07	import	1	56	8.00	completed
2	PX0001	cam-01	\N	\N	5	0.9216	yolov8s-bytetrack-v1	2026-09-11 09:00:11+07	2026-09-11 09:04:11+07	2026-09-11 09:00:11+07	export	\N	23	5.00	completed
3	PX0002	cam-01	\N	\N	4	0.9090	yolov8s-bytetrack-v1	2026-09-11 09:08:11+07	2026-09-11 09:10:11+07	2026-09-11 09:08:11+07	export	\N	44	4.00	completed
4	PX0003	cam-01	\N	\N	6	0.8480	yolov8s-bytetrack-v1	2026-09-11 09:45:05+07	2026-09-11 09:47:05+07	2026-09-11 09:45:05+07	export	\N	9	6.00	completed
5	DEM0002	cam-01	2	\N	10	0.9023	yolov8s-bytetrack-v1	2026-09-12 08:49:39+07	2026-09-12 08:52:29+07	2026-09-12 08:49:39+07	import	2	44	10.00	completed
6	PX0004	cam-01	\N	\N	5	0.9076	yolov8s-bytetrack-v1	2026-09-12 08:54:49+07	2026-09-12 08:59:49+07	2026-09-12 08:54:49+07	export	\N	48	5.00	completed
7	PX0005	cam-01	\N	\N	4	0.8552	yolov8s-bytetrack-v1	2026-09-12 15:56:49+07	2026-09-12 16:02:49+07	2026-09-12 15:56:49+07	export	\N	60	4.00	completed
8	PX0006	cam-02	\N	\N	4	0.9101	yolov8s-bytetrack-v1	2026-09-14 08:51:35+07	2026-09-14 08:54:35+07	2026-09-14 08:51:35+07	export	\N	50	4.00	completed
9	DEM0003	cam-01	3	\N	14	0.8419	yolov8s-bytetrack-v1	2026-09-14 09:15:14+07	2026-09-14 09:16:52+07	2026-09-14 09:15:14+07	import	3	31	14.00	completed
10	PX0007	cam-01	\N	\N	5	0.9370	yolov8s-bytetrack-v1	2026-09-14 09:24:21+07	2026-09-14 09:29:21+07	2026-09-14 09:24:21+07	export	\N	9	5.00	completed
11	PX0008	cam-01	\N	\N	7	0.9332	yolov8s-bytetrack-v1	2026-09-14 09:35:32+07	2026-09-14 09:38:32+07	2026-09-14 09:35:32+07	export	\N	2	7.00	completed
12	PX0009	cam-02	\N	\N	5	0.9478	yolov8s-bytetrack-v1	2026-09-14 09:57:05+07	2026-09-14 10:02:05+07	2026-09-14 09:57:05+07	export	\N	10	5.00	completed
13	PX0010	cam-02	\N	\N	4	0.8302	yolov8s-bytetrack-v1	2026-09-14 10:05:54+07	2026-09-14 10:09:54+07	2026-09-14 10:05:54+07	export	\N	7	4.00	completed
14	PX0011	cam-01	\N	\N	9	0.8883	yolov8s-bytetrack-v1	2026-09-14 10:12:54+07	2026-09-14 10:17:54+07	2026-09-14 10:12:54+07	export	\N	36	9.00	completed
15	PX0012	cam-01	\N	\N	10	0.8254	yolov8s-bytetrack-v1	2026-09-14 10:45:42+07	2026-09-14 10:51:42+07	2026-09-14 10:45:42+07	export	\N	2	10.00	completed
16	PX0013	cam-01	\N	\N	8	0.9199	yolov8s-bytetrack-v1	2026-09-14 10:55:42+07	2026-09-14 10:58:42+07	2026-09-14 10:55:42+07	export	\N	26	8.00	completed
17	PX0014	cam-01	\N	\N	5	0.8532	yolov8s-bytetrack-v1	2026-09-14 14:12:48+07	2026-09-14 14:18:48+07	2026-09-14 14:12:48+07	export	\N	8	5.00	completed
18	PX0015	cam-01	\N	\N	6	0.8257	yolov8s-bytetrack-v1	2026-09-14 14:37:13+07	2026-09-14 14:40:13+07	2026-09-14 14:37:13+07	export	\N	48	6.00	completed
19	DEM0004	cam-01	4	\N	30	0.8237	yolov8s-bytetrack-v1	2026-09-15 08:46:34+07	2026-09-15 08:50:24+07	2026-09-15 08:46:34+07	import	4	9	30.00	completed
20	DEM0005	cam-02	5	\N	12	0.8428	yolov8s-bytetrack-v1	2026-09-15 08:48:05+07	2026-09-15 08:50:52+07	2026-09-15 08:48:05+07	import	5	43	12.00	completed
21	DEM0006	cam-01	5	\N	20	0.8326	yolov8s-bytetrack-v1	2026-09-15 08:56:52+07	2026-09-15 09:00:47+07	2026-09-15 08:56:52+07	import	6	48	20.00	completed
22	PX0016	cam-01	\N	\N	5	0.9001	yolov8s-bytetrack-v1	2026-09-15 11:04:08+07	2026-09-15 11:08:08+07	2026-09-15 11:04:08+07	export	\N	26	5.00	completed
23	DEM0007	cam-01	6	\N	14	0.8992	yolov8s-bytetrack-v1	2026-09-16 09:09:22+07	2026-09-16 09:11:28+07	2026-09-16 09:09:22+07	import	7	23	14.00	completed
24	DEM0008	cam-01	6	\N	8	0.8498	yolov8s-bytetrack-v1	2026-09-16 09:15:28+07	2026-09-16 09:18:04+07	2026-09-16 09:15:28+07	import	8	21	8.00	completed
25	DEM0009	cam-01	7	\N	11	0.9416	yolov8s-bytetrack-v1	2026-09-16 09:37:56+07	2026-09-16 09:41:28+07	2026-09-16 09:37:56+07	import	9	50	12.00	superseded
27	DEM0011	cam-01	7	\N	12	0.8266	yolov8s-bytetrack-v1	2026-09-16 09:43:28+07	2026-09-16 09:53:28+07	2026-09-16 09:43:28+07	import	9	50	12.00	completed
28	DEM0012	cam-01	7	\N	12	0.8548	yolov8s-bytetrack-v1	2026-09-16 09:51:57+07	2026-09-16 09:54:42+07	2026-09-16 09:51:57+07	import	11	59	12.00	completed
26	DEM0010	cam-01	7	\N	9	0.8996	yolov8s-bytetrack-v1	2026-09-16 09:46:28+07	2026-09-16 09:49:57+07	2026-09-16 09:46:28+07	import	10	52	10.00	superseded
29	DEM0013	cam-02	7	\N	10	0.8897	yolov8s-bytetrack-v1	2026-09-16 09:51:57+07	2026-09-16 10:01:57+07	2026-09-16 09:51:57+07	import	10	52	10.00	completed
30	DEM0014	cam-01	7	\N	10	0.9131	yolov8s-bytetrack-v1	2026-09-16 10:00:42+07	2026-09-16 10:02:25+07	2026-09-16 10:00:42+07	import	12	54	10.00	completed
31	DEM0015	cam-01	7	\N	8	0.9455	yolov8s-bytetrack-v1	2026-09-16 10:06:25+07	2026-09-16 10:09:45+07	2026-09-16 10:06:25+07	import	13	57	8.00	completed
32	DEM0016	cam-01	7	\N	7	0.8773	yolov8s-bytetrack-v1	2026-09-16 10:13:45+07	2026-09-16 10:16:20+07	2026-09-16 10:13:45+07	import	14	58	8.00	superseded
33	DEM0017	cam-01	7	\N	8	0.8574	yolov8s-bytetrack-v1	2026-09-16 10:18:20+07	2026-09-16 10:22:20+07	2026-09-16 10:18:20+07	import	14	58	8.00	completed
34	PX0017	cam-01	\N	\N	7	0.9330	yolov8s-bytetrack-v1	2026-09-16 10:50:27+07	2026-09-16 10:55:27+07	2026-09-16 10:50:27+07	export	\N	8	7.00	completed
35	PX0018	cam-02	\N	\N	4	0.8817	yolov8s-bytetrack-v1	2026-09-16 16:18:35+07	2026-09-16 16:20:35+07	2026-09-16 16:18:35+07	export	\N	4	4.00	completed
36	PX0019	cam-01	\N	\N	5	0.9035	yolov8s-bytetrack-v1	2026-09-16 16:26:35+07	2026-09-16 16:29:35+07	2026-09-16 16:26:35+07	export	\N	1	5.00	completed
37	PX0020	cam-01	\N	\N	7	0.8600	yolov8s-bytetrack-v1	2026-09-16 16:29:35+07	2026-09-16 16:32:35+07	2026-09-16 16:29:35+07	export	\N	26	7.00	completed
38	DEM0018	cam-01	8	\N	20	0.8883	yolov8s-bytetrack-v1	2026-09-17 08:54:27+07	2026-09-17 08:58:00+07	2026-09-17 08:54:27+07	import	15	2	20.00	completed
39	PX0021	cam-01	\N	\N	8	0.8849	yolov8s-bytetrack-v1	2026-09-17 09:06:17+07	2026-09-17 09:11:17+07	2026-09-17 09:06:17+07	export	\N	10	8.00	completed
40	DEM0019	cam-01	9	\N	25	0.8960	yolov8s-bytetrack-v1	2026-09-17 09:14:12+07	2026-09-17 09:15:49+07	2026-09-17 09:14:12+07	import	16	36	25.00	completed
41	DEM0020	cam-01	9	\N	18	0.8973	yolov8s-bytetrack-v1	2026-09-17 09:18:49+07	2026-09-17 09:20:28+07	2026-09-17 09:18:49+07	import	17	29	20.00	superseded
42	DEM0021	cam-01	9	\N	20	0.8608	yolov8s-bytetrack-v1	2026-09-17 09:22:28+07	2026-09-17 09:32:28+07	2026-09-17 09:22:28+07	import	17	29	20.00	completed
43	PX0022	cam-02	\N	\N	6	0.9261	yolov8s-bytetrack-v1	2026-09-17 09:28:46+07	2026-09-17 09:33:46+07	2026-09-17 09:28:46+07	export	\N	6	6.00	completed
44	PX0023	cam-01	\N	\N	5	0.8421	yolov8s-bytetrack-v1	2026-09-17 09:37:33+07	2026-09-17 09:42:33+07	2026-09-17 09:37:33+07	export	\N	23	5.00	completed
45	PX0024	cam-02	\N	\N	4	0.9230	yolov8s-bytetrack-v1	2026-09-17 09:48:33+07	2026-09-17 09:50:33+07	2026-09-17 09:48:33+07	export	\N	7	4.00	completed
46	PX0025	cam-01	\N	\N	6	0.8500	yolov8s-bytetrack-v1	2026-09-17 10:34:17+07	2026-09-17 10:40:17+07	2026-09-17 10:34:17+07	export	\N	29	6.00	completed
47	PX0026	cam-01	\N	\N	5	0.8538	yolov8s-bytetrack-v1	2026-09-17 11:21:51+07	2026-09-17 11:26:51+07	2026-09-17 11:21:51+07	export	\N	2	5.00	completed
48	PX0027	cam-01	\N	\N	4	0.9332	yolov8s-bytetrack-v1	2026-09-17 11:27:51+07	2026-09-17 11:30:51+07	2026-09-17 11:27:51+07	export	\N	5	4.00	completed
49	DEM0022	cam-01	10	\N	25	0.8346	yolov8s-bytetrack-v1	2026-09-18 08:36:25+07	2026-09-18 08:40:09+07	2026-09-18 08:36:25+07	import	18	7	25.00	completed
50	DEM0023	cam-01	10	\N	50	0.8939	yolov8s-bytetrack-v1	2026-09-18 08:43:09+07	2026-09-18 08:47:05+07	2026-09-18 08:43:09+07	import	19	6	50.00	completed
51	DEM0024	cam-01	10	\N	40	0.8850	yolov8s-bytetrack-v1	2026-09-18 08:50:05+07	2026-09-18 08:51:43+07	2026-09-18 08:50:05+07	import	20	10	40.00	completed
52	DEM0025	cam-01	10	\N	50	0.8238	yolov8s-bytetrack-v1	2026-09-18 08:57:43+07	2026-09-18 09:01:06+07	2026-09-18 08:57:43+07	import	21	8	50.00	completed
53	DEM0026	cam-01	10	\N	12	0.9256	yolov8s-bytetrack-v1	2026-09-18 09:05:06+07	2026-09-18 09:07:39+07	2026-09-18 09:05:06+07	import	22	13	12.00	completed
54	PX0028	cam-01	\N	\N	4	0.9117	yolov8s-bytetrack-v1	2026-09-18 09:20:25+07	2026-09-18 09:23:25+07	2026-09-18 09:20:25+07	export	\N	25	4.00	completed
55	PX0029	cam-01	\N	\N	13	0.9470	yolov8s-bytetrack-v1	2026-09-18 09:19:11+07	2026-09-18 09:25:11+07	2026-09-18 09:19:11+07	export	\N	5	13.00	completed
56	PX0030	cam-01	\N	\N	4	0.8878	yolov8s-bytetrack-v1	2026-09-18 09:58:06+07	2026-09-18 10:00:06+07	2026-09-18 09:58:06+07	export	\N	28	4.00	completed
57	PX0031	cam-01	\N	\N	10	0.9463	yolov8s-bytetrack-v1	2026-09-18 10:00:06+07	2026-09-18 10:02:06+07	2026-09-18 10:00:06+07	export	\N	26	10.00	completed
58	DEM0027	cam-01	11	\N	25	0.9092	yolov8s-bytetrack-v1	2026-09-19 08:34:49+07	2026-09-19 08:38:09+07	2026-09-19 08:34:49+07	import	23	42	25.00	completed
60	DEM0029	cam-01	11	\N	15	0.8229	yolov8s-bytetrack-v1	2026-09-19 08:48:43+07	2026-09-19 08:51:33+07	2026-09-19 08:48:43+07	import	25	38	15.00	completed
59	DEM0028	cam-01	11	\N	16	0.8559	yolov8s-bytetrack-v1	2026-09-19 08:41:09+07	2026-09-19 08:43:43+07	2026-09-19 08:41:09+07	import	24	45	14.00	superseded
61	DEM0030	cam-01	11	\N	14	0.8677	yolov8s-bytetrack-v1	2026-09-19 08:45:43+07	2026-09-19 08:53:43+07	2026-09-19 08:45:43+07	import	24	45	14.00	completed
62	DEM0031	cam-01	11	\N	8	0.9192	yolov8s-bytetrack-v1	2026-09-19 08:54:33+07	2026-09-19 08:56:29+07	2026-09-19 08:54:33+07	import	26	47	8.00	completed
63	PX0032	cam-01	\N	\N	5	0.8874	yolov8s-bytetrack-v1	2026-09-19 09:34:26+07	2026-09-19 09:37:26+07	2026-09-19 09:34:26+07	export	\N	23	5.00	completed
64	PX0033	cam-01	\N	\N	4	0.9260	yolov8s-bytetrack-v1	2026-09-19 15:31:34+07	2026-09-19 15:33:34+07	2026-09-19 15:31:34+07	export	\N	10	4.00	completed
65	DEM0032	cam-01	12	\N	10	0.8970	yolov8s-bytetrack-v1	2026-09-21 09:10:05+07	2026-09-21 09:12:27+07	2026-09-21 09:10:05+07	import	27	34	10.00	completed
66	DEM0033	cam-01	12	\N	25	0.8447	yolov8s-bytetrack-v1	2026-09-21 09:14:27+07	2026-09-21 09:17:11+07	2026-09-21 09:14:27+07	import	28	35	25.00	completed
67	DEM0034	cam-01	12	\N	30	0.8776	yolov8s-bytetrack-v1	2026-09-21 09:21:11+07	2026-09-21 09:24:42+07	2026-09-21 09:21:11+07	import	29	28	30.00	completed
68	PX0034	cam-01	\N	\N	4	0.9124	yolov8s-bytetrack-v1	2026-09-21 09:23:07+07	2026-09-21 09:29:07+07	2026-09-21 09:23:07+07	export	\N	26	4.00	completed
70	PX0035	cam-01	\N	\N	4	0.8407	yolov8s-bytetrack-v1	2026-09-21 09:57:08+07	2026-09-21 10:02:08+07	2026-09-21 09:57:08+07	export	\N	9	4.00	completed
69	DEM0035	cam-01	13	\N	22	0.8624	yolov8s-bytetrack-v1	2026-09-21 09:45:22+07	2026-09-21 09:48:36+07	2026-09-21 09:45:22+07	import	30	4	20.00	resolved_override
71	PX0036	cam-01	\N	\N	5	0.8762	yolov8s-bytetrack-v1	2026-09-21 11:01:50+07	2026-09-21 11:03:50+07	2026-09-21 11:01:50+07	export	\N	26	5.00	completed
72	PX0037	cam-01	\N	\N	5	0.8363	yolov8s-bytetrack-v1	2026-09-21 11:06:50+07	2026-09-21 11:08:50+07	2026-09-21 11:06:50+07	export	\N	2	5.00	completed
73	DEM0036	cam-01	14	\N	70	0.8653	yolov8s-bytetrack-v1	2026-09-22 09:07:29+07	2026-09-22 09:09:06+07	2026-09-22 09:07:29+07	import	31	5	70.00	completed
75	DEM0038	cam-01	15	\N	12	0.8235	yolov8s-bytetrack-v1	2026-09-22 09:21:06+07	2026-09-22 09:23:38+07	2026-09-22 09:21:06+07	import	33	40	12.00	completed
74	DEM0037	cam-01	15	\N	16	0.8260	yolov8s-bytetrack-v1	2026-09-22 09:12:48+07	2026-09-22 09:16:06+07	2026-09-22 09:12:48+07	import	32	39	15.00	superseded
76	DEM0039	cam-01	15	\N	15	0.8857	yolov8s-bytetrack-v1	2026-09-22 09:18:06+07	2026-09-22 09:27:06+07	2026-09-22 09:18:06+07	import	32	39	15.00	completed
77	PX0038	cam-02	\N	\N	5	0.8994	yolov8s-bytetrack-v1	2026-09-22 09:52:57+07	2026-09-22 09:56:57+07	2026-09-22 09:52:57+07	export	\N	48	5.00	completed
78	PX0039	cam-01	\N	\N	4	0.8221	yolov8s-bytetrack-v1	2026-09-22 10:07:12+07	2026-09-22 10:10:12+07	2026-09-22 10:07:12+07	export	\N	30	4.00	completed
79	PX0040	cam-01	\N	\N	13	0.9362	yolov8s-bytetrack-v1	2026-09-22 14:00:47+07	2026-09-22 14:04:47+07	2026-09-22 14:00:47+07	export	\N	6	13.00	completed
80	PX0041	cam-01	\N	\N	4	0.9210	yolov8s-bytetrack-v1	2026-09-22 14:32:11+07	2026-09-22 14:38:11+07	2026-09-22 14:32:11+07	export	\N	50	4.00	completed
81	PX0042	cam-01	\N	\N	5	0.8503	yolov8s-bytetrack-v1	2026-09-22 14:50:44+07	2026-09-22 14:56:44+07	2026-09-22 14:50:44+07	export	\N	10	5.00	completed
82	PX0043	cam-01	\N	\N	5	0.8696	yolov8s-bytetrack-v1	2026-09-22 15:09:43+07	2026-09-22 15:12:43+07	2026-09-22 15:09:43+07	export	\N	5	5.00	completed
83	PX0044	cam-01	\N	\N	4	0.8751	yolov8s-bytetrack-v1	2026-09-22 16:04:18+07	2026-09-22 16:06:18+07	2026-09-22 16:04:18+07	export	\N	27	4.00	completed
84	PX0045	cam-01	\N	\N	5	0.9383	yolov8s-bytetrack-v1	2026-09-22 16:04:18+07	2026-09-22 16:08:18+07	2026-09-22 16:04:18+07	export	\N	26	5.00	completed
85	PX0046	cam-01	\N	\N	4	0.8680	yolov8s-bytetrack-v1	2026-09-22 16:15:08+07	2026-09-22 16:18:08+07	2026-09-22 16:15:08+07	export	\N	9	4.00	completed
86	PX0047	cam-01	\N	\N	4	0.9365	yolov8s-bytetrack-v1	2026-09-22 16:21:08+07	2026-09-22 16:27:08+07	2026-09-22 16:21:08+07	export	\N	41	4.00	completed
87	DEM0040	cam-01	16	\N	14	0.8637	yolov8s-bytetrack-v1	2026-09-23 08:01:36+07	2026-09-23 08:04:55+07	2026-09-23 08:01:36+07	import	34	20	14.00	completed
88	DEM0041	cam-01	16	\N	22	0.8708	yolov8s-bytetrack-v1	2026-09-23 08:10:55+07	2026-09-23 08:14:05+07	2026-09-23 08:10:55+07	import	35	25	22.00	completed
89	DEM0042	cam-01	16	\N	20	0.8470	yolov8s-bytetrack-v1	2026-09-23 08:20:05+07	2026-09-23 08:23:16+07	2026-09-23 08:20:05+07	import	36	18	20.00	completed
90	DEM0043	cam-02	16	\N	20	0.8964	yolov8s-bytetrack-v1	2026-09-23 08:26:16+07	2026-09-23 08:28:34+07	2026-09-23 08:26:16+07	import	37	23	20.00	completed
91	DEM0044	cam-01	16	\N	16	0.8484	yolov8s-bytetrack-v1	2026-09-23 08:33:34+07	2026-09-23 08:37:17+07	2026-09-23 08:33:34+07	import	38	15	16.00	completed
92	DEM0045	cam-01	16	\N	10	0.9289	yolov8s-bytetrack-v1	2026-09-23 08:43:17+07	2026-09-23 08:45:42+07	2026-09-23 08:43:17+07	import	39	24	10.00	completed
93	DEM0046	cam-01	17	\N	16	0.8924	yolov8s-bytetrack-v1	2026-09-23 08:48:44+07	2026-09-23 08:50:27+07	2026-09-23 08:48:44+07	import	40	49	16.00	completed
94	DEM0047	cam-01	17	\N	12	0.9075	yolov8s-bytetrack-v1	2026-09-23 08:52:27+07	2026-09-23 08:54:14+07	2026-09-23 08:52:27+07	import	41	52	12.00	completed
95	DEM0048	cam-01	17	\N	25	0.8881	yolov8s-bytetrack-v1	2026-09-23 08:56:14+07	2026-09-23 08:58:19+07	2026-09-23 08:56:14+07	import	42	60	25.00	completed
98	DEM0051	cam-02	17	\N	8	0.9196	yolov8s-bytetrack-v1	2026-09-23 09:15:36+07	2026-09-23 09:18:53+07	2026-09-23 09:15:36+07	import	45	54	8.00	completed
97	DEM0050	cam-01	17	\N	6	0.9198	yolov8s-bytetrack-v1	2026-09-23 09:09:25+07	2026-09-23 09:11:36+07	2026-09-23 09:09:25+07	import	44	51	8.00	resolved_override
96	DEM0049	cam-01	17	\N	13	0.9392	yolov8s-bytetrack-v1	2026-09-23 09:02:19+07	2026-09-23 09:04:25+07	2026-09-23 09:02:19+07	import	43	53	14.00	resolved_override
99	PX0048	cam-01	\N	\N	5	0.9261	yolov8s-bytetrack-v1	2026-09-23 13:50:13+07	2026-09-23 13:56:13+07	2026-09-23 13:50:13+07	export	\N	6	5.00	completed
100	PX0049	cam-01	\N	\N	5	0.9343	yolov8s-bytetrack-v1	2026-09-23 13:54:13+07	2026-09-23 14:00:13+07	2026-09-23 13:54:13+07	export	\N	41	5.00	completed
101	PX0050	cam-01	\N	\N	4	0.9246	yolov8s-bytetrack-v1	2026-09-23 14:30:42+07	2026-09-23 14:34:42+07	2026-09-23 14:30:42+07	export	\N	11	4.00	completed
102	PX0051	cam-01	\N	\N	4	0.8735	yolov8s-bytetrack-v1	2026-09-23 15:46:32+07	2026-09-23 15:48:32+07	2026-09-23 15:46:32+07	export	\N	32	4.00	completed
103	PX0052	cam-01	\N	\N	5	0.8278	yolov8s-bytetrack-v1	2026-09-23 16:34:27+07	2026-09-23 16:40:27+07	2026-09-23 16:34:27+07	export	\N	38	5.00	completed
104	PX0053	cam-01	\N	\N	5	0.8649	yolov8s-bytetrack-v1	2026-09-24 08:32:41+07	2026-09-24 08:36:41+07	2026-09-24 08:32:41+07	export	\N	4	5.00	completed
105	PX0054	cam-01	\N	\N	5	0.9078	yolov8s-bytetrack-v1	2026-09-24 08:34:41+07	2026-09-24 08:40:41+07	2026-09-24 08:34:41+07	export	\N	48	5.00	completed
106	PX0055	cam-01	\N	\N	8	0.8687	yolov8s-bytetrack-v1	2026-09-24 09:10:42+07	2026-09-24 09:13:42+07	2026-09-24 09:10:42+07	export	\N	8	8.00	completed
107	PX0056	cam-01	\N	\N	9	0.9345	yolov8s-bytetrack-v1	2026-09-24 09:22:34+07	2026-09-24 09:25:34+07	2026-09-24 09:22:34+07	export	\N	26	9.00	completed
108	DEM0052	cam-01	18	\N	30	0.8757	yolov8s-bytetrack-v1	2026-09-24 09:46:43+07	2026-09-24 09:50:43+07	2026-09-24 09:46:43+07	import	46	30	30.00	completed
109	DEM0053	cam-01	18	\N	17	0.8534	yolov8s-bytetrack-v1	2026-09-24 09:55:43+07	2026-09-24 09:58:07+07	2026-09-24 09:55:43+07	import	47	32	16.00	superseded
110	DEM0054	cam-01	18	\N	16	0.8513	yolov8s-bytetrack-v1	2026-09-24 10:00:07+07	2026-09-24 10:02:07+07	2026-09-24 10:00:07+07	import	47	32	16.00	completed
111	DEM0055	cam-01	18	\N	80	0.9176	yolov8s-bytetrack-v1	2026-09-24 10:03:07+07	2026-09-24 10:05:59+07	2026-09-24 10:03:07+07	import	48	26	80.00	completed
112	DEM0056	cam-01	18	\N	30	0.9359	yolov8s-bytetrack-v1	2026-09-24 10:11:59+07	2026-09-24 10:13:39+07	2026-09-24 10:11:59+07	import	49	29	30.00	completed
113	DEM0057	cam-01	19	\N	35	0.8356	yolov8s-bytetrack-v1	2026-09-24 10:10:26+07	2026-09-24 10:13:41+07	2026-09-24 10:10:26+07	import	53	1	35.00	completed
114	DEM0058	cam-01	19	\N	20	0.8639	yolov8s-bytetrack-v1	2026-09-24 10:16:41+07	2026-09-24 10:19:57+07	2026-09-24 10:16:41+07	import	54	2	20.00	completed
115	DEM0059	cam-01	18	\N	11	0.8240	yolov8s-bytetrack-v1	2026-09-24 10:17:39+07	2026-09-24 10:21:35+07	2026-09-24 10:17:39+07	import	50	37	10.00	superseded
116	DEM0060	cam-02	18	\N	10	0.8475	yolov8s-bytetrack-v1	2026-09-24 10:23:35+07	2026-09-24 10:26:35+07	2026-09-24 10:23:35+07	import	50	37	10.00	completed
117	DEM0061	cam-01	18	\N	20	0.9452	yolov8s-bytetrack-v1	2026-09-24 10:27:35+07	2026-09-24 10:30:32+07	2026-09-24 10:27:35+07	import	51	27	20.00	completed
118	DEM0062	cam-01	18	\N	10	0.9009	yolov8s-bytetrack-v1	2026-09-24 10:34:32+07	2026-09-24 10:37:55+07	2026-09-24 10:34:32+07	import	52	33	10.00	completed
119	PX0057	cam-02	\N	\N	4	0.8571	yolov8s-bytetrack-v1	2026-09-24 11:21:37+07	2026-09-24 11:24:37+07	2026-09-24 11:21:37+07	export	\N	48	4.00	completed
120	PX0058	cam-02	\N	\N	5	0.8464	yolov8s-bytetrack-v1	2026-09-24 11:26:37+07	2026-09-24 11:30:37+07	2026-09-24 11:26:37+07	export	\N	26	5.00	completed
121	PX0059	cam-01	\N	\N	6	0.9110	yolov8s-bytetrack-v1	2026-09-24 11:41:39+07	2026-09-24 11:43:39+07	2026-09-24 11:41:39+07	export	\N	12	6.00	completed
122	PX0060	cam-01	\N	\N	6	0.9360	yolov8s-bytetrack-v1	2026-09-24 14:11:46+07	2026-09-24 14:14:46+07	2026-09-24 14:11:46+07	export	\N	9	6.00	completed
123	DEM0063	cam-01	20	\N	12	0.9449	yolov8s-bytetrack-v1	2026-09-25 08:49:55+07	2026-09-25 08:52:23+07	2026-09-25 08:49:55+07	import	55	61	12.00	completed
124	DEM0064	cam-01	20	\N	12	0.8413	yolov8s-bytetrack-v1	2026-09-25 08:58:23+07	2026-09-25 09:00:41+07	2026-09-25 08:58:23+07	import	56	59	12.00	completed
125	PX0061	cam-01	\N	\N	4	0.8653	yolov8s-bytetrack-v1	2026-09-25 10:21:14+07	2026-09-25 10:23:14+07	2026-09-25 10:21:14+07	export	\N	7	4.00	completed
126	PX0062	cam-01	\N	\N	8	0.8748	yolov8s-bytetrack-v1	2026-09-25 10:32:14+07	2026-09-25 10:36:14+07	2026-09-25 10:32:14+07	export	\N	1	8.00	completed
127	DEM0065	cam-01	21	\N	35	0.8501	yolov8s-bytetrack-v1	2026-09-25 10:35:22+07	2026-09-25 10:37:40+07	2026-09-25 10:35:22+07	import	57	9	35.00	completed
128	DEM0066	cam-01	21	\N	30	0.8911	yolov8s-bytetrack-v1	2026-09-25 10:43:40+07	2026-09-25 10:46:43+07	2026-09-25 10:43:40+07	import	58	12	30.00	completed
129	PX0063	cam-01	\N	\N	4	0.8882	yolov8s-bytetrack-v1	2026-09-26 08:58:50+07	2026-09-26 09:04:50+07	2026-09-26 08:58:50+07	export	\N	60	4.00	completed
130	PX0064	cam-01	\N	\N	4	0.9086	yolov8s-bytetrack-v1	2026-09-26 09:22:47+07	2026-09-26 09:26:47+07	2026-09-26 09:22:47+07	export	\N	8	4.00	completed
131	PX0065	cam-01	\N	\N	9	0.8628	yolov8s-bytetrack-v1	2026-09-26 09:31:47+07	2026-09-26 09:35:47+07	2026-09-26 09:31:47+07	export	\N	26	9.00	completed
132	PX0066	cam-01	\N	\N	4	0.8453	yolov8s-bytetrack-v1	2026-09-26 09:39:47+07	2026-09-26 09:41:47+07	2026-09-26 09:39:47+07	export	\N	38	4.00	completed
133	DEM0067	cam-01	22	\N	25	0.9300	yolov8s-bytetrack-v1	2026-09-26 10:08:34+07	2026-09-26 10:10:54+07	2026-09-26 10:08:34+07	import	59	41	25.00	completed
134	DEM0068	cam-01	22	\N	30	0.8963	yolov8s-bytetrack-v1	2026-09-26 10:14:54+07	2026-09-26 10:17:44+07	2026-09-26 10:14:54+07	import	60	48	30.00	completed
135	DEM0069	cam-01	22	\N	12	0.8307	yolov8s-bytetrack-v1	2026-09-26 10:20:44+07	2026-09-26 10:24:09+07	2026-09-26 10:20:44+07	import	61	46	12.00	completed
136	DEM0070	cam-01	22	\N	9	0.9413	yolov8s-bytetrack-v1	2026-09-26 10:26:09+07	2026-09-26 10:28:28+07	2026-09-26 10:26:09+07	import	62	47	10.00	superseded
137	DEM0071	cam-01	22	\N	10	0.8216	yolov8s-bytetrack-v1	2026-09-26 10:30:28+07	2026-09-26 10:33:28+07	2026-09-26 10:30:28+07	import	62	47	10.00	completed
138	PX0067	cam-01	\N	\N	7	0.8624	yolov8s-bytetrack-v1	2026-09-28 08:34:43+07	2026-09-28 08:38:43+07	2026-09-28 08:34:43+07	export	\N	1	7.00	completed
139	PX0068	cam-02	\N	\N	4	0.9098	yolov8s-bytetrack-v1	2026-09-28 08:39:47+07	2026-09-28 08:44:47+07	2026-09-28 08:39:47+07	export	\N	28	4.00	completed
140	DEM0072	cam-01	23	\N	12	0.9032	yolov8s-bytetrack-v1	2026-09-28 09:12:16+07	2026-09-28 09:14:52+07	2026-09-28 09:12:16+07	import	63	3	12.00	completed
141	PX0069	cam-01	\N	\N	6	0.8259	yolov8s-bytetrack-v1	2026-09-28 09:32:24+07	2026-09-28 09:35:24+07	2026-09-28 09:32:24+07	export	\N	7	6.00	completed
142	PX0070	cam-01	\N	\N	8	0.8571	yolov8s-bytetrack-v1	2026-09-28 09:48:24+07	2026-09-28 09:52:24+07	2026-09-28 09:48:24+07	export	\N	41	8.00	completed
143	PX0071	cam-01	\N	\N	7	0.8287	yolov8s-bytetrack-v1	2026-09-28 10:08:58+07	2026-09-28 10:11:58+07	2026-09-28 10:08:58+07	export	\N	4	7.00	completed
144	PX0072	cam-01	\N	\N	4	0.9214	yolov8s-bytetrack-v1	2026-09-28 11:44:11+07	2026-09-28 11:48:11+07	2026-09-28 11:44:11+07	export	\N	60	4.00	completed
145	DEM0073	cam-01	24	\N	50	0.8306	yolov8s-bytetrack-v1	2026-09-29 08:28:01+07	2026-09-29 08:30:49+07	2026-09-29 08:28:01+07	import	64	6	50.00	completed
146	PX0073	cam-01	\N	\N	9	0.9041	yolov8s-bytetrack-v1	2026-09-29 08:54:18+07	2026-09-29 09:00:18+07	2026-09-29 08:54:18+07	export	\N	26	9.00	completed
147	DEM0074	cam-01	25	\N	20	0.9011	yolov8s-bytetrack-v1	2026-09-29 09:47:40+07	2026-09-29 09:51:22+07	2026-09-29 09:47:40+07	import	65	42	20.00	completed
148	DEM0075	cam-01	25	\N	10	0.9221	yolov8s-bytetrack-v1	2026-09-29 09:53:22+07	2026-09-29 09:57:02+07	2026-09-29 09:53:22+07	import	66	44	10.00	completed
149	PX0074	cam-01	\N	\N	6	0.9033	yolov8s-bytetrack-v1	2026-09-29 10:09:48+07	2026-09-29 10:14:48+07	2026-09-29 10:09:48+07	export	\N	8	6.00	completed
150	PX0075	cam-01	\N	\N	4	0.9201	yolov8s-bytetrack-v1	2026-09-29 10:12:45+07	2026-09-29 10:18:45+07	2026-09-29 10:12:45+07	export	\N	2	4.00	completed
151	PX0076	cam-01	\N	\N	4	0.9086	yolov8s-bytetrack-v1	2026-09-29 10:20:45+07	2026-09-29 10:22:45+07	2026-09-29 10:20:45+07	export	\N	41	4.00	completed
152	PX0077	cam-01	\N	\N	5	0.9124	yolov8s-bytetrack-v1	2026-09-29 10:22:16+07	2026-09-29 10:28:16+07	2026-09-29 10:22:16+07	export	\N	9	5.00	completed
153	PX0078	cam-01	\N	\N	8	0.8243	yolov8s-bytetrack-v1	2026-09-29 10:41:16+07	2026-09-29 10:45:16+07	2026-09-29 10:41:16+07	export	\N	60	8.00	completed
154	PX0079	cam-01	\N	\N	11	0.8663	yolov8s-bytetrack-v1	2026-09-29 11:17:52+07	2026-09-29 11:23:52+07	2026-09-29 11:17:52+07	export	\N	26	11.00	completed
155	PX0080	cam-01	\N	\N	4	0.9285	yolov8s-bytetrack-v1	2026-09-29 11:31:41+07	2026-09-29 11:35:41+07	2026-09-29 11:31:41+07	export	\N	42	4.00	completed
156	PX0081	cam-01	\N	\N	7	0.8899	yolov8s-bytetrack-v1	2026-09-29 11:36:40+07	2026-09-29 11:38:40+07	2026-09-29 11:36:40+07	export	\N	26	7.00	completed
157	PX0082	cam-01	\N	\N	2	0.9378	yolov8s-bytetrack-v1	2026-09-29 11:34:40+07	2026-09-29 11:40:40+07	2026-09-29 11:34:40+07	export	\N	60	2.00	completed
158	PX0083	cam-01	\N	\N	4	0.8485	yolov8s-bytetrack-v1	2026-09-29 13:50:31+07	2026-09-29 13:56:31+07	2026-09-29 13:50:31+07	export	\N	22	4.00	completed
159	PX0084	cam-01	\N	\N	4	0.9198	yolov8s-bytetrack-v1	2026-09-29 15:04:21+07	2026-09-29 15:07:21+07	2026-09-29 15:04:21+07	export	\N	59	4.00	completed
160	DEM0076	cam-01	26	\N	14	0.9351	yolov8s-bytetrack-v1	2026-09-30 07:51:55+07	2026-09-30 07:55:39+07	2026-09-30 07:51:55+07	import	67	19	14.00	completed
161	DEM0077	cam-01	26	\N	25	0.8960	yolov8s-bytetrack-v1	2026-09-30 07:57:39+07	2026-09-30 07:59:44+07	2026-09-30 07:57:39+07	import	68	22	25.00	completed
162	DEM0078	cam-01	26	\N	16	0.9015	yolov8s-bytetrack-v1	2026-09-30 08:02:44+07	2026-09-30 08:05:26+07	2026-09-30 08:02:44+07	import	69	16	16.00	completed
163	DEM0079	cam-01	26	\N	10	0.8618	yolov8s-bytetrack-v1	2026-09-30 08:09:26+07	2026-09-30 08:11:33+07	2026-09-30 08:09:26+07	import	70	21	10.00	completed
164	DEM0080	cam-01	26	\N	10	0.9424	yolov8s-bytetrack-v1	2026-09-30 08:17:33+07	2026-09-30 08:19:59+07	2026-09-30 08:17:33+07	import	71	17	8.00	superseded
165	DEM0081	cam-01	26	\N	8	0.9455	yolov8s-bytetrack-v1	2026-09-30 08:21:59+07	2026-09-30 08:30:59+07	2026-09-30 08:21:59+07	import	71	17	8.00	completed
166	DEM0082	cam-01	27	\N	14	0.8663	yolov8s-bytetrack-v1	2026-09-30 10:24:36+07	2026-09-30 10:28:10+07	2026-09-30 10:24:36+07	import	72	50	14.00	completed
167	DEM0083	cam-01	27	\N	35	0.8435	yolov8s-bytetrack-v1	2026-09-30 10:32:10+07	2026-09-30 10:35:05+07	2026-09-30 10:32:10+07	import	73	60	35.00	completed
168	DEM0084	cam-02	27	\N	12	0.8389	yolov8s-bytetrack-v1	2026-09-30 10:37:05+07	2026-09-30 10:39:56+07	2026-09-30 10:37:05+07	import	74	57	12.00	completed
169	DEM0085	cam-02	27	\N	10	0.8502	yolov8s-bytetrack-v1	2026-09-30 10:45:56+07	2026-09-30 10:47:54+07	2026-09-30 10:45:56+07	import	75	59	10.00	completed
170	DEM0086	cam-01	27	\N	8	0.9252	yolov8s-bytetrack-v1	2026-09-30 10:49:54+07	2026-09-30 10:52:35+07	2026-09-30 10:49:54+07	import	76	58	8.00	completed
171	DEM0087	cam-02	27	\N	8	0.8574	yolov8s-bytetrack-v1	2026-09-30 10:56:35+07	2026-09-30 10:59:33+07	2026-09-30 10:56:35+07	import	77	55	8.00	completed
172	PX0085	cam-02	\N	\N	4	0.8434	yolov8s-bytetrack-v1	2026-09-30 15:34:25+07	2026-09-30 15:38:25+07	2026-09-30 15:34:25+07	export	\N	23	4.00	completed
173	DEM0088	cam-01	28	\N	25	0.8903	yolov8s-bytetrack-v1	2026-10-01 09:53:10+07	2026-10-01 09:56:37+07	2026-10-01 09:53:10+07	import	78	4	25.00	completed
174	DEM0089	cam-01	29	\N	14	0.8424	yolov8s-bytetrack-v1	2026-10-01 09:57:28+07	2026-10-01 09:59:25+07	2026-10-01 09:57:28+07	import	79	33	14.00	completed
175	DEM0090	cam-02	29	\N	70	0.8975	yolov8s-bytetrack-v1	2026-10-01 10:05:25+07	2026-10-01 10:06:58+07	2026-10-01 10:05:25+07	import	80	26	70.00	completed
176	DEM0091	cam-01	29	\N	8	0.9222	yolov8s-bytetrack-v1	2026-10-01 10:10:58+07	2026-10-01 10:13:18+07	2026-10-01 10:10:58+07	import	81	34	8.00	completed
177	PX0086	cam-02	\N	\N	5	0.9033	yolov8s-bytetrack-v1	2026-10-01 10:41:55+07	2026-10-01 10:43:55+07	2026-10-01 10:41:55+07	export	\N	11	5.00	completed
178	PX0087	cam-02	\N	\N	4	0.9036	yolov8s-bytetrack-v1	2026-10-01 10:58:09+07	2026-10-01 11:02:09+07	2026-10-01 10:58:09+07	export	\N	42	4.00	completed
179	PX0088	cam-01	\N	\N	4	0.9364	yolov8s-bytetrack-v1	2026-10-01 11:28:12+07	2026-10-01 11:30:12+07	2026-10-01 11:28:12+07	export	\N	26	4.00	completed
180	PX0089	cam-01	\N	\N	4	0.9406	yolov8s-bytetrack-v1	2026-10-01 14:30:45+07	2026-10-01 14:32:45+07	2026-10-01 14:30:45+07	export	\N	17	4.00	completed
181	PX0090	cam-01	\N	\N	6	0.8993	yolov8s-bytetrack-v1	2026-10-01 14:33:45+07	2026-10-01 14:36:45+07	2026-10-01 14:33:45+07	export	\N	5	6.00	completed
182	PX0091	cam-01	\N	\N	6	0.8817	yolov8s-bytetrack-v1	2026-10-01 15:14:50+07	2026-10-01 15:18:50+07	2026-10-01 15:14:50+07	export	\N	35	6.00	completed
183	PX0092	cam-01	\N	\N	7	0.9298	yolov8s-bytetrack-v1	2026-10-01 15:23:23+07	2026-10-01 15:26:23+07	2026-10-01 15:23:23+07	export	\N	35	7.00	completed
184	PX0093	cam-01	\N	\N	4	0.9182	yolov8s-bytetrack-v1	2026-10-01 16:15:21+07	2026-10-01 16:17:21+07	2026-10-01 16:15:21+07	export	\N	15	4.00	completed
185	PX0094	cam-01	\N	\N	4	0.8538	yolov8s-bytetrack-v1	2026-10-01 16:31:09+07	2026-10-01 16:33:09+07	2026-10-01 16:31:09+07	export	\N	9	4.00	completed
186	PX0095	cam-01	\N	\N	5	0.8766	yolov8s-bytetrack-v1	2026-10-01 16:36:09+07	2026-10-01 16:39:09+07	2026-10-01 16:36:09+07	export	\N	60	5.00	completed
187	PX0096	cam-01	\N	\N	4	0.9031	yolov8s-bytetrack-v1	2026-10-02 08:47:18+07	2026-10-02 08:53:18+07	2026-10-02 08:47:18+07	export	\N	23	4.00	completed
188	PX0097	cam-01	\N	\N	4	0.9419	yolov8s-bytetrack-v1	2026-10-02 09:05:26+07	2026-10-02 09:08:26+07	2026-10-02 09:05:26+07	export	\N	7	4.00	completed
189	PX0098	cam-01	\N	\N	4	0.8355	yolov8s-bytetrack-v1	2026-10-02 09:05:27+07	2026-10-02 09:08:27+07	2026-10-02 09:05:27+07	export	\N	9	4.00	completed
190	PX0099	cam-02	\N	\N	5	0.8840	yolov8s-bytetrack-v1	2026-10-02 09:06:12+07	2026-10-02 09:10:12+07	2026-10-02 09:06:12+07	export	\N	9	5.00	completed
191	PX0100	cam-01	\N	\N	4	0.9180	yolov8s-bytetrack-v1	2026-10-02 09:17:26+07	2026-10-02 09:20:26+07	2026-10-02 09:17:26+07	export	\N	28	4.00	completed
192	PX0101	cam-01	\N	\N	4	0.9462	yolov8s-bytetrack-v1	2026-10-02 09:17:10+07	2026-10-02 09:23:10+07	2026-10-02 09:17:10+07	export	\N	42	4.00	completed
193	PX0102	cam-01	\N	\N	10	0.8895	yolov8s-bytetrack-v1	2026-10-02 09:24:10+07	2026-10-02 09:29:10+07	2026-10-02 09:24:10+07	export	\N	26	10.00	completed
194	DEM0092	cam-01	31	\N	18	0.8663	yolov8s-bytetrack-v1	2026-10-02 09:27:05+07	2026-10-02 09:29:34+07	2026-10-02 09:27:05+07	import	85	13	18.00	completed
195	DEM0093	cam-01	30	\N	16	0.8999	yolov8s-bytetrack-v1	2026-10-02 09:29:22+07	2026-10-02 09:32:35+07	2026-10-02 09:29:22+07	import	82	53	16.00	completed
196	DEM0094	cam-01	30	\N	12	0.8902	yolov8s-bytetrack-v1	2026-10-02 09:34:35+07	2026-10-02 09:37:04+07	2026-10-02 09:34:35+07	import	83	49	12.00	completed
197	DEM0095	cam-01	31	\N	25	0.8534	yolov8s-bytetrack-v1	2026-10-02 09:34:34+07	2026-10-02 09:37:06+07	2026-10-02 09:34:34+07	import	86	7	25.00	completed
198	DEM0096	cam-01	31	\N	50	0.9124	yolov8s-bytetrack-v1	2026-10-02 09:42:06+07	2026-10-02 09:45:03+07	2026-10-02 09:42:06+07	import	87	10	50.00	completed
199	DEM0097	cam-01	30	\N	10	0.8394	yolov8s-bytetrack-v1	2026-10-02 09:43:04+07	2026-10-02 09:46:52+07	2026-10-02 09:43:04+07	import	84	55	10.00	completed
200	DEM0098	cam-01	31	\N	50	0.8668	yolov8s-bytetrack-v1	2026-10-02 09:47:03+07	2026-10-02 09:49:28+07	2026-10-02 09:47:03+07	import	88	5	50.00	completed
201	DEM0099	cam-01	31	\N	40	0.9095	yolov8s-bytetrack-v1	2026-10-02 09:54:28+07	2026-10-02 09:56:19+07	2026-10-02 09:54:28+07	import	89	6	40.00	completed
202	DEM0100	cam-01	31	\N	30	0.9470	yolov8s-bytetrack-v1	2026-10-02 09:59:19+07	2026-10-02 10:02:40+07	2026-10-02 09:59:19+07	import	90	11	30.00	completed
203	PX0103	cam-01	\N	\N	6	0.8871	yolov8s-bytetrack-v1	2026-10-02 15:28:31+07	2026-10-02 15:32:31+07	2026-10-02 15:28:31+07	export	\N	8	6.00	completed
204	PX0104	cam-01	\N	\N	4	0.8271	yolov8s-bytetrack-v1	2026-10-02 15:34:48+07	2026-10-02 15:40:48+07	2026-10-02 15:34:48+07	export	\N	9	4.00	completed
205	PX0105	cam-02	\N	\N	4	0.9174	yolov8s-bytetrack-v1	2026-10-03 08:27:22+07	2026-10-03 08:32:22+07	2026-10-03 08:27:22+07	export	\N	30	4.00	completed
206	PX0106	cam-02	\N	\N	7	0.8508	yolov8s-bytetrack-v1	2026-10-03 08:31:22+07	2026-10-03 08:35:22+07	2026-10-03 08:31:22+07	export	\N	5	7.00	completed
207	PX0107	cam-02	\N	\N	5	0.8539	yolov8s-bytetrack-v1	2026-10-03 08:44:22+07	2026-10-03 08:46:22+07	2026-10-03 08:44:22+07	export	\N	1	5.00	completed
208	DEM0101	cam-01	32	\N	20	0.9433	yolov8s-bytetrack-v1	2026-10-03 10:33:23+07	2026-10-03 10:36:09+07	2026-10-03 10:33:23+07	import	91	45	20.00	completed
209	DEM0102	cam-01	32	\N	12	0.9275	yolov8s-bytetrack-v1	2026-10-03 10:39:09+07	2026-10-03 10:41:25+07	2026-10-03 10:39:09+07	import	92	43	12.00	completed
210	DEM0103	cam-01	32	\N	20	0.9061	yolov8s-bytetrack-v1	2026-10-03 10:45:25+07	2026-10-03 10:47:13+07	2026-10-03 10:45:25+07	import	93	42	20.00	completed
211	DEM0104	cam-02	32	\N	16	0.9182	yolov8s-bytetrack-v1	2026-10-03 10:50:13+07	2026-10-03 10:51:46+07	2026-10-03 10:50:13+07	import	94	40	16.00	completed
212	DEM0105	cam-02	32	\N	20	0.9184	yolov8s-bytetrack-v1	2026-10-03 10:55:46+07	2026-10-03 10:58:55+07	2026-10-03 10:55:46+07	import	95	38	20.00	completed
213	DEM0106	cam-01	32	\N	20	0.9156	yolov8s-bytetrack-v1	2026-10-03 11:00:55+07	2026-10-03 11:03:49+07	2026-10-03 11:00:55+07	import	96	41	20.00	completed
214	DEM0107	cam-01	32	\N	11	0.8272	yolov8s-bytetrack-v1	2026-10-03 11:07:49+07	2026-10-03 11:09:29+07	2026-10-03 11:07:49+07	import	97	46	12.00	superseded
215	DEM0108	cam-01	32	\N	12	0.8528	yolov8s-bytetrack-v1	2026-10-03 11:11:29+07	2026-10-03 11:16:29+07	2026-10-03 11:11:29+07	import	97	46	12.00	completed
216	DEM0109	cam-01	33	\N	16	0.9266	yolov8s-bytetrack-v1	2026-10-05 07:55:42+07	2026-10-05 07:58:46+07	2026-10-05 07:55:42+07	import	98	32	16.00	completed
217	DEM0110	cam-01	33	\N	25	0.9288	yolov8s-bytetrack-v1	2026-10-05 08:02:46+07	2026-10-05 08:06:12+07	2026-10-05 08:02:46+07	import	99	30	25.00	completed
218	DEM0111	cam-01	33	\N	35	0.9049	yolov8s-bytetrack-v1	2026-10-05 08:10:12+07	2026-10-05 08:13:47+07	2026-10-05 08:10:12+07	import	100	35	35.00	completed
219	DEM0112	cam-01	33	\N	12	0.8631	yolov8s-bytetrack-v1	2026-10-05 08:17:47+07	2026-10-05 08:20:46+07	2026-10-05 08:17:47+07	import	101	31	12.00	completed
220	PX0108	cam-01	\N	\N	4	0.8420	yolov8s-bytetrack-v1	2026-10-05 08:28:46+07	2026-10-05 08:33:46+07	2026-10-05 08:28:46+07	export	\N	29	4.00	completed
221	DEM0113	cam-02	34	\N	35	0.8496	yolov8s-bytetrack-v1	2026-10-05 08:42:11+07	2026-10-05 08:45:44+07	2026-10-05 08:42:11+07	import	102	1	35.00	completed
222	PX0109	cam-01	\N	\N	6	0.8904	yolov8s-bytetrack-v1	2026-10-05 08:42:15+07	2026-10-05 08:47:15+07	2026-10-05 08:42:15+07	export	\N	26	6.00	completed
223	PX0110	cam-01	\N	\N	4	0.9127	yolov8s-bytetrack-v1	2026-10-05 09:18:15+07	2026-10-05 09:24:15+07	2026-10-05 09:18:15+07	export	\N	48	4.00	completed
224	PX0111	cam-01	\N	\N	4	0.8677	yolov8s-bytetrack-v1	2026-10-05 09:29:15+07	2026-10-05 09:35:15+07	2026-10-05 09:29:15+07	export	\N	10	4.00	completed
225	PX0112	cam-01	\N	\N	4	0.8224	yolov8s-bytetrack-v1	2026-10-05 09:40:56+07	2026-10-05 09:46:56+07	2026-10-05 09:40:56+07	export	\N	11	4.00	completed
226	PX0113	cam-01	\N	\N	8	0.8830	yolov8s-bytetrack-v1	2026-10-05 14:12:44+07	2026-10-05 14:15:44+07	2026-10-05 14:12:44+07	export	\N	45	8.00	completed
227	PX0114	cam-01	\N	\N	4	0.8585	yolov8s-bytetrack-v1	2026-10-05 14:16:04+07	2026-10-05 14:19:04+07	2026-10-05 14:16:04+07	export	\N	35	4.00	completed
228	PX0115	cam-01	\N	\N	5	0.8317	yolov8s-bytetrack-v1	2026-10-05 14:23:13+07	2026-10-05 14:29:13+07	2026-10-05 14:23:13+07	export	\N	33	5.00	completed
229	PX0116	cam-01	\N	\N	4	0.9460	yolov8s-bytetrack-v1	2026-10-05 14:25:13+07	2026-10-05 14:31:13+07	2026-10-05 14:25:13+07	export	\N	28	4.00	completed
230	PX0117	cam-01	\N	\N	4	0.9106	yolov8s-bytetrack-v1	2026-10-05 16:26:52+07	2026-10-05 16:29:52+07	2026-10-05 16:26:52+07	export	\N	29	4.00	completed
231	DEM0114	cam-02	35	\N	30	0.8367	yolov8s-bytetrack-v1	2026-10-06 08:38:36+07	2026-10-06 08:40:33+07	2026-10-06 08:38:36+07	import	103	9	30.00	completed
232	DEM0115	cam-01	35	\N	60	0.8565	yolov8s-bytetrack-v1	2026-10-06 08:42:33+07	2026-10-06 08:44:17+07	2026-10-06 08:42:33+07	import	104	8	60.00	completed
233	DEM0116	cam-01	36	\N	20	0.9134	yolov8s-bytetrack-v1	2026-10-06 10:13:40+07	2026-10-06 10:15:37+07	2026-10-06 10:13:40+07	import	105	39	20.00	completed
234	PX0118	cam-01	\N	\N	4	0.9365	yolov8s-bytetrack-v1	2026-10-06 10:14:02+07	2026-10-06 10:19:02+07	2026-10-06 10:14:02+07	export	\N	25	4.00	completed
235	DEM0117	cam-01	36	\N	12	0.8618	yolov8s-bytetrack-v1	2026-10-06 10:18:37+07	2026-10-06 10:21:40+07	2026-10-06 10:18:37+07	import	106	44	12.00	completed
236	PX0119	cam-01	\N	\N	4	0.8811	yolov8s-bytetrack-v1	2026-10-06 15:18:18+07	2026-10-06 15:20:18+07	2026-10-06 15:18:18+07	export	\N	5	4.00	completed
237	PX0120	cam-01	\N	\N	4	0.8447	yolov8s-bytetrack-v1	2026-10-07 08:44:15+07	2026-10-07 08:50:15+07	2026-10-07 08:44:15+07	export	\N	41	4.00	completed
238	DEM0118	cam-01	37	\N	10	0.8885	yolov8s-bytetrack-v1	2026-10-07 08:50:09+07	2026-10-07 08:53:11+07	2026-10-07 08:50:09+07	import	107	52	10.00	completed
239	DEM0119	cam-01	37	\N	8	0.8868	yolov8s-bytetrack-v1	2026-10-07 08:58:11+07	2026-10-07 09:00:48+07	2026-10-07 08:58:11+07	import	108	56	8.00	completed
240	DEM0120	cam-01	38	\N	22	0.9460	yolov8s-bytetrack-v1	2026-10-07 09:38:49+07	2026-10-07 09:41:31+07	2026-10-07 09:38:49+07	import	109	15	22.00	completed
241	DEM0121	cam-02	38	\N	22	0.8672	yolov8s-bytetrack-v1	2026-10-07 09:45:31+07	2026-10-07 09:47:31+07	2026-10-07 09:45:31+07	import	110	23	22.00	completed
242	DEM0122	cam-01	38	\N	20	0.8851	yolov8s-bytetrack-v1	2026-10-07 09:53:31+07	2026-10-07 09:56:32+07	2026-10-07 09:53:31+07	import	111	18	20.00	completed
243	DEM0123	cam-01	38	\N	18	0.8801	yolov8s-bytetrack-v1	2026-10-07 10:01:32+07	2026-10-07 10:03:18+07	2026-10-07 10:01:32+07	import	112	25	18.00	completed
244	DEM0124	cam-01	38	\N	12	0.8337	yolov8s-bytetrack-v1	2026-10-07 10:09:18+07	2026-10-07 10:10:57+07	2026-10-07 10:09:18+07	import	113	14	12.00	completed
245	DEM0125	cam-01	38	\N	10	0.9402	yolov8s-bytetrack-v1	2026-10-07 10:15:57+07	2026-10-07 10:18:41+07	2026-10-07 10:15:57+07	import	114	17	10.00	completed
246	DEM0126	cam-01	38	\N	10	0.9380	yolov8s-bytetrack-v1	2026-10-07 10:22:41+07	2026-10-07 10:24:16+07	2026-10-07 10:22:41+07	import	115	20	10.00	completed
247	DEM0127	cam-01	38	\N	10	0.8498	yolov8s-bytetrack-v1	2026-10-07 10:30:16+07	2026-10-07 10:33:39+07	2026-10-07 10:30:16+07	import	116	21	10.00	completed
248	DEM0128	cam-01	38	\N	8	0.8618	yolov8s-bytetrack-v1	2026-10-07 10:37:39+07	2026-10-07 10:40:52+07	2026-10-07 10:37:39+07	import	117	19	8.00	completed
249	PX0121	cam-02	\N	\N	4	0.9080	yolov8s-bytetrack-v1	2026-10-07 10:39:28+07	2026-10-07 10:42:28+07	2026-10-07 10:39:28+07	export	\N	35	4.00	completed
250	PX0122	cam-02	\N	\N	4	0.8534	yolov8s-bytetrack-v1	2026-10-07 13:58:28+07	2026-10-07 14:02:28+07	2026-10-07 13:58:28+07	export	\N	16	4.00	completed
251	DEM0129	cam-01	39	\N	16	0.9417	yolov8s-bytetrack-v1	2026-10-08 08:00:43+07	2026-10-08 08:04:06+07	2026-10-08 08:00:43+07	import	118	3	16.00	completed
253	PX0123	cam-01	\N	\N	5	0.9088	yolov8s-bytetrack-v1	2026-10-08 08:49:55+07	2026-10-08 08:55:55+07	2026-10-08 08:49:55+07	export	\N	39	5.00	completed
254	PX0124	cam-01	\N	\N	6	0.9008	yolov8s-bytetrack-v1	2026-10-08 08:57:55+07	2026-10-08 09:01:55+07	2026-10-08 08:57:55+07	export	\N	5	6.00	completed
255	DEM0131	cam-01	40	\N	70	0.8869	yolov8s-bytetrack-v1	2026-10-08 09:10:55+07	2026-10-08 09:14:08+07	2026-10-08 09:10:55+07	import	120	26	70.00	completed
252	DEM0130	cam-01	39	\N	23	0.8536	yolov8s-bytetrack-v1	2026-10-08 08:10:06+07	2026-10-08 08:12:29+07	2026-10-08 08:10:06+07	import	119	2	25.00	resolved_override
257	DEM0133	cam-01	40	\N	18	0.9315	yolov8s-bytetrack-v1	2026-10-08 09:25:21+07	2026-10-08 09:29:07+07	2026-10-08 09:25:21+07	import	122	29	20.00	superseded
258	DEM0134	cam-01	40	\N	20	0.8745	yolov8s-bytetrack-v1	2026-10-08 09:31:07+07	2026-10-08 09:33:07+07	2026-10-08 09:31:07+07	import	122	29	20.00	completed
259	DEM0135	cam-01	40	\N	8	0.8467	yolov8s-bytetrack-v1	2026-10-08 09:35:07+07	2026-10-08 09:38:11+07	2026-10-08 09:35:07+07	import	123	37	8.00	completed
256	DEM0132	cam-01	40	\N	32	0.8862	yolov8s-bytetrack-v1	2026-10-08 09:18:08+07	2026-10-08 09:20:21+07	2026-10-08 09:18:08+07	import	121	28	35.00	resolved_override
260	PX0125	cam-01	\N	\N	9	0.8698	yolov8s-bytetrack-v1	2026-10-08 11:34:41+07	2026-10-08 11:37:41+07	2026-10-08 11:34:41+07	export	\N	26	9.00	completed
261	PX0126	cam-02	\N	\N	5	0.9388	yolov8s-bytetrack-v1	2026-10-08 11:40:41+07	2026-10-08 11:44:41+07	2026-10-08 11:40:41+07	export	\N	10	5.00	completed
262	PX0127	cam-01	\N	\N	4	0.8316	yolov8s-bytetrack-v1	2026-10-08 11:46:41+07	2026-10-08 11:48:41+07	2026-10-08 11:46:41+07	export	\N	51	4.00	completed
263	PX0128	cam-01	\N	\N	4	0.9050	yolov8s-bytetrack-v1	2026-10-08 14:25:31+07	2026-10-08 14:28:31+07	2026-10-08 14:25:31+07	export	\N	27	4.00	completed
264	PX0129	cam-01	\N	\N	4	0.9127	yolov8s-bytetrack-v1	2026-10-08 15:21:15+07	2026-10-08 15:27:15+07	2026-10-08 15:21:15+07	export	\N	51	4.00	completed
265	PX0130	cam-01	\N	\N	7	0.9410	yolov8s-bytetrack-v1	2026-10-08 15:32:15+07	2026-10-08 15:37:15+07	2026-10-08 15:32:15+07	export	\N	34	7.00	completed
266	PX0131	cam-01	\N	\N	5	0.8259	yolov8s-bytetrack-v1	2026-10-09 09:30:43+07	2026-10-09 09:35:43+07	2026-10-09 09:30:43+07	export	\N	60	5.00	completed
267	PX0132	cam-01	\N	\N	4	0.8897	yolov8s-bytetrack-v1	2026-10-09 09:35:43+07	2026-10-09 09:38:43+07	2026-10-09 09:35:43+07	export	\N	24	4.00	completed
269	DEM0137	cam-01	42	\N	14	0.8709	yolov8s-bytetrack-v1	2026-10-09 10:03:40+07	2026-10-09 10:05:11+07	2026-10-09 10:03:40+07	import	125	51	14.00	completed
270	DEM0138	cam-02	42	\N	25	0.8342	yolov8s-bytetrack-v1	2026-10-09 10:07:11+07	2026-10-09 10:11:01+07	2026-10-09 10:07:11+07	import	126	60	25.00	completed
271	DEM0139	cam-01	42	\N	10	0.8594	yolov8s-bytetrack-v1	2026-10-09 10:15:01+07	2026-10-09 10:18:47+07	2026-10-09 10:15:01+07	import	127	61	10.00	completed
272	DEM0140	cam-01	42	\N	8	0.9209	yolov8s-bytetrack-v1	2026-10-09 10:22:47+07	2026-10-09 10:25:43+07	2026-10-09 10:22:47+07	import	128	54	8.00	completed
273	PX0133	cam-01	\N	\N	9	0.8559	yolov8s-bytetrack-v1	2026-10-09 10:22:33+07	2026-10-09 10:27:33+07	2026-10-09 10:22:33+07	export	\N	26	9.00	completed
274	PX0134	cam-01	\N	\N	5	0.9246	yolov8s-bytetrack-v1	2026-10-09 10:34:33+07	2026-10-09 10:37:33+07	2026-10-09 10:34:33+07	export	\N	22	5.00	completed
275	PX0135	cam-01	\N	\N	7	0.8389	yolov8s-bytetrack-v1	2026-10-09 10:38:58+07	2026-10-09 10:43:58+07	2026-10-09 10:38:58+07	export	\N	5	7.00	completed
268	DEM0136	cam-01	41	\N	38	0.8939	yolov8s-bytetrack-v1	2026-10-09 09:55:49+07	2026-10-09 09:58:08+07	2026-10-09 09:55:49+07	import	124	10	40.00	resolved_override
276	PX0136	cam-01	\N	\N	6	0.8888	yolov8s-bytetrack-v1	2026-10-09 11:29:20+07	2026-10-09 11:34:20+07	2026-10-09 11:29:20+07	export	\N	60	6.00	completed
277	PX0137	cam-01	\N	\N	4	0.8992	yolov8s-bytetrack-v1	2026-10-09 14:43:00+07	2026-10-09 14:48:00+07	2026-10-09 14:43:00+07	export	\N	26	4.00	completed
278	PX0138	cam-01	\N	\N	8	0.9024	yolov8s-bytetrack-v1	2026-10-09 14:48:00+07	2026-10-09 14:53:00+07	2026-10-09 14:48:00+07	export	\N	5	8.00	completed
279	DEM0141	cam-02	43	\N	18	0.9200	yolov8s-bytetrack-v1	2026-10-10 08:40:01+07	2026-10-10 08:42:21+07	2026-10-10 08:40:01+07	import	129	45	18.00	completed
280	PX0139	cam-01	\N	\N	6	0.8261	yolov8s-bytetrack-v1	2026-10-10 08:41:19+07	2026-10-10 08:43:19+07	2026-10-10 08:41:19+07	export	\N	5	6.00	completed
281	DEM0142	cam-02	43	\N	10	0.9203	yolov8s-bytetrack-v1	2026-10-10 08:45:21+07	2026-10-10 08:47:41+07	2026-10-10 08:45:21+07	import	130	47	10.00	completed
282	PX0140	cam-01	\N	\N	8	0.9431	yolov8s-bytetrack-v1	2026-10-10 08:50:25+07	2026-10-10 08:53:25+07	2026-10-10 08:50:25+07	export	\N	9	8.00	completed
283	DEM0143	cam-02	43	\N	15	0.9173	yolov8s-bytetrack-v1	2026-10-10 08:52:41+07	2026-10-10 08:55:22+07	2026-10-10 08:52:41+07	import	131	39	15.00	completed
284	PX0141	cam-01	\N	\N	4	0.9130	yolov8s-bytetrack-v1	2026-10-10 09:46:44+07	2026-10-10 09:50:44+07	2026-10-10 09:46:44+07	export	\N	30	4.00	completed
285	PX0142	cam-01	\N	\N	6	0.9159	yolov8s-bytetrack-v1	2026-10-10 10:13:00+07	2026-10-10 10:17:00+07	2026-10-10 10:13:00+07	export	\N	28	6.00	completed
286	PX0143	cam-01	\N	\N	9	0.8230	yolov8s-bytetrack-v1	2026-10-10 13:43:32+07	2026-10-10 13:46:32+07	2026-10-10 13:43:32+07	export	\N	26	9.00	completed
287	PX0144	cam-01	\N	\N	5	0.9212	yolov8s-bytetrack-v1	2026-10-12 08:41:56+07	2026-10-12 08:47:56+07	2026-10-12 08:41:56+07	export	\N	28	5.00	completed
288	PX0145	cam-01	\N	\N	6	0.9191	yolov8s-bytetrack-v1	2026-10-12 08:47:02+07	2026-10-12 08:50:02+07	2026-10-12 08:47:02+07	export	\N	10	6.00	completed
289	PX0146	cam-01	\N	\N	6	0.9001	yolov8s-bytetrack-v1	2026-10-12 08:58:56+07	2026-10-12 09:00:56+07	2026-10-12 08:58:56+07	export	\N	8	6.00	completed
290	PX0147	cam-02	\N	\N	5	0.8670	yolov8s-bytetrack-v1	2026-10-12 08:58:02+07	2026-10-12 09:01:02+07	2026-10-12 08:58:02+07	export	\N	26	5.00	completed
291	PX0148	cam-01	\N	\N	5	0.9035	yolov8s-bytetrack-v1	2026-10-12 09:51:59+07	2026-10-12 09:55:59+07	2026-10-12 09:51:59+07	export	\N	52	5.00	completed
292	PX0149	cam-01	\N	\N	11	0.8492	yolov8s-bytetrack-v1	2026-10-12 09:57:59+07	2026-10-12 10:00:59+07	2026-10-12 09:57:59+07	export	\N	29	11.00	completed
293	PX0150	cam-01	\N	\N	13	0.9276	yolov8s-bytetrack-v1	2026-10-12 10:02:52+07	2026-10-12 10:08:52+07	2026-10-12 10:02:52+07	export	\N	26	13.00	completed
294	DEM0144	cam-02	44	\N	14	0.8996	yolov8s-bytetrack-v1	2026-10-12 10:13:39+07	2026-10-12 10:17:24+07	2026-10-12 10:13:39+07	import	132	34	14.00	completed
295	DEM0145	cam-01	44	\N	25	0.8570	yolov8s-bytetrack-v1	2026-10-12 10:19:24+07	2026-10-12 10:22:50+07	2026-10-12 10:19:24+07	import	133	27	25.00	completed
296	PX0151	cam-01	\N	\N	10	0.9220	yolov8s-bytetrack-v1	2026-10-12 10:49:22+07	2026-10-12 10:54:22+07	2026-10-12 10:49:22+07	export	\N	8	10.00	completed
297	PX0152	cam-01	\N	\N	4	0.8523	yolov8s-bytetrack-v1	2026-10-12 13:43:24+07	2026-10-12 13:45:24+07	2026-10-12 13:43:24+07	export	\N	22	4.00	completed
298	PX0153	cam-01	\N	\N	5	0.8679	yolov8s-bytetrack-v1	2026-10-12 13:49:15+07	2026-10-12 13:51:15+07	2026-10-12 13:49:15+07	export	\N	6	5.00	completed
299	PX0154	cam-02	\N	\N	4	0.9459	yolov8s-bytetrack-v1	2026-10-12 14:36:35+07	2026-10-12 14:40:35+07	2026-10-12 14:36:35+07	export	\N	8	4.00	completed
300	PX0155	cam-01	\N	\N	6	0.9300	yolov8s-bytetrack-v1	2026-10-12 14:40:43+07	2026-10-12 14:43:43+07	2026-10-12 14:40:43+07	export	\N	35	6.00	completed
301	PX0156	cam-01	\N	\N	4	0.8657	yolov8s-bytetrack-v1	2026-10-12 16:11:34+07	2026-10-12 16:17:34+07	2026-10-12 16:11:34+07	export	\N	41	4.00	completed
302	DEM0146	cam-01	45	\N	15	0.9495	yolov8s-bytetrack-v1	2026-10-13 07:52:01+07	2026-10-13 07:54:11+07	2026-10-13 07:52:01+07	import	134	42	15.00	completed
303	DEM0147	cam-01	45	\N	20	0.9336	yolov8s-bytetrack-v1	2026-10-13 07:57:11+07	2026-10-13 07:59:09+07	2026-10-13 07:57:11+07	import	135	41	20.00	completed
304	DEM0148	cam-01	45	\N	20	0.8985	yolov8s-bytetrack-v1	2026-10-13 08:02:09+07	2026-10-13 08:05:55+07	2026-10-13 08:02:09+07	import	136	48	20.00	completed
305	PX0157	cam-01	\N	\N	5	0.9153	yolov8s-bytetrack-v1	2026-10-13 08:54:17+07	2026-10-13 09:00:17+07	2026-10-13 08:54:17+07	export	\N	48	5.00	completed
307	PX0158	cam-01	\N	\N	3	0.9310	yolov8s-bytetrack-v1	2026-10-13 09:06:17+07	2026-10-13 09:08:17+07	2026-10-13 09:06:17+07	export	\N	12	3.00	completed
308	DEM0150	cam-01	46	\N	70	0.9077	yolov8s-bytetrack-v1	2026-10-13 09:08:22+07	2026-10-13 09:11:10+07	2026-10-13 09:08:22+07	import	138	5	70.00	completed
306	DEM0149	cam-02	46	\N	34	0.9413	yolov8s-bytetrack-v1	2026-10-13 09:00:54+07	2026-10-13 09:04:22+07	2026-10-13 09:00:54+07	import	137	12	35.00	superseded
309	DEM0151	cam-01	46	\N	35	0.8240	yolov8s-bytetrack-v1	2026-10-13 09:06:22+07	2026-10-13 09:15:22+07	2026-10-13 09:06:22+07	import	137	12	35.00	completed
310	DEM0152	cam-01	46	\N	20	0.9213	yolov8s-bytetrack-v1	2026-10-13 09:16:10+07	2026-10-13 09:18:38+07	2026-10-13 09:16:10+07	import	139	7	20.00	completed
311	DEM0153	cam-01	46	\N	11	0.8836	yolov8s-bytetrack-v1	2026-10-13 09:22:38+07	2026-10-13 09:25:13+07	2026-10-13 09:22:38+07	import	140	13	12.00	superseded
312	DEM0154	cam-01	46	\N	12	0.8694	yolov8s-bytetrack-v1	2026-10-13 09:27:13+07	2026-10-13 09:30:13+07	2026-10-13 09:27:13+07	import	140	13	12.00	completed
313	PX0159	cam-01	\N	\N	4	0.8510	yolov8s-bytetrack-v1	2026-10-13 14:22:29+07	2026-10-13 14:28:29+07	2026-10-13 14:22:29+07	export	\N	42	4.00	completed
314	PX0160	cam-01	\N	\N	4	0.8786	yolov8s-bytetrack-v1	2026-10-13 14:27:29+07	2026-10-13 14:32:29+07	2026-10-13 14:27:29+07	export	\N	10	4.00	completed
315	PX0161	cam-01	\N	\N	6	0.8353	yolov8s-bytetrack-v1	2026-10-13 14:44:30+07	2026-10-13 14:49:30+07	2026-10-13 14:44:30+07	export	\N	8	6.00	completed
316	PX0162	cam-01	\N	\N	4	0.9420	yolov8s-bytetrack-v1	2026-10-13 16:31:24+07	2026-10-13 16:34:24+07	2026-10-13 16:31:24+07	export	\N	48	4.00	completed
317	DEM0155	cam-01	47	\N	6	0.9407	yolov8s-bytetrack-v1	2026-10-14 08:25:39+07	2026-10-14 08:27:48+07	2026-10-14 08:25:39+07	import	141	24	6.00	completed
318	DEM0156	cam-01	47	\N	18	0.9438	yolov8s-bytetrack-v1	2026-10-14 08:30:48+07	2026-10-14 08:32:56+07	2026-10-14 08:30:48+07	import	142	16	18.00	completed
319	DEM0157	cam-01	47	\N	30	0.8752	yolov8s-bytetrack-v1	2026-10-14 08:35:56+07	2026-10-14 08:38:16+07	2026-10-14 08:35:56+07	import	143	22	30.00	completed
320	DEM0158	cam-01	48	\N	10	0.9006	yolov8s-bytetrack-v1	2026-10-14 08:38:19+07	2026-10-14 08:41:52+07	2026-10-14 08:38:19+07	import	144	52	10.00	completed
321	DEM0159	cam-02	48	\N	14	0.9016	yolov8s-bytetrack-v1	2026-10-14 08:44:52+07	2026-10-14 08:48:32+07	2026-10-14 08:44:52+07	import	145	53	14.00	completed
322	DEM0160	cam-01	48	\N	8	0.9377	yolov8s-bytetrack-v1	2026-10-14 08:50:32+07	2026-10-14 08:52:10+07	2026-10-14 08:50:32+07	import	146	55	8.00	completed
323	PX0163	cam-01	\N	\N	4	0.8647	yolov8s-bytetrack-v1	2026-10-14 08:53:25+07	2026-10-14 08:59:25+07	2026-10-14 08:53:25+07	export	\N	10	4.00	completed
324	DEM0161	cam-01	48	\N	8	0.8505	yolov8s-bytetrack-v1	2026-10-14 08:58:10+07	2026-10-14 08:59:47+07	2026-10-14 08:58:10+07	import	147	57	8.00	completed
325	DEM0162	cam-01	48	\N	8	0.9168	yolov8s-bytetrack-v1	2026-10-14 09:04:47+07	2026-10-14 09:06:51+07	2026-10-14 09:04:47+07	import	148	58	8.00	completed
326	PX0164	cam-01	\N	\N	5	0.8365	yolov8s-bytetrack-v1	2026-10-14 10:46:25+07	2026-10-14 10:50:25+07	2026-10-14 10:46:25+07	export	\N	7	5.00	completed
327	PX0165	cam-01	\N	\N	4	0.8212	yolov8s-bytetrack-v1	2026-10-14 13:29:26+07	2026-10-14 13:34:26+07	2026-10-14 13:29:26+07	export	\N	35	4.00	completed
328	PX0166	cam-02	\N	\N	4	0.9074	yolov8s-bytetrack-v1	2026-10-14 13:33:26+07	2026-10-14 13:39:26+07	2026-10-14 13:33:26+07	export	\N	7	4.00	completed
329	PX0167	cam-01	\N	\N	6	0.8837	yolov8s-bytetrack-v1	2026-10-14 14:02:09+07	2026-10-14 14:05:09+07	2026-10-14 14:02:09+07	export	\N	45	6.00	completed
330	PX0168	cam-01	\N	\N	5	0.8359	yolov8s-bytetrack-v1	2026-10-14 14:20:09+07	2026-10-14 14:24:09+07	2026-10-14 14:20:09+07	export	\N	56	5.00	completed
331	PX0169	cam-01	\N	\N	4	0.9155	yolov8s-bytetrack-v1	2026-10-14 14:35:00+07	2026-10-14 14:41:00+07	2026-10-14 14:35:00+07	export	\N	26	4.00	completed
332	PX0170	cam-01	\N	\N	4	0.9261	yolov8s-bytetrack-v1	2026-10-14 15:27:58+07	2026-10-14 15:30:58+07	2026-10-14 15:27:58+07	export	\N	36	4.00	completed
333	PX0171	cam-01	\N	\N	4	0.8371	yolov8s-bytetrack-v1	2026-10-14 15:32:58+07	2026-10-14 15:35:58+07	2026-10-14 15:32:58+07	export	\N	10	4.00	completed
334	DEM0163	cam-01	49	\N	18	0.8296	yolov8s-bytetrack-v1	2026-10-15 08:05:13+07	2026-10-15 08:08:43+07	2026-10-15 08:05:13+07	import	149	33	18.00	completed
335	DEM0164	cam-02	49	\N	30	0.8644	yolov8s-bytetrack-v1	2026-10-15 08:13:43+07	2026-10-15 08:16:16+07	2026-10-15 08:13:43+07	import	150	36	30.00	completed
336	DEM0165	cam-01	49	\N	40	0.9189	yolov8s-bytetrack-v1	2026-10-15 08:20:16+07	2026-10-15 08:23:44+07	2026-10-15 08:20:16+07	import	151	28	40.00	completed
337	DEM0166	cam-01	49	\N	70	0.8702	yolov8s-bytetrack-v1	2026-10-15 08:28:44+07	2026-10-15 08:32:03+07	2026-10-15 08:28:44+07	import	152	26	70.00	completed
338	DEM0167	cam-01	49	\N	30	0.9029	yolov8s-bytetrack-v1	2026-10-15 08:34:03+07	2026-10-15 08:36:24+07	2026-10-15 08:34:03+07	import	153	35	30.00	completed
339	DEM0168	cam-01	49	\N	14	0.8683	yolov8s-bytetrack-v1	2026-10-15 08:39:24+07	2026-10-15 08:41:44+07	2026-10-15 08:39:24+07	import	154	31	14.00	completed
340	DEM0169	cam-01	49	\N	20	0.8407	yolov8s-bytetrack-v1	2026-10-15 08:46:44+07	2026-10-15 08:48:25+07	2026-10-15 08:46:44+07	import	155	30	20.00	completed
341	DEM0170	cam-01	49	\N	20	0.8581	yolov8s-bytetrack-v1	2026-10-15 08:53:25+07	2026-10-15 08:57:19+07	2026-10-15 08:53:25+07	import	156	29	20.00	completed
342	DEM0171	cam-01	50	\N	15	0.8206	yolov8s-bytetrack-v1	2026-10-15 09:28:20+07	2026-10-15 09:30:56+07	2026-10-15 09:28:20+07	import	157	4	15.00	completed
343	PX0172	cam-01	\N	\N	8	0.8323	yolov8s-bytetrack-v1	2026-10-15 09:28:00+07	2026-10-15 09:33:00+07	2026-10-15 09:28:00+07	export	\N	59	8.00	completed
344	PX0173	cam-01	\N	\N	8	0.9061	yolov8s-bytetrack-v1	2026-10-15 10:19:16+07	2026-10-15 10:21:16+07	2026-10-15 10:19:16+07	export	\N	5	8.00	completed
345	PX0174	cam-01	\N	\N	5	0.9046	yolov8s-bytetrack-v1	2026-10-15 11:01:42+07	2026-10-15 11:07:42+07	2026-10-15 11:01:42+07	export	\N	14	5.00	completed
346	PX0175	cam-01	\N	\N	4	0.8535	yolov8s-bytetrack-v1	2026-10-15 11:18:42+07	2026-10-15 11:21:42+07	2026-10-15 11:18:42+07	export	\N	35	4.00	completed
347	PX0176	cam-01	\N	\N	2	0.9043	yolov8s-bytetrack-v1	2026-10-15 14:39:46+07	2026-10-15 14:44:46+07	2026-10-15 14:39:46+07	export	\N	5	4.00	resolved_override
348	PX0177	cam-01	\N	\N	4	0.8626	yolov8s-bytetrack-v1	2026-10-15 15:46:09+07	2026-10-15 15:49:09+07	2026-10-15 15:46:09+07	export	\N	9	4.00	completed
349	PX0178	cam-01	\N	\N	4	0.9009	yolov8s-bytetrack-v1	2026-10-16 09:09:49+07	2026-10-16 09:13:49+07	2026-10-16 09:09:49+07	export	\N	21	4.00	completed
350	DEM0172	cam-01	52	\N	30	0.9267	yolov8s-bytetrack-v1	2026-10-16 09:50:11+07	2026-10-16 09:52:25+07	2026-10-16 09:50:11+07	import	161	9	30.00	completed
351	DEM0173	cam-01	51	\N	18	0.8668	yolov8s-bytetrack-v1	2026-10-16 09:54:07+07	2026-10-16 09:56:14+07	2026-10-16 09:54:07+07	import	158	59	18.00	completed
352	DEM0174	cam-01	52	\N	16	0.8638	yolov8s-bytetrack-v1	2026-10-16 09:57:25+07	2026-10-16 10:01:00+07	2026-10-16 09:57:25+07	import	162	13	16.00	completed
353	DEM0175	cam-01	51	\N	8	0.8217	yolov8s-bytetrack-v1	2026-10-16 10:00:14+07	2026-10-16 10:02:12+07	2026-10-16 10:00:14+07	import	159	51	8.00	completed
354	DEM0176	cam-02	52	\N	60	0.8379	yolov8s-bytetrack-v1	2026-10-16 10:07:00+07	2026-10-16 10:10:34+07	2026-10-16 10:07:00+07	import	163	8	60.00	completed
355	DEM0177	cam-01	51	\N	8	0.8301	yolov8s-bytetrack-v1	2026-10-16 10:08:12+07	2026-10-16 10:10:38+07	2026-10-16 10:08:12+07	import	160	56	8.00	completed
356	PX0179	cam-01	\N	\N	4	0.8281	yolov8s-bytetrack-v1	2026-10-16 10:06:55+07	2026-10-16 10:11:55+07	2026-10-16 10:06:55+07	export	\N	6	4.00	completed
357	PX0180	cam-01	\N	\N	8	0.9337	yolov8s-bytetrack-v1	2026-10-16 10:16:55+07	2026-10-16 10:19:55+07	2026-10-16 10:16:55+07	export	\N	61	8.00	completed
358	PX0181	cam-02	\N	\N	4	0.8210	yolov8s-bytetrack-v1	2026-10-16 11:06:39+07	2026-10-16 11:12:39+07	2026-10-16 11:06:39+07	export	\N	2	4.00	completed
359	PX0182	cam-01	\N	\N	5	0.8459	yolov8s-bytetrack-v1	2026-10-16 11:11:27+07	2026-10-16 11:15:27+07	2026-10-16 11:11:27+07	export	\N	44	5.00	completed
360	PX0183	cam-01	\N	\N	10	0.9117	yolov8s-bytetrack-v1	2026-10-16 13:38:41+07	2026-10-16 13:43:41+07	2026-10-16 13:38:41+07	export	\N	6	10.00	completed
361	PX0184	cam-01	\N	\N	6	0.8334	yolov8s-bytetrack-v1	2026-10-16 13:42:41+07	2026-10-16 13:47:41+07	2026-10-16 13:42:41+07	export	\N	30	6.00	completed
362	DEM0178	cam-01	53	\N	18	0.9082	yolov8s-bytetrack-v1	2026-10-17 08:42:01+07	2026-10-17 08:46:01+07	2026-10-17 08:42:01+07	import	164	46	18.00	completed
363	DEM0179	cam-01	53	\N	14	0.8951	yolov8s-bytetrack-v1	2026-10-17 08:48:01+07	2026-10-17 08:50:55+07	2026-10-17 08:48:01+07	import	165	43	14.00	completed
364	DEM0180	cam-02	53	\N	14	0.8905	yolov8s-bytetrack-v1	2026-10-17 08:52:55+07	2026-10-17 08:56:03+07	2026-10-17 08:52:55+07	import	166	44	14.00	completed
365	DEM0181	cam-02	53	\N	16	0.8918	yolov8s-bytetrack-v1	2026-10-17 09:00:03+07	2026-10-17 09:02:16+07	2026-10-17 09:00:03+07	import	167	45	16.00	completed
366	DEM0182	cam-01	53	\N	20	0.8261	yolov8s-bytetrack-v1	2026-10-17 09:05:16+07	2026-10-17 09:06:56+07	2026-10-17 09:05:16+07	import	168	38	20.00	completed
367	DEM0183	cam-01	53	\N	12	0.8451	yolov8s-bytetrack-v1	2026-10-17 09:11:56+07	2026-10-17 09:13:38+07	2026-10-17 09:11:56+07	import	169	40	12.00	completed
368	DEM0184	cam-01	53	\N	15	0.8910	yolov8s-bytetrack-v1	2026-10-17 09:18:38+07	2026-10-17 09:20:29+07	2026-10-17 09:18:38+07	import	170	39	15.00	completed
369	PX0185	cam-01	\N	\N	4	0.8925	yolov8s-bytetrack-v1	2026-10-17 11:08:49+07	2026-10-17 11:11:49+07	2026-10-17 11:08:49+07	export	\N	11	4.00	completed
370	PX0186	cam-01	\N	\N	5	0.8391	yolov8s-bytetrack-v1	2026-10-17 11:36:15+07	2026-10-17 11:41:15+07	2026-10-17 11:36:15+07	export	\N	26	5.00	completed
371	PX0187	cam-01	\N	\N	4	0.8730	yolov8s-bytetrack-v1	2026-10-19 08:59:11+07	2026-10-19 09:01:11+07	2026-10-19 08:59:11+07	export	\N	46	4.00	completed
372	PX0188	cam-01	\N	\N	10	0.8251	yolov8s-bytetrack-v1	2026-10-19 09:01:11+07	2026-10-19 09:05:11+07	2026-10-19 09:01:11+07	export	\N	28	10.00	completed
373	PX0189	cam-01	\N	\N	8	0.8298	yolov8s-bytetrack-v1	2026-10-19 09:04:58+07	2026-10-19 09:09:58+07	2026-10-19 09:04:58+07	export	\N	10	8.00	completed
374	DEM0185	cam-01	54	\N	25	0.8725	yolov8s-bytetrack-v1	2026-10-19 09:20:22+07	2026-10-19 09:22:06+07	2026-10-19 09:20:22+07	import	171	2	25.00	completed
375	DEM0186	cam-01	54	\N	14	0.9377	yolov8s-bytetrack-v1	2026-10-19 09:28:06+07	2026-10-19 09:32:04+07	2026-10-19 09:28:06+07	import	172	3	14.00	completed
376	PX0190	cam-01	\N	\N	5	0.8512	yolov8s-bytetrack-v1	2026-10-19 10:05:27+07	2026-10-19 10:09:27+07	2026-10-19 10:05:27+07	export	\N	5	5.00	completed
377	PX0191	cam-02	\N	\N	4	0.9261	yolov8s-bytetrack-v1	2026-10-19 10:11:27+07	2026-10-19 10:15:27+07	2026-10-19 10:11:27+07	export	\N	41	4.00	completed
378	PX0192	cam-01	\N	\N	6	0.8356	yolov8s-bytetrack-v1	2026-10-19 10:34:08+07	2026-10-19 10:38:08+07	2026-10-19 10:34:08+07	export	\N	5	6.00	completed
379	PX0193	cam-02	\N	\N	4	0.9396	yolov8s-bytetrack-v1	2026-10-19 10:48:41+07	2026-10-19 10:54:41+07	2026-10-19 10:48:41+07	export	\N	27	4.00	completed
380	PX0194	cam-02	\N	\N	4	0.8507	yolov8s-bytetrack-v1	2026-10-19 11:31:59+07	2026-10-19 11:37:59+07	2026-10-19 11:31:59+07	export	\N	3	4.00	completed
381	DEM0187	cam-01	55	\N	50	0.9491	yolov8s-bytetrack-v1	2026-10-20 09:09:51+07	2026-10-20 09:12:27+07	2026-10-20 09:09:51+07	import	173	6	50.00	completed
382	DEM0188	cam-01	55	\N	50	0.8837	yolov8s-bytetrack-v1	2026-10-20 09:17:27+07	2026-10-20 09:21:21+07	2026-10-20 09:17:27+07	import	174	10	50.00	completed
383	DEM0189	cam-01	56	\N	15	0.8828	yolov8s-bytetrack-v1	2026-10-20 09:52:21+07	2026-10-20 09:56:10+07	2026-10-20 09:52:21+07	import	175	42	15.00	completed
384	PX0195	cam-01	\N	\N	12	0.9222	yolov8s-bytetrack-v1	2026-10-20 10:04:37+07	2026-10-20 10:06:37+07	2026-10-20 10:04:37+07	export	\N	5	12.00	completed
385	PX0196	cam-01	\N	\N	5	0.8918	yolov8s-bytetrack-v1	2026-10-20 10:21:32+07	2026-10-20 10:25:32+07	2026-10-20 10:21:32+07	export	\N	48	5.00	completed
386	PX0197	cam-01	\N	\N	7	0.8226	yolov8s-bytetrack-v1	2026-10-20 10:39:17+07	2026-10-20 10:42:17+07	2026-10-20 10:39:17+07	export	\N	6	7.00	completed
387	PX0198	cam-01	\N	\N	5	0.9152	yolov8s-bytetrack-v1	2026-10-20 10:46:17+07	2026-10-20 10:49:17+07	2026-10-20 10:46:17+07	export	\N	10	5.00	completed
388	PX0199	cam-01	\N	\N	5	0.8282	yolov8s-bytetrack-v1	2026-10-20 10:54:17+07	2026-10-20 10:59:17+07	2026-10-20 10:54:17+07	export	\N	11	5.00	completed
389	PX0200	cam-01	\N	\N	4	0.8593	yolov8s-bytetrack-v1	2026-10-20 15:36:09+07	2026-10-20 15:39:09+07	2026-10-20 15:36:09+07	export	\N	60	4.00	completed
390	PX0201	cam-01	\N	\N	4	0.9351	yolov8s-bytetrack-v1	2026-10-20 16:17:54+07	2026-10-20 16:20:54+07	2026-10-20 16:17:54+07	export	\N	38	4.00	completed
391	DEM0190	cam-01	57	\N	8	0.8835	yolov8s-bytetrack-v1	2026-10-21 09:02:52+07	2026-10-21 09:06:36+07	2026-10-21 09:02:52+07	import	176	21	8.00	completed
392	DEM0191	cam-02	57	\N	14	0.9382	yolov8s-bytetrack-v1	2026-10-21 09:08:36+07	2026-10-21 09:11:21+07	2026-10-21 09:08:36+07	import	177	17	14.00	completed
393	PX0202	cam-01	\N	\N	3	0.8820	yolov8s-bytetrack-v1	2026-10-21 09:13:47+07	2026-10-21 09:17:47+07	2026-10-21 09:13:47+07	export	\N	20	3.00	completed
395	PX0203	cam-01	\N	\N	4	0.8844	yolov8s-bytetrack-v1	2026-10-21 09:16:01+07	2026-10-21 09:20:01+07	2026-10-21 09:16:01+07	export	\N	22	4.00	completed
394	DEM0192	cam-01	57	\N	15	0.9217	yolov8s-bytetrack-v1	2026-10-21 09:15:21+07	2026-10-21 09:17:56+07	2026-10-21 09:15:21+07	import	178	19	14.00	superseded
396	DEM0193	cam-01	57	\N	14	0.9059	yolov8s-bytetrack-v1	2026-10-21 09:19:56+07	2026-10-21 09:21:56+07	2026-10-21 09:19:56+07	import	178	19	14.00	completed
397	DEM0194	cam-02	57	\N	14	0.8743	yolov8s-bytetrack-v1	2026-10-21 09:20:56+07	2026-10-21 09:22:35+07	2026-10-21 09:20:56+07	import	179	24	14.00	completed
398	DEM0195	cam-02	57	\N	22	0.9126	yolov8s-bytetrack-v1	2026-10-21 09:27:35+07	2026-10-21 09:31:08+07	2026-10-21 09:27:35+07	import	180	25	22.00	completed
399	PX0204	cam-01	\N	\N	5	0.8529	yolov8s-bytetrack-v1	2026-10-21 09:32:48+07	2026-10-21 09:34:48+07	2026-10-21 09:32:48+07	export	\N	58	5.00	completed
400	DEM0196	cam-01	57	\N	18	0.8694	yolov8s-bytetrack-v1	2026-10-21 09:33:08+07	2026-10-21 09:36:02+07	2026-10-21 09:33:08+07	import	181	18	18.00	completed
402	DEM0198	cam-02	58	\N	18	0.9420	yolov8s-bytetrack-v1	2026-10-21 09:41:45+07	2026-10-21 09:43:22+07	2026-10-21 09:41:45+07	import	186	61	18.00	completed
403	DEM0199	cam-01	57	\N	16	0.8764	yolov8s-bytetrack-v1	2026-10-21 09:45:35+07	2026-10-21 09:49:25+07	2026-10-21 09:45:35+07	import	183	15	16.00	completed
404	DEM0200	cam-01	58	\N	12	0.8784	yolov8s-bytetrack-v1	2026-10-21 09:47:22+07	2026-10-21 09:49:53+07	2026-10-21 09:47:22+07	import	187	51	12.00	completed
405	PX0205	cam-01	\N	\N	6	0.8218	yolov8s-bytetrack-v1	2026-10-21 09:47:50+07	2026-10-21 09:50:50+07	2026-10-21 09:47:50+07	export	\N	5	6.00	completed
406	PX0206	cam-01	\N	\N	5	0.8661	yolov8s-bytetrack-v1	2026-10-21 09:48:50+07	2026-10-21 09:53:50+07	2026-10-21 09:48:50+07	export	\N	9	5.00	completed
407	DEM0201	cam-01	57	\N	12	0.9049	yolov8s-bytetrack-v1	2026-10-21 09:51:25+07	2026-10-21 09:54:41+07	2026-10-21 09:51:25+07	import	184	14	12.00	completed
408	DEM0202	cam-02	58	\N	10	0.8848	yolov8s-bytetrack-v1	2026-10-21 09:53:53+07	2026-10-21 09:56:36+07	2026-10-21 09:53:53+07	import	188	49	10.00	completed
409	DEM0203	cam-01	57	\N	12	0.9406	yolov8s-bytetrack-v1	2026-10-21 09:57:41+07	2026-10-21 10:00:35+07	2026-10-21 09:57:41+07	import	185	23	12.00	completed
410	DEM0204	cam-02	58	\N	8	0.9396	yolov8s-bytetrack-v1	2026-10-21 10:02:36+07	2026-10-21 10:05:48+07	2026-10-21 10:02:36+07	import	189	50	8.00	completed
401	DEM0197	cam-01	57	\N	10	0.8786	yolov8s-bytetrack-v1	2026-10-21 09:38:02+07	2026-10-21 09:39:35+07	2026-10-21 09:38:02+07	import	182	20	12.00	resolved_override
411	DEM0205	cam-02	58	\N	8	0.8982	yolov8s-bytetrack-v1	2026-10-21 10:11:48+07	2026-10-21 10:14:01+07	2026-10-21 10:11:48+07	import	190	54	8.00	completed
412	DEM0206	cam-01	58	\N	8	0.9170	yolov8s-bytetrack-v1	2026-10-21 10:18:01+07	2026-10-21 10:21:01+07	2026-10-21 10:18:01+07	import	191	58	8.00	completed
413	PX0207	cam-01	\N	\N	5	0.9209	yolov8s-bytetrack-v1	2026-10-21 10:48:29+07	2026-10-21 10:50:29+07	2026-10-21 10:48:29+07	export	\N	60	5.00	completed
414	DEM0207	cam-01	59	\N	40	0.9374	yolov8s-bytetrack-v1	2026-10-22 08:13:32+07	2026-10-22 08:15:58+07	2026-10-22 08:13:32+07	import	192	1	40.00	completed
415	DEM0208	cam-01	60	\N	16	0.8825	yolov8s-bytetrack-v1	2026-10-22 10:11:01+07	2026-10-22 10:13:22+07	2026-10-22 10:11:01+07	import	193	32	16.00	completed
416	DEM0209	cam-01	60	\N	40	0.8861	yolov8s-bytetrack-v1	2026-10-22 10:16:22+07	2026-10-22 10:19:37+07	2026-10-22 10:16:22+07	import	194	28	40.00	completed
417	PX0208	cam-01	\N	\N	7	0.9167	yolov8s-bytetrack-v1	2026-10-22 10:13:51+07	2026-10-22 10:19:51+07	2026-10-22 10:13:51+07	export	\N	5	7.00	completed
418	PX0209	cam-01	\N	\N	4	0.8255	yolov8s-bytetrack-v1	2026-10-22 10:55:17+07	2026-10-22 10:59:17+07	2026-10-22 10:55:17+07	export	\N	28	4.00	completed
419	PX0210	cam-01	\N	\N	4	0.9127	yolov8s-bytetrack-v1	2026-10-22 11:40:47+07	2026-10-22 11:45:47+07	2026-10-22 11:40:47+07	export	\N	20	4.00	completed
420	PX0211	cam-01	\N	\N	5	0.9356	yolov8s-bytetrack-v1	2026-10-22 13:24:18+07	2026-10-22 13:29:18+07	2026-10-22 13:24:18+07	export	\N	48	5.00	completed
421	DEM0210	cam-01	61	\N	56	0.8469	yolov8s-bytetrack-v1	2026-10-23 08:56:34+07	2026-10-23 08:59:48+07	2026-10-23 08:56:34+07	import	195	5	60.00	superseded
423	DEM0212	cam-01	61	\N	60	0.8346	yolov8s-bytetrack-v1	2026-10-23 09:01:48+07	2026-10-23 09:06:48+07	2026-10-23 09:01:48+07	import	195	5	60.00	completed
422	DEM0211	cam-02	61	\N	22	0.8945	yolov8s-bytetrack-v1	2026-10-23 09:01:48+07	2026-10-23 09:04:31+07	2026-10-23 09:01:48+07	import	196	7	20.00	superseded
424	DEM0213	cam-01	61	\N	20	0.8800	yolov8s-bytetrack-v1	2026-10-23 09:06:31+07	2026-10-23 09:11:31+07	2026-10-23 09:06:31+07	import	196	7	20.00	completed
425	PX0212	cam-02	\N	\N	5	0.8237	yolov8s-bytetrack-v1	2026-10-23 10:01:45+07	2026-10-23 10:06:45+07	2026-10-23 10:01:45+07	export	\N	30	5.00	completed
426	DEM0214	cam-01	62	\N	25	0.8635	yolov8s-bytetrack-v1	2026-10-23 10:28:02+07	2026-10-23 10:30:15+07	2026-10-23 10:28:02+07	import	197	60	25.00	completed
427	PX0213	cam-01	\N	\N	4	0.8456	yolov8s-bytetrack-v1	2026-10-23 10:42:05+07	2026-10-23 10:47:05+07	2026-10-23 10:42:05+07	export	\N	12	4.00	completed
428	DEM0215	cam-01	63	\N	35	0.9465	yolov8s-bytetrack-v1	2026-10-24 08:02:17+07	2026-10-24 08:04:13+07	2026-10-24 08:02:17+07	import	198	48	35.00	completed
430	DEM0217	cam-01	63	\N	8	0.8561	yolov8s-bytetrack-v1	2026-10-24 08:14:45+07	2026-10-24 08:17:32+07	2026-10-24 08:14:45+07	import	200	47	8.00	completed
429	DEM0216	cam-01	63	\N	18	0.8935	yolov8s-bytetrack-v1	2026-10-24 08:09:13+07	2026-10-24 08:10:45+07	2026-10-24 08:09:13+07	import	199	41	20.00	resolved_override
431	PX0214	cam-01	\N	\N	6	0.9352	yolov8s-bytetrack-v1	2026-10-24 09:48:08+07	2026-10-24 09:54:08+07	2026-10-24 09:48:08+07	export	\N	26	6.00	completed
432	PX0215	cam-01	\N	\N	6	0.9206	yolov8s-bytetrack-v1	2026-10-24 11:01:30+07	2026-10-24 11:07:30+07	2026-10-24 11:01:30+07	export	\N	30	6.00	completed
433	DEM0218	cam-01	64	\N	10	0.8490	yolov8s-bytetrack-v1	2026-10-26 08:45:12+07	2026-10-26 08:47:28+07	2026-10-26 08:45:12+07	import	201	34	10.00	completed
434	PX0216	cam-01	\N	\N	10	0.8415	yolov8s-bytetrack-v1	2026-10-26 08:43:36+07	2026-10-26 08:47:36+07	2026-10-26 08:43:36+07	export	\N	10	10.00	completed
435	DEM0219	cam-02	64	\N	30	0.8980	yolov8s-bytetrack-v1	2026-10-26 08:53:28+07	2026-10-26 08:56:02+07	2026-10-26 08:53:28+07	import	202	30	30.00	completed
436	PX0217	cam-01	\N	\N	4	0.9131	yolov8s-bytetrack-v1	2026-10-26 09:56:08+07	2026-10-26 09:58:08+07	2026-10-26 09:56:08+07	export	\N	1	4.00	completed
437	PX0218	cam-01	\N	\N	6	0.8441	yolov8s-bytetrack-v1	2026-10-26 10:49:34+07	2026-10-26 10:53:34+07	2026-10-26 10:49:34+07	export	\N	8	6.00	completed
438	PX0219	cam-01	\N	\N	6	0.9269	yolov8s-bytetrack-v1	2026-10-26 15:17:49+07	2026-10-26 15:22:49+07	2026-10-26 15:17:49+07	export	\N	11	6.00	completed
439	PX0220	cam-01	\N	\N	7	0.8709	yolov8s-bytetrack-v1	2026-10-26 15:34:58+07	2026-10-26 15:40:58+07	2026-10-26 15:34:58+07	export	\N	11	7.00	completed
440	PX0221	cam-01	\N	\N	4	0.8369	yolov8s-bytetrack-v1	2026-10-26 15:41:58+07	2026-10-26 15:45:58+07	2026-10-26 15:41:58+07	export	\N	19	4.00	completed
441	DEM0220	cam-02	65	\N	45	0.8355	yolov8s-bytetrack-v1	2026-10-27 09:12:49+07	2026-10-27 09:15:01+07	2026-10-27 09:12:49+07	import	203	11	45.00	completed
442	DEM0221	cam-02	66	\N	20	0.9337	yolov8s-bytetrack-v1	2026-10-27 09:13:54+07	2026-10-27 09:16:37+07	2026-10-27 09:13:54+07	import	205	40	20.00	completed
443	DEM0222	cam-01	65	\N	25	0.8850	yolov8s-bytetrack-v1	2026-10-27 09:19:01+07	2026-10-27 09:22:12+07	2026-10-27 09:19:01+07	import	204	12	25.00	completed
444	DEM0223	cam-02	66	\N	14	0.8233	yolov8s-bytetrack-v1	2026-10-27 09:21:37+07	2026-10-27 09:25:18+07	2026-10-27 09:21:37+07	import	206	46	14.00	completed
445	DEM0224	cam-01	66	\N	20	0.9193	yolov8s-bytetrack-v1	2026-10-27 09:29:18+07	2026-10-27 09:33:05+07	2026-10-27 09:29:18+07	import	207	38	20.00	completed
446	PX0222	cam-01	\N	\N	6	0.8977	yolov8s-bytetrack-v1	2026-10-27 10:23:30+07	2026-10-27 10:26:30+07	2026-10-27 10:23:30+07	export	\N	10	6.00	completed
447	PX0223	cam-01	\N	\N	4	0.9278	yolov8s-bytetrack-v1	2026-10-27 10:39:36+07	2026-10-27 10:45:36+07	2026-10-27 10:39:36+07	export	\N	26	4.00	completed
448	PX0224	cam-01	\N	\N	5	0.8412	yolov8s-bytetrack-v1	2026-10-27 11:17:35+07	2026-10-27 11:20:35+07	2026-10-27 11:17:35+07	export	\N	10	5.00	completed
449	PX0225	cam-02	\N	\N	7	0.9092	yolov8s-bytetrack-v1	2026-10-27 11:23:35+07	2026-10-27 11:25:35+07	2026-10-27 11:23:35+07	export	\N	5	7.00	completed
450	PX0226	cam-01	\N	\N	4	0.9214	yolov8s-bytetrack-v1	2026-10-27 14:42:42+07	2026-10-27 14:46:42+07	2026-10-27 14:42:42+07	export	\N	4	4.00	completed
451	PX0227	cam-01	\N	\N	4	0.9104	yolov8s-bytetrack-v1	2026-10-27 15:08:38+07	2026-10-27 15:11:38+07	2026-10-27 15:08:38+07	export	\N	6	4.00	completed
452	PX0228	cam-01	\N	\N	5	0.8320	yolov8s-bytetrack-v1	2026-10-27 15:30:18+07	2026-10-27 15:35:18+07	2026-10-27 15:30:18+07	export	\N	22	5.00	completed
453	DEM0225	cam-01	67	\N	8	0.8674	yolov8s-bytetrack-v1	2026-10-28 08:56:46+07	2026-10-28 08:58:52+07	2026-10-28 08:56:46+07	import	208	58	8.00	completed
454	PX0229	cam-01	\N	\N	4	0.8236	yolov8s-bytetrack-v1	2026-10-28 09:20:56+07	2026-10-28 09:24:56+07	2026-10-28 09:20:56+07	export	\N	1	4.00	completed
455	PX0230	cam-01	\N	\N	4	0.8213	yolov8s-bytetrack-v1	2026-10-28 09:26:59+07	2026-10-28 09:28:59+07	2026-10-28 09:26:59+07	export	\N	31	4.00	completed
456	DEM0226	cam-01	68	\N	14	0.8498	yolov8s-bytetrack-v1	2026-10-28 10:00:00+07	2026-10-28 10:02:41+07	2026-10-28 10:00:00+07	import	209	20	14.00	completed
457	DEM0227	cam-01	68	\N	14	0.9294	yolov8s-bytetrack-v1	2026-10-28 10:08:41+07	2026-10-28 10:12:19+07	2026-10-28 10:08:41+07	import	210	21	14.00	completed
458	DEM0228	cam-01	68	\N	25	0.8854	yolov8s-bytetrack-v1	2026-10-28 10:17:19+07	2026-10-28 10:20:40+07	2026-10-28 10:17:19+07	import	211	22	25.00	completed
459	DEM0229	cam-01	68	\N	12	0.8930	yolov8s-bytetrack-v1	2026-10-28 10:25:40+07	2026-10-28 10:28:31+07	2026-10-28 10:25:40+07	import	212	19	12.00	completed
460	DEM0230	cam-01	68	\N	12	0.8384	yolov8s-bytetrack-v1	2026-10-28 10:34:31+07	2026-10-28 10:37:41+07	2026-10-28 10:34:31+07	import	213	16	12.00	completed
461	PX0231	cam-01	\N	\N	4	0.9049	yolov8s-bytetrack-v1	2026-10-28 10:34:40+07	2026-10-28 10:38:40+07	2026-10-28 10:34:40+07	export	\N	51	4.00	completed
462	PX0232	cam-01	\N	\N	4	0.8784	yolov8s-bytetrack-v1	2026-10-28 14:13:45+07	2026-10-28 14:15:45+07	2026-10-28 14:13:45+07	export	\N	8	4.00	completed
463	PX0233	cam-01	\N	\N	4	0.8569	yolov8s-bytetrack-v1	2026-10-28 16:17:25+07	2026-10-28 16:21:25+07	2026-10-28 16:17:25+07	export	\N	12	4.00	completed
464	DEM0231	cam-01	69	\N	20	0.8469	yolov8s-bytetrack-v1	2026-10-29 08:09:38+07	2026-10-29 08:11:09+07	2026-10-29 08:09:38+07	import	214	4	20.00	completed
465	DEM0232	cam-01	70	\N	6	0.9325	yolov8s-bytetrack-v1	2026-10-29 08:12:35+07	2026-10-29 08:14:52+07	2026-10-29 08:12:35+07	import	215	37	6.00	completed
466	DEM0233	cam-01	70	\N	14	0.8927	yolov8s-bytetrack-v1	2026-10-29 08:16:52+07	2026-10-29 08:18:49+07	2026-10-29 08:16:52+07	import	216	33	14.00	completed
467	DEM0234	cam-01	70	\N	20	0.8529	yolov8s-bytetrack-v1	2026-10-29 08:20:49+07	2026-10-29 08:22:43+07	2026-10-29 08:20:49+07	import	217	27	20.00	completed
468	DEM0235	cam-01	70	\N	60	0.9239	yolov8s-bytetrack-v1	2026-10-29 08:26:43+07	2026-10-29 08:28:18+07	2026-10-29 08:26:43+07	import	218	26	60.00	completed
469	PX0234	cam-01	\N	\N	4	0.8249	yolov8s-bytetrack-v1	2026-10-29 08:35:56+07	2026-10-29 08:40:56+07	2026-10-29 08:35:56+07	export	\N	13	4.00	completed
470	PX0235	cam-01	\N	\N	4	0.9215	yolov8s-bytetrack-v1	2026-10-29 13:37:37+07	2026-10-29 13:41:37+07	2026-10-29 13:37:37+07	export	\N	6	4.00	completed
471	PX0236	cam-01	\N	\N	17	0.8547	yolov8s-bytetrack-v1	2026-10-29 14:54:39+07	2026-10-29 14:58:39+07	2026-10-29 14:54:39+07	export	\N	26	17.00	completed
472	PX0237	cam-01	\N	\N	4	0.8297	yolov8s-bytetrack-v1	2026-10-29 16:01:49+07	2026-10-29 16:04:49+07	2026-10-29 16:01:49+07	export	\N	9	4.00	completed
473	DEM0236	cam-01	71	\N	50	0.8831	yolov8s-bytetrack-v1	2026-10-30 08:44:52+07	2026-10-30 08:46:32+07	2026-10-30 08:44:52+07	import	219	10	50.00	completed
474	DEM0237	cam-01	71	\N	30	0.8472	yolov8s-bytetrack-v1	2026-10-30 08:48:32+07	2026-10-30 08:51:27+07	2026-10-30 08:48:32+07	import	220	9	30.00	completed
475	DEM0238	cam-01	71	\N	14	0.8556	yolov8s-bytetrack-v1	2026-10-30 08:53:27+07	2026-10-30 08:55:51+07	2026-10-30 08:53:27+07	import	221	13	14.00	completed
476	PX0238	cam-01	\N	\N	9	0.9088	yolov8s-bytetrack-v1	2026-10-30 08:54:55+07	2026-10-30 09:00:55+07	2026-10-30 08:54:55+07	export	\N	11	9.00	completed
477	DEM0239	cam-02	72	\N	10	0.8675	yolov8s-bytetrack-v1	2026-10-30 09:22:14+07	2026-10-30 09:24:06+07	2026-10-30 09:22:14+07	import	222	51	10.00	completed
478	DEM0240	cam-01	72	\N	10	0.9226	yolov8s-bytetrack-v1	2026-10-30 09:27:06+07	2026-10-30 09:29:47+07	2026-10-30 09:27:06+07	import	223	52	10.00	completed
479	DEM0241	cam-01	72	\N	6	0.8222	yolov8s-bytetrack-v1	2026-10-30 09:31:47+07	2026-10-30 09:34:27+07	2026-10-30 09:31:47+07	import	224	56	8.00	superseded
480	DEM0242	cam-01	72	\N	8	0.8539	yolov8s-bytetrack-v1	2026-10-30 09:36:27+07	2026-10-30 09:41:27+07	2026-10-30 09:36:27+07	import	224	56	8.00	completed
481	PX0239	cam-01	\N	\N	4	0.8908	yolov8s-bytetrack-v1	2026-10-30 09:50:22+07	2026-10-30 09:53:22+07	2026-10-30 09:50:22+07	export	\N	48	4.00	completed
482	PX0240	cam-01	\N	\N	7	0.8606	yolov8s-bytetrack-v1	2026-10-30 10:16:30+07	2026-10-30 10:20:30+07	2026-10-30 10:16:30+07	export	\N	9	7.00	completed
483	PX0241	cam-01	\N	\N	9	0.8229	yolov8s-bytetrack-v1	2026-10-30 11:11:50+07	2026-10-30 11:15:50+07	2026-10-30 11:11:50+07	export	\N	4	9.00	completed
484	PX0242	cam-01	\N	\N	6	0.9280	yolov8s-bytetrack-v1	2026-10-30 11:18:50+07	2026-10-30 11:23:50+07	2026-10-30 11:18:50+07	export	\N	9	6.00	completed
485	PX0243	cam-01	\N	\N	4	0.9404	yolov8s-bytetrack-v1	2026-10-30 11:25:34+07	2026-10-30 11:28:34+07	2026-10-30 11:25:34+07	export	\N	35	4.00	completed
486	PX0244	cam-02	\N	\N	4	0.9290	yolov8s-bytetrack-v1	2026-10-30 16:28:20+07	2026-10-30 16:31:20+07	2026-10-30 16:28:20+07	export	\N	25	4.00	completed
487	PX0245	cam-02	\N	\N	4	0.9392	yolov8s-bytetrack-v1	2026-10-30 16:32:20+07	2026-10-30 16:38:20+07	2026-10-30 16:32:20+07	export	\N	49	4.00	completed
488	PX0246	cam-01	\N	\N	4	0.8758	yolov8s-bytetrack-v1	2026-10-31 09:35:54+07	2026-10-31 09:39:54+07	2026-10-31 09:35:54+07	export	\N	36	4.00	completed
489	PX0247	cam-01	\N	\N	4	0.8536	yolov8s-bytetrack-v1	2026-10-31 09:49:54+07	2026-10-31 09:55:54+07	2026-10-31 09:49:54+07	export	\N	59	4.00	completed
490	DEM0243	cam-01	73	\N	20	0.9375	yolov8s-bytetrack-v1	2026-10-31 10:10:11+07	2026-10-31 10:14:10+07	2026-10-31 10:10:11+07	import	225	39	20.00	completed
491	DEM0244	cam-01	73	\N	10	0.9060	yolov8s-bytetrack-v1	2026-10-31 10:20:10+07	2026-10-31 10:22:49+07	2026-10-31 10:20:10+07	import	226	43	10.00	completed
492	PX0248	cam-01	\N	\N	5	0.8527	yolov8s-bytetrack-v1	2026-10-31 10:58:39+07	2026-10-31 11:03:39+07	2026-10-31 10:58:39+07	export	\N	11	5.00	completed
493	PX0249	cam-01	\N	\N	5	0.9413	yolov8s-bytetrack-v1	2026-10-31 14:59:37+07	2026-10-31 15:05:37+07	2026-10-31 14:59:37+07	export	\N	13	5.00	completed
494	PX0250	cam-01	\N	\N	5	0.8454	yolov8s-bytetrack-v1	2026-10-31 15:41:17+07	2026-10-31 15:45:17+07	2026-10-31 15:41:17+07	export	\N	5	5.00	completed
495	PX0251	cam-01	\N	\N	4	0.9323	yolov8s-bytetrack-v1	2026-10-31 16:01:35+07	2026-10-31 16:06:35+07	2026-10-31 16:01:35+07	export	\N	9	4.00	completed
496	PX0252	cam-01	\N	\N	4	0.9150	yolov8s-bytetrack-v1	2026-11-02 09:05:29+07	2026-11-02 09:11:29+07	2026-11-02 09:05:29+07	export	\N	48	4.00	completed
497	DEM0245	cam-01	74	\N	12	0.9483	yolov8s-bytetrack-v1	2026-11-02 09:20:19+07	2026-11-02 09:22:31+07	2026-11-02 09:20:19+07	import	227	31	12.00	completed
498	PX0253	cam-01	\N	\N	5	0.8511	yolov8s-bytetrack-v1	2026-11-02 09:21:56+07	2026-11-02 09:25:56+07	2026-11-02 09:21:56+07	export	\N	35	5.00	completed
499	DEM0246	cam-01	74	\N	12	0.8754	yolov8s-bytetrack-v1	2026-11-02 09:25:31+07	2026-11-02 09:27:34+07	2026-11-02 09:25:31+07	import	228	37	12.00	completed
500	DEM0247	cam-01	75	\N	18	0.8661	yolov8s-bytetrack-v1	2026-11-02 09:26:30+07	2026-11-02 09:28:40+07	2026-11-02 09:26:30+07	import	231	3	18.00	completed
501	DEM0248	cam-01	74	\N	30	0.8912	yolov8s-bytetrack-v1	2026-11-02 09:31:34+07	2026-11-02 09:35:22+07	2026-11-02 09:31:34+07	import	229	35	30.00	completed
502	DEM0249	cam-01	74	\N	22	0.8832	yolov8s-bytetrack-v1	2026-11-02 09:37:22+07	2026-11-02 09:41:05+07	2026-11-02 09:37:22+07	import	230	36	20.00	superseded
503	DEM0250	cam-01	74	\N	20	0.8805	yolov8s-bytetrack-v1	2026-11-02 09:43:05+07	2026-11-02 09:53:05+07	2026-11-02 09:43:05+07	import	230	36	20.00	completed
504	PX0254	cam-01	\N	\N	5	0.8467	yolov8s-bytetrack-v1	2026-11-02 10:51:26+07	2026-11-02 10:57:26+07	2026-11-02 10:51:26+07	export	\N	23	5.00	completed
505	PX0255	cam-01	\N	\N	4	0.8258	yolov8s-bytetrack-v1	2026-11-02 13:48:50+07	2026-11-02 13:52:50+07	2026-11-02 13:48:50+07	export	\N	8	4.00	completed
506	PX0256	cam-01	\N	\N	4	0.8988	yolov8s-bytetrack-v1	2026-11-02 14:46:19+07	2026-11-02 14:51:19+07	2026-11-02 14:46:19+07	export	\N	1	4.00	completed
507	DEM0251	cam-01	76	\N	46	0.9499	yolov8s-bytetrack-v1	2026-11-03 07:48:36+07	2026-11-03 07:50:07+07	2026-11-03 07:48:36+07	import	232	6	50.00	superseded
508	DEM0252	cam-01	76	\N	50	0.8833	yolov8s-bytetrack-v1	2026-11-03 07:52:07+07	2026-11-03 07:58:07+07	2026-11-03 07:52:07+07	import	232	6	50.00	completed
509	DEM0253	cam-01	77	\N	14	0.9454	yolov8s-bytetrack-v1	2026-11-03 10:35:44+07	2026-11-03 10:39:42+07	2026-11-03 10:35:44+07	import	233	40	14.00	completed
510	DEM0254	cam-01	77	\N	10	0.8540	yolov8s-bytetrack-v1	2026-11-03 10:42:42+07	2026-11-03 10:45:00+07	2026-11-03 10:42:42+07	import	234	44	10.00	completed
511	PX0257	cam-01	\N	\N	11	0.9207	yolov8s-bytetrack-v1	2026-11-03 11:03:47+07	2026-11-03 11:08:47+07	2026-11-03 11:03:47+07	export	\N	26	11.00	completed
512	PX0258	cam-01	\N	\N	4	0.9433	yolov8s-bytetrack-v1	2026-11-03 15:45:07+07	2026-11-03 15:51:07+07	2026-11-03 15:45:07+07	export	\N	39	4.00	completed
513	DEM0255	cam-01	78	\N	9	0.8660	yolov8s-bytetrack-v1	2026-11-04 08:27:33+07	2026-11-04 08:30:00+07	2026-11-04 08:27:33+07	import	235	17	9.00	completed
514	DEM0256	cam-01	78	\N	22	0.9483	yolov8s-bytetrack-v1	2026-11-04 08:35:00+07	2026-11-04 08:38:17+07	2026-11-04 08:35:00+07	import	236	23	22.00	completed
515	DEM0257	cam-01	78	\N	18	0.8582	yolov8s-bytetrack-v1	2026-11-04 08:43:17+07	2026-11-04 08:44:54+07	2026-11-04 08:43:17+07	import	237	25	18.00	completed
516	DEM0258	cam-01	79	\N	16	0.8497	yolov8s-bytetrack-v1	2026-11-04 08:42:23+07	2026-11-04 08:46:02+07	2026-11-04 08:42:23+07	import	241	59	16.00	completed
517	DEM0259	cam-01	79	\N	14	0.8918	yolov8s-bytetrack-v1	2026-11-04 08:50:02+07	2026-11-04 08:52:53+07	2026-11-04 08:50:02+07	import	242	49	14.00	completed
518	PX0259	cam-01	\N	\N	9	0.9344	yolov8s-bytetrack-v1	2026-11-04 08:49:03+07	2026-11-04 08:53:03+07	2026-11-04 08:49:03+07	export	\N	5	9.00	completed
519	DEM0260	cam-01	78	\N	14	0.9411	yolov8s-bytetrack-v1	2026-11-04 08:50:54+07	2026-11-04 08:53:16+07	2026-11-04 08:50:54+07	import	238	16	14.00	completed
520	DEM0261	cam-02	79	\N	8	0.9224	yolov8s-bytetrack-v1	2026-11-04 08:56:53+07	2026-11-04 08:58:58+07	2026-11-04 08:56:53+07	import	243	54	8.00	completed
521	DEM0262	cam-01	78	\N	16	0.9133	yolov8s-bytetrack-v1	2026-11-04 08:59:16+07	2026-11-04 09:03:05+07	2026-11-04 08:59:16+07	import	239	18	16.00	completed
522	DEM0263	cam-01	79	\N	8	0.9275	yolov8s-bytetrack-v1	2026-11-04 09:04:58+07	2026-11-04 09:06:55+07	2026-11-04 09:04:58+07	import	244	57	8.00	completed
523	DEM0264	cam-01	78	\N	10	0.8364	yolov8s-bytetrack-v1	2026-11-04 09:07:05+07	2026-11-04 09:09:35+07	2026-11-04 09:07:05+07	import	240	14	10.00	completed
524	PX0260	cam-01	\N	\N	4	0.8817	yolov8s-bytetrack-v1	2026-11-04 10:08:40+07	2026-11-04 10:10:40+07	2026-11-04 10:08:40+07	export	\N	6	4.00	completed
525	PX0261	cam-02	\N	\N	5	0.9150	yolov8s-bytetrack-v1	2026-11-04 10:08:29+07	2026-11-04 10:12:29+07	2026-11-04 10:08:29+07	export	\N	6	5.00	completed
526	PX0262	cam-02	\N	\N	4	0.9085	yolov8s-bytetrack-v1	2026-11-04 14:31:50+07	2026-11-04 14:37:50+07	2026-11-04 14:31:50+07	export	\N	39	4.00	completed
527	PX0263	cam-01	\N	\N	6	0.9351	yolov8s-bytetrack-v1	2026-11-04 15:15:15+07	2026-11-04 15:19:15+07	2026-11-04 15:15:15+07	export	\N	11	6.00	completed
528	PX0264	cam-01	\N	\N	4	0.8583	yolov8s-bytetrack-v1	2026-11-05 08:43:11+07	2026-11-05 08:48:11+07	2026-11-05 08:43:11+07	export	\N	18	4.00	completed
529	PX0265	cam-01	\N	\N	4	0.9011	yolov8s-bytetrack-v1	2026-11-05 08:49:11+07	2026-11-05 08:55:11+07	2026-11-05 08:49:11+07	export	\N	22	4.00	completed
530	PX0266	cam-01	\N	\N	5	0.9437	yolov8s-bytetrack-v1	2026-11-05 08:56:16+07	2026-11-05 08:59:16+07	2026-11-05 08:56:16+07	export	\N	2	5.00	completed
531	DEM0265	cam-01	80	\N	20	0.9221	yolov8s-bytetrack-v1	2026-11-05 10:10:05+07	2026-11-05 10:12:39+07	2026-11-05 10:10:05+07	import	245	31	20.00	completed
532	DEM0266	cam-01	80	\N	14	0.9346	yolov8s-bytetrack-v1	2026-11-05 10:17:39+07	2026-11-05 10:19:54+07	2026-11-05 10:17:39+07	import	246	32	14.00	completed
533	DEM0267	cam-01	80	\N	25	0.8266	yolov8s-bytetrack-v1	2026-11-05 10:22:54+07	2026-11-05 10:26:42+07	2026-11-05 10:22:54+07	import	247	29	25.00	completed
534	DEM0268	cam-01	80	\N	10	0.8834	yolov8s-bytetrack-v1	2026-11-05 10:29:42+07	2026-11-05 10:31:24+07	2026-11-05 10:29:42+07	import	248	33	10.00	completed
535	DEM0269	cam-01	80	\N	30	0.9246	yolov8s-bytetrack-v1	2026-11-05 10:36:24+07	2026-11-05 10:39:36+07	2026-11-05 10:36:24+07	import	249	28	30.00	completed
536	PX0267	cam-01	\N	\N	8	0.8943	yolov8s-bytetrack-v1	2026-11-06 09:03:37+07	2026-11-06 09:08:37+07	2026-11-06 09:03:37+07	export	\N	23	8.00	completed
537	DEM0270	cam-01	81	\N	60	0.9327	yolov8s-bytetrack-v1	2026-11-06 09:19:08+07	2026-11-06 09:21:57+07	2026-11-06 09:19:08+07	import	250	5	60.00	completed
538	DEM0271	cam-01	82	\N	10	0.8384	yolov8s-bytetrack-v1	2026-11-06 09:21:30+07	2026-11-06 09:24:12+07	2026-11-06 09:21:30+07	import	255	50	10.00	completed
539	DEM0272	cam-01	81	\N	40	0.8320	yolov8s-bytetrack-v1	2026-11-06 09:24:57+07	2026-11-06 09:28:54+07	2026-11-06 09:24:57+07	import	251	11	40.00	completed
540	DEM0273	cam-02	82	\N	20	0.8516	yolov8s-bytetrack-v1	2026-11-06 09:27:12+07	2026-11-06 09:31:01+07	2026-11-06 09:27:12+07	import	256	60	20.00	completed
541	DEM0274	cam-01	81	\N	30	0.8756	yolov8s-bytetrack-v1	2026-11-06 09:34:54+07	2026-11-06 09:37:51+07	2026-11-06 09:34:54+07	import	252	9	30.00	completed
542	DEM0275	cam-02	81	\N	50	0.8646	yolov8s-bytetrack-v1	2026-11-06 09:42:51+07	2026-11-06 09:46:33+07	2026-11-06 09:42:51+07	import	253	8	50.00	completed
543	DEM0276	cam-01	81	\N	12	0.9366	yolov8s-bytetrack-v1	2026-11-06 09:50:33+07	2026-11-06 09:52:35+07	2026-11-06 09:50:33+07	import	254	13	12.00	completed
544	PX0268	cam-01	\N	\N	7	0.8732	yolov8s-bytetrack-v1	2026-11-06 09:52:34+07	2026-11-06 09:56:34+07	2026-11-06 09:52:34+07	export	\N	60	7.00	completed
545	PX0269	cam-01	\N	\N	4	0.9215	yolov8s-bytetrack-v1	2026-11-06 09:54:34+07	2026-11-06 09:57:34+07	2026-11-06 09:54:34+07	export	\N	25	4.00	completed
546	PX0270	cam-01	\N	\N	5	0.9396	yolov8s-bytetrack-v1	2026-11-06 10:16:34+07	2026-11-06 10:19:34+07	2026-11-06 10:16:34+07	export	\N	6	5.00	completed
547	PX0271	cam-01	\N	\N	6	0.9290	yolov8s-bytetrack-v1	2026-11-06 14:54:27+07	2026-11-06 14:58:27+07	2026-11-06 14:54:27+07	export	\N	8	6.00	completed
548	PX0272	cam-01	\N	\N	4	0.9029	yolov8s-bytetrack-v1	2026-11-06 14:58:16+07	2026-11-06 15:01:16+07	2026-11-06 14:58:16+07	export	\N	29	4.00	completed
549	PX0273	cam-01	\N	\N	4	0.8497	yolov8s-bytetrack-v1	2026-11-06 15:32:25+07	2026-11-06 15:36:25+07	2026-11-06 15:32:25+07	export	\N	10	5.00	resolved_override
550	PX0274	cam-01	\N	\N	4	0.9222	yolov8s-bytetrack-v1	2026-11-06 16:37:16+07	2026-11-06 16:39:16+07	2026-11-06 16:37:16+07	export	\N	26	4.00	completed
551	DEM0277	cam-02	83	\N	20	0.8869	yolov8s-bytetrack-v1	2026-11-07 07:50:46+07	2026-11-07 07:54:16+07	2026-11-07 07:50:46+07	import	257	42	20.00	completed
552	DEM0278	cam-01	83	\N	12	0.8391	yolov8s-bytetrack-v1	2026-11-07 07:56:16+07	2026-11-07 07:59:36+07	2026-11-07 07:56:16+07	import	258	45	12.00	completed
553	PX0275	cam-01	\N	\N	4	0.8265	yolov8s-bytetrack-v1	2026-11-07 15:00:10+07	2026-11-07 15:06:10+07	2026-11-07 15:00:10+07	export	\N	6	4.00	completed
554	DEM0279	cam-02	84	\N	35	0.9024	yolov8s-bytetrack-v1	2026-11-09 08:54:07+07	2026-11-09 08:57:21+07	2026-11-09 08:54:07+07	import	259	2	35.00	completed
555	DEM0280	cam-01	84	\N	20	0.8554	yolov8s-bytetrack-v1	2026-11-09 08:59:21+07	2026-11-09 09:01:54+07	2026-11-09 08:59:21+07	import	260	4	20.00	completed
556	DEM0281	cam-01	85	\N	6	0.8212	yolov8s-bytetrack-v1	2026-11-09 09:45:39+07	2026-11-09 09:47:46+07	2026-11-09 09:45:39+07	import	261	37	8.00	superseded
557	DEM0282	cam-01	85	\N	8	0.8936	yolov8s-bytetrack-v1	2026-11-09 09:49:46+07	2026-11-09 09:51:46+07	2026-11-09 09:49:46+07	import	261	37	8.00	completed
558	PX0276	cam-01	\N	\N	9	0.8731	yolov8s-bytetrack-v1	2026-11-09 10:39:03+07	2026-11-09 10:41:03+07	2026-11-09 10:39:03+07	export	\N	26	9.00	completed
559	PX0277	cam-01	\N	\N	6	0.8268	yolov8s-bytetrack-v1	2026-11-09 10:38:03+07	2026-11-09 10:44:03+07	2026-11-09 10:38:03+07	export	\N	1	6.00	completed
560	DEM0283	cam-01	86	\N	15	0.9260	yolov8s-bytetrack-v1	2026-11-10 08:38:07+07	2026-11-10 08:39:58+07	2026-11-10 08:38:07+07	import	262	7	15.00	completed
561	DEM0284	cam-01	86	\N	40	0.8342	yolov8s-bytetrack-v1	2026-11-10 08:42:58+07	2026-11-10 08:46:39+07	2026-11-10 08:42:58+07	import	263	6	40.00	completed
562	PX0278	cam-02	\N	\N	4	0.8846	yolov8s-bytetrack-v1	2026-11-10 09:22:42+07	2026-11-10 09:27:42+07	2026-11-10 09:22:42+07	export	\N	39	4.00	completed
563	PX0279	cam-02	\N	\N	4	0.8745	yolov8s-bytetrack-v1	2026-11-10 09:27:42+07	2026-11-10 09:32:42+07	2026-11-10 09:27:42+07	export	\N	2	4.00	completed
564	DEM0285	cam-01	87	\N	20	0.9107	yolov8s-bytetrack-v1	2026-11-10 10:09:35+07	2026-11-10 10:13:11+07	2026-11-10 10:09:35+07	import	264	39	20.00	completed
565	DEM0286	cam-01	87	\N	20	0.8832	yolov8s-bytetrack-v1	2026-11-10 10:16:11+07	2026-11-10 10:19:29+07	2026-11-10 10:16:11+07	import	265	41	20.00	completed
566	PX0280	cam-01	\N	\N	11	0.9428	yolov8s-bytetrack-v1	2026-11-10 10:26:15+07	2026-11-10 10:32:15+07	2026-11-10 10:26:15+07	export	\N	5	11.00	completed
567	PX0281	cam-01	\N	\N	5	0.8791	yolov8s-bytetrack-v1	2026-11-10 10:56:00+07	2026-11-10 11:01:00+07	2026-11-10 10:56:00+07	export	\N	35	5.00	completed
568	PX0282	cam-01	\N	\N	11	0.9095	yolov8s-bytetrack-v1	2026-11-10 11:30:58+07	2026-11-10 11:32:58+07	2026-11-10 11:30:58+07	export	\N	41	11.00	completed
569	PX0283	cam-02	\N	\N	6	0.8643	yolov8s-bytetrack-v1	2026-11-10 11:36:58+07	2026-11-10 11:39:58+07	2026-11-10 11:36:58+07	export	\N	8	6.00	completed
570	PX0284	cam-01	\N	\N	7	0.8267	yolov8s-bytetrack-v1	2026-11-11 08:47:15+07	2026-11-11 08:53:15+07	2026-11-11 08:47:15+07	export	\N	7	7.00	completed
571	PX0285	cam-01	\N	\N	5	0.9041	yolov8s-bytetrack-v1	2026-11-11 09:33:11+07	2026-11-11 09:36:11+07	2026-11-11 09:33:11+07	export	\N	29	5.00	completed
572	DEM0287	cam-01	88	\N	14	0.8969	yolov8s-bytetrack-v1	2026-11-11 09:34:03+07	2026-11-11 09:36:14+07	2026-11-11 09:34:03+07	import	266	17	14.00	completed
573	DEM0288	cam-01	88	\N	20	0.8609	yolov8s-bytetrack-v1	2026-11-11 09:42:14+07	2026-11-11 09:44:20+07	2026-11-11 09:42:14+07	import	267	15	20.00	completed
574	DEM0289	cam-01	88	\N	20	0.9145	yolov8s-bytetrack-v1	2026-11-11 09:50:20+07	2026-11-11 09:52:20+07	2026-11-11 09:50:20+07	import	268	22	20.00	completed
575	DEM0290	cam-01	88	\N	14	0.8485	yolov8s-bytetrack-v1	2026-11-11 09:54:20+07	2026-11-11 09:58:01+07	2026-11-11 09:54:20+07	import	269	23	14.00	completed
576	DEM0291	cam-01	88	\N	10	0.8691	yolov8s-bytetrack-v1	2026-11-11 10:00:01+07	2026-11-11 10:01:45+07	2026-11-11 10:00:01+07	import	270	20	10.00	completed
577	DEM0292	cam-01	89	\N	10	0.9081	yolov8s-bytetrack-v1	2026-11-11 10:26:38+07	2026-11-11 10:29:59+07	2026-11-11 10:26:38+07	import	271	61	10.00	completed
578	DEM0293	cam-01	89	\N	8	0.8503	yolov8s-bytetrack-v1	2026-11-11 10:34:59+07	2026-11-11 10:37:48+07	2026-11-11 10:34:59+07	import	272	58	8.00	completed
579	PX0286	cam-01	\N	\N	5	0.9427	yolov8s-bytetrack-v1	2026-11-11 10:54:15+07	2026-11-11 10:56:15+07	2026-11-11 10:54:15+07	export	\N	7	5.00	completed
580	PX0287	cam-01	\N	\N	3	0.8322	yolov8s-bytetrack-v1	2026-11-11 15:08:17+07	2026-11-11 15:13:17+07	2026-11-11 15:08:17+07	export	\N	27	3.00	completed
582	PX0288	cam-01	\N	\N	5	0.8721	yolov8s-bytetrack-v1	2026-11-12 09:06:07+07	2026-11-12 09:12:07+07	2026-11-12 09:06:07+07	export	\N	11	5.00	completed
583	PX0289	cam-01	\N	\N	4	0.8769	yolov8s-bytetrack-v1	2026-11-12 09:28:27+07	2026-11-12 09:30:27+07	2026-11-12 09:28:27+07	export	\N	48	4.00	completed
581	DEM0294	cam-01	90	\N	31	0.8999	yolov8s-bytetrack-v1	2026-11-12 08:41:44+07	2026-11-12 08:44:44+07	2026-11-12 08:41:44+07	import	273	1	30.00	resolved_override
584	PX0290	cam-01	\N	\N	4	0.8834	yolov8s-bytetrack-v1	2026-11-12 09:39:24+07	2026-11-12 09:44:24+07	2026-11-12 09:39:24+07	export	\N	24	4.00	completed
585	DEM0295	cam-01	91	\N	30	0.8855	yolov8s-bytetrack-v1	2026-11-12 10:16:26+07	2026-11-12 10:19:51+07	2026-11-12 10:16:26+07	import	274	27	30.00	completed
586	DEM0296	cam-01	91	\N	35	0.8527	yolov8s-bytetrack-v1	2026-11-12 10:21:51+07	2026-11-12 10:24:33+07	2026-11-12 10:21:51+07	import	275	35	35.00	completed
587	DEM0297	cam-02	91	\N	20	0.8346	yolov8s-bytetrack-v1	2026-11-12 10:26:33+07	2026-11-12 10:28:38+07	2026-11-12 10:26:33+07	import	276	30	20.00	completed
588	DEM0298	cam-02	91	\N	70	0.8765	yolov8s-bytetrack-v1	2026-11-12 10:31:38+07	2026-11-12 10:33:10+07	2026-11-12 10:31:38+07	import	277	26	70.00	completed
589	DEM0299	cam-01	91	\N	10	0.9138	yolov8s-bytetrack-v1	2026-11-12 10:39:10+07	2026-11-12 10:41:08+07	2026-11-12 10:39:10+07	import	278	33	10.00	completed
590	PX0291	cam-01	\N	\N	4	0.8526	yolov8s-bytetrack-v1	2026-11-12 10:47:24+07	2026-11-12 10:49:24+07	2026-11-12 10:47:24+07	export	\N	12	4.00	completed
591	PX0292	cam-01	\N	\N	5	0.9208	yolov8s-bytetrack-v1	2026-11-12 13:31:37+07	2026-11-12 13:34:37+07	2026-11-12 13:31:37+07	export	\N	27	5.00	completed
592	PX0293	cam-01	\N	\N	5	0.8944	yolov8s-bytetrack-v1	2026-11-12 13:43:37+07	2026-11-12 13:45:37+07	2026-11-12 13:43:37+07	export	\N	28	5.00	completed
593	PX0294	cam-01	\N	\N	4	0.9264	yolov8s-bytetrack-v1	2026-11-12 13:43:37+07	2026-11-12 13:48:37+07	2026-11-12 13:43:37+07	export	\N	8	4.00	completed
594	PX0295	cam-02	\N	\N	7	0.9162	yolov8s-bytetrack-v1	2026-11-12 13:50:50+07	2026-11-12 13:56:50+07	2026-11-12 13:50:50+07	export	\N	26	7.00	completed
595	PX0296	cam-01	\N	\N	4	0.9090	yolov8s-bytetrack-v1	2026-11-12 14:02:43+07	2026-11-12 14:05:43+07	2026-11-12 14:02:43+07	export	\N	43	4.00	completed
596	PX0297	cam-02	\N	\N	11	0.8850	yolov8s-bytetrack-v1	2026-11-12 14:08:43+07	2026-11-12 14:10:43+07	2026-11-12 14:08:43+07	export	\N	8	11.00	completed
597	DEM0300	cam-01	92	\N	10	0.8727	yolov8s-bytetrack-v1	2026-11-13 08:09:11+07	2026-11-13 08:12:35+07	2026-11-13 08:09:11+07	import	279	49	10.00	completed
598	DEM0301	cam-01	92	\N	8	0.8568	yolov8s-bytetrack-v1	2026-11-13 08:15:35+07	2026-11-13 08:17:32+07	2026-11-13 08:15:35+07	import	280	50	8.00	completed
600	DEM0303	cam-01	92	\N	20	0.8613	yolov8s-bytetrack-v1	2026-11-13 08:27:31+07	2026-11-13 08:30:29+07	2026-11-13 08:27:31+07	import	282	60	20.00	completed
599	DEM0302	cam-01	92	\N	10	0.8299	yolov8s-bytetrack-v1	2026-11-13 08:19:32+07	2026-11-13 08:23:31+07	2026-11-13 08:19:32+07	import	281	51	8.00	superseded
601	DEM0304	cam-01	92	\N	8	0.8449	yolov8s-bytetrack-v1	2026-11-13 08:25:31+07	2026-11-13 08:33:31+07	2026-11-13 08:25:31+07	import	281	51	8.00	completed
602	PX0298	cam-01	\N	\N	5	0.9309	yolov8s-bytetrack-v1	2026-11-13 08:31:19+07	2026-11-13 08:36:19+07	2026-11-13 08:31:19+07	export	\N	5	5.00	completed
603	PX0299	cam-02	\N	\N	4	0.8532	yolov8s-bytetrack-v1	2026-11-13 08:37:19+07	2026-11-13 08:41:19+07	2026-11-13 08:37:19+07	export	\N	32	4.00	completed
604	PX0300	cam-01	\N	\N	7	0.8305	yolov8s-bytetrack-v1	2026-11-13 08:44:35+07	2026-11-13 08:46:35+07	2026-11-13 08:44:35+07	export	\N	6	7.00	completed
605	DEM0305	cam-01	93	\N	30	0.9164	yolov8s-bytetrack-v1	2026-11-13 09:06:46+07	2026-11-13 09:09:05+07	2026-11-13 09:06:46+07	import	283	12	30.00	completed
606	DEM0306	cam-02	93	\N	15	0.8763	yolov8s-bytetrack-v1	2026-11-13 09:15:05+07	2026-11-13 09:16:59+07	2026-11-13 09:15:05+07	import	284	7	15.00	completed
607	PX0301	cam-01	\N	\N	4	0.9122	yolov8s-bytetrack-v1	2026-11-13 09:22:11+07	2026-11-13 09:26:11+07	2026-11-13 09:22:11+07	export	\N	1	4.00	completed
608	PX0302	cam-02	\N	\N	6	0.8416	yolov8s-bytetrack-v1	2026-11-13 10:26:42+07	2026-11-13 10:30:42+07	2026-11-13 10:26:42+07	export	\N	13	6.00	completed
609	PX0303	cam-01	\N	\N	4	0.9490	yolov8s-bytetrack-v1	2026-11-13 11:04:39+07	2026-11-13 11:10:39+07	2026-11-13 11:04:39+07	export	\N	35	4.00	completed
610	PX0304	cam-01	\N	\N	4	0.8859	yolov8s-bytetrack-v1	2026-11-13 11:11:39+07	2026-11-13 11:13:39+07	2026-11-13 11:11:39+07	export	\N	54	4.00	completed
611	PX0305	cam-01	\N	\N	10	0.9142	yolov8s-bytetrack-v1	2026-11-13 15:20:57+07	2026-11-13 15:24:57+07	2026-11-13 15:20:57+07	export	\N	26	10.00	completed
612	PX0306	cam-01	\N	\N	5	0.9334	yolov8s-bytetrack-v1	2026-11-14 08:38:41+07	2026-11-14 08:43:41+07	2026-11-14 08:38:41+07	export	\N	20	5.00	completed
613	PX0307	cam-01	\N	\N	4	0.9130	yolov8s-bytetrack-v1	2026-11-14 08:46:41+07	2026-11-14 08:48:41+07	2026-11-14 08:46:41+07	export	\N	36	4.00	completed
615	DEM0308	cam-01	94	\N	12	0.8861	yolov8s-bytetrack-v1	2026-11-14 08:51:52+07	2026-11-14 08:55:32+07	2026-11-14 08:51:52+07	import	286	43	12.00	completed
616	DEM0309	cam-01	94	\N	16	0.9015	yolov8s-bytetrack-v1	2026-11-14 09:01:32+07	2026-11-14 09:04:26+07	2026-11-14 09:01:32+07	import	287	40	16.00	completed
617	DEM0310	cam-01	94	\N	15	0.8864	yolov8s-bytetrack-v1	2026-11-14 09:09:26+07	2026-11-14 09:13:18+07	2026-11-14 09:09:26+07	import	288	38	15.00	completed
614	DEM0307	cam-01	94	\N	27	0.8491	yolov8s-bytetrack-v1	2026-11-14 08:46:23+07	2026-11-14 08:48:52+07	2026-11-14 08:46:23+07	import	285	48	30.00	resolved_override
618	PX0308	cam-01	\N	\N	4	0.8668	yolov8s-bytetrack-v1	2026-11-14 10:26:15+07	2026-11-14 10:29:15+07	2026-11-14 10:26:15+07	export	\N	8	4.00	completed
619	PX0309	cam-01	\N	\N	4	0.9378	yolov8s-bytetrack-v1	2026-11-14 13:48:16+07	2026-11-14 13:51:16+07	2026-11-14 13:48:16+07	export	\N	22	4.00	completed
621	DEM0312	cam-01	95	\N	20	0.8652	yolov8s-bytetrack-v1	2026-11-16 08:04:29+07	2026-11-16 08:06:31+07	2026-11-16 08:04:29+07	import	290	36	20.00	completed
622	DEM0313	cam-01	95	\N	25	0.8825	yolov8s-bytetrack-v1	2026-11-16 08:09:31+07	2026-11-16 08:11:59+07	2026-11-16 08:09:31+07	import	291	29	25.00	completed
623	DEM0314	cam-01	95	\N	14	0.9071	yolov8s-bytetrack-v1	2026-11-16 08:15:59+07	2026-11-16 08:18:28+07	2026-11-16 08:15:59+07	import	292	31	14.00	completed
624	PX0310	cam-01	\N	\N	4	0.9495	yolov8s-bytetrack-v1	2026-11-16 08:47:56+07	2026-11-16 08:51:56+07	2026-11-16 08:47:56+07	export	\N	47	4.00	completed
625	PX0311	cam-01	\N	\N	14	0.8807	yolov8s-bytetrack-v1	2026-11-16 08:59:56+07	2026-11-16 09:05:56+07	2026-11-16 08:59:56+07	export	\N	6	14.00	completed
620	DEM0311	cam-01	95	\N	19	0.9244	yolov8s-bytetrack-v1	2026-11-16 07:58:34+07	2026-11-16 08:00:29+07	2026-11-16 07:58:34+07	import	289	32	18.00	resolved_override
626	DEM0315	cam-01	96	\N	14	0.8200	yolov8s-bytetrack-v1	2026-11-16 09:44:31+07	2026-11-16 09:47:44+07	2026-11-16 09:44:31+07	import	293	3	14.00	completed
627	PX0312	cam-01	\N	\N	4	0.8963	yolov8s-bytetrack-v1	2026-11-16 09:53:58+07	2026-11-16 09:57:58+07	2026-11-16 09:53:58+07	export	\N	47	4.00	completed
628	PX0313	cam-02	\N	\N	4	0.8987	yolov8s-bytetrack-v1	2026-11-16 09:59:39+07	2026-11-16 10:04:39+07	2026-11-16 09:59:39+07	export	\N	19	4.00	completed
629	PX0314	cam-01	\N	\N	8	0.8888	yolov8s-bytetrack-v1	2026-11-16 10:10:39+07	2026-11-16 10:13:39+07	2026-11-16 10:10:39+07	export	\N	26	8.00	completed
630	PX0315	cam-01	\N	\N	4	0.9405	yolov8s-bytetrack-v1	2026-11-16 10:55:19+07	2026-11-16 11:01:19+07	2026-11-16 10:55:19+07	export	\N	6	4.00	completed
631	PX0316	cam-02	\N	\N	10	0.8546	yolov8s-bytetrack-v1	2026-11-16 14:59:40+07	2026-11-16 15:04:40+07	2026-11-16 14:59:40+07	export	\N	10	10.00	completed
632	PX0317	cam-01	\N	\N	4	0.8384	yolov8s-bytetrack-v1	2026-11-16 15:10:40+07	2026-11-16 15:13:40+07	2026-11-16 15:10:40+07	export	\N	38	4.00	completed
633	DEM0316	cam-01	97	\N	22	0.9149	yolov8s-bytetrack-v1	2026-11-17 08:34:20+07	2026-11-17 08:37:44+07	2026-11-17 08:34:20+07	import	294	13	22.00	completed
635	DEM0318	cam-01	97	\N	35	0.9397	yolov8s-bytetrack-v1	2026-11-17 08:47:19+07	2026-11-17 08:49:15+07	2026-11-17 08:47:19+07	import	296	11	35.00	completed
634	DEM0317	cam-01	97	\N	58	0.8826	yolov8s-bytetrack-v1	2026-11-17 08:39:44+07	2026-11-17 08:43:19+07	2026-11-17 08:39:44+07	import	295	8	60.00	superseded
636	DEM0319	cam-01	97	\N	60	0.9473	yolov8s-bytetrack-v1	2026-11-17 08:45:19+07	2026-11-17 08:54:19+07	2026-11-17 08:45:19+07	import	295	8	60.00	completed
637	PX0318	cam-01	\N	\N	10	0.8917	yolov8s-bytetrack-v1	2026-11-17 09:33:52+07	2026-11-17 09:36:52+07	2026-11-17 09:33:52+07	export	\N	11	10.00	completed
638	PX0319	cam-01	\N	\N	4	0.8233	yolov8s-bytetrack-v1	2026-11-17 10:04:19+07	2026-11-17 10:10:19+07	2026-11-17 10:04:19+07	export	\N	26	4.00	completed
639	DEM0320	cam-01	98	\N	12	0.9371	yolov8s-bytetrack-v1	2026-11-17 10:32:39+07	2026-11-17 10:36:27+07	2026-11-17 10:32:39+07	import	297	47	12.00	completed
640	DEM0321	cam-01	98	\N	16	0.9206	yolov8s-bytetrack-v1	2026-11-17 10:38:27+07	2026-11-17 10:41:46+07	2026-11-17 10:38:27+07	import	298	45	16.00	completed
641	DEM0322	cam-02	98	\N	15	0.9484	yolov8s-bytetrack-v1	2026-11-17 10:44:46+07	2026-11-17 10:48:43+07	2026-11-17 10:44:46+07	import	299	42	15.00	completed
642	PX0320	cam-01	\N	\N	9	0.9377	yolov8s-bytetrack-v1	2026-11-17 14:51:14+07	2026-11-17 14:53:14+07	2026-11-17 14:51:14+07	export	\N	8	9.00	completed
643	PX0321	cam-01	\N	\N	5	0.8970	yolov8s-bytetrack-v1	2026-11-17 14:56:14+07	2026-11-17 15:02:14+07	2026-11-17 14:56:14+07	export	\N	10	5.00	completed
644	PX0322	cam-01	\N	\N	7	0.8974	yolov8s-bytetrack-v1	2026-11-17 15:56:31+07	2026-11-17 16:01:31+07	2026-11-17 15:56:31+07	export	\N	8	7.00	completed
645	DEM0323	cam-01	99	\N	18	0.8354	yolov8s-bytetrack-v1	2026-11-18 08:08:15+07	2026-11-18 08:10:02+07	2026-11-18 08:08:15+07	import	300	14	18.00	completed
646	DEM0324	cam-01	99	\N	22	0.8498	yolov8s-bytetrack-v1	2026-11-18 08:16:02+07	2026-11-18 08:18:52+07	2026-11-18 08:16:02+07	import	301	25	22.00	completed
647	DEM0325	cam-01	99	\N	12	0.8459	yolov8s-bytetrack-v1	2026-11-18 08:24:52+07	2026-11-18 08:28:21+07	2026-11-18 08:24:52+07	import	302	17	12.00	completed
648	DEM0326	cam-01	100	\N	12	0.9010	yolov8s-bytetrack-v1	2026-11-18 08:29:58+07	2026-11-18 08:33:40+07	2026-11-18 08:29:58+07	import	306	55	12.00	completed
650	DEM0328	cam-01	100	\N	14	0.8638	yolov8s-bytetrack-v1	2026-11-18 08:35:40+07	2026-11-18 08:37:24+07	2026-11-18 08:35:40+07	import	307	53	14.00	completed
652	DEM0330	cam-01	100	\N	10	0.9102	yolov8s-bytetrack-v1	2026-11-18 08:42:24+07	2026-11-18 08:44:08+07	2026-11-18 08:42:24+07	import	308	54	10.00	completed
649	DEM0327	cam-01	99	\N	10	0.8627	yolov8s-bytetrack-v1	2026-11-18 08:33:21+07	2026-11-18 08:35:12+07	2026-11-18 08:33:21+07	import	303	19	12.00	superseded
653	DEM0331	cam-01	99	\N	12	0.8244	yolov8s-bytetrack-v1	2026-11-18 08:37:12+07	2026-11-18 08:46:12+07	2026-11-18 08:37:12+07	import	303	19	12.00	completed
654	PX0323	cam-01	\N	\N	8	0.8707	yolov8s-bytetrack-v1	2026-11-18 08:43:21+07	2026-11-18 08:46:21+07	2026-11-18 08:43:21+07	export	\N	1	8.00	completed
655	DEM0332	cam-01	100	\N	10	0.8595	yolov8s-bytetrack-v1	2026-11-18 08:46:08+07	2026-11-18 08:49:41+07	2026-11-18 08:46:08+07	import	309	59	10.00	completed
656	DEM0333	cam-01	99	\N	11	0.8761	yolov8s-bytetrack-v1	2026-11-18 08:47:39+07	2026-11-18 08:50:34+07	2026-11-18 08:47:39+07	import	305	24	10.00	superseded
657	DEM0334	cam-01	99	\N	10	0.9305	yolov8s-bytetrack-v1	2026-11-18 08:52:34+07	2026-11-18 08:55:34+07	2026-11-18 08:52:34+07	import	305	24	10.00	completed
651	DEM0329	cam-01	99	\N	7	0.8536	yolov8s-bytetrack-v1	2026-11-18 08:39:12+07	2026-11-18 08:41:39+07	2026-11-18 08:39:12+07	import	304	20	10.00	resolved_override
658	PX0324	cam-01	\N	\N	4	0.8688	yolov8s-bytetrack-v1	2026-11-18 09:57:39+07	2026-11-18 10:01:39+07	2026-11-18 09:57:39+07	export	\N	61	4.00	completed
659	PX0325	cam-01	\N	\N	6	0.8990	yolov8s-bytetrack-v1	2026-11-18 11:06:38+07	2026-11-18 11:10:38+07	2026-11-18 11:06:38+07	export	\N	48	6.00	completed
660	PX0326	cam-01	\N	\N	5	0.8285	yolov8s-bytetrack-v1	2026-11-18 16:23:17+07	2026-11-18 16:26:17+07	2026-11-18 16:23:17+07	export	\N	20	5.00	completed
661	DEM0335	cam-01	101	\N	35	0.8657	yolov8s-bytetrack-v1	2026-11-19 07:57:49+07	2026-11-19 08:01:08+07	2026-11-19 07:57:49+07	import	310	1	35.00	completed
662	DEM0336	cam-02	102	\N	40	0.8790	yolov8s-bytetrack-v1	2026-11-19 09:24:46+07	2026-11-19 09:26:57+07	2026-11-19 09:24:46+07	import	311	28	40.00	completed
663	DEM0337	cam-01	102	\N	60	0.8911	yolov8s-bytetrack-v1	2026-11-19 09:29:57+07	2026-11-19 09:32:05+07	2026-11-19 09:29:57+07	import	312	26	60.00	completed
664	PX0327	cam-01	\N	\N	7	0.8205	yolov8s-bytetrack-v1	2026-11-19 09:34:32+07	2026-11-19 09:40:32+07	2026-11-19 09:34:32+07	export	\N	8	7.00	completed
665	DEM0338	cam-01	102	\N	8	0.8205	yolov8s-bytetrack-v1	2026-11-19 09:38:05+07	2026-11-19 09:41:16+07	2026-11-19 09:38:05+07	import	313	37	8.00	completed
666	PX0328	cam-01	\N	\N	4	0.9373	yolov8s-bytetrack-v1	2026-11-19 09:46:32+07	2026-11-19 09:49:32+07	2026-11-19 09:46:32+07	export	\N	27	4.00	completed
667	PX0329	cam-01	\N	\N	4	0.8964	yolov8s-bytetrack-v1	2026-11-19 11:10:30+07	2026-11-19 11:16:30+07	2026-11-19 11:10:30+07	export	\N	11	4.00	completed
668	PX0330	cam-01	\N	\N	5	0.9025	yolov8s-bytetrack-v1	2026-11-19 11:16:30+07	2026-11-19 11:21:30+07	2026-11-19 11:16:30+07	export	\N	6	5.00	completed
669	PX0331	cam-01	\N	\N	5	0.8820	yolov8s-bytetrack-v1	2026-11-19 13:46:25+07	2026-11-19 13:49:25+07	2026-11-19 13:46:25+07	export	\N	5	5.00	completed
670	PX0332	cam-01	\N	\N	10	0.8643	yolov8s-bytetrack-v1	2026-11-19 14:55:15+07	2026-11-19 14:58:15+07	2026-11-19 14:55:15+07	export	\N	26	10.00	completed
671	PX0333	cam-01	\N	\N	5	0.8289	yolov8s-bytetrack-v1	2026-11-20 09:02:53+07	2026-11-20 09:08:53+07	2026-11-20 09:02:53+07	export	\N	35	5.00	completed
672	PX0334	cam-01	\N	\N	5	0.9342	yolov8s-bytetrack-v1	2026-11-20 09:09:13+07	2026-11-20 09:15:13+07	2026-11-20 09:09:13+07	export	\N	26	5.00	completed
673	PX0335	cam-01	\N	\N	4	0.8238	yolov8s-bytetrack-v1	2026-11-20 09:10:53+07	2026-11-20 09:16:53+07	2026-11-20 09:10:53+07	export	\N	31	4.00	completed
674	DEM0339	cam-01	103	\N	10	0.8552	yolov8s-bytetrack-v1	2026-11-20 09:19:05+07	2026-11-20 09:20:53+07	2026-11-20 09:19:05+07	import	314	61	10.00	completed
675	PX0336	cam-01	\N	\N	4	0.9335	yolov8s-bytetrack-v1	2026-11-20 09:22:15+07	2026-11-20 09:27:15+07	2026-11-20 09:22:15+07	export	\N	25	4.00	completed
676	DEM0340	cam-01	104	\N	50	0.9083	yolov8s-bytetrack-v1	2026-11-20 10:01:37+07	2026-11-20 10:03:46+07	2026-11-20 10:01:37+07	import	315	10	50.00	completed
677	PX0337	cam-01	\N	\N	9	0.8287	yolov8s-bytetrack-v1	2026-11-20 10:03:04+07	2026-11-20 10:06:04+07	2026-11-20 10:03:04+07	export	\N	26	9.00	completed
678	DEM0341	cam-01	104	\N	40	0.9169	yolov8s-bytetrack-v1	2026-11-20 10:07:46+07	2026-11-20 10:09:24+07	2026-11-20 10:07:46+07	import	316	6	40.00	completed
679	DEM0342	cam-01	104	\N	50	0.8753	yolov8s-bytetrack-v1	2026-11-20 10:11:24+07	2026-11-20 10:14:08+07	2026-11-20 10:11:24+07	import	317	5	50.00	completed
680	PX0338	cam-01	\N	\N	4	0.9177	yolov8s-bytetrack-v1	2026-11-20 10:16:04+07	2026-11-20 10:18:04+07	2026-11-20 10:16:04+07	export	\N	28	4.00	completed
681	PX0339	cam-02	\N	\N	12	0.8460	yolov8s-bytetrack-v1	2026-11-20 14:09:49+07	2026-11-20 14:11:49+07	2026-11-20 14:09:49+07	export	\N	5	12.00	completed
682	PX0340	cam-01	\N	\N	6	0.8835	yolov8s-bytetrack-v1	2026-11-20 16:16:42+07	2026-11-20 16:20:42+07	2026-11-20 16:16:42+07	export	\N	2	6.00	completed
683	PX0341	cam-02	\N	\N	4	0.8469	yolov8s-bytetrack-v1	2026-11-21 09:02:31+07	2026-11-21 09:05:31+07	2026-11-21 09:02:31+07	export	\N	1	4.00	completed
684	DEM0343	cam-01	105	\N	30	0.8884	yolov8s-bytetrack-v1	2026-11-21 09:37:55+07	2026-11-21 09:40:31+07	2026-11-21 09:37:55+07	import	318	41	30.00	completed
685	DEM0344	cam-01	105	\N	14	0.8738	yolov8s-bytetrack-v1	2026-11-21 09:46:31+07	2026-11-21 09:50:20+07	2026-11-21 09:46:31+07	import	319	46	14.00	completed
686	PX0342	cam-01	\N	\N	5	0.9306	yolov8s-bytetrack-v1	2026-11-21 10:08:16+07	2026-11-21 10:14:16+07	2026-11-21 10:08:16+07	export	\N	2	5.00	completed
687	PX0343	cam-01	\N	\N	5	0.8927	yolov8s-bytetrack-v1	2026-11-21 11:07:45+07	2026-11-21 11:10:45+07	2026-11-21 11:07:45+07	export	\N	1	5.00	completed
688	DEM0345	cam-01	106	\N	35	0.8830	yolov8s-bytetrack-v1	2026-11-23 09:10:01+07	2026-11-23 09:11:38+07	2026-11-23 09:10:01+07	import	320	2	35.00	completed
689	PX0344	cam-01	\N	\N	5	0.8373	yolov8s-bytetrack-v1	2026-11-23 09:29:40+07	2026-11-23 09:34:40+07	2026-11-23 09:29:40+07	export	\N	26	5.00	completed
690	PX0345	cam-01	\N	\N	8	0.9359	yolov8s-bytetrack-v1	2026-11-23 09:45:08+07	2026-11-23 09:50:08+07	2026-11-23 09:45:08+07	export	\N	26	8.00	completed
691	PX0346	cam-01	\N	\N	4	0.8987	yolov8s-bytetrack-v1	2026-11-23 09:46:38+07	2026-11-23 09:51:38+07	2026-11-23 09:46:38+07	export	\N	27	4.00	completed
692	DEM0346	cam-01	107	\N	14	0.8369	yolov8s-bytetrack-v1	2026-11-23 10:04:19+07	2026-11-23 10:06:01+07	2026-11-23 10:04:19+07	import	321	33	14.00	completed
693	DEM0347	cam-01	107	\N	14	0.9481	yolov8s-bytetrack-v1	2026-11-23 10:10:01+07	2026-11-23 10:12:01+07	2026-11-23 10:10:01+07	import	322	31	14.00	completed
694	DEM0348	cam-02	107	\N	15	0.9189	yolov8s-bytetrack-v1	2026-11-23 10:18:01+07	2026-11-23 10:21:06+07	2026-11-23 10:18:01+07	import	323	27	15.00	completed
695	DEM0349	cam-01	107	\N	25	0.9272	yolov8s-bytetrack-v1	2026-11-23 10:24:06+07	2026-11-23 10:26:01+07	2026-11-23 10:24:06+07	import	324	35	25.00	completed
696	DEM0350	cam-01	107	\N	8	0.8724	yolov8s-bytetrack-v1	2026-11-23 10:29:01+07	2026-11-23 10:30:48+07	2026-11-23 10:29:01+07	import	325	34	8.00	completed
697	PX0347	cam-01	\N	\N	8	0.8434	yolov8s-bytetrack-v1	2026-11-23 10:37:13+07	2026-11-23 10:40:13+07	2026-11-23 10:37:13+07	export	\N	8	8.00	completed
698	PX0348	cam-01	\N	\N	4	0.8286	yolov8s-bytetrack-v1	2026-11-23 10:57:46+07	2026-11-23 11:01:46+07	2026-11-23 10:57:46+07	export	\N	4	4.00	completed
699	PX0349	cam-01	\N	\N	5	0.8583	yolov8s-bytetrack-v1	2026-11-23 11:13:23+07	2026-11-23 11:17:23+07	2026-11-23 11:13:23+07	export	\N	23	5.00	completed
700	PX0350	cam-01	\N	\N	6	0.9324	yolov8s-bytetrack-v1	2026-11-23 11:20:43+07	2026-11-23 11:22:43+07	2026-11-23 11:20:43+07	export	\N	2	6.00	completed
701	PX0351	cam-01	\N	\N	8	0.8873	yolov8s-bytetrack-v1	2026-11-23 15:54:37+07	2026-11-23 15:56:37+07	2026-11-23 15:54:37+07	export	\N	8	8.00	completed
702	PX0352	cam-01	\N	\N	6	0.8806	yolov8s-bytetrack-v1	2026-11-23 16:08:08+07	2026-11-23 16:10:08+07	2026-11-23 16:08:08+07	export	\N	10	6.00	completed
703	DEM0351	cam-01	108	\N	12	0.8816	yolov8s-bytetrack-v1	2026-11-24 08:22:25+07	2026-11-24 08:25:22+07	2026-11-24 08:22:25+07	import	326	44	12.00	completed
704	DEM0352	cam-01	108	\N	20	0.8979	yolov8s-bytetrack-v1	2026-11-24 08:30:22+07	2026-11-24 08:33:00+07	2026-11-24 08:30:22+07	import	327	48	20.00	completed
705	DEM0353	cam-01	109	\N	30	0.9098	yolov8s-bytetrack-v1	2026-11-24 08:33:50+07	2026-11-24 08:37:21+07	2026-11-24 08:33:50+07	import	328	9	30.00	completed
706	DEM0354	cam-01	109	\N	30	0.8495	yolov8s-bytetrack-v1	2026-11-24 08:43:21+07	2026-11-24 08:46:53+07	2026-11-24 08:43:21+07	import	329	11	30.00	completed
707	DEM0355	cam-01	109	\N	50	0.8654	yolov8s-bytetrack-v1	2026-11-24 08:48:53+07	2026-11-24 08:50:54+07	2026-11-24 08:48:53+07	import	330	8	50.00	completed
708	PX0353	cam-01	\N	\N	4	0.8243	yolov8s-bytetrack-v1	2026-11-24 10:32:26+07	2026-11-24 10:36:26+07	2026-11-24 10:32:26+07	export	\N	10	4.00	completed
709	PX0354	cam-01	\N	\N	5	0.8642	yolov8s-bytetrack-v1	2026-11-24 11:24:42+07	2026-11-24 11:27:42+07	2026-11-24 11:24:42+07	export	\N	8	5.00	completed
710	PX0355	cam-01	\N	\N	8	0.8700	yolov8s-bytetrack-v1	2026-11-24 14:55:39+07	2026-11-24 15:00:39+07	2026-11-24 14:55:39+07	export	\N	5	8.00	completed
711	DEM0356	cam-01	110	\N	22	0.9289	yolov8s-bytetrack-v1	2026-11-25 07:55:01+07	2026-11-25 07:58:30+07	2026-11-25 07:55:01+07	import	331	23	22.00	completed
712	DEM0357	cam-01	110	\N	25	0.9499	yolov8s-bytetrack-v1	2026-11-25 08:03:30+07	2026-11-25 08:05:25+07	2026-11-25 08:03:30+07	import	332	22	25.00	completed
713	DEM0358	cam-01	110	\N	12	0.9053	yolov8s-bytetrack-v1	2026-11-25 08:07:25+07	2026-11-25 08:10:25+07	2026-11-25 08:07:25+07	import	333	20	12.00	completed
714	DEM0359	cam-01	110	\N	14	0.8824	yolov8s-bytetrack-v1	2026-11-25 08:15:25+07	2026-11-25 08:17:25+07	2026-11-25 08:15:25+07	import	334	16	14.00	completed
715	DEM0360	cam-01	110	\N	18	0.8348	yolov8s-bytetrack-v1	2026-11-25 08:23:25+07	2026-11-25 08:26:22+07	2026-11-25 08:23:25+07	import	335	18	18.00	completed
716	DEM0361	cam-01	110	\N	10	0.8327	yolov8s-bytetrack-v1	2026-11-25 08:31:22+07	2026-11-25 08:35:05+07	2026-11-25 08:31:22+07	import	336	19	10.00	completed
717	DEM0362	cam-01	110	\N	12	0.9385	yolov8s-bytetrack-v1	2026-11-25 08:39:05+07	2026-11-25 08:40:44+07	2026-11-25 08:39:05+07	import	337	15	12.00	completed
718	PX0356	cam-01	\N	\N	5	0.8610	yolov8s-bytetrack-v1	2026-11-25 08:52:41+07	2026-11-25 08:55:41+07	2026-11-25 08:52:41+07	export	\N	12	5.00	completed
719	PX0357	cam-01	\N	\N	4	0.8862	yolov8s-bytetrack-v1	2026-11-25 08:56:41+07	2026-11-25 09:01:41+07	2026-11-25 08:56:41+07	export	\N	11	4.00	completed
720	PX0358	cam-01	\N	\N	4	0.8807	yolov8s-bytetrack-v1	2026-11-25 09:32:40+07	2026-11-25 09:37:40+07	2026-11-25 09:32:40+07	export	\N	60	4.00	completed
721	PX0359	cam-01	\N	\N	11	0.8454	yolov8s-bytetrack-v1	2026-11-25 10:12:22+07	2026-11-25 10:17:22+07	2026-11-25 10:12:22+07	export	\N	5	11.00	completed
722	DEM0363	cam-01	111	\N	14	0.8941	yolov8s-bytetrack-v1	2026-11-25 10:19:23+07	2026-11-25 10:23:20+07	2026-11-25 10:19:23+07	import	338	50	14.00	completed
723	DEM0364	cam-01	111	\N	10	0.8529	yolov8s-bytetrack-v1	2026-11-25 10:25:20+07	2026-11-25 10:28:32+07	2026-11-25 10:25:20+07	import	339	52	10.00	completed
724	DEM0365	cam-01	111	\N	8	0.9080	yolov8s-bytetrack-v1	2026-11-25 10:34:32+07	2026-11-25 10:36:24+07	2026-11-25 10:34:32+07	import	340	54	10.00	superseded
725	DEM0366	cam-02	111	\N	10	0.8356	yolov8s-bytetrack-v1	2026-11-25 10:38:24+07	2026-11-25 10:41:24+07	2026-11-25 10:38:24+07	import	340	54	10.00	completed
726	PX0360	cam-01	\N	\N	6	0.8279	yolov8s-bytetrack-v1	2026-11-25 11:16:37+07	2026-11-25 11:22:37+07	2026-11-25 11:16:37+07	export	\N	2	6.00	completed
727	PX0361	cam-01	\N	\N	4	0.8715	yolov8s-bytetrack-v1	2026-11-25 11:29:00+07	2026-11-25 11:32:00+07	2026-11-25 11:29:00+07	export	\N	59	4.00	completed
728	PX0362	cam-01	\N	\N	17	0.8580	yolov8s-bytetrack-v1	2026-11-25 11:32:00+07	2026-11-25 11:37:00+07	2026-11-25 11:32:00+07	export	\N	26	17.00	completed
729	PX0363	cam-01	\N	\N	4	0.8778	yolov8s-bytetrack-v1	2026-11-25 15:27:25+07	2026-11-25 15:32:25+07	2026-11-25 15:27:25+07	export	\N	12	4.00	completed
730	PX0364	cam-01	\N	\N	5	0.8206	yolov8s-bytetrack-v1	2026-11-25 15:27:45+07	2026-11-25 15:33:45+07	2026-11-25 15:27:45+07	export	\N	27	5.00	completed
731	PX0365	cam-01	\N	\N	4	0.9191	yolov8s-bytetrack-v1	2026-11-26 08:37:57+07	2026-11-26 08:42:57+07	2026-11-26 08:37:57+07	export	\N	40	4.00	completed
732	PX0366	cam-01	\N	\N	4	0.8376	yolov8s-bytetrack-v1	2026-11-26 09:00:57+07	2026-11-26 09:05:57+07	2026-11-26 09:00:57+07	export	\N	1	4.00	completed
733	DEM0367	cam-01	112	\N	25	0.8561	yolov8s-bytetrack-v1	2026-11-26 09:09:21+07	2026-11-26 09:11:17+07	2026-11-26 09:09:21+07	import	341	36	25.00	completed
734	DEM0368	cam-01	112	\N	70	0.9237	yolov8s-bytetrack-v1	2026-11-26 09:16:17+07	2026-11-26 09:20:08+07	2026-11-26 09:16:17+07	import	342	26	70.00	completed
735	DEM0369	cam-01	112	\N	20	0.8699	yolov8s-bytetrack-v1	2026-11-26 09:24:08+07	2026-11-26 09:26:43+07	2026-11-26 09:24:08+07	import	343	30	20.00	completed
736	DEM0370	cam-02	112	\N	20	0.8818	yolov8s-bytetrack-v1	2026-11-26 09:29:43+07	2026-11-26 09:32:53+07	2026-11-26 09:29:43+07	import	344	27	20.00	completed
737	PX0367	cam-01	\N	\N	7	0.8715	yolov8s-bytetrack-v1	2026-11-26 09:57:15+07	2026-11-26 10:03:15+07	2026-11-26 09:57:15+07	export	\N	9	7.00	completed
738	PX0368	cam-01	\N	\N	7	0.8755	yolov8s-bytetrack-v1	2026-11-26 10:03:52+07	2026-11-26 10:09:52+07	2026-11-26 10:03:52+07	export	\N	14	7.00	completed
740	PX0369	cam-01	\N	\N	5	0.8356	yolov8s-bytetrack-v1	2026-11-26 10:13:22+07	2026-11-26 10:15:22+07	2026-11-26 10:13:22+07	export	\N	30	5.00	completed
741	PX0370	cam-01	\N	\N	8	0.8861	yolov8s-bytetrack-v1	2026-11-26 10:14:52+07	2026-11-26 10:18:52+07	2026-11-26 10:14:52+07	export	\N	30	8.00	completed
742	PX0371	cam-02	\N	\N	6	0.8994	yolov8s-bytetrack-v1	2026-11-26 10:20:09+07	2026-11-26 10:22:09+07	2026-11-26 10:20:09+07	export	\N	29	6.00	completed
743	PX0372	cam-01	\N	\N	15	0.8714	yolov8s-bytetrack-v1	2026-11-26 10:20:52+07	2026-11-26 10:23:52+07	2026-11-26 10:20:52+07	export	\N	8	15.00	completed
744	PX0373	cam-01	\N	\N	4	0.9286	yolov8s-bytetrack-v1	2026-11-26 10:20:09+07	2026-11-26 10:25:09+07	2026-11-26 10:20:09+07	export	\N	11	4.00	completed
745	PX0374	cam-01	\N	\N	5	0.8320	yolov8s-bytetrack-v1	2026-11-26 10:35:31+07	2026-11-26 10:40:31+07	2026-11-26 10:35:31+07	export	\N	6	5.00	completed
739	DEM0371	cam-01	113	\N	27	0.9346	yolov8s-bytetrack-v1	2026-11-26 10:11:36+07	2026-11-26 10:14:43+07	2026-11-26 10:11:36+07	import	345	4	30.00	resolved_override
746	PX0375	cam-01	\N	\N	5	0.8521	yolov8s-bytetrack-v1	2026-11-26 10:45:31+07	2026-11-26 10:49:31+07	2026-11-26 10:45:31+07	export	\N	45	5.00	completed
747	PX0376	cam-01	\N	\N	4	0.8638	yolov8s-bytetrack-v1	2026-11-26 11:15:10+07	2026-11-26 11:20:10+07	2026-11-26 11:15:10+07	export	\N	5	4.00	completed
748	PX0377	cam-01	\N	\N	6	0.9141	yolov8s-bytetrack-v1	2026-11-26 14:18:29+07	2026-11-26 14:21:29+07	2026-11-26 14:18:29+07	export	\N	6	6.00	completed
749	PX0378	cam-01	\N	\N	7	0.9238	yolov8s-bytetrack-v1	2026-11-26 14:37:20+07	2026-11-26 14:41:20+07	2026-11-26 14:37:20+07	export	\N	5	7.00	completed
750	DEM0372	cam-01	115	\N	10	0.8503	yolov8s-bytetrack-v1	2026-11-27 07:46:25+07	2026-11-27 07:49:47+07	2026-11-27 07:46:25+07	import	349	49	10.00	completed
751	DEM0373	cam-01	114	\N	70	0.9367	yolov8s-bytetrack-v1	2026-11-27 07:50:30+07	2026-11-27 07:52:36+07	2026-11-27 07:50:30+07	import	346	5	70.00	completed
752	DEM0374	cam-01	115	\N	8	0.8778	yolov8s-bytetrack-v1	2026-11-27 07:54:47+07	2026-11-27 07:58:24+07	2026-11-27 07:54:47+07	import	350	58	8.00	completed
753	DEM0375	cam-01	114	\N	25	0.8514	yolov8s-bytetrack-v1	2026-11-27 07:57:36+07	2026-11-27 08:00:20+07	2026-11-27 07:57:36+07	import	347	12	25.00	completed
754	DEM0376	cam-01	114	\N	14	0.9110	yolov8s-bytetrack-v1	2026-11-27 08:06:20+07	2026-11-27 08:09:34+07	2026-11-27 08:06:20+07	import	348	13	14.00	completed
755	PX0379	cam-02	\N	\N	5	0.9301	yolov8s-bytetrack-v1	2026-11-27 09:22:32+07	2026-11-27 09:25:32+07	2026-11-27 09:22:32+07	export	\N	9	5.00	completed
756	PX0380	cam-01	\N	\N	6	0.9306	yolov8s-bytetrack-v1	2026-11-27 09:22:32+07	2026-11-27 09:28:32+07	2026-11-27 09:22:32+07	export	\N	26	6.00	completed
757	PX0381	cam-01	\N	\N	4	0.9331	yolov8s-bytetrack-v1	2026-11-27 10:20:57+07	2026-11-27 10:24:57+07	2026-11-27 10:20:57+07	export	\N	61	4.00	completed
758	PX0382	cam-01	\N	\N	5	0.8547	yolov8s-bytetrack-v1	2026-11-27 11:23:39+07	2026-11-27 11:27:39+07	2026-11-27 11:23:39+07	export	\N	15	5.00	completed
759	PX0383	cam-01	\N	\N	6	0.8260	yolov8s-bytetrack-v1	2026-11-27 14:13:16+07	2026-11-27 14:16:16+07	2026-11-27 14:13:16+07	export	\N	6	6.00	completed
760	PX0384	cam-01	\N	\N	5	0.9045	yolov8s-bytetrack-v1	2026-11-27 14:23:16+07	2026-11-27 14:27:16+07	2026-11-27 14:23:16+07	export	\N	26	5.00	completed
761	PX0385	cam-01	\N	\N	11	0.9183	yolov8s-bytetrack-v1	2026-11-27 14:34:07+07	2026-11-27 14:40:07+07	2026-11-27 14:34:07+07	export	\N	8	11.00	completed
762	DEM0377	cam-01	116	\N	22	0.9184	yolov8s-bytetrack-v1	2026-11-28 09:48:08+07	2026-11-28 09:50:07+07	2026-11-28 09:48:08+07	import	351	40	22.00	completed
763	DEM0378	cam-01	116	\N	18	0.9388	yolov8s-bytetrack-v1	2026-11-28 09:52:07+07	2026-11-28 09:53:45+07	2026-11-28 09:52:07+07	import	352	45	18.00	completed
764	PX0386	cam-01	\N	\N	6	0.8361	yolov8s-bytetrack-v1	2026-11-28 09:58:01+07	2026-11-28 10:01:01+07	2026-11-28 09:58:01+07	export	\N	60	6.00	completed
765	DEM0379	cam-01	116	\N	15	0.9019	yolov8s-bytetrack-v1	2026-11-28 09:59:45+07	2026-11-28 10:03:12+07	2026-11-28 09:59:45+07	import	353	38	15.00	completed
766	DEM0380	cam-01	116	\N	15	0.9034	yolov8s-bytetrack-v1	2026-11-28 10:07:12+07	2026-11-28 10:08:50+07	2026-11-28 10:07:12+07	import	354	39	15.00	completed
767	PX0387	cam-02	\N	\N	4	0.8981	yolov8s-bytetrack-v1	2026-11-28 10:08:41+07	2026-11-28 10:10:41+07	2026-11-28 10:08:41+07	export	\N	29	4.00	completed
768	DEM0381	cam-01	116	\N	20	0.8259	yolov8s-bytetrack-v1	2026-11-28 10:11:50+07	2026-11-28 10:15:41+07	2026-11-28 10:11:50+07	import	355	41	20.00	completed
769	PX0388	cam-01	\N	\N	6	0.9280	yolov8s-bytetrack-v1	2026-11-28 10:13:48+07	2026-11-28 10:15:48+07	2026-11-28 10:13:48+07	export	\N	1	6.00	completed
770	DEM0382	cam-01	116	\N	8	0.8411	yolov8s-bytetrack-v1	2026-11-28 10:20:41+07	2026-11-28 10:24:41+07	2026-11-28 10:20:41+07	import	356	43	8.00	completed
771	PX0389	cam-01	\N	\N	7	0.8344	yolov8s-bytetrack-v1	2026-11-28 10:29:16+07	2026-11-28 10:35:16+07	2026-11-28 10:29:16+07	export	\N	5	7.00	completed
772	PX0390	cam-01	\N	\N	5	0.8490	yolov8s-bytetrack-v1	2026-11-28 10:58:17+07	2026-11-28 11:04:17+07	2026-11-28 10:58:17+07	export	\N	8	5.00	completed
773	PX0391	cam-02	\N	\N	6	0.8544	yolov8s-bytetrack-v1	2026-11-28 13:31:53+07	2026-11-28 13:37:53+07	2026-11-28 13:31:53+07	export	\N	8	6.00	completed
774	PX0392	cam-02	\N	\N	25	0.8626	yolov8s-bytetrack-v1	2026-11-28 13:47:53+07	2026-11-28 13:53:53+07	2026-11-28 13:47:53+07	export	\N	5	25.00	completed
775	PX0393	cam-01	\N	\N	5	0.8368	yolov8s-bytetrack-v1	2026-11-28 13:58:39+07	2026-11-28 14:02:39+07	2026-11-28 13:58:39+07	export	\N	6	5.00	completed
776	PX0394	cam-01	\N	\N	7	0.9278	yolov8s-bytetrack-v1	2026-11-28 14:13:27+07	2026-11-28 14:18:27+07	2026-11-28 14:13:27+07	export	\N	11	7.00	completed
777	PX0395	cam-02	\N	\N	11	0.9389	yolov8s-bytetrack-v1	2026-11-28 15:09:07+07	2026-11-28 15:15:07+07	2026-11-28 15:09:07+07	export	\N	8	11.00	completed
778	PX0396	cam-02	\N	\N	5	0.9450	yolov8s-bytetrack-v1	2026-11-28 15:16:07+07	2026-11-28 15:19:07+07	2026-11-28 15:16:07+07	export	\N	35	5.00	completed
779	PX0397	cam-01	\N	\N	4	0.8608	yolov8s-bytetrack-v1	2026-11-28 15:17:07+07	2026-11-28 15:23:07+07	2026-11-28 15:17:07+07	export	\N	43	4.00	completed
780	DEM0383	cam-01	117	\N	35	0.8592	yolov8s-bytetrack-v1	2026-11-30 08:14:25+07	2026-11-30 08:17:59+07	2026-11-30 08:14:25+07	import	357	2	35.00	completed
781	DEM0384	cam-01	117	\N	40	0.9428	yolov8s-bytetrack-v1	2026-11-30 08:21:59+07	2026-11-30 08:24:11+07	2026-11-30 08:21:59+07	import	358	1	40.00	completed
782	DEM0385	cam-01	117	\N	20	0.8606	yolov8s-bytetrack-v1	2026-11-30 08:30:11+07	2026-11-30 08:33:16+07	2026-11-30 08:30:11+07	import	359	4	20.00	completed
783	PX0398	cam-01	\N	\N	4	0.8439	yolov8s-bytetrack-v1	2026-11-30 09:03:52+07	2026-11-30 09:08:52+07	2026-11-30 09:03:52+07	export	\N	9	4.00	completed
784	PX0399	cam-01	\N	\N	7	0.8427	yolov8s-bytetrack-v1	2026-11-30 09:31:39+07	2026-11-30 09:33:39+07	2026-11-30 09:31:39+07	export	\N	48	7.00	completed
785	PX0400	cam-02	\N	\N	5	0.8598	yolov8s-bytetrack-v1	2026-11-30 09:40:39+07	2026-11-30 09:45:39+07	2026-11-30 09:40:39+07	export	\N	6	5.00	completed
787	PX0401	cam-01	\N	\N	4	0.8978	yolov8s-bytetrack-v1	2026-11-30 10:10:18+07	2026-11-30 10:16:18+07	2026-11-30 10:10:18+07	export	\N	21	4.00	completed
788	DEM0387	cam-01	118	\N	12	0.8433	yolov8s-bytetrack-v1	2026-11-30 10:17:52+07	2026-11-30 10:19:22+07	2026-11-30 10:17:52+07	import	361	33	12.00	completed
786	DEM0386	cam-01	118	\N	32	0.9099	yolov8s-bytetrack-v1	2026-11-30 10:10:03+07	2026-11-30 10:13:52+07	2026-11-30 10:10:03+07	import	360	29	30.00	superseded
789	DEM0388	cam-01	118	\N	30	0.8505	yolov8s-bytetrack-v1	2026-11-30 10:15:52+07	2026-11-30 10:22:52+07	2026-11-30 10:15:52+07	import	360	29	30.00	completed
790	DEM0389	cam-02	118	\N	35	0.8375	yolov8s-bytetrack-v1	2026-11-30 10:22:22+07	2026-11-30 10:25:16+07	2026-11-30 10:22:22+07	import	362	28	35.00	completed
791	PX0402	cam-01	\N	\N	4	0.8603	yolov8s-bytetrack-v1	2026-11-30 10:24:18+07	2026-11-30 10:29:18+07	2026-11-30 10:24:18+07	export	\N	12	4.00	completed
793	PX0403	cam-01	\N	\N	4	0.9078	yolov8s-bytetrack-v1	2026-11-30 10:33:25+07	2026-11-30 10:38:25+07	2026-11-30 10:33:25+07	export	\N	20	4.00	completed
794	PX0404	cam-01	\N	\N	5	0.8299	yolov8s-bytetrack-v1	2026-11-30 11:16:37+07	2026-11-30 11:21:37+07	2026-11-30 11:16:37+07	export	\N	22	5.00	completed
792	DEM0390	cam-01	118	\N	13	0.9030	yolov8s-bytetrack-v1	2026-11-30 10:28:16+07	2026-11-30 10:31:11+07	2026-11-30 10:28:16+07	import	363	30	15.00	resolved_override
795	PX0405	cam-01	\N	\N	4	0.9409	yolov8s-bytetrack-v1	2026-11-30 14:33:13+07	2026-11-30 14:38:13+07	2026-11-30 14:33:13+07	export	\N	18	4.00	completed
796	PX0406	cam-01	\N	\N	5	0.9251	yolov8s-bytetrack-v1	2026-11-30 14:51:49+07	2026-11-30 14:57:49+07	2026-11-30 14:51:49+07	export	\N	48	5.00	completed
797	PX0407	cam-01	\N	\N	6	0.8689	yolov8s-bytetrack-v1	2026-11-30 16:10:34+07	2026-11-30 16:13:34+07	2026-11-30 16:10:34+07	export	\N	6	6.00	completed
798	DEM0391	cam-01	119	\N	90	0.9437	yolov8s-bytetrack-v1	2026-12-01 07:54:01+07	2026-12-01 07:57:30+07	2026-12-01 07:54:01+07	import	364	8	90.00	completed
799	DEM0392	cam-01	120	\N	20	0.9446	yolov8s-bytetrack-v1	2026-12-01 08:03:13+07	2026-12-01 08:04:57+07	2026-12-01 08:03:13+07	import	368	42	20.00	completed
800	DEM0393	cam-01	119	\N	60	0.9017	yolov8s-bytetrack-v1	2026-12-01 08:03:30+07	2026-12-01 08:05:50+07	2026-12-01 08:03:30+07	import	365	10	60.00	completed
801	DEM0394	cam-01	120	\N	25	0.8386	yolov8s-bytetrack-v1	2026-12-01 08:08:57+07	2026-12-01 08:11:48+07	2026-12-01 08:08:57+07	import	369	48	25.00	completed
802	DEM0395	cam-01	119	\N	50	0.8433	yolov8s-bytetrack-v1	2026-12-01 08:11:50+07	2026-12-01 08:15:18+07	2026-12-01 08:11:50+07	import	366	6	50.00	completed
803	DEM0396	cam-01	120	\N	8	0.8214	yolov8s-bytetrack-v1	2026-12-01 08:17:48+07	2026-12-01 08:20:35+07	2026-12-01 08:17:48+07	import	370	43	8.00	completed
804	DEM0397	cam-01	119	\N	20	0.8519	yolov8s-bytetrack-v1	2026-12-01 08:21:18+07	2026-12-01 08:22:51+07	2026-12-01 08:21:18+07	import	367	7	20.00	completed
805	PX0408	cam-01	\N	\N	6	0.8202	yolov8s-bytetrack-v1	2026-12-01 09:51:57+07	2026-12-01 09:55:57+07	2026-12-01 09:51:57+07	export	\N	12	6.00	completed
806	PX0409	cam-01	\N	\N	5	0.8845	yolov8s-bytetrack-v1	2026-12-01 10:24:37+07	2026-12-01 10:29:37+07	2026-12-01 10:24:37+07	export	\N	48	5.00	completed
807	PX0410	cam-01	\N	\N	13	0.9302	yolov8s-bytetrack-v1	2026-12-01 10:42:28+07	2026-12-01 10:47:28+07	2026-12-01 10:42:28+07	export	\N	8	13.00	completed
808	PX0411	cam-01	\N	\N	5	0.9372	yolov8s-bytetrack-v1	2026-12-01 16:03:55+07	2026-12-01 16:05:55+07	2026-12-01 16:03:55+07	export	\N	10	5.00	completed
810	DEM0399	cam-01	122	\N	14	0.8535	yolov8s-bytetrack-v1	2026-12-02 08:06:45+07	2026-12-02 08:09:40+07	2026-12-02 08:06:45+07	import	374	21	14.00	completed
811	DEM0400	cam-02	122	\N	18	0.9368	yolov8s-bytetrack-v1	2026-12-02 08:13:40+07	2026-12-02 08:16:31+07	2026-12-02 08:13:40+07	import	375	15	18.00	completed
812	DEM0401	cam-01	122	\N	18	0.8872	yolov8s-bytetrack-v1	2026-12-02 08:21:31+07	2026-12-02 08:24:51+07	2026-12-02 08:21:31+07	import	376	25	18.00	completed
813	DEM0402	cam-01	122	\N	12	0.9414	yolov8s-bytetrack-v1	2026-12-02 08:28:51+07	2026-12-02 08:31:32+07	2026-12-02 08:28:51+07	import	377	20	12.00	completed
814	DEM0403	cam-01	122	\N	12	0.8549	yolov8s-bytetrack-v1	2026-12-02 08:37:32+07	2026-12-02 08:40:18+07	2026-12-02 08:37:32+07	import	378	17	12.00	completed
815	DEM0404	cam-01	122	\N	14	0.9347	yolov8s-bytetrack-v1	2026-12-02 08:46:18+07	2026-12-02 08:48:39+07	2026-12-02 08:46:18+07	import	379	14	14.00	completed
809	DEM0398	cam-01	122	\N	11	0.9475	yolov8s-bytetrack-v1	2026-12-02 07:59:35+07	2026-12-02 08:02:45+07	2026-12-02 07:59:35+07	import	373	19	14.00	resolved_override
816	DEM0405	cam-01	123	\N	16	0.8827	yolov8s-bytetrack-v1	2026-12-02 09:53:36+07	2026-12-02 09:57:12+07	2026-12-02 09:53:36+07	import	380	59	16.00	completed
817	PX0412	cam-01	\N	\N	4	0.9197	yolov8s-bytetrack-v1	2026-12-02 09:56:48+07	2026-12-02 09:59:48+07	2026-12-02 09:56:48+07	export	\N	60	4.00	completed
818	PX0413	cam-01	\N	\N	4	0.8424	yolov8s-bytetrack-v1	2026-12-02 09:57:48+07	2026-12-02 10:01:48+07	2026-12-02 09:57:48+07	export	\N	52	4.00	completed
819	DEM0406	cam-02	123	\N	30	0.8671	yolov8s-bytetrack-v1	2026-12-02 10:00:12+07	2026-12-02 10:02:47+07	2026-12-02 10:00:12+07	import	381	60	30.00	completed
820	PX0414	cam-01	\N	\N	8	0.9454	yolov8s-bytetrack-v1	2026-12-02 10:00:39+07	2026-12-02 10:05:39+07	2026-12-02 10:00:39+07	export	\N	6	8.00	completed
821	DEM0407	cam-01	123	\N	16	0.9124	yolov8s-bytetrack-v1	2026-12-02 10:08:47+07	2026-12-02 10:12:30+07	2026-12-02 10:08:47+07	import	382	53	16.00	completed
822	DEM0408	cam-01	123	\N	10	0.8712	yolov8s-bytetrack-v1	2026-12-02 10:16:30+07	2026-12-02 10:20:14+07	2026-12-02 10:16:30+07	import	383	55	10.00	completed
823	DEM0409	cam-01	123	\N	10	0.8857	yolov8s-bytetrack-v1	2026-12-02 10:22:14+07	2026-12-02 10:25:01+07	2026-12-02 10:22:14+07	import	384	57	10.00	completed
824	DEM0410	cam-01	123	\N	10	0.8419	yolov8s-bytetrack-v1	2026-12-02 10:31:01+07	2026-12-02 10:33:53+07	2026-12-02 10:31:01+07	import	385	61	10.00	completed
826	DEM0412	cam-01	123	\N	8	0.8201	yolov8s-bytetrack-v1	2026-12-02 10:45:28+07	2026-12-02 10:47:04+07	2026-12-02 10:45:28+07	import	387	58	8.00	completed
827	DEM0413	cam-01	123	\N	8	0.9385	yolov8s-bytetrack-v1	2026-12-02 10:50:04+07	2026-12-02 10:52:09+07	2026-12-02 10:50:04+07	import	388	56	8.00	completed
825	DEM0411	cam-01	123	\N	7	0.8534	yolov8s-bytetrack-v1	2026-12-02 10:37:53+07	2026-12-02 10:40:28+07	2026-12-02 10:37:53+07	import	386	51	8.00	superseded
828	DEM0414	cam-02	123	\N	8	0.8876	yolov8s-bytetrack-v1	2026-12-02 10:42:28+07	2026-12-02 10:52:28+07	2026-12-02 10:42:28+07	import	386	51	8.00	completed
829	PX0415	cam-01	\N	\N	4	0.8622	yolov8s-bytetrack-v1	2026-12-02 11:07:31+07	2026-12-02 11:10:31+07	2026-12-02 11:07:31+07	export	\N	9	4.00	completed
830	DEM0415	cam-01	124	\N	10	0.9466	yolov8s-bytetrack-v1	2026-12-03 08:07:52+07	2026-12-03 08:09:35+07	2026-12-03 08:07:52+07	import	389	34	10.00	completed
831	DEM0416	cam-01	124	\N	20	0.8633	yolov8s-bytetrack-v1	2026-12-03 08:15:35+07	2026-12-03 08:19:05+07	2026-12-03 08:15:35+07	import	390	36	20.00	completed
832	DEM0417	cam-02	124	\N	15	0.8450	yolov8s-bytetrack-v1	2026-12-03 08:21:05+07	2026-12-03 08:23:19+07	2026-12-03 08:21:05+07	import	391	27	15.00	completed
833	PX0416	cam-01	\N	\N	5	0.8765	yolov8s-bytetrack-v1	2026-12-03 08:28:47+07	2026-12-03 08:34:47+07	2026-12-03 08:28:47+07	export	\N	20	5.00	completed
834	PX0417	cam-01	\N	\N	5	0.8649	yolov8s-bytetrack-v1	2026-12-03 08:54:56+07	2026-12-03 08:56:56+07	2026-12-03 08:54:56+07	export	\N	35	5.00	completed
835	PX0418	cam-01	\N	\N	5	0.8405	yolov8s-bytetrack-v1	2026-12-03 08:59:13+07	2026-12-03 09:02:13+07	2026-12-03 08:59:13+07	export	\N	6	5.00	completed
836	PX0419	cam-01	\N	\N	8	0.8760	yolov8s-bytetrack-v1	2026-12-03 09:37:28+07	2026-12-03 09:43:28+07	2026-12-03 09:37:28+07	export	\N	8	8.00	completed
837	DEM0418	cam-01	125	\N	14	0.8832	yolov8s-bytetrack-v1	2026-12-03 10:16:06+07	2026-12-03 10:19:36+07	2026-12-03 10:16:06+07	import	392	3	14.00	completed
838	PX0420	cam-01	\N	\N	7	0.8662	yolov8s-bytetrack-v1	2026-12-03 10:26:39+07	2026-12-03 10:31:39+07	2026-12-03 10:26:39+07	export	\N	5	7.00	completed
839	PX0421	cam-01	\N	\N	10	0.9465	yolov8s-bytetrack-v1	2026-12-03 10:51:08+07	2026-12-03 10:56:08+07	2026-12-03 10:51:08+07	export	\N	26	10.00	completed
840	PX0422	cam-02	\N	\N	4	0.9061	yolov8s-bytetrack-v1	2026-12-04 09:11:13+07	2026-12-04 09:13:13+07	2026-12-04 09:11:13+07	export	\N	35	5.00	needs_review
841	PX0423	cam-02	\N	\N	6	0.8774	yolov8s-bytetrack-v1	2026-12-04 10:00:21+07	2026-12-04 10:06:21+07	2026-12-04 10:00:21+07	export	\N	5	6.00	completed
842	PX0424	cam-01	\N	\N	4	0.8256	yolov8s-bytetrack-v1	2026-12-04 10:07:21+07	2026-12-04 10:12:21+07	2026-12-04 10:07:21+07	export	\N	8	4.00	completed
843	PX0425	cam-02	\N	\N	6	0.9078	yolov8s-bytetrack-v1	2026-12-04 10:38:10+07	2026-12-04 10:44:10+07	2026-12-04 10:38:10+07	export	\N	28	6.00	completed
844	PX0426	cam-01	\N	\N	4	0.8572	yolov8s-bytetrack-v1	2026-12-04 10:46:10+07	2026-12-04 10:50:10+07	2026-12-04 10:46:10+07	export	\N	7	4.00	completed
845	PX0427	cam-01	\N	\N	6	0.8965	yolov8s-bytetrack-v1	2026-12-04 10:47:10+07	2026-12-04 10:53:10+07	2026-12-04 10:47:10+07	export	\N	30	6.00	completed
846	PX0428	cam-01	\N	\N	7	0.9094	yolov8s-bytetrack-v1	2026-12-04 10:48:20+07	2026-12-04 10:53:20+07	2026-12-04 10:48:20+07	export	\N	29	7.00	completed
847	PX0429	cam-02	\N	\N	4	0.9143	yolov8s-bytetrack-v1	2026-12-04 10:52:20+07	2026-12-04 10:58:20+07	2026-12-04 10:52:20+07	export	\N	48	4.00	completed
848	PX0430	cam-01	\N	\N	5	0.9464	yolov8s-bytetrack-v1	2026-12-04 11:09:15+07	2026-12-04 11:12:15+07	2026-12-04 11:09:15+07	export	\N	27	5.00	completed
849	PX0431	cam-01	\N	\N	6	0.9499	yolov8s-bytetrack-v1	2026-12-04 11:35:48+07	2026-12-04 11:39:48+07	2026-12-04 11:35:48+07	export	\N	41	6.00	completed
850	PX0432	cam-01	\N	\N	4	0.9214	yolov8s-bytetrack-v1	2026-12-04 13:37:56+07	2026-12-04 13:40:56+07	2026-12-04 13:37:56+07	export	\N	48	4.00	completed
851	PX0433	cam-01	\N	\N	4	0.9205	yolov8s-bytetrack-v1	2026-12-04 14:22:00+07	2026-12-04 14:24:00+07	2026-12-04 14:22:00+07	export	\N	38	4.00	completed
852	DEM0419	cam-01	126	\N	35	0.9226	yolov8s-bytetrack-v1	2026-12-04 18:06:37.622284+07	2026-12-04 18:09:23.622284+07	2026-12-04 18:06:37.622284+07	import	393	12	35.00	completed
853	DEM0420	cam-01	126	\N	33	0.8716	yolov8s-bytetrack-v1	2026-12-04 18:13:23.622284+07	2026-12-04 18:16:29.622284+07	2026-12-04 18:13:23.622284+07	import	394	9	35.00	needs_review
\.


--
-- Data for Name: import_receipts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.import_receipts (id, receipt_code, store_location, image_path, ocr_raw_text, ocr_confidence, status, received_at, receipt_date, created_at, source_type) FROM stdin;
1	PN0001	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #1\nNgày nhập: 11/09/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nDầu gội Clear men 630g 8 L260811A 09/08/2029\nNgười giao hàng: Người nhận hàng:	0.9356	reconciled	2026-09-11 08:22:07+07	\N	2026-09-11 08:22:07+07	ocr
2	PN0002	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #2\nNgày nhập: 12/09/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nTương ớt Chinsu 250g 10 L260818A 12/02/2028\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-09-12 08:31:39+07	\N	2026-09-12 08:31:39+07	ocr
3	PN0003	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #3\nNgày nhập: 14/09/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nMì ly Modern lẩu thái 14 L260805A 26/01/2027\nNgười giao hàng: Người nhận hàng:	0.9467	reconciled	2026-09-14 08:53:14+07	\N	2026-09-14 08:53:14+07	ocr
4	PN0004	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #4\nNgày nhập: 15/09/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nCoca-Cola chai 390ml 30 L260808A 02/05/2027\nNgười giao hàng: Người nhận hàng:	0.9755	reconciled	2026-09-15 08:27:34+07	\N	2026-09-15 08:27:34+07	ocr
5	PN0005	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #5\nNgày nhập: 15/09/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nNuoc tuong Maggi 300ml 12 L260817A 31/01/2028\nDuong cat trang Bien Hoa 1kg 20 L260810A 09/08/2028\nNgười giao hàng: Người nhận hàng:	0.9586	reconciled	2026-09-15 08:33:05+07	\N	2026-09-15 08:33:05+07	ocr
6	PN0006	Công ty CP Thương mại Hưng Thịnh	\N	PHIẾU NHẬP HÀNG #6\nNgày nhập: 16/09/2026\nĐại lý: Công ty CP Thương mại Hưng Thịnh\nTên sản phẩm Số lượng Mã lô HSD\nSnack Lay's vị tự nhiên 14 L260814A 17/03/2027\nKẹo Cool Air bạc hà 8 L260820A 04/02/2028\nNgười giao hàng: Người nhận hàng:	0.9438	reconciled	2026-09-16 08:44:22+07	\N	2026-09-16 08:44:22+07	ocr
7	PN0007	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #7\nNgày nhập: 16/09/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nBột giặt oriel 3kg 12 L260809A 12/08/2029\nNuoc xa Comfort 1.5L 10 L260824A 26/08/2029\nKem đánh răng P/S 230g 12 L260826A 21/08/2029\nNuoc lau san Sunlight 1L 10 L260814A 08/08/2029\nDẦU GỘI SUNSILK 650G 8 L260820A 25/08/2029\nSữa tắm Lifebuoy 850g 8 L260823A 20/08/2029\nNgười giao hàng: Người nhận hàng:	0.9813	reconciled	2026-09-16 09:13:56+07	\N	2026-09-16 09:13:56+07	ocr
8	PN0008	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #8\nNgày nhập: 17/09/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSua tuoi TH True Milk it duong 1L 20 L260823A 16/02/2027\nNgười giao hàng: Người nhận hàng:	0.9568	reconciled	2026-09-17 08:38:27+07	\N	2026-09-17 08:38:27+07	ocr
9	PN0009	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #9\nNgày nhập: 17/09/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nGạo thơm Jasmine bao 10kg 25 L260811A 16/08/2027\nMì Kokorni tôm chua cay 20 L260815A 17/02/2027\nNgười giao hàng: Người nhận hàng:	0.9744	reconciled	2026-09-17 09:00:12+07	\N	2026-09-17 09:00:12+07	ocr
10	PN0010	Đại lý Nước giải khát Minh Phát	\N	\N	\N	reconciled	2026-09-18 08:16:25+07	\N	2026-09-18 08:16:25+07	manual
11	PN0011	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #11\nNgày nhập: 19/09/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nNước mắm Chinsu 500ml 25 L260907A 06/09/2028\nHạt nêm Knorr thịt thăn xương ống 900g 14 L260826A 11/08/2028\nDau an Simply 1L 15 L260830A 13/02/2028\nMuối i-ốt Bạc Liêu 500g 8 L260816A 09/08/2029\nNgười giao hàng: Người nhận hàng:	0.9623	reconciled	2026-09-19 08:14:49+07	\N	2026-09-19 08:14:49+07	ocr
12	PN0012	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #12\nNgày nhập: 21/09/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nCháo ăn liền Gấu Đỏ 10 L260830A 25/05/2027\nGạ0 ST25 túi 5kg 25 L260916A 15/09/2027\nMì Omachi sốt bò hầm 30 L260902A 20/02/2027\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-09-21 08:46:05+07	\N	2026-09-21 08:46:05+07	ocr
13	PN0013	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #13\nNgày nhập: 21/09/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa đậu nành Fami 20 L260906A 12/06/2027\nNgười giao hàng: Người nhận hàng:	0.9259	reconciled	2026-09-21 09:22:22+07	\N	2026-09-21 09:22:22+07	ocr
14	PN0014	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #14\nNgày nhập: 22/09/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nNước suối Lavie 70 L260915A 02/09/2028\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-09-22 08:47:29+07	\N	2026-09-22 08:47:29+07	ocr
15	PN0015	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #15\nNgày nhập: 22/09/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nDầu ăn Neptune 1L 15 L260907A 03/03/2028\nDầu ăn Tường An C0oking 1L 12 L260826A 18/02/2028\nNgười giao hàng: Người nhận hàng:	0.9781	reconciled	2026-09-22 08:51:48+07	\N	2026-09-22 08:51:48+07	ocr
16	PN0016	Công ty CP Thương mại Hưng Thịnh	\N	\N	\N	reconciled	2026-09-23 07:46:36+07	\N	2026-09-23 07:46:36+07	manual
17	PN0017	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #17\nNgày nhập: 23/09/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nBột giặt Omo 3kg 16 L260916A 10/09/2029\nNuoc xa Comfort 1.5L 12 L260905A 09/09/2029\nGiấy vệ sinh Pulppy 10 cuộn 25 L260825A\nNuoc rua chen Sunlight 750g 14 L260825A 16/08/2029\nBot giat Surf huong nuoc hoa 3kg 8 L260903A 26/08/2029\nNước lou sàn Sunlight 1L 8 L260819A 25/08/2029\nNgười giao hàng: Người nhận hàng:	0.9697	reconciled	2026-09-23 08:35:44+07	\N	2026-09-23 08:35:44+07	ocr
19	PN0019	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #19\nNgày nhập: 24/09/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa tươl Vinamilk 100% có đường 1L 35 L260901A 04/02/2027\nSữa tươi TH True Milk ít đường 20 L260817A 21/02/2027\nNgười giao hàng: Người nhận hàng:	0.9577	reconciled	2026-09-24 09:58:26+07	\N	2026-09-24 09:58:26+07	ocr
18	PN0018	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #18\nNgày nhập: 24/09/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nMi 3 Mien ga 30 L260830A 16/02/2027\nPhở bò ăn liền Vifon 16 L260830A 24/02/2027\nMÌ HẢO HẢO TÔM CHUA CAY 80 L260905A 02/03/2027\nMi Kokomi tom chua cay 30 L260831A 21/02/2027\nMiến dong Phú Hương 10 L260830A 18/02/2028\nMì Hảo Hảo sa tế hành 20 L260913A 07/03/2027\nHủ tiếu Nam Vang Vifon 10 L260919A 11/03/2027\nNgười giao hàng: Người nhận hàng:	0.9590	reconciled	2026-09-24 09:30:43+07	\N	2026-09-24 09:30:43+07	ocr
20	PN0020	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #20\nNgày nhập: 25/09/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nKhăn giấy rút Bless You 12 L260812A\nKem danh rang P/S 230g 12 L260827A 25/08/2029\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-09-25 08:30:55+07	\N	2026-09-25 08:30:55+07	ocr
21	PN0021	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #21\nNgày nhập: 25/09/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nCoca-Cola chai 390ml 35 L260910A 29/05/2027\nTrà xanh không độ 455ml 30 L260918A 12/09/2027\nNgười giao hàng: Người nhận hàng:	0.9517	reconciled	2026-09-25 10:10:22+07	\N	2026-09-25 10:10:22+07	ocr
22	PN0022	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #22\nNgày nhập: 26/09/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nNuoc mam Nam Ngu 500ml 25 L260822A 13/08/2028\nĐường cát trắng Biên Hòa 1kg 30 L260817A 29/07/2028\nBột ngọt ojinomoto 400g 12 L260914A 06/09/2029\nMuoi i-ot Bac Lieu 500g 10 L260916A 10/09/2029\nNgười giao hàng: Người nhận hàng:	0.9466	reconciled	2026-09-26 09:54:34+07	\N	2026-09-26 09:54:34+07	ocr
23	PN0023	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #23\nNgày nhập: 28/09/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa đặc Ông Thọ lon 380g 12 L260917A 03/03/2028\nNgười giao hàng: Người nhận hàng:	0.9693	reconciled	2026-09-28 08:49:16+07	\N	2026-09-28 08:49:16+07	ocr
24	PN0024	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #24\nNgày nhập: 29/09/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nNước suối Aquafina 500ml 50 L260922A 10/09/2028\nNgười giao hàng: Người nhận hàng:	0.9537	reconciled	2026-09-29 08:10:01+07	\N	2026-09-29 08:10:01+07	ocr
25	PN0025	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #25\nNgày nhập: 29/09/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nNuoc mam Chinsu 500ml 20 L260913A 03/09/2028\nTương ớt Chinsu 10 L260920A 23/03/2028\nNgười giao hàng: Người nhận hàng:	0.9468	reconciled	2026-09-29 09:27:40+07	\N	2026-09-29 09:27:40+07	ocr
26	PN0026	Công ty CP Thương mại Hưng Thịnh	\N	PHIẾU NHẬP HÀNG #26\nNgày nhập: 30/09/2026\nĐại lý: Công ty CP Thương mại Hưng Thịnh\nTên sản phẩm Số lượng Mã lô HSD\nKẹo Mentos bạc hà 14 L260916A 01/03/2028\nSnack Oishi khoai tây 25 L260822A 21/03/2027\nBánh Solite hộp 16 L260915A 07/06/2027\nKẹo Cool Air bạc hà 10 L260918A 08/03/2028\nBanh AFC dinh duong 8 L260901A 03/07/2027\nNgười giao hàng: Người nhận hàng:	0.9643	reconciled	2026-09-30 07:39:55+07	\N	2026-09-30 07:39:55+07	ocr
27	PN0027	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #27\nNgày nhập: 30/09/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nBột giặt Ariel 3kg 14 L260827A 16/08/2029\nGIẤY VỆ SINH PULPPY 10 CUỘN 35 L260726A\nDẦU GỘI SUNSILK 650G 12 L260908A 09/09/2029\nKem danh rang P/S 230g 10 L260917A 07/09/2029\nSữa tắm Lifebuoy 850g 8 L260830A 05/09/2029\nNuoc tay bon cau Vim 880ml 8 L260911A 17/09/2029\nNgười giao hàng: Người nhận hàng:	0.9616	reconciled	2026-09-30 10:11:36+07	\N	2026-09-30 10:11:36+07	ocr
28	PN0028	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #28\nNgày nhập: 01/10/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSua dau nanh Fami 200ml 25 L260918A 05/06/2027\nNgười giao hàng: Người nhận hàng:	0.9502	reconciled	2026-10-01 09:29:10+07	\N	2026-10-01 09:29:10+07	ocr
29	PN0029	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #29\nNgày nhập: 01/10/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nHủ tiếu Nam Vang Vifon 14 L260902A 19/02/2027\nMì Hảo Hảo tôrn chua cay 70 L260826A 03/03/2027\nCháo ăn liền Gấu Đỏ 8 L260910A 31/05/2027\nNgười giao hàng: Người nhận hàng:	0.9587	reconciled	2026-10-01 09:33:28+07	\N	2026-10-01 09:33:28+07	ocr
30	PN0030	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #30\nNgày nhập: 02/10/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nNước rửa chén Sunllght 750g 16 L260905A 01/09/2029\nBot giat Omo 3kg 12 L260923A 16/09/2029\nNước tẩy bồn cầu Vim 880ml 10 L260904A 12/09/2029\nNgười giao hàng: Người nhận hàng:	0.9527	reconciled	2026-10-02 09:04:22+07	\N	2026-10-02 09:04:22+07	ocr
31	PN0031	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #31\nNgày nhập: 02/10/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nCà phê hòa tan G7 3in1 18 L260905A 04/03/2028\nNƯỚC KHOÁNG VĨNH HẢO 500ML 25 L260903A 26/08/2028\nPepsi lon 330ml 50 L260927A 29/09/2027\nNuoc suoi Lavie 500ml 50 L260925A 15/09/2028\nNước suối Aquafina 500ml 40 L260920A 02/09/2028\nNước tăng lực Sting dâu 330ml 30 L260914A 09/09/2027\nNgười giao hàng: Người nhận hàng:	0.9569	reconciled	2026-10-02 09:05:05+07	\N	2026-10-02 09:05:05+07	ocr
32	PN0032	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #32\nNgày nhập: 03/10/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nHạt nêm Knorr thịt thăn xương ống 900g 20 L260910A 26/08/2028\nNước tương Maggi 300ml 12 L260825A 14/02/2028\nNƯỚC MẮM CHINSU 500ML 20 L260928A 12/09/2028\nDầu ăn Tường An Cooking 1L 16 L260910A 12/03/2028\nDầu ăn Simply 1L 20 L260928A 18/03/2028\nNước mắm Nam Ngư 500ml 20 L260921A 19/09/2028\nBột ngọt Ajinomot0 400g 12 L260915A 01/09/2029\nNgười giao hàng: Người nhận hàng:	0.9565	reconciled	2026-10-03 10:11:23+07	\N	2026-10-03 10:11:23+07	ocr
96	PN0096	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #96\nNgày nhập: 16/11/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa đặc Ông Thọ lon 380g 14 L261015A 05/04/2028\nNgười giao hàng: Người nhận hàng:	0.9637	reconciled	2026-11-16 09:28:31+07	\N	2026-11-16 09:28:31+07	ocr
33	PN0033	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #33\nNgày nhập: 05/10/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nPhở bò ăn liền Vifon 16 L260906A 12/03/2027\nMi 3 Mien ga 25 L260826A 03/03/2027\nGạo ST25 túi 5kg 35 L260911A 10/09/2027\nMi ly Modern lau thai 12 L260901A 23/02/2027\nNgười giao hàng: Người nhận hàng:	0.9633	reconciled	2026-10-05 07:37:42+07	\N	2026-10-05 07:37:42+07	ocr
34	PN0034	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #34\nNgày nhập: 05/10/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa tươi Vinamilk 100% có đường 1L 35 L260912A 11/02/2027\nNgười giao hàng: Người nhận hàng:	0.9439	reconciled	2026-10-05 08:26:11+07	\N	2026-10-05 08:26:11+07	ocr
35	PN0035	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #35\nNgày nhập: 06/10/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nCoca-Cola chai 390ml 30 L260908A 14/06/2027\nCoca-Cola lon 330ml 60 L260923A 27/09/2027\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-10-06 08:25:36+07	\N	2026-10-06 08:25:36+07	ocr
36	PN0036	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #36\nNgày nhập: 06/10/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nDầu ăn Neptune 1L 20 L260910A 22/02/2028\nTương ớt Chinsu 250g 12 L260911A 27/02/2028\nNgười giao hàng: Người nhận hàng:	0.9798	reconciled	2026-10-06 09:55:40+07	\N	2026-10-06 09:55:40+07	ocr
37	PN0037	Chành hoá phẩm Phú Lộc	\N	\N	\N	reconciled	2026-10-07 08:28:09+07	\N	2026-10-07 08:28:09+07	manual
38	PN0038	Công ty CP Thương mại Hưng Thịnh	\N	\N	\N	reconciled	2026-10-07 09:19:49+07	\N	2026-10-07 09:19:49+07	manual
39	PN0039	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #39\nNgày nhập: 08/10/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa đặc Ông Thọ lon 380g 16 L260923A 10/03/2028\nSua tuoi TH True Milk it duong 1L 25 L260922A 18/03/2027\nNgười giao hàng: Người nhận hàng:	0.9530	reconciled	2026-10-08 07:46:43+07	\N	2026-10-08 07:46:43+07	ocr
40	PN0040	Nhà phân phối Sài Gòn Food	\N	\N	\N	reconciled	2026-10-08 08:52:55+07	\N	2026-10-08 08:52:55+07	manual
42	PN0042	Chành hoá phẩm Phú Lộc	\N	\N	\N	reconciled	2026-10-09 09:51:40+07	\N	2026-10-09 09:51:40+07	manual
41	PN0041	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #41\nNgày nhập: 09/10/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nPepsi lon 330ml 40 L261003A 26/09/2027\nNgười giao hàng: Người nhận hàng:	0.9665	reconciled	2026-10-09 09:40:49+07	\N	2026-10-09 09:40:49+07	ocr
43	PN0043	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #43\nNgày nhập: 10/10/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nHạt nêm Knorr thịt thăh xương ống 900g 18 L260913A 11/09/2028\nMuối i-ốt Bạc Liêu 500g 10 L260926A 05/09/2029\nDầu ăn Neptune 1L 15 L260905A 27/02/2028\nNgười giao hàng: Người nhận hàng:	0.9520	reconciled	2026-10-10 08:23:01+07	\N	2026-10-10 08:23:01+07	ocr
44	PN0044	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #44\nNgày nhập: 12/10/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nChá0 ăn liền Gấu Đỏ 14 L260929A 02/07/2027\nMì Hảo Hả0 sa tế hành 25 L261005A 29/03/2027\nNgười giao hàng: Người nhận hàng:	0.9550	reconciled	2026-10-12 09:51:39+07	\N	2026-10-12 09:51:39+07	ocr
45	PN0045	Công ty TNHH Gia vị Việt Tín	\N	\N	\N	reconciled	2026-10-13 07:35:01+07	\N	2026-10-13 07:35:01+07	manual
46	PN0046	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #46\nNgày nhập: 13/10/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nTra xanh khong do 455ml 35 L261008A 07/10/2027\nNước suốl Lavie 500ml 70 L261006A 17/09/2028\nNuoc khoang Vinh Hao 500ml 20 L260907A 18/08/2028\nCà phê hòa tan G7 3in1 12 L260904A 21/02/2028\nNgười giao hàng: Người nhận hàng:	0.9650	reconciled	2026-10-13 08:40:54+07	\N	2026-10-13 08:40:54+07	ocr
47	PN0047	Công ty CP Thương mại Hưng Thịnh	\N	PHIẾU NHẬP HÀNG #47\nNgày nhập: 14/10/2026\nĐại lý: Công ty CP Thương mại Hưng Thịnh\nTên sản phẩm Số lượng Mã lô HSD\nSo-co-la KitKat 4 finger 6 L260605A 02/12/2026\nBanh Solite hop 18 L260911A 05/06/2027\nSNACK OISHI KHOAI TÂY 30 L260922A 20/04/2027\nNgười giao hàng: Người nhận hàng:	0.9695	reconciled	2026-10-14 08:09:39+07	\N	2026-10-14 08:09:39+07	ocr
48	PN0048	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #48\nNgày nhập: 14/10/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nNước xả Comfort 1.5L 10 L261002A 10/10/2029\nNước rửa chén Sunlight 750g 14 L260926A 05/10/2029\nNuoc tay bon cau Vim 880ml 8 L260908A 13/09/2029\nDau goi Sunsilk 650g 8 L261003A 24/09/2029\nSữa tắm Lifebuoy 850g 8 L260926A 29/09/2029\nNgười giao hàng: Người nhận hàng:	0.9711	reconciled	2026-10-14 08:14:19+07	\N	2026-10-14 08:14:19+07	ocr
49	PN0049	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #49\nNgày nhập: 15/10/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nHủ tiếu Nam Vang Vifon 18 L260906A 04/03/2027\nGạo thơm Jasmine bao 10kg 30 L261002A 12/10/2027\nMì Omachi sốt bò hầm 40 L260912A 19/03/2027\nMi Hao Hao tom chua cay 70 L260906A 14/03/2027\nGạo ST25 túi 5kg 30 L260928A 26/09/2027\nMì ly Modern lẩu 14 L260910A 28/02/2027\nMì 3 Miền gà 20 L260921A 18/03/2027\nMì Kokomi tôm chua cay 20 L260914A 05/03/2027\nNgười giao hàng: Người nhận hàng:	0.9641	reconciled	2026-10-15 07:40:13+07	\N	2026-10-15 07:40:13+07	ocr
50	PN0050	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #50\nNgày nhập: 15/10/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSua dau nanh Fami 200ml 15 L260910A 08/06/2027\nNgười giao hàng: Người nhận hàng:	0.9605	reconciled	2026-10-15 09:07:20+07	\N	2026-10-15 09:07:20+07	ocr
52	PN0052	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #52\nNgày nhập: 16/10/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nCoca-Cola chai 390ml 30 L260913A 06/06/2027\nCà phê hòa tan G7 3in1 16 L260925A 18/03/2028\nCoca-Cola 1on 330ml 60 L260923B 28/09/2027\nNgười giao hàng: Người nhận hàng:	0.9458	reconciled	2026-10-16 09:34:11+07	\N	2026-10-16 09:34:11+07	ocr
51	PN0051	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #51\nNgày nhập: 16/10/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nKem đánh răng P/S 18 L261004A 05/10/2029\nBột giặt Surf hương nước hoa 3kg 8 L260917A 14/09/2029\nDầu gội Clear men 630g 8 L261003A 11/10/2029\nNgười giao hàng: Người nhận hàng:	0.9527	reconciled	2026-10-16 09:30:07+07	\N	2026-10-16 09:30:07+07	ocr
53	PN0053	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #53\nNgày nhập: 17/10/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nBột ngọt Ajinomoto 400g 18 L261006A 15/09/2029\nNước tương Maggi 300ml 14 L261008A 30/03/2028\nTuong ot Chinsu 250g 14 L260928A 21/03/2028\nHạt nêm Knorr thịt thăh xương ống 900g 16 L261010A 25/09/2028\nDầu ăn Simply 1L 20 L260930A 28/03/2028\nDầu ăn Tường An Cooking 1L 12 L260924A 16/03/2028\nDẦU ĂN NEPTUNE 1L 15 L260924A 21/03/2028\nNgười giao hàng: Người nhận hàng:	0.9728	reconciled	2026-10-17 08:23:01+07	\N	2026-10-17 08:23:01+07	ocr
54	PN0054	Công ty TNHH Phân phối An Bình	\N	\N	\N	reconciled	2026-10-19 08:59:22+07	\N	2026-10-19 08:59:22+07	manual
55	PN0055	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #55\nNgày nhập: 20/10/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nNuoc suoi Aquafina 500ml 50 L260913A 09/09/2028\nPEPSI LON 330ML 50 L260912A 09/09/2027\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-10-20 08:50:51+07	\N	2026-10-20 08:50:51+07	ocr
56	PN0056	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #56\nNgày nhập: 20/10/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nNước mắm Chinsu 500ml 15 L261007A 29/09/2028\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-10-20 09:40:21+07	\N	2026-10-20 09:40:21+07	ocr
57	PN0057	Công ty CP Thương mại Hưng Thịnh	\N	PHIẾU NHẬP HÀNG #57\nNgày nhập: 21/10/2026\nĐại lý: Công ty CP Thương mại Hưng Thịnh\nTên sản phẩm Số lượng Mã lô HSD\nKẹo Coo1 Air bạc hà 8 L260308A 03/12/2026\nBanh AFC dinh duong 14 L260919A 08/07/2027\nKẹo Mentos bạc hà 14 L261014A 05/04/2028\nSô-cô-la KitKat 4 finger 14 L260929A 23/09/2027\nBánh Chocopie hộp 12 cái 22 L261016A 23/07/2027\nBánh gạo One One 18 L261004A 26/05/2027\nKẹo Alpenliebe 12 L260915A 06/03/2028\nBanh Cosy quy bo 16 L260914A 09/07/2027\nBánh Orco hộp 133g 12 L261007A 29/07/2027\nSnack Lay's vị tự nhiên 12 L261008A 29/04/2027\nNgười giao hàng: Người nhận hàng:	0.9634	reconciled	2026-10-21 08:48:52+07	\N	2026-10-21 08:48:52+07	ocr
58	PN0058	Chành hoá phẩm Phú Lộc	\N	\N	\N	reconciled	2026-10-21 09:29:45+07	\N	2026-10-21 09:29:45+07	manual
59	PN0059	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #59\nNgày nhập: 22/10/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSua tuoi Vinamilk 100% co duong 1L 40 L261010A 03/03/2027\nNgười giao hàng: Người nhận hàng:	0.9467	reconciled	2026-10-22 08:00:32+07	\N	2026-10-22 08:00:32+07	ocr
60	PN0060	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #60\nNgày nhập: 22/10/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nPho bo an lien Vifon 16 L261002A 09/04/2027\nMì Omachi sốt bò hầm 40 L261016A 11/04/2027\nNgười giao hàng: Người nhận hàng:	0.9328	reconciled	2026-10-22 09:52:01+07	\N	2026-10-22 09:52:01+07	ocr
97	PN0097	Đại lý Nước giải khát Minh Phát	\N	\N	\N	reconciled	2026-11-17 08:12:20+07	\N	2026-11-17 08:12:20+07	manual
61	PN0061	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #61\nNgày nhập: 23/10/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nNước suối Lavie 500ml 60 L261008A 07/10/2028\nNước khoáng Vĩnh Hảo 500ml 20 L261010A 23/09/2028\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-10-23 08:34:34+07	\N	2026-10-23 08:34:34+07	ocr
62	PN0062	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #62\nNgày nhập: 23/10/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nGiấy vệ sinh Pulppy 10 cuộn 25 L260929A\nNgười giao hàng: Người nhận hàng:	0.9324	reconciled	2026-10-23 10:06:02+07	\N	2026-10-23 10:06:02+07	ocr
63	PN0063	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #63\nNgày nhập: 24/10/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nDuong cat trang Bien Hoa 1kg 35 L260923A 03/09/2028\nNước mắm Nam Ngư 500ml 20 L261001A 10/09/2028\nMuối i-ốt Bạc Liêu 500g 8 L261013A 17/09/2029\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-10-24 07:41:17+07	\N	2026-10-24 07:41:17+07	ocr
64	PN0064	Nhà phân phối Sài Gòn Food	\N	\N	\N	reconciled	2026-10-26 08:25:12+07	\N	2026-10-26 08:25:12+07	manual
65	PN0065	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #65\nNgày nhập: 27/10/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nNước tăng lực Sting dâu 330ml 45 L261010A 07/10/2027\nTrà xanh không độ 455ml 25 L260922A 25/09/2027\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-10-27 08:47:49+07	\N	2026-10-27 08:47:49+07	ocr
66	PN0066	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #66\nNgày nhập: 27/10/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nDầu ăn Tường An Cooking 1L 20 L261015A 10/04/2028\nBột ngọt Ajinomoto 400g 14 L261012A 27/09/2029\nDầu ăn Simply 1L 20 L260927A 22/03/2028\nNgười giao hàng: Người nhận hàng:	0.9672	reconciled	2026-10-27 09:00:54+07	\N	2026-10-27 09:00:54+07	ocr
67	PN0067	Chành hoá phẩm Phú Lộc	\N	\N	\N	reconciled	2026-10-28 08:32:46+07	\N	2026-10-28 08:32:46+07	manual
68	PN0068	Công ty CP Thương mại Hưng Thịnh	\N	PHIẾU NHẬP HÀNG #68\nNgày nhập: 28/10/2026\nĐại lý: Công ty CP Thương mại Hưng Thịnh\nTên sản phẩm Số lượng Mã lô HSD\nKẹo Alpenliebe 14 L260928A 26/03/2028\nKẸO COOL AIR BẠC HÀ 14 L261001A 29/03/2028\nSnack Oishi khoai tây 25 L261017A 15/05/2027\nKẹ0 Mentos bạc hà 12 L260927A 28/03/2028\nBanh Solite hop 12 L261016A 15/07/2027\nNgười giao hàng: Người nhận hàng:	0.9489	reconciled	2026-10-28 09:38:00+07	\N	2026-10-28 09:38:00+07	ocr
69	PN0069	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #69\nNgày nhập: 29/10/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa đậu nành Fami 20 L260920A 27/06/2027\nNgười giao hàng: Người nhận hàng:	0.9818	reconciled	2026-10-29 07:51:38+07	\N	2026-10-29 07:51:38+07	ocr
70	PN0070	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #70\nNgày nhập: 29/10/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nMIẾN DONG PHÚ HƯƠNG 6 L260318A 13/12/2026\nHủ tiếu Nam Vang 14 L261023A 22/04/2027\nMi Hao Hao sa te hanh 20 L261024A 15/04/2027\nMì Hảo Hảo tôm chua cay 60 L261023A 28/04/2027\nNgười giao hàng: Người nhận hàng:	0.9456	reconciled	2026-10-29 07:53:35+07	\N	2026-10-29 07:53:35+07	ocr
71	PN0071	Đại lý Nước giải khát Minh Phát	\N	\N	\N	reconciled	2026-10-30 08:30:52+07	\N	2026-10-30 08:30:52+07	manual
72	PN0072	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #72\nNgày nhập: 30/10/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nBột giặt Surf hương nước hoa 3kg 10 L261014A 13/10/2029\nNuoc xa Comfort 1.5L 10 L261023A 23/10/2029\nDau goi Clear men 630g 8 L261015A 13/10/2029\nNgười giao hàng: Người nhận hàng:	0.9665	reconciled	2026-10-30 09:07:14+07	\N	2026-10-30 09:07:14+07	ocr
73	PN0073	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #73\nNgày nhập: 31/10/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nDầu ăn Neptune 1L 20 L261007A 01/04/2028\nNước tương Maggi 300ml 10 L261002A 23/03/2028\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-10-31 09:47:11+07	\N	2026-10-31 09:47:11+07	ocr
75	PN0075	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #75\nNgày nhập: 02/11/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa đặc Ông Thọ lon 380g 18 L261014A 04/04/2028\nNgười giao hàng: Người nhận hàng:	0.9679	reconciled	2026-11-02 09:12:30+07	\N	2026-11-02 09:12:30+07	ocr
74	PN0074	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #74\nNgày nhập: 02/11/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nMì ly Modern lẩu thái 12 L260922A 21/12/2026\nMiến dong Phú Hương 12 L261027A 13/04/2028\nGạo ST25 túi 5kg 30 L261005A 12/10/2027\nGẠO THƠM JASMINE BAO 10KG 20 L261007A 03/10/2027\nNgười giao hàng: Người nhận hàng:	0.9439	reconciled	2026-11-02 09:08:19+07	\N	2026-11-02 09:08:19+07	ocr
76	PN0076	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #76\nNgày nhập: 03/11/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nNƯỚC SUỐI AQUAFINA 500ML 50 L261021A 11/10/2028\nNgười giao hàng: Người nhận hàng:	0.9768	reconciled	2026-11-03 07:30:36+07	\N	2026-11-03 07:30:36+07	ocr
77	PN0077	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #77\nNgày nhập: 03/11/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nDau an Tuong An Cooking 1L 14 L261014A 13/04/2028\nTương ớt Chinsu 10 L260926A 26/03/2028\nNgười giao hàng: Người nhận hàng:	0.9508	reconciled	2026-11-03 10:10:44+07	\N	2026-11-03 10:10:44+07	ocr
79	PN0079	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #79\nNgày nhập: 04/11/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nKem đánh răng P/S 230g 16 L261015A 04/10/2029\nBột giặt Omo 14 L260928A 03/10/2029\nNuoc lau san Sunlight 1L 8 L261026A 21/10/2029\nDau goi Sunsilk 650g 8 L260929A 22/09/2029\nNgười giao hàng: Người nhận hàng:	0.9790	reconciled	2026-11-04 08:23:23+07	\N	2026-11-04 08:23:23+07	ocr
78	PN0078	Công ty CP Thương mại Hưng Thịnh	\N	\N	\N	reconciled	2026-11-04 08:10:33+07	\N	2026-11-04 08:10:33+07	manual
80	PN0080	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #80\nNgày nhập: 05/11/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nMi ly Modern lau thai 20 L260930A 03/04/2027\nPhở bò ăn liền Vifon 14 L261015A 14/04/2027\nMÌ KOKOMI TÔM CHUA CAY 25 L260929A 28/03/2027\nHủ tiếu Nam Vang 10 L261028A 03/05/2027\nMì Omachi sốt bò hầm 30 L261013A 21/04/2027\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-11-05 09:46:05+07	\N	2026-11-05 09:46:05+07	ocr
82	PN0082	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #82\nNgày nhập: 06/11/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nBột giặt Ariel 3kg 10 L261019A 10/10/2029\nGiấy vệ sinh Pulppy 10 20 L260913A\nNgười giao hàng: Người nhận hàng:	0.9547	reconciled	2026-11-06 09:04:30+07	\N	2026-11-06 09:04:30+07	ocr
81	PN0081	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #81\nNgày nhập: 06/11/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nNước suối Lavie 500ml 60 L261008B 27/09/2028\nNước tăng lực Sting dâu 330ml 40 L260928A 29/09/2027\nCoca-Cola chai 390ml 30 L261101A 20/07/2027\nCoca-Cola lon 330ml 50 L261014A 04/10/2027\nCà phê hòa tan G7 3in1 12 L261001B 26/03/2028\nNgười giao hàng: Người nhận hàng:	0.9785	reconciled	2026-11-06 08:56:08+07	\N	2026-11-06 08:56:08+07	ocr
83	PN0083	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #83\nNgày nhập: 07/11/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nNước mắm Chinsu 500ml 20 L260929A 17/09/2028\nHat nem Knorr thit than xuong ong 900g 12 L260930A 23/09/2028\nNgười giao hàng: Người nhận hàng:	0.9628	reconciled	2026-11-07 07:31:46+07	\N	2026-11-07 07:31:46+07	ocr
84	PN0084	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #84\nNgày nhập: 09/11/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa tươi TH True rnilk ít đường 1L 35 L261104A 26/04/2027\nSữa đậu nành Fami 20 L261024A 14/07/2027\nNgười giao hàng: Người nhận hàng:	0.9825	reconciled	2026-11-09 08:31:07+07	\N	2026-11-09 08:31:07+07	ocr
85	PN0085	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #85\nNgày nhập: 09/11/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nMiến dong Phú Hương 8 L261024A 19/04/2028\nNgười giao hàng: Người nhận hàng:	0.9528	reconciled	2026-11-09 09:21:39+07	\N	2026-11-09 09:21:39+07	ocr
86	PN0086	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #86\nNgày nhập: 10/11/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nNước khoáng Vĩnh Hảo 500ml 15 L261010B 20/09/2028\nNước suối Aquofina 500ml 40 L261020A 11/10/2028\nNgười giao hàng: Người nhận hàng:	0.9653	reconciled	2026-11-10 08:20:07+07	\N	2026-11-10 08:20:07+07	ocr
87	PN0087	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #87\nNgày nhập: 10/11/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nDầu ăn Neptune 1L 20 L261016A 03/04/2028\nNước mắm Nam Ngư 500ml 20 L261023A 18/10/2028\nNgười giao hàng: Người nhận hàng:	0.9697	reconciled	2026-11-10 09:52:35+07	\N	2026-11-10 09:52:35+07	ocr
88	PN0088	Công ty CP Thương mại Hưng Thịnh	\N	PHIẾU NHẬP HÀNG #88\nNgày nhập: 11/11/2026\nĐại lý: Công ty CP Thương mại Hưng Thịnh\nTên sản phẩm Số lượng Mã lô HSD\nBánh AFC dinh dưỡng 14 L261030A 18/08/2027\nBánh Cosy quy bơ 20 L261005A 06/08/2027\nSnack Oishi khoai tây 20 L261018A 14/05/2027\nSnack Lay's vi tu nhien 14 L261028A 19/05/2027\nKẹo Alpenliebe 10 L261005A 05/04/2028\nNgười giao hàng: Người nhận hàng:	0.9563	reconciled	2026-11-11 09:09:03+07	\N	2026-11-11 09:09:03+07	ocr
89	PN0089	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #89\nNgày nhập: 11/11/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nKhăn giấy rút Bless You 10 L260826A\nSua tam Lifebuoy 850g 8 L261007A 05/10/2029\nNgười giao hàng: Người nhận hàng:	0.9623	reconciled	2026-11-11 10:07:38+07	\N	2026-11-11 10:07:38+07	ocr
90	PN0090	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #90\nNgày nhập: 12/11/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSua tuoi Vinamilk 100% co duong 1L 30 L261014A 13/03/2027\nNgười giao hàng: Người nhận hàng:	0.9502	reconciled	2026-11-12 08:18:44+07	\N	2026-11-12 08:18:44+07	ocr
91	PN0091	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #91\nNgày nhập: 12/11/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nMÌ HẢO HẢO SA TẾ HÀNH 30 L261025A 28/04/2027\nGạo ST25 túi 35 L261027A 17/10/2027\nMì 3 Miền gà 20 L261030A 07/05/2027\nMi Hao Hao tom chua cay 70 L261030A 01/05/2027\nHủ tiếu Nam Vang 10 L261020A 20/04/2027\nNgười giao hàng: Người nhận hàng:	0.9482	reconciled	2026-11-12 10:02:26+07	\N	2026-11-12 10:02:26+07	ocr
92	PN0092	Chành hoá phẩm Phú Lộc	\N	\N	\N	reconciled	2026-11-13 07:50:11+07	\N	2026-11-13 07:50:11+07	manual
93	PN0093	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #93\nNgày nhập: 13/11/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nTra xanh khong do 455ml 30 L261022A 29/10/2027\nNước khoáng Vĩnh Hảo 500ml 15 L261016A 07/10/2028\nNgười giao hàng: Người nhận hàng:	0.9672	reconciled	2026-11-13 08:44:46+07	\N	2026-11-13 08:44:46+07	ocr
94	PN0094	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #94\nNgày nhập: 14/11/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nĐường cát trắng Biên Hòa 1kg 30 L261005A 01/10/2028\nNuoc tuong Maggi 300ml 12 L261031A 29/04/2028\nDau an Tuong An Cooking 1L 16 L261018A 17/04/2028\nDẦU ĂN SIMPLY 1L 15 L261103A 29/04/2028\nNgười giao hàng: Người nhận hàng:	0.9531	reconciled	2026-11-14 08:21:23+07	\N	2026-11-14 08:21:23+07	ocr
95	PN0095	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #95\nNgày nhập: 16/11/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nPhở bò ăn liền Vifon 18 L261017A 15/04/2027\nGao thom Jasmine bao 10kg 20 L261028A 29/10/2027\nMì Kokomi tôm chua cay 25 L261031A 05/05/2027\nMi ly Modern lau thai 14 L261019A 12/04/2027\nNgười giao hàng: Người nhận hàng:	0.9761	reconciled	2026-11-16 07:44:34+07	\N	2026-11-16 07:44:34+07	ocr
98	PN0098	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #98\nNgày nhập: 17/11/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nMuối i-ốt Bạc Liêu 500g 12 L261105A 21/10/2029\nHat nem Knorr thit than xuong ong 900g 16 L261010B 09/10/2028\nNuoc mam Chinsu 500ml 15 L261020A 30/09/2028\nNgười giao hàng: Người nhận hàng:	0.9612	reconciled	2026-11-17 10:09:39+07	\N	2026-11-17 10:09:39+07	ocr
100	PN0100	Chành hoá phẩm Phú Lộc	\N	\N	\N	reconciled	2026-11-18 08:08:58+07	\N	2026-11-18 08:08:58+07	manual
99	PN0099	Công ty CP Thương mại Hưng Thịnh	\N	PHIẾU NHẬP HÀNG #99\nNgày nhập: 18/11/2026\nĐại lý: Công ty CP Thương mại Hưng Thịnh\nTên sản phẩm Số lượng Mã lô HSD\nBánh Oreo hộp 18 L261023A 14/08/2027\nBanh Chocopie hop 12 cai 22 L261010A 03/07/2027\nBánh AFC dinh dưỡng 12 L261017A 05/08/2027\nKeo Mentos bac ha 12 L261110A 06/05/2028\nKẹo olpenliebe 10 L261012A 08/04/2028\nSô-cô-la KitKat 4 finger 10 L261113A 16/11/2027\nNgười giao hàng: Người nhận hàng:	0.9615	reconciled	2026-11-18 07:54:15+07	\N	2026-11-18 07:54:15+07	ocr
101	PN0101	Công ty TNHH Phân phối An Bình	\N	\N	\N	reconciled	2026-11-19 07:38:49+07	\N	2026-11-19 07:38:49+07	manual
102	PN0102	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #102\nNgày nhập: 19/11/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nMi Omachi sot bo ham 40 L261013B 03/04/2027\nMÌ HẢO HẢO TÔM CHUA CAY 60 L261105A 24/04/2027\nMiến dong Phú Hương 8 L261027B 12/04/2028\nNgười giao hàng: Người nhận hàng:	0.9452	reconciled	2026-11-19 09:06:46+07	\N	2026-11-19 09:06:46+07	ocr
103	PN0103	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #103\nNgày nhập: 20/11/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nKhăn giấy rút Bless You 10 L260909A\nNgười giao hàng: Người nhận hàng:	0.9773	reconciled	2026-11-20 09:07:05+07	\N	2026-11-20 09:07:05+07	ocr
104	PN0104	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #104\nNgày nhập: 20/11/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nPepsi lon 330ml 50 L261115A 25/11/2027\nNước suối Aquafina 500ml 40 L261024A 04/10/2028\nNuoc suoi Lavie 500ml 50 L261101A 23/10/2028\nNgười giao hàng: Người nhận hàng:	0.9589	reconciled	2026-11-20 09:47:37+07	\N	2026-11-20 09:47:37+07	ocr
105	PN0105	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #105\nNgày nhập: 21/11/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nNƯỚC MẮM NAM NGƯ 500ML 30 L261024A 13/10/2028\nBột ngọt Ajinomoto 400g 14 L261114A 03/11/2029\nNgười giao hàng: Người nhận hàng:	0.9370	reconciled	2026-11-21 09:24:55+07	\N	2026-11-21 09:24:55+07	ocr
106	PN0106	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #106\nNgày nhập: 23/11/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa tươi TH True Milk ít đường 1L 35 L261111A 07/05/2027\nNgười giao hàng: Người nhận hàng:	0.9752	reconciled	2026-11-23 08:55:01+07	\N	2026-11-23 08:55:01+07	ocr
107	PN0107	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #107\nNgày nhập: 23/11/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nHủ tiếu Nam Vang Vifon 14 L261015A 11/04/2027\nMì ly Modern lẩu thái 14 L261115A 10/05/2027\nMì Hảo Hảo sa tế hành 15 L261109A 10/05/2027\nGạo ST25 túi 25 L261014A 10/10/2027\nCháo ăn liền Gấu Đỏ 8 L261104A 28/07/2027\nNgười giao hàng: Người nhận hàng:	0.9417	reconciled	2026-11-23 09:41:19+07	\N	2026-11-23 09:41:19+07	ocr
108	PN0108	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #108\nNgày nhập: 24/11/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nTương ớt Chinsu 12 L261119A 11/05/2028\nDuong cat trang Bien Hoa 1kg 20 L261016A 28/09/2028\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-11-24 08:10:25+07	\N	2026-11-24 08:10:25+07	ocr
109	PN0109	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #109\nNgày nhập: 24/11/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nCoca-C0la chai 390ml 30 L261017A 17/07/2027\nNước tăng lực Sting dâu 330ml 30 L261115A 06/11/2027\nCoca-Cola lon 330ml 50 L261104A 06/11/2027\nNgười giao hàng: Người nhận hàng:	0.9456	reconciled	2026-11-24 08:10:50+07	\N	2026-11-24 08:10:50+07	ocr
110	PN0110	Công ty CP Thương mại Hưng Thịnh	\N	PHIẾU NHẬP HÀNG #110\nNgày nhập: 25/11/2026\nĐại lý: Công ty CP Thương mại Hưng Thịnh\nTên sản phẩm Số lượng Mã lô HSD\nSnack Lay's vị tự nhiên 22 L261109A 08/06/2027\nSnack Oishi khoai tây 25 L261025A 15/05/2027\nKẹo Alpenliebe 12 L261022A 19/04/2028\nBánh So1ite hộp 14 L261027A 29/07/2027\nBanh gao One One 18 L261110A 11/07/2027\nKẸO MENTOS BẠC HÀ 10 L261020A 02/04/2028\nBánh Cosy quy bơ 12 L261113A 19/09/2027\nNgười giao hàng: Người nhận hàng:	0.9794	reconciled	2026-11-25 07:41:01+07	\N	2026-11-25 07:41:01+07	ocr
111	PN0111	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #111\nNgày nhập: 25/11/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nBột giặt Ariel 3kg 14 L261031A 20/10/2029\nNước xả Comfort 1.5L 10 L261102A 29/10/2029\nNước lau sàn Suhlight 1L 10 L261024A 30/10/2029\nNgười giao hàng: Người nhận hàng:	0.9445	reconciled	2026-11-25 09:57:23+07	\N	2026-11-25 09:57:23+07	ocr
112	PN0112	Nhà phân phối Sài Gòn Food	\N	\N	\N	reconciled	2026-11-26 08:55:21+07	\N	2026-11-26 08:55:21+07	manual
113	PN0113	Công ty TNHH Phân phối An Bình	\N	\N	\N	reconciled	2026-11-26 09:55:36+07	\N	2026-11-26 09:55:36+07	manual
115	PN0115	Chành hoá phẩm Phú Lộc	\N	\N	\N	reconciled	2026-11-27 07:33:25+07	\N	2026-11-27 07:33:25+07	manual
114	PN0114	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #114\nNgày nhập: 27/11/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nNƯỚC SUỐI LAVIE 500ML 70 L261022A 19/10/2028\nTra xanh khong do 455ml 25 L261112A 14/11/2027\nCà phê hòa tan G7 3in1 14 L261119A 07/05/2028\nNgười giao hàng: Người nhận hàng:	0.9611	reconciled	2026-11-27 07:31:30+07	\N	2026-11-27 07:31:30+07	ocr
116	PN0116	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #116\nNgày nhập: 28/11/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nDẦU ĂN TƯỜNG AN COOKING 1L 22 L261102A 20/04/2028\nHạt nêm Knorr thịt thăn xương ống 900g 18 L261123A 21/11/2028\nDầu ăn Simply 1L 15 L261025A 08/04/2028\nDẦU ĂN NEPTUNE 1L 15 L261103A 28/04/2028\nNước mắm Nam Ngư 20 L261030A 14/10/2028\nNước tương Maggi 8 L261120A 03/05/2028\nNgười giao hàng: Người nhận hàng:	0.9630	reconciled	2026-11-28 09:30:08+07	\N	2026-11-28 09:30:08+07	ocr
117	PN0117	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #117\nNgày nhập: 30/11/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa tươi TH True Milk ít đường 11 35 L261025A 15/04/2027\nSữa tươi Vinamilk 100% có đường 1L 40 L261111A 18/04/2027\nSữa đậu nành Fami 200ml 20 L261031A 25/07/2027\nNgười giao hàng: Người nhận hàng:	0.9564	reconciled	2026-11-30 07:50:25+07	\N	2026-11-30 07:50:25+07	ocr
118	PN0118	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #118\nNgày nhập: 30/11/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nMÌ KOKOMI TÔM CHUA CAY 30 L261123A 12/05/2027\nHỦ TIẾU NAM VANG VIFON 12 L261031A 04/05/2027\nMi Omachi sot bo ham 35 L261114A 14/05/2027\nMi 3 Mien ga 15 L261113A 17/05/2027\nNgười giao hàng: Người nhận hàng:	0.9406	reconciled	2026-11-30 09:50:03+07	\N	2026-11-30 09:50:03+07	ocr
121	PN0121	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #121\nNgày nhập: 01/12/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nBanh keo dua 15 \nNuoc mam Nam N9u 8 \nNgười giao hàng: Người nhận hàng:	0.6006	flagged	2026-12-01 08:12:01+07	\N	2026-12-01 08:12:01+07	ocr
120	PN0120	Công ty TNHH Gia vị Việt Tín	\N	PHIẾU NHẬP HÀNG #120\nNgày nhập: 01/12/2026\nĐại lý: Công ty TNHH Gia vị Việt Tín\nTên sản phẩm Số lượng Mã lô HSD\nNước mắm Chinsu 500ml 20 L261126A 21/11/2028\nĐường cát trắng Biên Hòa 1kg 25 L261114A 08/11/2028\nNuoc tuong Maggi 300ml 8 L261104A 07/05/2028\nNgười giao hàng: Người nhận hàng:	0.9522	reconciled	2026-12-01 07:43:13+07	\N	2026-12-01 07:43:13+07	ocr
119	PN0119	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #119\nNgày nhập: 01/12/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nCoca-Cola lon 330ml 90 L261111A 13/11/2027\nPepsi lon 330ml 60 L261026A 24/10/2027\nNước suối Aquafina 50 L261027A 13/10/2028\nNước khoáng Vĩnh Hảo 20 L261116A 15/11/2028\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-12-01 07:32:01+07	\N	2026-12-01 07:32:01+07	ocr
122	PN0122	Công ty CP Thương mại Hưng Thịnh	\N	PHIẾU NHẬP HÀNG #122\nNgày nhập: 02/12/2026\nĐại lý: Công ty CP Thương mại Hưng Thịnh\nTên sản phẩm Số lượng Mã lô HSD\nKẹo Mentos bạc hà 14 L261029A 14/04/2028\nKẹo Cool Air bạc hà 14 L261029A 30/04/2028\nBánh Cosy quy bơ 18 L261117A 15/09/2027\nBánh Chocopic hộp 12 cái 18 L261112A 12/08/2027\nKẹo Alpcnliebe 12 L261106A 25/04/2028\nBánh oFC dinh dưỡng 12 L261025A 13/08/2027\nBánh Oreo hộp 133g 14 L261126A 27/09/2027\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-12-02 07:45:35+07	\N	2026-12-02 07:45:35+07	ocr
123	PN0123	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #123\nNgày nhập: 02/12/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nKem đánh răng P/S 230g 16 L261123A 19/11/2029\nGiấy vệ sinh Pulppy 10 cuộn 30 L261115A\nNước rửa chén Sunlight 750g 16 L261023A 17/10/2029\nNước tẩy bồn cầu Vlm 880ml 10 L261028A 06/11/2029\nDầu gội Sunsilk 650g 10 L261125A 17/11/2029\nKhăn giấy rút Bless You 10 L260903A\nBột giặt Surf hương nước h0a 3kg 8 L261118A 09/11/2029\nSữa tắm Lifebuoy 8 L261113A 15/11/2029\nDẦU GỘI CLEAR MEN 630G 8 L261109A 18/11/2029\nNgười giao hàng: Người nhận hàng:	0.9817	reconciled	2026-12-02 09:31:36+07	\N	2026-12-02 09:31:36+07	ocr
124	PN0124	Nhà phân phối Sài Gòn Food	\N	PHIẾU NHẬP HÀNG #124\nNgày nhập: 03/12/2026\nĐại lý: Nhà phân phối Sài Gòn Food\nTên sản phẩm Số lượng Mã lô HSD\nCháo ăn liền Gấu Đỏ 10 L261123A 13/08/2027\nGao thom Jasmine bao 10kg 20 L261114A 14/11/2027\nMì Hảo Hảo sa tế hành 15 L261026A 30/04/2027\nNgười giao hàng: Người nhận hàng:	0.9664	reconciled	2026-12-03 07:46:52+07	\N	2026-12-03 07:46:52+07	ocr
125	PN0125	Công ty TNHH Phân phối An Bình	\N	PHIẾU NHẬP HÀNG #125\nNgày nhập: 03/12/2026\nĐại lý: Công ty TNHH Phân phối An Bình\nTên sản phẩm Số lượng Mã lô HSD\nSữa đặc Ông Thọ lon 14 L261120A 09/05/2028\nNgười giao hàng: Người nhận hàng:	0.9850	reconciled	2026-12-03 09:58:06+07	\N	2026-12-03 09:58:06+07	ocr
126	PN0126	Đại lý Nước giải khát Minh Phát	\N	PHIẾU NHẬP HÀNG #126\nNgày nhập: 04/12/2026\nĐại lý: Đại lý Nước giải khát Minh Phát\nTên sản phẩm Số lượng Mã lô HSD\nTrà xanh không độ 455ml 35 L261129A 09/12/2027\nCoca-Cola chai 390ml 35 L261111A 07/08/2027\nNƯỚC TĂNG LỰC STING DÂU 330ML 35 L261101A 04/11/2027\nNƯỚC SUỐI LAVIE 500ML 50 L261129A 27/11/2028\nNgười giao hàng: Người nhận hàng:	0.9502	ocr_done	2026-12-04 17:49:37.622284+07	\N	2026-12-04 17:49:37.622284+07	ocr
127	PN0127	Chành hoá phẩm Phú Lộc	\N	PHIẾU NHẬP HÀNG #127\nNgày nhập: 04/12/2026\nĐại lý: Chành hoá phẩm Phú Lộc\nTên sản phẩm Số lượng Mã lô HSD\nBỘT GIẶT ARIEL 3KG 8 L261120A 21/11/2029\nNước xả C0mfort 1.5L 8 L261120A 16/11/2029\nNước lau sàn Sunlight 8 L261125A 18/11/2029\nSữa tươi Vinamilk Green Farm 1L 6 L261122A 13/04/2027\nNgười giao hàng: Người nhận hàng:	0.9668	ocr_done	2026-12-04 18:49:37.622284+07	\N	2026-12-04 18:49:37.622284+07	ocr
\.


--
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.inventory (id, product_id, batch_code, quantity, expiry_date, last_updated, location) FROM stdin;
30	21	L260402A	0.00	2027-09-24	2026-09-22 10:52:08+07	\N
61	44	L251120A	0.00	2027-05-14	2026-09-24 11:19:37+07	\N
84	9	L260808A	0.00	2027-05-02	2026-09-28 11:54:11+07	\N
121	52	L260905A	0.00	2029-09-09	2026-10-08 11:33:41+07	\N
147	19	L260916A	0.00	2028-03-01	2026-10-10 15:59:34+07	\N
194	17	L260916A	0.00	2027-07-15	2026-10-14 16:21:31+07	\N
191	18	L260922A	0.00	2027-05-23	2026-10-26 09:20:38+07	\N
234	31	L260910A	0.00	2027-02-28	2026-11-05 14:40:15+07	\N
246	44	L260928A	0.00	2028-03-21	2026-11-12 09:15:07+07	\N
189	15	L260925A	0.00	2027-07-18	2026-11-13 10:45:42+07	\N
260	25	L261016A	0.00	2027-07-23	2026-11-14 14:31:02+07	\N
335	8	L261014A	0.00	2027-10-04	2026-11-20 13:42:43+07	\N
330	5	L261008B	0.00	2028-09-27	2026-11-20 16:43:42+07	\N
225	53	L260926A	0.00	2029-10-05	2026-11-27 10:29:57+07	\N
396	6	L261024A	0.00	2028-10-04	2026-11-30 16:13:34+07	\N
239	59	L261004A	0.00	2029-10-05	2026-12-03 13:52:52+07	\N
364	7	L261016A	0.00	2028-10-07	2026-12-04 11:11:33+07	\N
471	12	L261129A	35.00	2027-12-09	2026-12-04 18:09:23.622284+07	\N
1	1	L260816A	0.00	2027-01-13	2026-09-28 08:38:43+07	Kệ A1-02
2	1	L260717A	0.00	2026-12-14	2026-09-21 10:21:31+07	Kệ A1-01
3	2	L260629A	0.00	2026-12-26	2026-09-22 10:13:12+07	Kệ A1-02
4	2	L260616A	0.00	2026-12-13	2026-09-14 10:51:42+07	Kệ A1-01
5	3	L260428A	0.00	2027-10-20	2026-10-05 14:55:42+07	Kệ A2-01
6	4	L260704A	0.00	2027-03-31	2026-09-24 13:57:36+07	Kệ A2-01
7	5	L250801A	0.00	2027-07-22	2026-09-18 09:25:11+07	Kệ A3-01
8	5	L250912A	0.00	2027-09-02	2026-09-22 15:12:43+07	Kệ A3-02
9	6	L260420A	0.00	2028-04-09	2026-09-22 14:04:47+07	Kệ A3-02
10	6	L251116A	0.00	2027-11-06	2026-09-22 11:10:39+07	Kệ A3-01
11	7	L251111A	0.00	2027-11-01	2026-09-21 09:33:07+07	Kệ A4-01
12	8	L260403A	0.00	2027-04-03	2026-09-29 10:14:48+07	Kệ A5-02
13	8	L260312A	0.00	2027-03-12	2026-09-17 09:08:17+07	Kệ A5-01
14	9	L260628A	0.00	2027-03-25	2026-09-21 10:02:08+07	Kệ A5-02
15	9	L260318A	0.00	2026-12-13	2026-09-11 15:36:30+07	Kệ A5-01
16	10	L260227A	0.00	2027-02-27	2026-09-17 09:26:46+07	Kệ A6-01
17	10	L260425A	0.00	2027-04-25	2026-09-26 09:29:47+07	Kệ A6-02
18	11	L260623A	0.00	2027-06-23	2026-10-17 11:11:49+07	Kệ A6-02
19	11	L260311A	0.00	2027-03-11	2026-10-05 09:46:56+07	Kệ A6-01
20	12	L260630A	0.00	2027-06-30	2026-09-29 11:21:52+07	Kệ A4-02
21	12	L260411A	0.00	2027-04-11	2026-09-24 11:43:39+07	Kệ A4-01
22	13	L260202A	0.00	2027-07-27	2026-09-29 11:15:52+07	Kệ A2-01
23	14	L260710A	0.00	2027-05-06	2026-10-15 11:07:42+07	Kệ B1-01
24	15	L260507A	0.00	2027-03-03	2026-09-24 14:16:46+07	Kệ B1-01
25	16	L260713A	0.00	2027-04-09	2026-10-01 10:06:50+07	Kệ B2-01
26	17	L260725A	0.00	2027-05-21	2026-10-01 15:14:50+07	Kệ B2-02
27	18	L260715A	0.00	2027-03-12	2026-09-29 11:19:07+07	Kệ B3-01
28	19	L260426A	0.00	2027-10-18	2026-09-26 11:21:38+07	Kệ B3-01
29	20	L260612A	0.00	2027-12-04	2026-09-22 10:03:12+07	Kệ B4-01
31	22	L260521A	0.00	2026-12-17	2026-09-21 09:00:46+07	Kệ B5-01
32	22	L260705A	0.00	2027-01-31	2026-09-30 16:28:46+07	Kệ B5-02
33	23	L260519A	0.00	2026-12-15	2026-09-16 10:04:54+07	Kệ B5-01
34	24	L260527A	0.00	2027-05-22	2026-09-30 09:14:17+07	Kệ B6-02
35	25	L260727A	0.00	2027-04-23	2026-09-21 09:24:46+07	Kệ B6-01
36	26	L260627A	0.00	2026-12-24	2026-09-21 09:03:48+07	Kệ C1-01
37	26	L260720A	0.00	2027-01-16	2026-09-26 09:35:47+07	Kệ C1-02
38	27	L260717A	0.00	2027-01-13	2026-10-05 09:54:56+07	Kệ C1-01
39	28	L260627A	0.00	2026-12-24	2026-10-01 15:20:50+07	Kệ C2-02
40	28	L260517A	0.00	2026-11-13	2026-09-18 10:00:06+07	Kệ C2-01
41	29	L260607A	0.00	2026-12-04	2026-09-14 11:07:55+07	Kệ C2-01
42	29	L260711A	0.00	2027-01-07	2026-09-18 16:26:52+07	Kệ C2-02
43	30	L260809A	0.00	2027-02-05	2026-09-22 10:10:12+07	Kệ C3-02
44	30	L260530A	0.00	2026-11-26	2026-09-15 14:40:41+07	Kệ C3-01
45	31	L260721A	0.00	2027-01-17	2026-09-21 10:18:31+07	Kệ C3-02
46	32	L260727A	0.00	2027-01-23	2026-09-24 11:22:44+07	Kệ C4-01
47	33	L260630A	0.00	2026-12-27	2026-09-28 10:13:04+07	Kệ C4-01
48	34	L260406A	0.00	2027-01-01	2026-09-30 09:06:11+07	Kệ C5-02
49	35	L260617A	0.00	2027-06-17	2026-10-01 15:18:50+07	Kệ C6-02
50	35	L260323A	0.00	2027-03-23	2026-09-22 14:54:44+07	Kệ C6-01
51	36	L260318A	0.00	2027-03-18	2026-09-14 10:17:54+07	Kệ C6-01
52	36	L260610A	0.00	2027-06-10	2026-09-18 14:28:52+07	Kệ C6-02
53	37	L260202A	0.00	2027-07-27	2026-10-01 16:25:09+07	Kệ C5-02
54	38	L260607A	0.00	2027-11-29	2026-09-26 09:41:47+07	Kệ D1-01
55	39	L260529A	0.00	2027-11-20	2026-10-01 13:34:18+07	Kệ D1-01
56	40	L251208A	0.00	2027-06-01	2026-09-29 10:11:45+07	Kệ D2-01
57	41	L260428A	0.00	2028-04-17	2026-09-28 09:52:24+07	Kệ D2-02
58	41	L250710A	0.00	2027-06-30	2026-09-23 09:38:27+07	Kệ D2-01
59	42	L251230A	0.00	2027-12-20	2026-09-21 09:56:08+07	Kệ D3-01
60	43	L260319A	0.00	2027-09-10	2026-09-24 08:45:41+07	Kệ D3-01
62	45	L251230A	0.00	2027-12-20	2026-09-24 09:18:42+07	Kệ D4-01
63	46	L251205A	0.00	2028-11-19	2026-10-01 11:39:12+07	Kệ D5-01
64	47	L241204A	0.00	2027-11-19	2026-09-24 15:40:25+07	Kệ D5-01
65	48	L260502A	0.00	2028-04-21	2026-09-24 08:40:41+07	Kệ D6-02
66	48	L260316A	0.00	2028-03-05	2026-09-17 09:46:33+07	Kệ D6-01
67	49	L260227A	0.00	2029-02-26	2026-09-24 15:26:33+07	Kệ E1-01
68	50	L250714A	0.00	2028-07-13	2026-09-22 14:38:11+07	Kệ E1-01
69	51	L250913A	0.00	2028-09-12	2026-10-08 11:48:41+07	Kệ E2-01
70	52	L250415A	0.00	2028-04-14	2026-09-18 16:32:52+07	Kệ E2-01
71	53	L250209A	0.00	2028-02-09	2026-09-28 10:02:03+07	Kệ E3-01
72	54	L251213A	0.00	2028-12-12	2026-09-18 09:29:11+07	Kệ E3-01
73	55	L250731A	0.00	2028-07-30	2026-10-01 15:06:50+07	Kệ E4-01
74	56	L250204A	0.00	2028-02-04	2026-10-02 09:51:07+07	Kệ E4-01
75	57	L250527A	0.00	2028-05-26	2026-09-17 14:09:19+07	Kệ E5-01
76	58	L250602A	0.00	2028-06-01	2026-09-22 14:02:42+07	Kệ E5-01
77	59	L260107A	0.00	2029-01-06	2026-09-18 11:38:58+07	Kệ E6-01
78	60	L260819A	0.00	\N	2026-09-22 11:22:39+07	Kệ E6-01
79	60	L260819B	0.00	\N	2026-09-26 09:04:50+07	Kệ E6-02
80	61	L260712A	0.00	\N	2026-10-01 09:53:50+07	Kệ E6-01
81	56	L260811A	0.00	2029-08-09	2026-10-14 14:24:09+07	Kệ E4-02
82	44	L260818A	0.00	2028-02-12	2026-10-01 16:28:09+07	Kệ D4-02
83	31	L260805A	0.00	2027-01-26	2026-10-14 13:59:09+07	Kệ C3-03
85	43	L260817A	0.00	2028-01-31	2026-10-12 13:55:07+07	Kệ D3-02
86	48	L260810A	0.00	2028-08-09	2026-10-20 10:25:32+07	Kệ D6-04
87	23	L260814A	0.00	2027-03-17	2026-09-29 10:40:16+07	Kệ B5-02
88	21	L260820A	0.00	2028-02-04	2026-09-30 16:26:46+07	Kệ B4-03
89	50	L260809A	0.00	2029-08-12	2026-09-28 11:35:11+07	Kệ E1-02
90	59	L260826A	0.00	2029-08-21	2026-09-29 15:07:21+07	Kệ E6-02
91	52	L260824A	0.00	2029-08-26	2026-09-26 11:30:38+07	Kệ E2-02
92	54	L260814A	0.00	2029-08-08	2026-10-07 11:22:02+07	Kệ E3-02
93	57	L260820A	0.00	2029-08-25	2026-09-30 16:19:46+07	Kệ E5-02
94	58	L260823A	0.00	2029-08-20	2026-10-09 09:10:49+07	Kệ E5-02
95	2	L260823A	0.00	2027-02-16	2026-10-01 10:39:55+07	Kệ A1-03
96	36	L260811A	0.00	2027-08-16	2026-10-14 15:30:58+07	Kệ C6-03
97	29	L260815A	0.00	2027-02-17	2026-09-24 15:44:33+07	Kệ C2-03
98	7	L260814A	0.00	2028-08-03	2026-10-02 15:25:39+07	Kệ A4-02
99	6	L260820A	0.00	2028-08-15	2026-10-01 09:30:10+07	Kệ A3-03
100	10	L260820A	0.00	2027-08-21	2026-10-07 09:05:01+07	Kệ A6-03
101	8	L260908A	0.00	2027-09-11	2026-10-12 09:00:56+07	Kệ A5-03
102	13	L260825A	0.00	2028-02-23	2026-10-06 10:08:02+07	Kệ A2-03
103	42	L260907A	0.00	2028-09-06	2026-10-06 15:23:18+07	Kệ D3-03
104	38	L260830A	0.00	2028-02-13	2026-10-05 09:29:15+07	Kệ D1-02
105	45	L260826A	0.00	2028-08-11	2026-10-05 14:15:44+07	Kệ D4-02
106	47	L260816A	0.00	2029-08-09	2026-10-08 11:01:40+07	Kệ D5-02
107	34	L260830A	0.00	2027-05-25	2026-10-07 11:27:03+07	Kệ C5-03
108	35	L260916A	0.00	2027-09-15	2026-10-22 13:50:51+07	Kệ C6-04
109	28	L260902A	0.00	2027-02-20	2026-10-12 08:47:56+07	Kệ C2-03
110	4	L260906A	0.00	2027-06-12	2026-11-03 11:23:47+07	Kệ A2-04
111	5	L260915A	0.00	2028-09-02	2026-10-07 16:36:05+07	Kệ A3-03
112	40	L260826A	0.00	2028-02-18	2026-10-09 10:21:27+07	Kệ D2-02
113	39	L260907A	0.00	2028-03-03	2026-10-26 16:21:06+07	Kệ D1-04
114	20	L260911A	0.00	2028-03-07	2026-10-10 08:59:25+07	Kệ B4-03
115	25	L260820A	0.00	2027-05-19	2026-10-08 14:30:31+07	Kệ B6-02
116	18	L260828A	0.00	2027-04-15	2026-10-12 10:19:05+07	Kệ B3-02
117	23	L260828A	0.00	2027-03-20	2026-10-03 10:51:29+07	Kệ B5-04
118	15	L260823A	0.00	2027-06-19	2026-10-05 14:02:44+07	Kệ B1-02
119	24	L260913A	0.00	2027-09-12	2026-10-09 09:38:43+07	Kệ B6-03
120	49	L260916A	0.00	2029-09-10	2026-10-12 11:06:30+07	Kệ E1-02
122	60	L260825A	0.00	\N	2026-09-29 11:40:40+07	Kệ E6-03
123	54	L260819A	0.00	2029-08-25	2026-10-16 10:31:47+07	Kệ E3-03
124	51	L260903A	0.00	2029-08-26	2026-10-08 15:27:15+07	Kệ E2-02
125	53	L260825A	0.00	2029-08-16	2026-10-05 08:37:15+07	Kệ E3-02
126	30	L260830A	0.00	2027-02-16	2026-10-10 09:50:44+07	Kệ C3-03
127	32	L260830A	0.00	2027-02-24	2026-10-12 11:32:22+07	Kệ C4-02
128	26	L260905A	0.00	2027-03-02	2026-10-02 09:29:10+07	Kệ C1-03
129	29	L260831A	0.00	2027-02-21	2026-10-12 10:16:52+07	Kệ C2-04
130	1	L260901A	0.00	2027-02-04	2026-10-12 14:31:35+07	Kệ A1-03
131	2	L260817A	0.00	2027-02-21	2026-10-13 09:12:23+07	Kệ A1-04
132	37	L260830A	0.00	2028-02-18	2026-10-23 10:04:45+07	Kệ C5-03
133	27	L260913A	0.00	2027-03-07	2026-10-13 10:48:34+07	Kệ C1-02
134	33	L260919A	0.00	2027-03-11	2026-10-13 14:54:30+07	Kệ C4-04
135	61	L260812A	0.00	\N	2026-10-16 10:19:55+07	Kệ E6-02
136	59	L260827A	0.00	2029-08-25	2026-10-15 09:33:00+07	Kệ E6-03
137	9	L260910A	0.00	2027-05-29	2026-10-09 10:19:26+07	Kệ A5-04
138	12	L260918A	0.00	2027-09-12	2026-10-13 09:08:17+07	Kệ A4-03
139	41	L260822A	0.00	2028-08-13	2026-10-10 16:08:34+07	Kệ D2-03
140	48	L260817A	0.00	2028-07-29	2026-10-13 15:00:30+07	Kệ D6-03
141	46	L260914A	0.00	2029-09-06	2026-10-15 14:02:08+07	Kệ D5-03
142	47	L260916A	0.00	2029-09-10	2026-11-16 08:51:56+07	Kệ D5-04
143	3	L260917A	0.00	2028-03-03	2026-10-09 13:37:27+07	Kệ A2-02
144	6	L260922A	0.00	2028-09-10	2026-11-04 16:23:16+07	Kệ A3-02
145	42	L260913A	0.00	2028-09-03	2026-10-02 09:53:51+07	Kệ D3-02
146	44	L260920A	0.00	2028-03-23	2026-11-18 16:28:28+07	Kệ D4-01
148	22	L260822A	0.00	2027-03-21	2026-10-15 10:56:10+07	Kệ B5-03
149	16	L260915A	0.00	2027-06-07	2026-10-13 10:43:34+07	Kệ B2-03
150	21	L260918A	0.00	2028-03-08	2026-10-16 11:31:27+07	Kệ B4-01
151	17	L260901A	0.00	2027-07-03	2026-10-10 08:48:25+07	Kệ B2-03
152	50	L260827A	0.00	2029-08-16	2026-11-02 09:36:56+07	Kệ E1-03
153	60	L260726A	0.00	\N	2026-10-19 09:02:12+07	Kệ E6-04
154	57	L260908A	0.00	2029-09-09	2026-10-31 15:02:37+07	Kệ E5-03
155	59	L260917A	0.00	2029-09-07	2026-10-15 13:58:22+07	Kệ E6-04
156	58	L260830A	0.00	2029-09-05	2026-10-16 09:16:49+07	Kệ E5-03
157	55	L260911A	0.00	2029-09-17	2026-11-18 13:55:30+07	Kệ E4-04
158	4	L260918A	0.00	2027-06-05	2026-10-22 15:09:33+07	Kệ A2-02
159	33	L260902A	0.00	2027-02-19	2026-10-13 09:14:23+07	Kệ C4-02
160	26	L260826A	0.00	2027-03-03	2026-10-10 13:46:32+07	Kệ C1-04
161	34	L260910A	0.00	2027-05-31	2026-10-08 15:37:15+07	Kệ C5-04
162	13	L260905A	0.00	2028-03-04	2026-10-23 11:17:33+07	Kệ A2-04
163	53	L260905A	0.00	2029-09-01	2026-11-05 09:49:27+07	Kệ E3-03
164	49	L260923A	0.00	2029-09-16	2026-10-28 10:32:40+07	Kệ E1-03
165	7	L260903A	0.00	2028-08-26	2026-11-02 08:43:37+07	Kệ A4-04
166	10	L260927A	0.00	2027-09-29	2026-11-04 09:23:03+07	Kệ A6-02
167	55	L260904A	0.00	2029-09-12	2026-11-05 08:48:55+07	Kệ E4-02
168	5	L260925A	0.00	2028-09-15	2026-10-15 10:21:16+07	Kệ A3-04
169	6	L260920A	0.00	2028-09-02	2026-10-16 13:43:41+07	Kệ A3-04
170	11	L260914A	0.00	2027-09-09	2026-10-30 09:00:55+07	Kệ A6-03
171	45	L260910A	0.00	2028-08-26	2026-10-12 08:48:02+07	Kệ D4-03
172	43	L260825A	0.00	2028-02-14	2026-10-20 16:12:54+07	Kệ D3-03
173	42	L260928A	0.00	2028-09-12	2026-10-14 11:04:13+07	Kệ D3-04
174	40	L260910A	0.00	2028-03-12	2026-10-22 11:35:47+07	Kệ D2-03
175	38	L260928A	0.00	2028-03-18	2026-10-20 16:20:54+07	Kệ D1-03
176	41	L260921A	0.00	2028-09-19	2026-11-10 11:32:58+07	Kệ D2-02
177	46	L260915A	0.00	2029-09-01	2026-10-14 08:44:45+07	Kệ D5-02
178	32	L260906A	0.00	2027-03-12	2026-10-27 10:46:16+07	Kệ C4-03
179	30	L260826A	0.00	2027-03-03	2026-10-22 09:29:38+07	Kệ C3-04
180	35	L260911A	0.00	2027-09-10	2026-10-15 11:21:42+07	Kệ C6-03
181	31	L260901A	0.00	2027-02-23	2026-10-28 09:28:59+07	Kệ C3-04
182	1	L260912A	0.00	2027-02-11	2026-11-02 13:59:50+07	Kệ A1-04
183	9	L260908A	0.00	2027-06-14	2026-10-30 11:23:50+07	Kệ A5-02
184	8	L260923A	0.00	2027-09-27	2026-10-27 14:17:36+07	Kệ A5-04
185	39	L260910A	0.00	2028-02-22	2026-10-13 09:11:17+07	Kệ D1-02
186	44	L260911A	0.00	2028-02-27	2026-10-16 11:15:27+07	Kệ D4-03
187	52	L260929A	0.00	2029-10-03	2026-10-15 14:58:46+07	Kệ E2-04
188	56	L260917A	0.00	2029-09-12	2026-10-28 10:41:40+07	Kệ E4-03
190	23	L260829A	0.00	2027-03-18	2026-10-31 09:49:54+07	Kệ B5-03
192	25	L260906A	0.00	2027-06-05	2026-10-19 09:08:12+07	Kệ B6-03
193	14	L260915A	0.00	2027-07-19	2026-10-22 14:50:50+07	Kệ B1-02
195	20	L260917A	0.00	2028-03-11	2026-10-21 09:17:47+07	Kệ B4-04
196	21	L260915A	0.00	2028-03-04	2026-10-16 09:13:49+07	Kệ B4-04
197	19	L260923A	0.00	2028-03-13	2026-10-15 09:28:00+07	Kệ B3-03
198	3	L260923A	0.00	2028-03-10	2026-10-28 09:19:56+07	Kệ A2-03
199	26	L260928A	0.00	2027-03-17	2026-11-09 10:41:03+07	Kệ C1-02
200	2	L260922A	0.00	2027-03-18	2026-11-06 15:10:16+07	Kệ A1-02
201	29	L260916A	0.00	2027-03-14	2026-11-11 09:36:11+07	Kệ C2-02
202	37	L260902A	0.00	2028-02-26	2026-11-04 13:54:06+07	Kệ C5-04
203	28	L260904A	0.00	2027-03-08	2026-10-15 13:59:08+07	Kệ C2-04
204	51	L260921A	0.00	2029-09-16	2026-10-26 15:35:58+07	Kệ E2-04
205	60	L260724A	0.00	\N	2026-10-30 15:20:43+07	Kệ E6-01
206	61	L260910A	0.00	\N	2026-10-20 11:19:49+07	Kệ E6-03
207	54	L260911A	0.00	2029-08-31	2026-11-03 10:13:04+07	Kệ E3-04
208	10	L261003A	0.00	2027-09-26	2026-10-19 08:47:46+07	Kệ A6-01
209	45	L260913A	0.00	2028-09-11	2026-10-29 16:16:37+07	Kệ D4-04
210	47	L260926A	0.00	2029-09-05	2026-11-06 09:52:34+07	Kệ D5-03
211	39	L260905A	0.00	2028-02-27	2026-10-20 11:25:49+07	Kệ D1-03
212	34	L260929A	0.00	2027-07-02	2026-12-02 08:40:45+07	Kệ C5-01
213	27	L261005A	0.00	2027-03-29	2026-11-09 09:54:13+07	Kệ C1-03
214	42	L260922A	0.00	2028-09-18	2026-10-31 13:34:58+07	Kệ D3-02
215	41	L260913A	0.00	2028-09-11	2026-10-23 10:34:36+07	Kệ D2-01
216	48	L260925A	0.00	2028-09-04	2026-11-18 11:10:38+07	Kệ D6-02
217	5	L261006A	0.00	2028-09-17	2026-10-27 11:25:35+07	Kệ A3-01
218	12	L261008A	0.00	2027-10-07	2026-11-17 11:24:29+07	Kệ A4-01
219	7	L260907A	0.00	2028-08-18	2026-10-30 13:34:32+07	Kệ A4-03
220	13	L260904A	0.00	2028-02-21	2026-10-15 14:52:46+07	Kệ A2-02
221	24	L260605A	6.00	2026-12-02	2026-10-14 08:27:48+07	Kệ B6-01
222	16	L260911A	0.00	2027-06-05	2026-11-02 14:07:50+07	Kệ B2-02
223	22	L260922A	0.00	2027-04-20	2026-10-29 16:20:37+07	Kệ B5-04
224	52	L261002A	0.00	2029-10-10	2026-11-20 16:23:42+07	Kệ E2-01
226	55	L260908A	0.00	2029-09-13	2026-11-16 11:04:19+07	Kệ E4-03
227	57	L261003A	0.00	2029-09-24	2026-12-03 11:00:08+07	Kệ E5-01
228	58	L260926A	0.00	2029-09-29	2026-11-25 13:46:01+07	Kệ E5-02
229	33	L260906A	0.00	2027-03-04	2026-10-29 15:35:35+07	Kệ C4-03
230	36	L261002A	0.00	2027-10-12	2026-11-17 15:05:14+07	Kệ C6-01
231	28	L260912A	0.00	2027-03-19	2026-10-27 10:22:30+07	Kệ C2-01
232	26	L260906A	0.00	2027-03-14	2026-10-29 14:58:39+07	Kệ C1-01
233	35	L260928A	0.00	2027-09-26	2026-11-05 09:33:11+07	Kệ C6-01
235	30	L260921A	0.00	2027-03-18	2026-10-24 11:07:30+07	Kệ C3-01
236	29	L260914A	0.00	2027-03-05	2026-11-03 09:09:10+07	Kệ C2-01
237	4	L260910A	0.00	2027-06-08	2026-10-30 11:15:50+07	Kệ A2-03
238	9	L260913A	0.00	2027-06-06	2026-10-29 16:14:37+07	Kệ A5-01
240	13	L260925A	0.00	2028-03-18	2026-10-31 15:05:37+07	Kệ A2-01
241	51	L260917A	0.00	2029-09-14	2026-10-20 11:16:49+07	Kệ E2-03
242	8	L260923B	0.00	2027-09-28	2026-11-12 14:10:43+07	Kệ A5-01
243	56	L261003A	0.00	2029-10-11	2026-11-27 14:45:07+07	Kệ E4-04
244	46	L261006A	0.00	2029-09-15	2026-11-13 09:19:11+07	Kệ D5-04
245	43	L261008A	0.00	2028-03-30	2026-11-20 11:11:38+07	Kệ D3-01
247	45	L261010A	0.00	2028-09-25	2026-11-18 10:07:39+07	Kệ D4-02
248	38	L260930A	0.00	2028-03-28	2026-11-21 10:34:19+07	Kệ D1-01
249	40	L260924A	0.00	2028-03-16	2026-10-27 14:50:07+07	Kệ D2-04
250	39	L260924A	0.00	2028-03-21	2026-11-04 14:37:50+07	Kệ D1-01
251	2	L260909A	0.00	2027-03-09	2026-11-05 09:40:05+07	Kệ A1-01
252	3	L261005A	0.00	2028-03-29	2026-11-05 10:19:17+07	Kệ A2-04
253	6	L260913A	0.00	2028-09-09	2026-11-04 10:10:40+07	Kệ A3-01
254	10	L260912A	0.00	2027-09-09	2026-10-29 13:56:24+07	Kệ A6-04
255	42	L261007A	0.00	2028-09-29	2026-11-28 10:39:16+07	Kệ D3-03
256	21	L260308A	8.00	2026-12-03	2026-10-21 09:06:36+07	Kệ B4-01
257	17	L260919A	0.00	2027-07-08	2026-11-04 09:16:40+07	Kệ B2-04
258	19	L261014A	0.00	2028-04-05	2026-11-18 14:23:54+07	Kệ B3-02
259	24	L260929A	0.00	2027-09-23	2026-11-26 09:39:39+07	Kệ B6-04
261	18	L261004A	0.00	2027-05-26	2026-11-13 14:41:31+07	Kệ B3-04
262	61	L260803A	0.00	\N	2026-11-18 10:01:39+07	Kệ E6-04
263	15	L260914A	0.00	2027-07-09	2026-11-05 09:09:38+07	Kệ B1-03
264	51	L260925A	0.00	2029-09-27	2026-11-05 09:42:27+07	Kệ E2-01
265	14	L261007A	0.00	2027-07-29	2026-11-05 09:54:27+07	Kệ B1-03
266	49	L261012A	0.00	2029-10-02	2026-11-06 15:13:16+07	Kệ E1-04
267	23	L261008A	0.00	2027-04-29	2026-11-02 16:01:01+07	Kệ B5-01
268	50	L260917A	0.00	2029-09-13	2026-11-11 10:07:44+07	Kệ E1-04
269	20	L260915A	0.00	2028-03-06	2026-10-28 09:07:56+07	Kệ B4-02
270	54	L260912A	0.00	2029-09-09	2026-11-13 11:13:39+07	Kệ E3-01
271	58	L260921A	0.00	2029-09-23	2026-11-05 09:33:27+07	Kệ E5-04
272	1	L261010A	0.00	2027-03-03	2026-11-17 10:23:07+07	Kệ A1-01
273	32	L261002A	0.00	2027-04-09	2026-11-09 14:16:40+07	Kệ C4-04
274	28	L261016A	0.00	2027-04-11	2026-11-11 11:34:04+07	Kệ C2-03
275	5	L261008A	0.00	2028-10-07	2026-11-24 15:00:39+07	Kệ A3-03
276	7	L261010A	0.00	2028-09-23	2026-11-28 15:21:07+07	Kệ A4-02
277	60	L260929A	0.00	\N	2026-11-12 13:54:50+07	Kệ E6-02
278	48	L260923A	0.00	2028-09-03	2026-11-18 10:06:19+07	Kệ D6-01
279	47	L261013A	0.00	2029-09-17	2026-11-23 10:37:13+07	Kệ D5-01
280	41	L261001A	0.00	2028-09-10	2026-11-09 09:49:05+07	Kệ D2-04
281	34	L260728A	10.00	2026-12-10	2026-10-26 08:47:28+07	Kệ C5-01
282	30	L261010A	0.00	2027-03-31	2026-11-13 09:07:56+07	Kệ C3-02
283	11	L261010A	0.00	2027-10-07	2026-11-18 08:41:21+07	Kệ A6-01
284	40	L261015A	0.00	2028-04-10	2026-11-09 14:21:40+07	Kệ D2-01
285	12	L260922A	0.00	2027-09-25	2026-11-12 10:49:24+07	Kệ A4-04
286	46	L261012A	0.00	2029-09-27	2026-11-23 09:45:38+07	Kệ D5-01
287	38	L260927A	0.00	2028-03-22	2026-11-16 15:13:40+07	Kệ D1-04
288	58	L261001A	0.00	2029-09-24	2026-11-24 11:45:17+07	Kệ E5-01
289	20	L260928A	0.00	2028-03-26	2026-11-14 08:43:41+07	Kệ B4-01
290	21	L261001A	0.00	2028-03-29	2026-11-30 16:29:29+07	Kệ B4-02
291	22	L261017A	0.00	2027-05-15	2026-11-26 14:48:56+07	Kệ B5-02
292	19	L260927A	0.00	2028-03-28	2026-11-17 11:21:29+07	Kệ B3-04
293	16	L261016A	0.00	2027-07-15	2026-11-06 10:07:34+07	Kệ B2-04
294	4	L260920A	0.00	2027-06-27	2026-11-17 16:15:31+07	Kệ A2-01
295	37	L260318A	6.00	2026-12-13	2026-10-29 08:14:52+07	Kệ C5-01
296	33	L261023A	0.00	2027-04-22	2026-11-11 09:42:35+07	Kệ C4-03
297	27	L261024A	0.00	2027-04-15	2026-11-11 15:13:17+07	Kệ C1-04
298	26	L261023A	0.00	2027-04-28	2026-11-13 15:24:57+07	Kệ C1-04
299	10	L260924A	0.00	2027-10-01	2026-11-21 11:05:45+07	Kệ A6-03
300	9	L261002A	0.00	2027-06-23	2026-11-14 10:23:55+07	Kệ A5-03
301	13	L261001A	0.00	2028-03-22	2026-11-12 15:44:50+07	Kệ A2-02
302	51	L261014A	0.00	2029-10-13	2026-11-27 10:58:40+07	Kệ E2-02
303	52	L261023A	0.00	2029-10-23	2026-12-02 10:01:48+07	Kệ E2-02
304	56	L261015A	6.00	2029-10-13	2026-12-02 09:02:30+07	Kệ E4-01
305	39	L261007A	0.00	2028-04-01	2026-11-17 14:28:32+07	Kệ D1-02
306	43	L261002A	0.00	2028-03-23	2026-11-12 14:05:43+07	Kệ D3-04
307	31	L260922A	12.00	2026-12-21	2026-11-02 09:22:31+07	Kệ C3-01
308	37	L261027A	0.00	2028-04-13	2026-11-14 14:07:33+07	Kệ C5-02
309	3	L261014A	0.00	2028-04-04	2026-11-26 11:30:02+07	Kệ A2-01
310	35	L261005A	0.00	2027-10-12	2026-11-13 10:39:42+07	Kệ C6-03
311	36	L261007A	0.00	2027-10-03	2026-11-16 11:08:19+07	Kệ C6-04
312	6	L261021A	0.00	2028-10-11	2026-11-16 09:05:56+07	Kệ A3-04
313	40	L261014A	0.00	2028-04-13	2026-11-19 08:51:39+07	Kệ D2-02
314	44	L260926A	0.00	2028-03-26	2026-12-01 09:39:57+07	Kệ D4-02
315	17	L260802A	9.00	2026-12-30	2026-11-04 08:30:00+07	Kệ B2-01
316	23	L261007A	0.00	2027-04-30	2026-11-19 09:04:39+07	Kệ B5-02
317	25	L261025A	0.00	2027-07-12	2026-11-13 09:03:56+07	Kệ B6-01
318	59	L261015A	0.00	2029-10-04	2026-11-23 09:14:20+07	Kệ E6-01
319	49	L260928A	0.00	2029-10-03	2026-11-20 16:37:42+07	Kệ E1-01
320	16	L261011A	0.00	2027-07-16	2026-11-26 09:26:39+07	Kệ B2-01
321	54	L261026A	0.00	2029-10-21	2026-11-20 09:24:15+07	Kệ E3-02
322	18	L261007A	0.00	2027-06-07	2026-11-30 09:05:52+07	Kệ B3-01
323	57	L260929A	0.00	2029-09-22	2026-11-27 09:22:32+07	Kệ E5-04
324	14	L261016A	0.00	2027-08-21	2026-11-14 14:00:33+07	Kệ B1-01
325	31	L260930A	0.00	2027-04-03	2026-11-20 11:13:38+07	Kệ C3-02
326	32	L261015A	0.00	2027-04-14	2026-11-14 14:29:02+07	Kệ C4-01
327	29	L260929A	0.00	2027-03-28	2026-11-26 10:22:09+07	Kệ C2-03
328	33	L261028A	0.00	2027-05-03	2026-12-02 09:06:30+07	Kệ C4-04
329	28	L261013A	5.00	2027-04-21	2026-12-04 10:44:10+07	Kệ C2-04
331	50	L261019A	0.00	2029-10-10	2026-11-19 11:23:30+07	Kệ E1-01
332	11	L260928A	0.00	2027-09-29	2026-11-17 09:36:52+07	Kệ A6-04
333	60	L260913A	0.00	\N	2026-11-26 10:28:09+07	Kệ E6-03
334	9	L261101A	10.00	2027-07-20	2026-12-02 11:10:31+07	Kệ A5-01
336	13	L261001B	0.00	2028-03-26	2026-11-16 09:51:58+07	Kệ A2-03
337	42	L260929A	0.00	2028-09-17	2026-11-21 08:53:08+07	Kệ D3-01
338	45	L260930A	0.00	2028-09-23	2026-11-14 08:54:41+07	Kệ D4-01
339	2	L261104A	0.00	2027-04-26	2026-11-23 11:22:43+07	Kệ A1-04
340	4	L261024A	0.00	2027-07-14	2026-11-24 15:24:35+07	Kệ A2-02
341	37	L261024A	5.00	2028-04-19	2026-11-18 10:33:04+07	Kệ C5-03
342	7	L261010B	0.00	2028-09-20	2026-11-11 10:56:15+07	Kệ A4-01
343	6	L261020A	0.00	2028-10-11	2026-12-03 10:01:48+07	Kệ A3-01
344	39	L261016A	0.00	2028-04-03	2026-12-02 14:46:42+07	Kệ D1-03
345	41	L261023A	0.00	2028-10-18	2026-11-20 16:15:58+07	Kệ D2-01
346	17	L261030A	2.00	2027-08-18	2026-11-14 10:36:15+07	Kệ B2-04
347	15	L261005A	0.00	2027-08-06	2026-11-28 10:12:48+07	Kệ B1-01
348	22	L261018A	0.00	2027-05-14	2026-11-23 15:57:15+07	Kệ B5-01
349	23	L261028A	0.00	2027-05-19	2026-11-24 09:36:03+07	Kệ B5-03
350	20	L261005A	0.00	2028-04-05	2026-11-18 16:26:17+07	Kệ B4-02
351	61	L260826A	0.00	\N	2026-11-27 10:24:57+07	Kệ E6-01
352	58	L261007A	0.00	2029-10-05	2026-12-01 11:27:04+07	Kệ E5-03
353	1	L261014A	0.00	2027-03-13	2026-11-23 16:31:53+07	Kệ A1-02
354	27	L261025A	0.00	2027-04-28	2026-11-25 15:33:45+07	Kệ C1-01
355	35	L261027A	11.00	2027-10-17	2026-12-04 11:05:33+07	Kệ C6-04
356	30	L261030A	0.00	2027-05-07	2026-12-04 10:53:10+07	Kệ C3-04
357	26	L261030A	0.00	2027-05-01	2026-12-02 10:12:39+07	Kệ C1-01
358	33	L261020A	0.00	2027-04-20	2026-11-20 09:18:53+07	Kệ C4-02
359	49	L261010A	3.00	2029-10-04	2026-12-01 11:23:55+07	Kệ E1-02
360	50	L261103A	0.00	2029-11-08	2026-11-24 11:16:42+07	Kệ E1-03
361	60	L261011A	0.00	\N	2026-12-02 09:59:48+07	Kệ E6-04
362	51	L261020A	2.00	2029-10-25	2026-12-04 14:13:28+07	Kệ E2-03
363	12	L261022A	0.00	2027-10-29	2026-11-30 16:04:34+07	Kệ A4-02
365	43	L261031A	0.00	2028-04-29	2026-11-28 15:23:07+07	Kệ D3-02
366	40	L261018A	0.00	2028-04-17	2026-11-26 16:10:10+07	Kệ D2-03
367	38	L261103A	9.00	2028-04-29	2026-11-26 14:31:07+07	Kệ D1-03
368	48	L261005A	0.00	2028-10-01	2026-12-04 10:58:20+07	Kệ D6-04
369	36	L261028A	0.00	2027-10-29	2026-11-28 10:18:01+07	Kệ C6-02
370	29	L261031A	0.00	2027-05-05	2026-12-02 08:58:30+07	Kệ C2-04
371	31	L261019A	0.00	2027-04-12	2026-11-28 15:17:07+07	Kệ C3-03
372	32	L261017A	2.00	2027-04-15	2026-12-03 11:44:04+07	Kệ C4-02
373	3	L261015A	6.00	2028-04-05	2026-12-04 11:29:48+07	Kệ A2-02
374	13	L261018A	0.00	2028-04-07	2026-12-04 15:13:25+07	Kệ A2-04
375	11	L261022A	0.00	2027-10-14	2026-11-28 14:18:27+07	Kệ A6-02
376	8	L261109A	0.00	2027-10-30	2026-11-26 10:23:52+07	Kệ A5-03
377	47	L261105A	10.00	2029-10-21	2026-11-28 17:06:50+07	Kệ D5-02
378	45	L261010B	0.00	2028-10-09	2026-12-02 09:55:48+07	Kệ D4-03
379	42	L261020A	0.00	2028-09-30	2026-12-04 08:59:13+07	Kệ D3-04
380	14	L261023A	1.00	2027-08-14	2026-12-04 10:07:16+07	Kệ B1-04
381	25	L261010A	0.00	2027-07-03	2026-12-04 09:02:13+07	Kệ B6-04
382	17	L261017A	0.00	2027-08-05	2026-12-04 11:27:15+07	Kệ B2-02
383	55	L261021A	3.00	2029-10-22	2026-11-28 10:03:48+07	Kệ E4-01
384	53	L261017A	5.00	2029-10-22	2026-12-01 11:20:56+07	Kệ E3-02
385	54	L261104A	4.00	2029-11-08	2026-11-23 09:43:38+07	Kệ E3-04
386	19	L261110A	0.00	2028-05-06	2026-11-30 14:20:31+07	Kệ B3-04
387	59	L261015B	0.00	2029-10-04	2026-12-02 08:51:45+07	Kệ E6-02
388	24	L261113A	8.00	2027-11-16	2026-12-04 09:11:13+07	Kệ B6-01
389	20	L261012A	0.00	2028-04-08	2026-11-27 10:40:57+07	Kệ B4-03
390	1	L261026A	0.00	2027-03-23	2026-12-03 09:01:56+07	Kệ A1-03
391	28	L261013B	0.00	2027-04-03	2026-12-03 10:39:08+07	Kệ C2-02
392	26	L261105A	0.00	2027-04-24	2026-11-25 11:37:00+07	Kệ C1-03
393	37	L261027B	1.00	2028-04-12	2026-12-04 10:11:23+07	Kệ C5-01
394	61	L260909A	4.00	\N	2026-12-02 15:00:24+07	Kệ E6-02
395	10	L261115A	9.00	2027-11-25	2026-11-30 14:53:49+07	Kệ A6-01
397	5	L261101A	10.00	2028-10-23	2026-11-26 14:41:20+07	Kệ A3-01
398	41	L261024A	0.00	2028-10-13	2026-12-02 11:21:05+07	Kệ D2-03
399	46	L261114A	7.00	2029-11-03	2026-12-03 10:45:08+07	Kệ D5-02
400	2	L261111A	0.00	2027-05-07	2026-11-28 10:16:41+07	Kệ A1-01
401	33	L261015A	0.00	2027-04-11	2026-12-01 14:26:12+07	Kệ C4-01
402	31	L261115A	4.00	2027-05-10	2026-12-04 11:35:48+07	Kệ C3-04
403	27	L261109A	0.00	2027-05-10	2026-11-28 13:41:53+07	Kệ C1-03
404	35	L261014A	0.00	2027-10-10	2026-12-03 08:56:56+07	Kệ C6-02
405	34	L261104A	4.00	2027-07-28	2026-12-02 09:28:54+07	Kệ C5-02
406	44	L261119A	6.00	2028-05-11	2026-12-04 11:00:33+07	Kệ D4-03
407	48	L261016A	0.00	2028-09-28	2026-11-30 14:57:49+07	Kệ D6-03
408	9	L261017A	0.00	2027-07-17	2026-12-01 11:29:56+07	Kệ A5-04
409	11	L261115A	14.00	2027-11-06	2026-12-04 15:03:25+07	Kệ A6-03
410	8	L261104A	0.00	2027-11-06	2026-11-30 10:20:18+07	Kệ A5-04
411	23	L261109A	1.00	2027-06-08	2026-12-02 16:31:58+07	Kệ B5-04
412	22	L261025A	13.00	2027-05-15	2026-12-04 15:06:37+07	Kệ B5-03
413	20	L261022A	0.00	2028-04-19	2026-12-03 08:34:47+07	Kệ B4-04
414	16	L261027A	2.00	2027-07-29	2026-12-04 11:02:20+07	Kệ B2-02
415	18	L261110A	6.00	2027-07-11	2026-12-03 10:08:48+07	Kệ B3-02
416	19	L261020A	0.00	2028-04-02	2026-11-28 08:45:00+07	Kệ B3-01
417	15	L261113A	3.00	2027-09-19	2026-12-01 11:36:04+07	Kệ B1-03
418	50	L261031A	6.00	2029-10-20	2026-12-03 11:47:04+07	Kệ E1-02
419	52	L261102A	7.00	2029-10-29	2026-12-03 11:34:04+07	Kệ E2-03
420	54	L261024A	2.00	2029-10-30	2026-12-04 15:11:47+07	Kệ E3-03
421	36	L261113A	11.00	2027-11-23	2026-12-02 15:59:10+07	Kệ C6-04
422	26	L261107A	34.00	2027-05-02	2026-12-04 11:21:15+07	Kệ C1-02
423	30	L261101A	0.00	2027-04-21	2026-12-01 11:03:32+07	Kệ C3-03
424	27	L261121A	12.00	2027-05-22	2026-11-30 16:23:29+07	Kệ C1-04
425	4	L261020A	10.00	2027-07-26	2026-11-28 14:13:27+07	Kệ A2-04
426	49	L261031A	10.00	2029-10-28	2026-11-27 07:49:47+07	Kệ E1-03
427	5	L261022A	20.00	2028-10-19	2026-12-04 10:06:21+07	Kệ A3-04
428	58	L261029A	1.00	2029-10-27	2026-12-02 15:04:24+07	Kệ E5-04
429	12	L261112A	0.00	2027-11-14	2026-12-02 16:25:58+07	Kệ A4-03
430	13	L261119A	13.00	2028-05-07	2026-12-04 15:13:25+07	Kệ A2-01
431	40	L261102A	9.00	2028-04-20	2026-12-04 14:09:28+07	Kệ D2-04
432	45	L261123A	14.00	2028-11-21	2026-12-04 11:16:48+07	Kệ D4-04
433	38	L261025A	4.00	2028-04-08	2026-12-04 15:08:25+07	Kệ D1-02
434	39	L261103A	3.00	2028-04-28	2026-12-04 11:29:15+07	Kệ D1-04
435	41	L261030A	14.00	2028-10-14	2026-12-04 11:39:48+07	Kệ D2-04
436	43	L261120A	1.00	2028-05-03	2026-12-03 08:52:56+07	Kệ D3-03
437	2	L261025A	21.00	2027-04-15	2026-12-02 11:39:06+07	Kệ A1-03
438	1	L261111A	27.00	2027-04-18	2026-12-04 15:16:47+07	Kệ A1-04
439	4	L261031A	16.00	2027-07-25	2026-12-03 10:13:48+07	Kệ A2-03
440	33	L261031A	8.00	2027-05-04	2026-12-03 09:00:13+07	Kệ C4-01
441	29	L261123A	12.00	2027-05-12	2026-12-04 10:53:20+07	Kệ C2-01
442	28	L261114A	35.00	2027-05-14	2026-11-30 10:25:16+07	Kệ C2-01
443	30	L261113A	13.00	2027-05-17	2026-11-30 11:40:11+07	Kệ C3-01
444	8	L261111A	50.00	2027-11-13	2026-12-04 14:33:00+07	Kệ A5-01
445	42	L261126A	11.00	2028-11-21	2026-12-04 15:09:37+07	Kệ D3-01
446	10	L261026A	24.00	2027-10-24	2026-12-04 15:15:25+07	Kệ A6-04
447	48	L261114A	18.00	2028-11-08	2026-12-04 13:40:56+07	Kệ D6-01
448	6	L261027A	41.00	2028-10-13	2026-12-04 14:44:00+07	Kệ A3-02
449	43	L261104A	8.00	2028-05-07	2026-12-01 08:20:35+07	Kệ D3-04
450	7	L261116A	19.00	2028-11-15	2026-12-04 11:11:33+07	Kệ A4-04
451	21	L261029A	11.00	2028-04-30	2026-12-03 10:45:53+07	Kệ B4-03
452	15	L261117A	11.00	2027-09-15	2026-12-04 14:27:00+07	Kệ B1-02
453	25	L261112A	15.00	2027-08-12	2026-12-04 15:11:25+07	Kệ B6-03
454	20	L261106A	7.00	2028-04-25	2026-12-03 09:56:48+07	Kệ B4-01
455	17	L261025A	10.00	2027-08-13	2026-12-04 11:27:15+07	Kệ B2-03
456	14	L261126A	14.00	2027-09-27	2026-12-02 08:48:39+07	Kệ B1-02
457	19	L261029A	6.00	2028-04-14	2026-12-03 08:30:47+07	Kệ B3-03
458	59	L261123A	13.00	2029-11-19	2026-12-04 13:32:56+07	Kệ E6-04
459	60	L261115A	21.00	\N	2026-12-04 11:24:48+07	Kệ E6-01
460	53	L261023A	12.00	2029-10-17	2026-12-04 14:04:28+07	Kệ E3-01
461	55	L261028A	10.00	2029-11-06	2026-12-02 10:20:14+07	Kệ E4-02
462	57	L261125A	10.00	2029-11-17	2026-12-02 10:25:01+07	Kệ E5-02
463	61	L260903A	10.00	\N	2026-12-02 10:33:53+07	Kệ E6-03
464	58	L261113A	8.00	2029-11-15	2026-12-02 10:47:04+07	Kệ E5-01
465	56	L261109A	8.00	2029-11-18	2026-12-02 10:52:09+07	Kệ E4-02
466	51	L261118A	8.00	2029-11-09	2026-12-02 10:52:28+07	Kệ E2-04
467	34	L261123A	10.00	2027-08-13	2026-12-03 08:09:35+07	Kệ C5-03
468	36	L261114A	18.00	2027-11-14	2026-12-04 11:17:15+07	Kệ C6-03
469	27	L261026A	7.00	2027-04-30	2026-12-04 13:38:56+07	Kệ C1-02
470	3	L261120A	14.00	2028-05-09	2026-12-03 10:19:36+07	Kệ A2-03
\.


--
-- Data for Name: inventory_transactions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.inventory_transactions (id, inventory_id, change_qty, transaction_type, reference_type, reference_id, note, created_at) FROM stdin;
1	1	23.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
2	2	23.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
3	3	16.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
4	4	16.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
5	5	19.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
6	6	22.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
7	7	20.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
8	8	38.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
9	9	13.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
10	10	26.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
11	11	20.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
12	12	35.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
13	13	25.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
14	14	18.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
15	15	18.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
16	16	21.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
17	17	29.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
18	18	17.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
19	19	25.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
20	20	9.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
21	21	17.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
22	22	19.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
23	23	16.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
24	24	19.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
25	25	14.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
26	26	11.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
27	27	16.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
28	28	11.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
29	29	13.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
30	30	8.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
31	31	10.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
32	32	14.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
33	33	19.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
34	34	7.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
35	35	18.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
36	36	38.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
37	37	56.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
38	38	22.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
39	39	23.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
40	40	19.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
41	41	10.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
42	42	21.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
43	43	14.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
44	44	13.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
45	45	14.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
46	46	13.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
47	47	13.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
48	48	9.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
49	49	13.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
50	50	16.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
51	51	14.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
52	52	10.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
53	53	7.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
54	54	21.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
55	55	20.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
56	56	15.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
57	57	9.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
58	58	16.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
59	59	18.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
60	60	13.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
61	61	11.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
62	62	13.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
63	63	12.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
64	64	8.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
65	65	14.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
66	66	15.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
67	67	15.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
68	68	11.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
69	69	9.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
70	70	12.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
71	71	16.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
72	72	7.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
73	73	7.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
74	74	6.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
75	75	7.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
76	76	8.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
77	77	11.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
78	78	16.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
79	79	13.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
80	80	14.00	adjustment	manual	\N	Tồn đầu kỳ — kiểm kê khi bắt đầu sử dụng hệ thống	2026-09-11 07:30:32+07
81	81	8.00	import	receipt_line	1	\N	2026-09-11 08:48:47+07
82	33	-5.00	export	camera_session	2	Xuất qua camera, phiên #2	2026-09-11 09:04:11+07
83	61	-4.00	export	camera_session	3	Xuất qua camera, phiên #3	2026-09-11 09:10:11+07
84	67	-3.00	export	manual	\N	Đơn DH0001 — Cửa hàng 24h Bình An (Q.3)	2026-09-11 09:16:11+07
85	54	-3.00	export	manual	\N	Đơn DH0001 — Cửa hàng 24h Bình An (Q.3)	2026-09-11 09:22:11+07
86	15	-6.00	export	camera_session	4	Xuất qua camera, phiên #4	2026-09-11 09:47:05+07
87	51	-1.00	export	manual	\N	Đơn DH0002 — Đại lý Hoàng Gia (Củ Chi)	2026-09-11 09:51:05+07
88	40	-2.00	export	manual	\N	Đơn DH0002 — Đại lý Hoàng Gia (Củ Chi)	2026-09-11 09:55:05+07
89	22	-2.00	export	manual	\N	Đơn DH0002 — Đại lý Hoàng Gia (Củ Chi)	2026-09-11 10:01:05+07
90	54	-2.00	export	manual	\N	Đơn DH0003 — Cửa hàng 24h Bình An (Q.3)	2026-09-11 10:02:49+07
91	10	-3.00	export	manual	\N	Đơn DH0003 — Cửa hàng 24h Bình An (Q.3)	2026-09-11 10:06:49+07
92	29	-3.00	export	manual	\N	Đơn DH0003 — Cửa hàng 24h Bình An (Q.3)	2026-09-11 10:11:49+07
93	60	-2.00	export	manual	\N	Đơn DH0004 — Nhà hàng Hương Quê (Q.10)	2026-09-11 11:06:28+07
94	71	-2.00	export	manual	\N	Đơn DH0004 — Nhà hàng Hương Quê (Q.10)	2026-09-11 11:10:28+07
95	24	-2.00	export	manual	\N	Đơn DH0004 — Nhà hàng Hương Quê (Q.10)	2026-09-11 11:14:28+07
96	33	-6.00	export	manual	\N	Đơn DH0004 — Nhà hàng Hương Quê (Q.10)	2026-09-11 11:17:28+07
97	56	-3.00	export	manual	\N	Đơn DH0005 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-11 11:27:10+07
98	44	-3.00	export	manual	\N	Đơn DH0005 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-11 11:30:10+07
99	47	-1.00	export	manual	\N	Đơn DH0006 — Đại lý Phát Lộc (Hóc Môn)	2026-09-11 13:57:41+07
100	15	-10.00	export	manual	\N	Đơn DH0007 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-11 13:59:17+07
101	66	-3.00	export	manual	\N	Đơn DH0006 — Đại lý Phát Lộc (Hóc Môn)	2026-09-11 14:01:41+07
102	51	-1.00	export	manual	\N	Đơn DH0007 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-11 14:02:17+07
103	45	-3.00	export	manual	\N	Đơn DH0006 — Đại lý Phát Lộc (Hóc Môn)	2026-09-11 14:03:41+07
104	11	-3.00	export	manual	\N	Đơn DH0008 — Quán ăn Tư Béo (Q.4)	2026-09-11 14:05:56+07
105	13	-6.00	export	manual	\N	Đơn DH0007 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-11 14:06:17+07
106	51	-3.00	export	manual	\N	Đơn DH0006 — Đại lý Phát Lộc (Hóc Môn)	2026-09-11 14:07:41+07
107	70	-6.00	export	manual	\N	Đơn DH0007 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-11 14:11:17+07
108	77	-3.00	export	manual	\N	Đơn DH0006 — Đại lý Phát Lộc (Hóc Môn)	2026-09-11 14:11:41+07
109	30	-2.00	export	manual	\N	Đơn DH0008 — Quán ăn Tư Béo (Q.4)	2026-09-11 14:11:56+07
110	41	-3.00	export	manual	\N	Đơn DH0006 — Đại lý Phát Lộc (Hóc Môn)	2026-09-11 14:15:41+07
111	27	-2.00	export	manual	\N	Đơn DH0009 — Nhà hàng Hương Quê (Q.10)	2026-09-11 15:27:30+07
112	78	-2.00	export	manual	\N	Đơn DH0009 — Nhà hàng Hương Quê (Q.10)	2026-09-11 15:33:30+07
113	15	-2.00	export	manual	\N	Đơn DH0009 — Nhà hàng Hương Quê (Q.10)	2026-09-11 15:36:30+07
114	14	-1.00	export	manual	\N	Đơn DH0009 — Nhà hàng Hương Quê (Q.10)	2026-09-11 15:36:30+07
115	59	-4.00	export	manual	\N	Đơn DH0009 — Nhà hàng Hương Quê (Q.10)	2026-09-11 15:38:30+07
116	24	-2.00	export	manual	\N	Đơn DH0010 — Đại lý Hoàng Gia (Củ Chi)	2026-09-11 16:12:08+07
117	44	-6.00	export	manual	\N	Đơn DH0010 — Đại lý Hoàng Gia (Củ Chi)	2026-09-11 16:14:08+07
118	72	-1.00	export	manual	\N	Đơn DH0011 — Sạp Chú Hai (chợ Bình Điền)	2026-09-12 08:45:49+07
119	60	-2.00	export	manual	\N	Đơn DH0011 — Sạp Chú Hai (chợ Bình Điền)	2026-09-12 08:51:49+07
120	82	10.00	import	receipt_line	2	\N	2026-09-12 08:52:29+07
121	27	-2.00	export	manual	\N	Đơn DH0011 — Sạp Chú Hai (chợ Bình Điền)	2026-09-12 08:55:49+07
122	66	-5.00	export	camera_session	6	Xuất qua camera, phiên #6	2026-09-12 08:59:49+07
123	47	-2.00	export	manual	\N	Đơn DH0011 — Sạp Chú Hai (chợ Bình Điền)	2026-09-12 09:03:49+07
124	60	-3.00	export	manual	\N	Đơn DH0012 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-12 10:50:14+07
125	40	-4.00	export	manual	\N	Đơn DH0012 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-12 10:56:14+07
126	2	-4.00	export	manual	\N	Đơn DH0013 — Tạp hóa Chị Ngọc (Q.6)	2026-09-12 11:01:58+07
127	45	-3.00	export	manual	\N	Đơn DH0013 — Tạp hóa Chị Ngọc (Q.6)	2026-09-12 11:06:58+07
128	21	-2.00	export	manual	\N	Đơn DH0013 — Tạp hóa Chị Ngọc (Q.6)	2026-09-12 11:08:58+07
129	26	-2.00	export	manual	\N	Đơn DH0013 — Tạp hóa Chị Ngọc (Q.6)	2026-09-12 11:12:58+07
130	60	-3.00	export	manual	\N	Đơn DH0014 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-12 15:59:49+07
131	78	-4.00	export	camera_session	7	Xuất qua camera, phiên #7	2026-09-12 16:02:49+07
132	77	-2.00	export	manual	\N	Đơn DH0015 — Quán cơm Ba Miền (Gò Vấp)	2026-09-14 08:44:35+07
133	41	-2.00	export	manual	\N	Đơn DH0015 — Quán cơm Ba Miền (Gò Vấp)	2026-09-14 08:50:35+07
134	68	-4.00	export	camera_session	8	Xuất qua camera, phiên #8	2026-09-14 08:54:35+07
135	51	-1.00	export	manual	\N	Đơn DH0015 — Quán cơm Ba Miền (Gò Vấp)	2026-09-14 08:58:35+07
136	72	-2.00	export	manual	\N	Đơn DH0015 — Quán cơm Ba Miền (Gò Vấp)	2026-09-14 09:04:35+07
137	83	14.00	import	receipt_line	3	\N	2026-09-14 09:16:52+07
138	14	-5.00	export	camera_session	10	Xuất qua camera, phiên #10	2026-09-14 09:29:21+07
139	13	-4.00	export	manual	\N	Đơn DH0016 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-14 09:31:21+07
140	4	-7.00	export	camera_session	11	Xuất qua camera, phiên #11	2026-09-14 09:38:32+07
141	2	-2.00	export	manual	\N	Đơn DH0017 — Đại lý Phát Lộc (Hóc Môn)	2026-09-14 09:40:32+07
142	7	-5.00	export	manual	\N	Đơn DH0017 — Đại lý Phát Lộc (Hóc Môn)	2026-09-14 09:42:32+07
143	47	-1.00	export	manual	\N	Đơn DH0017 — Đại lý Phát Lộc (Hóc Môn)	2026-09-14 09:45:32+07
144	28	-2.00	export	manual	\N	Đơn DH0018 — Căn tin trường THPT (Q.9)	2026-09-14 09:59:05+07
145	16	-5.00	export	camera_session	12	Xuất qua camera, phiên #12	2026-09-14 10:02:05+07
146	24	-2.00	export	manual	\N	Đơn DH0018 — Căn tin trường THPT (Q.9)	2026-09-14 10:08:05+07
147	11	-4.00	export	camera_session	13	Xuất qua camera, phiên #13	2026-09-14 10:09:54+07
148	70	-2.00	export	manual	\N	Đơn DH0019 — Tạp hóa Bà Tư (Q.8)	2026-09-14 10:14:54+07
149	51	-8.00	export	camera_session	14	Xuất qua camera, phiên #14	2026-09-14 10:17:54+07
150	52	-1.00	export	camera_session	14	Xuất qua camera, phiên #14	2026-09-14 10:17:54+07
151	22	-2.00	export	manual	\N	Đơn DH0019 — Tạp hóa Bà Tư (Q.8)	2026-09-14 10:23:54+07
152	63	-2.00	export	manual	\N	Đơn DH0020 — Quán ăn Tư Béo (Q.4)	2026-09-14 10:44:42+07
153	24	-2.00	export	manual	\N	Đơn DH0020 — Quán ăn Tư Béo (Q.4)	2026-09-14 10:47:42+07
154	6	-4.00	export	manual	\N	Đơn DH0020 — Quán ăn Tư Béo (Q.4)	2026-09-14 10:49:42+07
155	4	-9.00	export	camera_session	15	Xuất qua camera, phiên #15	2026-09-14 10:51:42+07
156	3	-1.00	export	camera_session	15	Xuất qua camera, phiên #15	2026-09-14 10:51:42+07
157	41	-2.00	export	manual	\N	Đơn DH0020 — Quán ăn Tư Béo (Q.4)	2026-09-14 10:54:42+07
158	36	-8.00	export	camera_session	16	Xuất qua camera, phiên #16	2026-09-14 10:58:42+07
159	29	-1.00	export	manual	\N	Đơn DH0021 — Đại lý Tân Thành (Long An)	2026-09-14 11:01:55+07
160	41	-3.00	export	manual	\N	Đơn DH0021 — Đại lý Tân Thành (Long An)	2026-09-14 11:07:55+07
161	40	-6.00	export	manual	\N	Đơn DH0021 — Đại lý Tân Thành (Long An)	2026-09-14 11:10:55+07
162	68	-3.00	export	manual	\N	Đơn DH0022 — Tạp hóa Bà Tư (Q.8)	2026-09-14 14:12:48+07
163	13	-5.00	export	camera_session	17	Xuất qua camera, phiên #17	2026-09-14 14:18:48+07
164	44	-2.00	export	manual	\N	Đơn DH0022 — Tạp hóa Bà Tư (Q.8)	2026-09-14 14:23:48+07
165	66	-6.00	export	camera_session	18	Xuất qua camera, phiên #18	2026-09-14 14:40:13+07
166	62	-3.00	export	manual	\N	Đơn DH0023 — Tạp hóa Cô Lan (Q.7)	2026-09-14 14:45:13+07
167	45	-1.00	export	manual	\N	Đơn DH0023 — Tạp hóa Cô Lan (Q.7)	2026-09-14 14:47:13+07
168	55	-2.00	export	manual	\N	Đơn DH0024 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-14 16:31:38+07
169	45	-1.00	export	manual	\N	Đơn DH0024 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-14 16:37:38+07
170	84	30.00	import	receipt_line	4	\N	2026-09-15 08:50:24+07
171	85	12.00	import	receipt_line	5	\N	2026-09-15 08:50:52+07
172	86	20.00	import	receipt_line	6	\N	2026-09-15 09:00:47+07
173	75	-2.00	export	manual	\N	Đơn DH0025 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-15 10:14:32+07
174	50	-5.00	export	manual	\N	Đơn DH0025 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-15 10:17:32+07
175	40	-4.00	export	manual	\N	Đơn DH0025 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-15 10:22:32+07
176	76	-2.00	export	manual	\N	Đơn DH0026 — Cửa hàng Minh Châu (Bình Tân)	2026-09-15 10:49:08+07
177	35	-3.00	export	manual	\N	Đơn DH0026 — Cửa hàng Minh Châu (Bình Tân)	2026-09-15 10:53:08+07
178	74	-3.00	export	manual	\N	Đơn DH0026 — Cửa hàng Minh Châu (Bình Tân)	2026-09-15 10:59:08+07
179	24	-1.00	export	manual	\N	Đơn DH0026 — Cửa hàng Minh Châu (Bình Tân)	2026-09-15 11:04:08+07
180	36	-5.00	export	camera_session	22	Xuất qua camera, phiên #22	2026-09-15 11:08:08+07
181	44	-2.00	export	manual	\N	Đơn DH0027 — Nhà hàng Hương Quê (Q.10)	2026-09-15 14:40:41+07
182	29	-1.00	export	manual	\N	Đơn DH0027 — Nhà hàng Hương Quê (Q.10)	2026-09-15 14:43:41+07
183	22	-3.00	export	manual	\N	Đơn DH0027 — Nhà hàng Hương Quê (Q.10)	2026-09-15 14:49:41+07
184	50	-1.00	export	manual	\N	Đơn DH0028 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-15 14:53:01+07
185	68	-2.00	export	manual	\N	Đơn DH0027 — Nhà hàng Hương Quê (Q.10)	2026-09-15 14:55:41+07
186	27	-2.00	export	manual	\N	Đơn DH0028 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-15 14:57:01+07
187	80	-1.00	export	manual	\N	Đơn DH0028 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-15 14:59:01+07
188	36	-6.00	export	manual	\N	Đơn DH0027 — Nhà hàng Hương Quê (Q.10)	2026-09-15 15:01:41+07
189	59	-2.00	export	manual	\N	Đơn DH0028 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-15 15:04:01+07
190	14	-5.00	export	manual	\N	Đơn DH0027 — Nhà hàng Hương Quê (Q.10)	2026-09-15 15:04:41+07
191	42	-3.00	export	manual	\N	Đơn DH0028 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-15 15:07:01+07
192	28	-2.00	export	manual	\N	Đơn DH0029 — Siêu thị mini Gia Hân (Q.12)	2026-09-16 08:53:22+07
193	59	-2.00	export	manual	\N	Đơn DH0029 — Siêu thị mini Gia Hân (Q.12)	2026-09-16 08:57:22+07
194	33	-2.00	export	manual	\N	Đơn DH0029 — Siêu thị mini Gia Hân (Q.12)	2026-09-16 09:03:22+07
195	52	-2.00	export	manual	\N	Đơn DH0029 — Siêu thị mini Gia Hân (Q.12)	2026-09-16 09:09:22+07
196	87	14.00	import	receipt_line	7	\N	2026-09-16 09:11:28+07
197	88	8.00	import	receipt_line	8	\N	2026-09-16 09:18:04+07
198	23	-3.00	export	manual	\N	Đơn DH0030 — Quán cà phê Góc Phố (Q.1)	2026-09-16 09:52:54+07
199	89	12.00	import	receipt_line	9	\N	2026-09-16 09:53:28+07
200	90	12.00	import	receipt_line	11	\N	2026-09-16 09:54:42+07
201	7	-3.00	export	manual	\N	Đơn DH0030 — Quán cà phê Góc Phố (Q.1)	2026-09-16 09:58:54+07
202	91	10.00	import	receipt_line	10	\N	2026-09-16 10:01:57+07
203	92	10.00	import	receipt_line	12	\N	2026-09-16 10:02:25+07
204	33	-6.00	export	manual	\N	Đơn DH0030 — Quán cà phê Góc Phố (Q.1)	2026-09-16 10:04:54+07
205	93	8.00	import	receipt_line	13	\N	2026-09-16 10:09:45+07
206	10	-10.00	export	manual	\N	Đơn DH0030 — Quán cà phê Góc Phố (Q.1)	2026-09-16 10:09:54+07
207	94	8.00	import	receipt_line	14	\N	2026-09-16 10:22:20+07
208	35	-1.00	export	manual	\N	Đơn DH0031 — Siêu thị mini Gia Hân (Q.12)	2026-09-16 10:37:27+07
209	22	-2.00	export	manual	\N	Đơn DH0031 — Siêu thị mini Gia Hân (Q.12)	2026-09-16 10:41:27+07
210	59	-1.00	export	manual	\N	Đơn DH0031 — Siêu thị mini Gia Hân (Q.12)	2026-09-16 10:46:27+07
211	42	-3.00	export	manual	\N	Đơn DH0031 — Siêu thị mini Gia Hân (Q.12)	2026-09-16 10:49:27+07
212	13	-7.00	export	camera_session	34	Xuất qua camera, phiên #34	2026-09-16 10:55:27+07
213	45	-2.00	export	manual	\N	Đơn DH0032 — Quán cơm Ba Miền (Gò Vấp)	2026-09-16 11:02:55+07
214	55	-2.00	export	manual	\N	Đơn DH0032 — Quán cơm Ba Miền (Gò Vấp)	2026-09-16 11:07:55+07
215	71	-3.00	export	manual	\N	Đơn DH0033 — Đại lý Hoàng Gia (Củ Chi)	2026-09-16 13:36:31+07
216	48	-1.00	export	manual	\N	Đơn DH0033 — Đại lý Hoàng Gia (Củ Chi)	2026-09-16 13:38:31+07
217	50	-2.00	export	manual	\N	Đơn DH0033 — Đại lý Hoàng Gia (Củ Chi)	2026-09-16 13:40:31+07
218	23	-1.00	export	manual	\N	Đơn DH0034 — Cửa hàng Minh Châu (Bình Tân)	2026-09-16 14:45:08+07
219	11	-3.00	export	manual	\N	Đơn DH0034 — Cửa hàng Minh Châu (Bình Tân)	2026-09-16 14:48:08+07
220	75	-2.00	export	manual	\N	Đơn DH0034 — Cửa hàng Minh Châu (Bình Tân)	2026-09-16 14:52:08+07
221	59	-3.00	export	manual	\N	Đơn DH0035 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-16 16:09:21+07
222	16	-5.00	export	manual	\N	Đơn DH0035 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-16 16:14:21+07
223	27	-2.00	export	manual	\N	Đơn DH0035 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-16 16:18:21+07
224	6	-4.00	export	camera_session	35	Xuất qua camera, phiên #35	2026-09-16 16:20:35+07
225	52	-3.00	export	manual	\N	Đơn DH0036 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-16 16:23:35+07
226	59	-3.00	export	manual	\N	Đơn DH0036 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-16 16:25:35+07
227	2	-5.00	export	camera_session	36	Xuất qua camera, phiên #36	2026-09-16 16:29:35+07
228	36	-7.00	export	camera_session	37	Xuất qua camera, phiên #37	2026-09-16 16:32:35+07
229	6	-2.00	export	manual	\N	Đơn DH0037 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-17 08:40:55+07
230	45	-3.00	export	manual	\N	Đơn DH0037 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-17 08:42:55+07
231	22	-1.00	export	manual	\N	Đơn DH0037 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-17 08:45:55+07
232	2	-3.00	export	manual	\N	Đơn DH0037 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-17 08:47:55+07
233	30	-1.00	export	manual	\N	Đơn DH0037 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-17 08:49:55+07
234	7	-3.00	export	manual	\N	Đơn DH0037 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-17 08:52:55+07
235	95	20.00	import	receipt_line	15	\N	2026-09-17 08:58:00+07
236	2	-2.00	export	manual	\N	Đơn DH0038 — Tạp hóa Bà Tư (Q.8)	2026-09-17 09:06:17+07
237	13	-3.00	export	manual	\N	Đơn DH0038 — Tạp hóa Bà Tư (Q.8)	2026-09-17 09:08:17+07
238	12	-1.00	export	manual	\N	Đơn DH0038 — Tạp hóa Bà Tư (Q.8)	2026-09-17 09:08:17+07
239	16	-8.00	export	camera_session	39	Xuất qua camera, phiên #39	2026-09-17 09:11:17+07
240	35	-5.00	export	manual	\N	Đơn DH0038 — Tạp hóa Bà Tư (Q.8)	2026-09-17 09:13:17+07
241	96	25.00	import	receipt_line	16	\N	2026-09-17 09:15:49+07
242	70	-2.00	export	manual	\N	Đơn DH0039 — Cửa hàng Minh Châu (Bình Tân)	2026-09-17 09:20:46+07
243	16	-3.00	export	manual	\N	Đơn DH0039 — Cửa hàng Minh Châu (Bình Tân)	2026-09-17 09:26:46+07
244	17	-1.00	export	manual	\N	Đơn DH0039 — Cửa hàng Minh Châu (Bình Tân)	2026-09-17 09:26:46+07
245	5	-2.00	export	manual	\N	Đơn DH0039 — Cửa hàng Minh Châu (Bình Tân)	2026-09-17 09:29:46+07
246	97	20.00	import	receipt_line	17	\N	2026-09-17 09:32:28+07
247	10	-6.00	export	camera_session	43	Xuất qua camera, phiên #43	2026-09-17 09:33:46+07
248	87	-5.00	export	camera_session	44	Xuất qua camera, phiên #44	2026-09-17 09:42:33+07
249	66	-1.00	export	manual	\N	Đơn DH0040 — Siêu thị mini Gia Hân (Q.12)	2026-09-17 09:46:33+07
250	65	-2.00	export	manual	\N	Đơn DH0040 — Siêu thị mini Gia Hân (Q.12)	2026-09-17 09:46:33+07
251	11	-4.00	export	camera_session	45	Xuất qua camera, phiên #45	2026-09-17 09:50:33+07
252	58	-1.00	export	manual	\N	Đơn DH0041 — Quán cơm Ba Miền (Gò Vấp)	2026-09-17 09:55:14+07
253	56	-2.00	export	manual	\N	Đơn DH0041 — Quán cơm Ba Miền (Gò Vấp)	2026-09-17 09:58:14+07
254	42	-6.00	export	camera_session	46	Xuất qua camera, phiên #46	2026-09-17 10:40:17+07
255	75	-2.00	export	manual	\N	Đơn DH0042 — Đại lý Phát Lộc (Hóc Môn)	2026-09-17 10:45:17+07
256	55	-2.00	export	manual	\N	Đơn DH0042 — Đại lý Phát Lộc (Hóc Môn)	2026-09-17 10:47:17+07
257	68	-1.00	export	manual	\N	Đơn DH0043 — Quán cà phê Góc Phố (Q.1)	2026-09-17 10:48:26+07
258	30	-4.00	export	manual	\N	Đơn DH0043 — Quán cà phê Góc Phố (Q.1)	2026-09-17 10:51:26+07
259	3	-5.00	export	camera_session	47	Xuất qua camera, phiên #47	2026-09-17 11:26:51+07
260	42	-3.00	export	manual	\N	Đơn DH0044 — Cửa hàng 24h Bình An (Q.3)	2026-09-17 11:28:51+07
261	7	-4.00	export	camera_session	48	Xuất qua camera, phiên #48	2026-09-17 11:30:51+07
262	17	-4.00	export	manual	\N	Đơn DH0045 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-17 14:07:19+07
263	75	-1.00	export	manual	\N	Đơn DH0045 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-17 14:09:19+07
264	72	-2.00	export	manual	\N	Đơn DH0046 — Cửa hàng Minh Châu (Bình Tân)	2026-09-17 14:16:56+07
265	78	-3.00	export	manual	\N	Đơn DH0047 — Quán cơm Ba Miền (Gò Vấp)	2026-09-17 14:19:05+07
266	60	-1.00	export	manual	\N	Đơn DH0046 — Cửa hàng Minh Châu (Bình Tân)	2026-09-17 14:20:56+07
267	10	-3.00	export	manual	\N	Đơn DH0047 — Quán cơm Ba Miền (Gò Vấp)	2026-09-17 14:21:05+07
268	6	-2.00	export	manual	\N	Đơn DH0046 — Cửa hàng Minh Châu (Bình Tân)	2026-09-17 14:24:56+07
269	52	-2.00	export	manual	\N	Đơn DH0046 — Cửa hàng Minh Châu (Bình Tân)	2026-09-17 14:26:56+07
270	80	-2.00	export	manual	\N	Đơn DH0048 — Đại lý Phát Lộc (Hóc Môn)	2026-09-17 14:28:51+07
271	31	-7.00	export	manual	\N	Đơn DH0048 — Đại lý Phát Lộc (Hóc Môn)	2026-09-17 14:31:51+07
272	52	-1.00	export	manual	\N	Đơn DH0048 — Đại lý Phát Lộc (Hóc Môn)	2026-09-17 14:36:51+07
273	64	-2.00	export	manual	\N	Đơn DH0048 — Đại lý Phát Lộc (Hóc Môn)	2026-09-17 14:42:51+07
274	29	-3.00	export	manual	\N	Đơn DH0048 — Đại lý Phát Lộc (Hóc Môn)	2026-09-17 14:46:51+07
275	42	-2.00	export	manual	\N	Đơn DH0049 — Nhà hàng Hương Quê (Q.10)	2026-09-17 14:53:29+07
276	25	-2.00	export	manual	\N	Đơn DH0049 — Nhà hàng Hương Quê (Q.10)	2026-09-17 14:55:29+07
277	54	-1.00	export	manual	\N	Đơn DH0049 — Nhà hàng Hương Quê (Q.10)	2026-09-17 15:00:29+07
278	21	-3.00	export	manual	\N	Đơn DH0049 — Nhà hàng Hương Quê (Q.10)	2026-09-17 15:05:29+07
279	59	-1.00	export	manual	\N	Đơn DH0049 — Nhà hàng Hương Quê (Q.10)	2026-09-17 15:10:29+07
280	98	25.00	import	receipt_line	18	\N	2026-09-18 08:40:09+07
281	99	50.00	import	receipt_line	19	\N	2026-09-18 08:47:05+07
282	100	40.00	import	receipt_line	20	\N	2026-09-18 08:51:43+07
283	101	50.00	import	receipt_line	21	\N	2026-09-18 09:01:06+07
284	102	12.00	import	receipt_line	22	\N	2026-09-18 09:07:39+07
285	67	-2.00	export	manual	\N	Đơn DH0050 — Quán cơm Ba Miền (Gò Vấp)	2026-09-18 09:15:11+07
286	38	-2.00	export	manual	\N	Đơn DH0051 — Siêu thị mini Gia Hân (Q.12)	2026-09-18 09:17:25+07
287	2	-3.00	export	manual	\N	Đơn DH0050 — Quán cơm Ba Miền (Gò Vấp)	2026-09-18 09:20:11+07
288	35	-4.00	export	camera_session	54	Xuất qua camera, phiên #54	2026-09-18 09:23:25+07
289	7	-5.00	export	camera_session	55	Xuất qua camera, phiên #55	2026-09-18 09:25:11+07
290	8	-8.00	export	camera_session	55	Xuất qua camera, phiên #55	2026-09-18 09:25:11+07
291	48	-4.00	export	manual	\N	Đơn DH0051 — Siêu thị mini Gia Hân (Q.12)	2026-09-18 09:27:25+07
292	72	-2.00	export	manual	\N	Đơn DH0050 — Quán cơm Ba Miền (Gò Vấp)	2026-09-18 09:29:11+07
293	92	-1.00	export	manual	\N	Đơn DH0050 — Quán cơm Ba Miền (Gò Vấp)	2026-09-18 09:29:11+07
294	34	-2.00	export	manual	\N	Đơn DH0050 — Quán cơm Ba Miền (Gò Vấp)	2026-09-18 09:34:11+07
295	8	-13.00	export	manual	\N	Đơn DH0052 — Quán cơm Ba Miền (Gò Vấp)	2026-09-18 09:47:15+07
296	42	-2.00	export	manual	\N	Đơn DH0052 — Quán cơm Ba Miền (Gò Vấp)	2026-09-18 09:53:15+07
297	77	-3.00	export	manual	\N	Đơn DH0052 — Quán cơm Ba Miền (Gò Vấp)	2026-09-18 09:55:15+07
298	40	-3.00	export	camera_session	56	Xuất qua camera, phiên #56	2026-09-18 10:00:06+07
299	39	-1.00	export	camera_session	56	Xuất qua camera, phiên #56	2026-09-18 10:00:06+07
300	36	-10.00	export	camera_session	57	Xuất qua camera, phiên #57	2026-09-18 10:02:06+07
301	38	-2.00	export	manual	\N	Đơn DH0053 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-18 10:08:06+07
302	19	-3.00	export	manual	\N	Đơn DH0054 — Siêu thị mini Gia Hân (Q.12)	2026-09-18 10:50:38+07
303	62	-3.00	export	manual	\N	Đơn DH0054 — Siêu thị mini Gia Hân (Q.12)	2026-09-18 10:52:38+07
304	29	-1.00	export	manual	\N	Đơn DH0054 — Siêu thị mini Gia Hân (Q.12)	2026-09-18 10:58:38+07
305	46	-5.00	export	manual	\N	Đơn DH0055 — Cửa hàng Minh Châu (Bình Tân)	2026-09-18 11:34:58+07
306	77	-3.00	export	manual	\N	Đơn DH0055 — Cửa hàng Minh Châu (Bình Tân)	2026-09-18 11:38:58+07
307	27	-1.00	export	manual	\N	Đơn DH0056 — Đại lý Hoàng Gia (Củ Chi)	2026-09-18 14:22:52+07
308	54	-4.00	export	manual	\N	Đơn DH0056 — Đại lý Hoàng Gia (Củ Chi)	2026-09-18 14:24:52+07
309	50	-3.00	export	manual	\N	Đơn DH0056 — Đại lý Hoàng Gia (Củ Chi)	2026-09-18 14:26:52+07
310	52	-1.00	export	manual	\N	Đơn DH0056 — Đại lý Hoàng Gia (Củ Chi)	2026-09-18 14:28:52+07
311	59	-1.00	export	manual	\N	Đơn DH0056 — Đại lý Hoàng Gia (Củ Chi)	2026-09-18 14:31:52+07
312	5	-1.00	export	manual	\N	Đơn DH0056 — Đại lý Hoàng Gia (Củ Chi)	2026-09-18 14:34:52+07
313	67	-2.00	export	manual	\N	Đơn DH0057 — Cửa hàng 24h Bình An (Q.3)	2026-09-18 16:20:52+07
314	8	-3.00	export	manual	\N	Đơn DH0057 — Cửa hàng 24h Bình An (Q.3)	2026-09-18 16:24:52+07
315	42	-2.00	export	manual	\N	Đơn DH0057 — Cửa hàng 24h Bình An (Q.3)	2026-09-18 16:26:52+07
316	97	-1.00	export	manual	\N	Đơn DH0057 — Cửa hàng 24h Bình An (Q.3)	2026-09-18 16:26:52+07
317	70	-2.00	export	manual	\N	Đơn DH0057 — Cửa hàng 24h Bình An (Q.3)	2026-09-18 16:32:52+07
318	103	25.00	import	receipt_line	23	\N	2026-09-19 08:38:09+07
319	58	-2.00	export	manual	\N	Đơn DH0058 — Siêu thị mini Gia Hân (Q.12)	2026-09-19 08:45:23+07
320	92	-3.00	export	manual	\N	Đơn DH0058 — Siêu thị mini Gia Hân (Q.12)	2026-09-19 08:49:23+07
321	27	-1.00	export	manual	\N	Đơn DH0058 — Siêu thị mini Gia Hân (Q.12)	2026-09-19 08:51:23+07
322	104	15.00	import	receipt_line	25	\N	2026-09-19 08:51:33+07
323	35	-2.00	export	manual	\N	Đơn DH0058 — Siêu thị mini Gia Hân (Q.12)	2026-09-19 08:53:23+07
324	105	14.00	import	receipt_line	24	\N	2026-09-19 08:53:43+07
325	106	8.00	import	receipt_line	26	\N	2026-09-19 08:56:29+07
326	5	-2.00	export	manual	\N	Đơn DH0059 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-19 09:23:26+07
327	38	-3.00	export	manual	\N	Đơn DH0059 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-19 09:29:26+07
328	97	-3.00	export	manual	\N	Đơn DH0059 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-19 09:31:26+07
329	87	-5.00	export	camera_session	63	Xuất qua camera, phiên #63	2026-09-19 09:37:26+07
330	2	-3.00	export	manual	\N	Đơn DH0060 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-19 09:42:26+07
331	29	-2.00	export	manual	\N	Đơn DH0060 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-19 09:47:26+07
332	21	-3.00	export	manual	\N	Đơn DH0061 — Cửa hàng Minh Châu (Bình Tân)	2026-09-19 15:27:34+07
333	91	-1.00	export	manual	\N	Đơn DH0061 — Cửa hàng Minh Châu (Bình Tân)	2026-09-19 15:30:34+07
334	17	-4.00	export	camera_session	64	Xuất qua camera, phiên #64	2026-09-19 15:33:34+07
335	25	-4.00	export	manual	\N	Đơn DH0062 — Cửa hàng Minh Châu (Bình Tân)	2026-09-21 08:53:46+07
336	43	-7.00	export	manual	\N	Đơn DH0062 — Cửa hàng Minh Châu (Bình Tân)	2026-09-21 08:55:46+07
337	43	-3.00	export	manual	\N	Đơn DH0063 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-21 08:55:49+07
338	61	-2.00	export	manual	\N	Đơn DH0063 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-21 08:59:49+07
339	31	-3.00	export	manual	\N	Đơn DH0062 — Cửa hàng Minh Châu (Bình Tân)	2026-09-21 09:00:46+07
340	90	-3.00	export	manual	\N	Đơn DH0064 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-21 09:00:48+07
341	27	-2.00	export	manual	\N	Đơn DH0063 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-21 09:01:49+07
342	36	-2.00	export	manual	\N	Đơn DH0064 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-21 09:03:48+07
343	67	-2.00	export	manual	\N	Đơn DH0062 — Cửa hàng Minh Châu (Bình Tân)	2026-09-21 09:05:46+07
344	14	-4.00	export	manual	\N	Đơn DH0064 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-21 09:07:48+07
345	12	-3.00	export	manual	\N	Đơn DH0064 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-21 09:10:48+07
346	37	-9.00	export	manual	\N	Đơn DH0062 — Cửa hàng Minh Châu (Bình Tân)	2026-09-21 09:11:46+07
347	107	10.00	import	receipt_line	27	\N	2026-09-21 09:12:27+07
348	10	-2.00	export	manual	\N	Đơn DH0065 — Tạp hóa Bà Tư (Q.8)	2026-09-21 09:12:46+07
349	65	-1.00	export	manual	\N	Đơn DH0064 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-21 09:14:48+07
350	50	-3.00	export	manual	\N	Đơn DH0065 — Tạp hóa Bà Tư (Q.8)	2026-09-21 09:16:46+07
351	108	25.00	import	receipt_line	28	\N	2026-09-21 09:17:11+07
352	11	-2.00	export	manual	\N	Đơn DH0065 — Tạp hóa Bà Tư (Q.8)	2026-09-21 09:20:46+07
353	109	30.00	import	receipt_line	29	\N	2026-09-21 09:24:42+07
354	35	-3.00	export	manual	\N	Đơn DH0065 — Tạp hóa Bà Tư (Q.8)	2026-09-21 09:24:46+07
355	37	-4.00	export	camera_session	68	Xuất qua camera, phiên #68	2026-09-21 09:29:07+07
356	11	-4.00	export	manual	\N	Đơn DH0066 — Tạp hóa Bà Tư (Q.8)	2026-09-21 09:33:07+07
357	71	-1.00	export	manual	\N	Đơn DH0066 — Tạp hóa Bà Tư (Q.8)	2026-09-21 09:39:07+07
358	97	-3.00	export	manual	\N	Đơn DH0066 — Tạp hóa Bà Tư (Q.8)	2026-09-21 09:44:07+07
359	59	-1.00	export	manual	\N	Đơn DH0067 — Cửa hàng 24h Bình An (Q.3)	2026-09-21 09:56:08+07
360	103	-1.00	export	manual	\N	Đơn DH0067 — Cửa hàng 24h Bình An (Q.3)	2026-09-21 09:56:08+07
361	14	-3.00	export	camera_session	70	Xuất qua camera, phiên #70	2026-09-21 10:02:08+07
362	84	-1.00	export	camera_session	70	Xuất qua camera, phiên #70	2026-09-21 10:02:08+07
363	34	-1.00	export	manual	\N	Đơn DH0068 — Nhà hàng Hương Quê (Q.10)	2026-09-21 10:16:31+07
364	45	-1.00	export	manual	\N	Đơn DH0068 — Nhà hàng Hương Quê (Q.10)	2026-09-21 10:18:31+07
365	110	22.00	import	receipt_line	30	\N	2026-09-21 10:18:36+07
366	2	-1.00	export	manual	\N	Đơn DH0068 — Nhà hàng Hương Quê (Q.10)	2026-09-21 10:21:31+07
367	1	-1.00	export	manual	\N	Đơn DH0068 — Nhà hàng Hương Quê (Q.10)	2026-09-21 10:21:31+07
368	17	-8.00	export	manual	\N	Đơn DH0068 — Nhà hàng Hương Quê (Q.10)	2026-09-21 10:25:31+07
369	3	-2.00	export	manual	\N	Đơn DH0068 — Nhà hàng Hương Quê (Q.10)	2026-09-21 10:27:31+07
370	55	-2.00	export	manual	\N	Đơn DH0068 — Nhà hàng Hương Quê (Q.10)	2026-09-21 10:29:31+07
371	58	-3.00	export	manual	\N	Đơn DH0069 — Quán cơm Ba Miền (Gò Vấp)	2026-09-21 10:53:50+07
372	78	-2.00	export	manual	\N	Đơn DH0069 — Quán cơm Ba Miền (Gò Vấp)	2026-09-21 10:58:50+07
373	37	-5.00	export	camera_session	71	Xuất qua camera, phiên #71	2026-09-21 11:03:50+07
374	3	-5.00	export	camera_session	72	Xuất qua camera, phiên #72	2026-09-21 11:08:50+07
375	56	-1.00	export	manual	\N	Đơn DH0070 — Tạp hóa Chị Ngọc (Q.6)	2026-09-21 14:22:04+07
376	87	-2.00	export	manual	\N	Đơn DH0070 — Tạp hóa Chị Ngọc (Q.6)	2026-09-21 14:28:04+07
377	55	-3.00	export	manual	\N	Đơn DH0070 — Tạp hóa Chị Ngọc (Q.6)	2026-09-21 14:32:04+07
378	54	-1.00	export	manual	\N	Đơn DH0071 — Nhà hàng Hương Quê (Q.10)	2026-09-21 14:50:25+07
379	17	-3.00	export	manual	\N	Đơn DH0071 — Nhà hàng Hương Quê (Q.10)	2026-09-21 14:53:25+07
380	84	-3.00	export	manual	\N	Đơn DH0071 — Nhà hàng Hương Quê (Q.10)	2026-09-21 14:56:25+07
381	39	-3.00	export	manual	\N	Đơn DH0072 — Cửa hàng Minh Châu (Bình Tân)	2026-09-21 16:14:31+07
382	64	-3.00	export	manual	\N	Đơn DH0072 — Cửa hàng Minh Châu (Bình Tân)	2026-09-21 16:17:31+07
383	111	70.00	import	receipt_line	31	\N	2026-09-22 09:09:06+07
384	91	-2.00	export	manual	\N	Đơn DH0073 — Tạp hóa Cô Lan (Q.7)	2026-09-22 09:20:36+07
385	112	12.00	import	receipt_line	33	\N	2026-09-22 09:23:38+07
386	78	-4.00	export	manual	\N	Đơn DH0073 — Tạp hóa Cô Lan (Q.7)	2026-09-22 09:26:36+07
387	113	15.00	import	receipt_line	32	\N	2026-09-22 09:27:06+07
388	64	-1.00	export	manual	\N	Đơn DH0073 — Tạp hóa Cô Lan (Q.7)	2026-09-22 09:28:36+07
389	58	-2.00	export	manual	\N	Đơn DH0073 — Tạp hóa Cô Lan (Q.7)	2026-09-22 09:31:36+07
390	103	-2.00	export	manual	\N	Đơn DH0074 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-22 09:49:57+07
391	46	-2.00	export	manual	\N	Đơn DH0074 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-22 09:53:57+07
392	8	-3.00	export	manual	\N	Đơn DH0075 — Sạp Chú Hai (chợ Bình Điền)	2026-09-22 09:55:26+07
393	65	-5.00	export	camera_session	77	Xuất qua camera, phiên #77	2026-09-22 09:56:57+07
394	58	-2.00	export	manual	\N	Đơn DH0076 — Quán cà phê Góc Phố (Q.1)	2026-09-22 09:59:12+07
395	96	-1.00	export	manual	\N	Đơn DH0077 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-22 09:59:24+07
396	69	-3.00	export	manual	\N	Đơn DH0075 — Sạp Chú Hai (chợ Bình Điền)	2026-09-22 10:00:26+07
397	92	-1.00	export	manual	\N	Đơn DH0076 — Quán cà phê Góc Phố (Q.1)	2026-09-22 10:01:12+07
398	62	-2.00	export	manual	\N	Đơn DH0077 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-22 10:02:24+07
399	29	-2.00	export	manual	\N	Đơn DH0076 — Quán cà phê Góc Phố (Q.1)	2026-09-22 10:03:12+07
400	3	-1.00	export	manual	\N	Đơn DH0077 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-22 10:04:24+07
401	24	-2.00	export	manual	\N	Đơn DH0076 — Quán cà phê Góc Phố (Q.1)	2026-09-22 10:05:12+07
402	63	-3.00	export	manual	\N	Đơn DH0075 — Sạp Chú Hai (chợ Bình Điền)	2026-09-22 10:08:26+07
403	43	-4.00	export	camera_session	78	Xuất qua camera, phiên #78	2026-09-22 10:10:12+07
404	3	-2.00	export	manual	\N	Đơn DH0076 — Quán cà phê Góc Phố (Q.1)	2026-09-22 10:13:12+07
405	95	-1.00	export	manual	\N	Đơn DH0076 — Quán cà phê Góc Phố (Q.1)	2026-09-22 10:13:12+07
406	22	-2.00	export	manual	\N	Đơn DH0075 — Sạp Chú Hai (chợ Bình Điền)	2026-09-22 10:14:26+07
407	8	-10.00	export	manual	\N	Đơn DH0078 — Cửa hàng Minh Châu (Bình Tân)	2026-09-22 10:46:39+07
408	80	-3.00	export	manual	\N	Đơn DH0079 — Siêu thị mini Gia Hân (Q.12)	2026-09-22 10:49:08+07
409	30	-1.00	export	manual	\N	Đơn DH0079 — Siêu thị mini Gia Hân (Q.12)	2026-09-22 10:52:08+07
410	88	-1.00	export	manual	\N	Đơn DH0079 — Siêu thị mini Gia Hân (Q.12)	2026-09-22 10:52:08+07
411	76	-4.00	export	manual	\N	Đơn DH0078 — Cửa hàng Minh Châu (Bình Tân)	2026-09-22 10:52:39+07
412	91	-1.00	export	manual	\N	Đơn DH0079 — Siêu thị mini Gia Hân (Q.12)	2026-09-22 10:55:08+07
413	5	-3.00	export	manual	\N	Đơn DH0078 — Cửa hàng Minh Châu (Bình Tân)	2026-09-22 10:58:39+07
414	91	-4.00	export	manual	\N	Đơn DH0078 — Cửa hàng Minh Châu (Bình Tân)	2026-09-22 11:06:39+07
415	10	-2.00	export	manual	\N	Đơn DH0078 — Cửa hàng Minh Châu (Bình Tân)	2026-09-22 11:10:39+07
416	9	-3.00	export	manual	\N	Đơn DH0078 — Cửa hàng Minh Châu (Bình Tân)	2026-09-22 11:10:39+07
417	78	-1.00	export	manual	\N	Đơn DH0080 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-22 11:22:39+07
418	79	-1.00	export	manual	\N	Đơn DH0080 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-22 11:22:39+07
419	12	-7.00	export	manual	\N	Đơn DH0080 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-22 11:26:39+07
420	12	-2.00	export	manual	\N	Đơn DH0081 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-22 13:50:42+07
421	1	-3.00	export	manual	\N	Đơn DH0081 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-22 13:54:42+07
422	62	-3.00	export	manual	\N	Đơn DH0081 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-22 14:00:42+07
423	76	-2.00	export	manual	\N	Đơn DH0081 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-22 14:02:42+07
424	9	-10.00	export	camera_session	79	Xuất qua camera, phiên #79	2026-09-22 14:04:47+07
425	99	-3.00	export	camera_session	79	Xuất qua camera, phiên #79	2026-09-22 14:04:47+07
426	53	-3.00	export	manual	\N	Đơn DH0082 — Đại lý Hoàng Gia (Củ Chi)	2026-09-22 14:09:47+07
427	68	-1.00	export	camera_session	80	Xuất qua camera, phiên #80	2026-09-22 14:38:11+07
428	89	-3.00	export	camera_session	80	Xuất qua camera, phiên #80	2026-09-22 14:38:11+07
429	67	-4.00	export	manual	\N	Đơn DH0083 — Cửa hàng 24h Bình An (Q.3)	2026-09-22 14:42:11+07
430	50	-2.00	export	manual	\N	Đơn DH0084 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-22 14:54:44+07
431	17	-5.00	export	camera_session	81	Xuất qua camera, phiên #81	2026-09-22 14:56:44+07
432	71	-2.00	export	manual	\N	Đơn DH0084 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-22 15:00:44+07
433	89	-2.00	export	manual	\N	Đơn DH0084 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-22 15:06:44+07
434	79	-2.00	export	manual	\N	Đơn DH0084 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-22 15:10:44+07
435	8	-1.00	export	camera_session	82	Xuất qua camera, phiên #82	2026-09-22 15:12:43+07
436	111	-4.00	export	camera_session	82	Xuất qua camera, phiên #82	2026-09-22 15:12:43+07
437	47	-2.00	export	manual	\N	Đơn DH0085 — Tạp hóa Cô Lan (Q.7)	2026-09-22 15:16:43+07
438	24	-2.00	export	manual	\N	Đơn DH0086 — Siêu thị mini Gia Hân (Q.12)	2026-09-22 16:02:18+07
439	56	-2.00	export	manual	\N	Đơn DH0087 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-22 16:04:03+07
440	38	-4.00	export	camera_session	83	Xuất qua camera, phiên #83	2026-09-22 16:06:18+07
441	96	-1.00	export	manual	\N	Đơn DH0087 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-22 16:07:03+07
442	37	-5.00	export	camera_session	84	Xuất qua camera, phiên #84	2026-09-22 16:08:18+07
443	27	-3.00	export	manual	\N	Đơn DH0087 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-22 16:13:03+07
444	99	-13.00	export	manual	\N	Đơn DH0088 — Tạp hóa Chị Ngọc (Q.6)	2026-09-22 16:13:08+07
445	17	-2.00	export	manual	\N	Đơn DH0087 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-22 16:16:03+07
446	49	-2.00	export	manual	\N	Đơn DH0087 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-22 16:18:03+07
447	84	-4.00	export	camera_session	85	Xuất qua camera, phiên #85	2026-09-22 16:18:08+07
448	22	-2.00	export	manual	\N	Đơn DH0088 — Tạp hóa Chị Ngọc (Q.6)	2026-09-22 16:24:08+07
449	58	-4.00	export	camera_session	86	Xuất qua camera, phiên #86	2026-09-22 16:27:08+07
450	61	-2.00	export	manual	\N	Đơn DH0088 — Tạp hóa Chị Ngọc (Q.6)	2026-09-22 16:29:08+07
451	114	14.00	import	receipt_line	34	\N	2026-09-23 08:04:55+07
452	115	22.00	import	receipt_line	35	\N	2026-09-23 08:14:05+07
453	116	20.00	import	receipt_line	36	\N	2026-09-23 08:23:16+07
454	117	20.00	import	receipt_line	37	\N	2026-09-23 08:28:34+07
455	118	16.00	import	receipt_line	38	\N	2026-09-23 08:37:17+07
456	119	10.00	import	receipt_line	39	\N	2026-09-23 08:45:42+07
457	46	-1.00	export	manual	\N	Đơn DH0089 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-23 08:49:50+07
458	120	16.00	import	receipt_line	40	\N	2026-09-23 08:50:27+07
459	65	-2.00	export	manual	\N	Đơn DH0089 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-23 08:52:50+07
460	121	12.00	import	receipt_line	41	\N	2026-09-23 08:54:14+07
461	122	25.00	import	receipt_line	42	\N	2026-09-23 08:58:19+07
462	25	-1.00	export	manual	\N	Đơn DH0089 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-23 08:58:50+07
463	26	-2.00	export	manual	\N	Đơn DH0089 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-23 09:03:50+07
464	123	8.00	import	receipt_line	45	\N	2026-09-23 09:18:53+07
465	58	-2.00	export	manual	\N	Đơn DH0090 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-23 09:38:27+07
466	97	-3.00	export	manual	\N	Đơn DH0091 — Đại lý Tân Thành (Long An)	2026-09-23 09:40:15+07
467	24	-1.00	export	manual	\N	Đơn DH0090 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-23 09:41:27+07
468	12	-6.00	export	manual	\N	Đơn DH0091 — Đại lý Tân Thành (Long An)	2026-09-23 09:46:15+07
469	61	-2.00	export	manual	\N	Đơn DH0090 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-23 09:47:27+07
470	65	-2.00	export	manual	\N	Đơn DH0091 — Đại lý Tân Thành (Long An)	2026-09-23 09:50:15+07
471	124	6.00	import	receipt_line	44	\N	2026-09-23 09:55:36+07
472	125	13.00	import	receipt_line	43	\N	2026-09-23 10:05:25+07
473	95	-2.00	export	manual	\N	Đơn DH0092 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-23 13:48:13+07
474	25	-1.00	export	manual	\N	Đơn DH0092 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-23 13:54:13+07
475	99	-5.00	export	camera_session	99	Xuất qua camera, phiên #99	2026-09-23 13:56:13+07
476	57	-5.00	export	camera_session	100	Xuất qua camera, phiên #100	2026-09-23 14:00:13+07
477	55	-1.00	export	manual	\N	Đơn DH0093 — Đại lý Hoàng Gia (Củ Chi)	2026-09-23 14:28:42+07
478	22	-1.00	export	manual	\N	Đơn DH0093 — Đại lý Hoàng Gia (Củ Chi)	2026-09-23 14:32:42+07
479	19	-4.00	export	camera_session	101	Xuất qua camera, phiên #101	2026-09-23 14:34:42+07
480	95	-3.00	export	manual	\N	Đơn DH0094 — Nhà hàng Hương Quê (Q.10)	2026-09-23 15:23:03+07
481	34	-1.00	export	manual	\N	Đơn DH0094 — Nhà hàng Hương Quê (Q.10)	2026-09-23 15:25:03+07
482	37	-6.00	export	manual	\N	Đơn DH0095 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-23 15:37:32+07
483	54	-1.00	export	manual	\N	Đơn DH0095 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-23 15:42:32+07
484	46	-4.00	export	camera_session	102	Xuất qua camera, phiên #102	2026-09-23 15:48:32+07
485	21	-2.00	export	manual	\N	Đơn DH0095 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-23 15:50:32+07
486	114	-2.00	export	manual	\N	Đơn DH0095 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-23 15:52:32+07
487	63	-2.00	export	manual	\N	Đơn DH0096 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-23 16:26:27+07
488	92	-1.00	export	manual	\N	Đơn DH0096 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-23 16:31:27+07
489	79	-2.00	export	manual	\N	Đơn DH0096 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-23 16:33:27+07
490	24	-2.00	export	manual	\N	Đơn DH0096 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-23 16:37:27+07
491	54	-5.00	export	camera_session	103	Xuất qua camera, phiên #103	2026-09-23 16:40:27+07
492	6	-5.00	export	camera_session	104	Xuất qua camera, phiên #104	2026-09-24 08:36:41+07
493	65	-2.00	export	camera_session	105	Xuất qua camera, phiên #105	2026-09-24 08:40:41+07
494	86	-3.00	export	camera_session	105	Xuất qua camera, phiên #105	2026-09-24 08:40:41+07
495	60	-2.00	export	manual	\N	Đơn DH0097 — Siêu thị mini Gia Hân (Q.12)	2026-09-24 08:45:41+07
496	85	-1.00	export	manual	\N	Đơn DH0097 — Siêu thị mini Gia Hân (Q.12)	2026-09-24 08:45:41+07
497	1	-2.00	export	manual	\N	Đơn DH0098 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-24 09:00:54+07
498	25	-2.00	export	manual	\N	Đơn DH0098 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-24 09:03:54+07
499	12	-8.00	export	camera_session	106	Xuất qua camera, phiên #106	2026-09-24 09:13:42+07
500	62	-2.00	export	manual	\N	Đơn DH0099 — Căn tin trường THPT (Q.9)	2026-09-24 09:18:42+07
501	97	-3.00	export	manual	\N	Đơn DH0100 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-24 09:21:34+07
502	37	-3.00	export	manual	\N	Đơn DH0099 — Căn tin trường THPT (Q.9)	2026-09-24 09:22:42+07
503	37	-9.00	export	camera_session	107	Xuất qua camera, phiên #107	2026-09-24 09:25:34+07
504	86	-3.00	export	manual	\N	Đơn DH0100 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-24 09:30:34+07
505	84	-9.00	export	manual	\N	Đơn DH0100 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-24 09:33:34+07
506	21	-3.00	export	manual	\N	Đơn DH0101 — Nhà hàng Hương Quê (Q.10)	2026-09-24 09:38:54+07
507	19	-3.00	export	manual	\N	Đơn DH0101 — Nhà hàng Hương Quê (Q.10)	2026-09-24 09:46:54+07
508	126	30.00	import	receipt_line	46	\N	2026-09-24 09:50:43+07
509	127	16.00	import	receipt_line	47	\N	2026-09-24 10:02:07+07
510	128	80.00	import	receipt_line	48	\N	2026-09-24 10:05:59+07
511	129	30.00	import	receipt_line	49	\N	2026-09-24 10:13:39+07
512	130	35.00	import	receipt_line	53	\N	2026-09-24 10:13:41+07
513	131	20.00	import	receipt_line	54	\N	2026-09-24 10:19:57+07
514	132	10.00	import	receipt_line	50	\N	2026-09-24 10:26:35+07
515	133	20.00	import	receipt_line	51	\N	2026-09-24 10:30:32+07
516	134	10.00	import	receipt_line	52	\N	2026-09-24 10:37:55+07
517	57	-1.00	export	manual	\N	Đơn DH0102 — Nhà hàng Hương Quê (Q.10)	2026-09-24 10:47:53+07
518	103	-1.00	export	manual	\N	Đơn DH0103 — Siêu thị mini Gia Hân (Q.12)	2026-09-24 10:51:36+07
519	103	-2.00	export	manual	\N	Đơn DH0102 — Nhà hàng Hương Quê (Q.10)	2026-09-24 10:52:53+07
520	111	-4.00	export	manual	\N	Đơn DH0103 — Siêu thị mini Gia Hân (Q.12)	2026-09-24 10:53:36+07
521	54	-2.00	export	manual	\N	Đơn DH0102 — Nhà hàng Hương Quê (Q.10)	2026-09-24 10:55:53+07
522	86	-3.00	export	manual	\N	Đơn DH0103 — Siêu thị mini Gia Hân (Q.12)	2026-09-24 10:56:36+07
523	111	-4.00	export	manual	\N	Đơn DH0102 — Nhà hàng Hương Quê (Q.10)	2026-09-24 10:59:53+07
524	6	-4.00	export	manual	\N	Đơn DH0102 — Nhà hàng Hương Quê (Q.10)	2026-09-24 11:04:53+07
525	61	-1.00	export	manual	\N	Đơn DH0104 — Nhà hàng Hương Quê (Q.10)	2026-09-24 11:19:37+07
526	103	-1.00	export	manual	\N	Đơn DH0105 — Siêu thị mini Gia Hân (Q.12)	2026-09-24 11:20:44+07
527	46	-1.00	export	manual	\N	Đơn DH0105 — Siêu thị mini Gia Hân (Q.12)	2026-09-24 11:22:44+07
528	127	-2.00	export	manual	\N	Đơn DH0105 — Siêu thị mini Gia Hân (Q.12)	2026-09-24 11:22:44+07
529	86	-4.00	export	camera_session	119	Xuất qua camera, phiên #119	2026-09-24 11:24:37+07
530	37	-5.00	export	camera_session	120	Xuất qua camera, phiên #120	2026-09-24 11:30:37+07
531	56	-2.00	export	manual	\N	Đơn DH0106 — Quán cơm Ba Miền (Gò Vấp)	2026-09-24 11:33:39+07
532	32	-4.00	export	manual	\N	Đơn DH0104 — Nhà hàng Hương Quê (Q.10)	2026-09-24 11:35:37+07
533	57	-1.00	export	manual	\N	Đơn DH0106 — Quán cơm Ba Miền (Gò Vấp)	2026-09-24 11:38:39+07
534	71	-3.00	export	manual	\N	Đơn DH0104 — Nhà hàng Hương Quê (Q.10)	2026-09-24 11:39:37+07
535	21	-4.00	export	camera_session	121	Xuất qua camera, phiên #121	2026-09-24 11:43:39+07
536	20	-2.00	export	camera_session	121	Xuất qua camera, phiên #121	2026-09-24 11:43:39+07
537	71	-4.00	export	manual	\N	Đơn DH0106 — Quán cơm Ba Miền (Gò Vấp)	2026-09-24 11:48:39+07
538	80	-3.00	export	manual	\N	Đơn DH0107 — Nhà hàng Hương Quê (Q.10)	2026-09-24 13:51:36+07
539	6	-1.00	export	manual	\N	Đơn DH0107 — Nhà hàng Hương Quê (Q.10)	2026-09-24 13:57:36+07
540	110	-1.00	export	manual	\N	Đơn DH0107 — Nhà hàng Hương Quê (Q.10)	2026-09-24 13:57:36+07
541	103	-4.00	export	manual	\N	Đơn DH0107 — Nhà hàng Hương Quê (Q.10)	2026-09-24 14:00:36+07
542	84	-6.00	export	camera_session	122	Xuất qua camera, phiên #122	2026-09-24 14:14:46+07
543	24	-3.00	export	manual	\N	Đơn DH0108 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-24 14:16:46+07
544	97	-4.00	export	manual	\N	Đơn DH0108 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-24 14:21:46+07
545	67	-2.00	export	manual	\N	Đơn DH0109 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-24 15:26:33+07
546	79	-2.00	export	manual	\N	Đơn DH0109 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-24 15:29:33+07
547	105	-3.00	export	manual	\N	Đơn DH0109 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-24 15:35:33+07
548	82	-1.00	export	manual	\N	Đơn DH0110 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-24 15:36:25+07
549	90	-3.00	export	manual	\N	Đơn DH0109 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-24 15:39:33+07
550	64	-2.00	export	manual	\N	Đơn DH0110 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-24 15:40:25+07
551	106	-1.00	export	manual	\N	Đơn DH0110 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-24 15:40:25+07
552	97	-3.00	export	manual	\N	Đơn DH0109 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-24 15:44:33+07
553	126	-4.00	export	manual	\N	Đơn DH0111 — Quán cà phê Góc Phố (Q.1)	2026-09-24 16:21:31+07
554	12	-2.00	export	manual	\N	Đơn DH0111 — Quán cà phê Góc Phố (Q.1)	2026-09-24 16:27:31+07
555	47	-4.00	export	manual	\N	Đơn DH0111 — Quán cà phê Góc Phố (Q.1)	2026-09-24 16:29:31+07
556	26	-1.00	export	manual	\N	Đơn DH0111 — Quán cà phê Góc Phố (Q.1)	2026-09-24 16:34:31+07
557	135	12.00	import	receipt_line	55	\N	2026-09-25 08:52:23+07
558	136	12.00	import	receipt_line	56	\N	2026-09-25 09:00:41+07
559	98	-4.00	export	camera_session	125	Xuất qua camera, phiên #125	2026-09-25 10:23:14+07
560	89	-3.00	export	manual	\N	Đơn DH0112 — Sạp Chú Hai (chợ Bình Điền)	2026-09-25 10:27:14+07
561	5	-2.00	export	manual	\N	Đơn DH0112 — Sạp Chú Hai (chợ Bình Điền)	2026-09-25 10:32:14+07
562	1	-8.00	export	camera_session	126	Xuất qua camera, phiên #126	2026-09-25 10:36:14+07
563	137	35.00	import	receipt_line	57	\N	2026-09-25 10:37:40+07
564	138	30.00	import	receipt_line	58	\N	2026-09-25 10:46:43+07
565	111	-3.00	export	manual	\N	Đơn DH0113 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-25 11:07:07+07
566	28	-1.00	export	manual	\N	Đơn DH0113 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-25 11:12:07+07
567	39	-2.00	export	manual	\N	Đơn DH0113 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-25 11:15:07+07
568	55	-2.00	export	manual	\N	Đơn DH0114 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-25 13:50:27+07
569	103	-1.00	export	manual	\N	Đơn DH0114 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-25 13:53:27+07
570	127	-1.00	export	manual	\N	Đơn DH0115 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-25 14:25:16+07
571	1	-3.00	export	manual	\N	Đơn DH0115 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-25 14:28:16+07
572	126	-3.00	export	manual	\N	Đơn DH0115 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-25 14:32:16+07
573	53	-2.00	export	manual	\N	Đơn DH0115 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-25 14:35:16+07
574	84	-3.00	export	manual	\N	Đơn DH0116 — Căn tin trường THPT (Q.9)	2026-09-25 15:29:32+07
575	39	-1.00	export	manual	\N	Đơn DH0116 — Căn tin trường THPT (Q.9)	2026-09-25 15:33:32+07
576	28	-5.00	export	manual	\N	Đơn DH0116 — Căn tin trường THPT (Q.9)	2026-09-25 15:37:32+07
577	95	-2.00	export	manual	\N	Đơn DH0116 — Căn tin trường THPT (Q.9)	2026-09-25 15:42:32+07
578	110	-3.00	export	manual	\N	Đơn DH0117 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-25 16:35:35+07
579	82	-1.00	export	manual	\N	Đơn DH0117 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-25 16:41:35+07
580	79	-2.00	export	manual	\N	Đơn DH0117 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-25 16:45:35+07
581	25	-2.00	export	manual	\N	Đơn DH0117 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-25 16:50:35+07
582	1	-3.00	export	manual	\N	Đơn DH0117 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-25 16:55:35+07
583	39	-2.00	export	manual	\N	Đơn DH0117 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-25 17:00:35+07
584	73	-1.00	export	manual	\N	Đơn DH0118 — Quán cơm Ba Miền (Gò Vấp)	2026-09-26 08:59:50+07
585	79	-4.00	export	camera_session	129	Xuất qua camera, phiên #129	2026-09-26 09:04:50+07
586	89	-2.00	export	manual	\N	Đơn DH0118 — Quán cơm Ba Miền (Gò Vấp)	2026-09-26 09:09:50+07
587	56	-3.00	export	manual	\N	Đơn DH0118 — Quán cơm Ba Miền (Gò Vấp)	2026-09-26 09:15:50+07
588	99	-8.00	export	manual	\N	Đơn DH0118 — Quán cơm Ba Miền (Gò Vấp)	2026-09-26 09:18:50+07
589	12	-4.00	export	camera_session	130	Xuất qua camera, phiên #130	2026-09-26 09:26:47+07
590	17	-2.00	export	manual	\N	Đơn DH0119 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-26 09:29:47+07
591	100	-3.00	export	manual	\N	Đơn DH0119 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-26 09:29:47+07
592	37	-6.00	export	manual	\N	Đơn DH0120 — Đại lý Hoàng Gia (Củ Chi)	2026-09-26 09:31:06+07
593	111	-10.00	export	manual	\N	Đơn DH0120 — Đại lý Hoàng Gia (Củ Chi)	2026-09-26 09:35:06+07
594	37	-4.00	export	camera_session	131	Xuất qua camera, phiên #131	2026-09-26 09:35:47+07
595	128	-5.00	export	camera_session	131	Xuất qua camera, phiên #131	2026-09-26 09:35:47+07
596	96	-2.00	export	manual	\N	Đơn DH0120 — Đại lý Hoàng Gia (Củ Chi)	2026-09-26 09:38:06+07
597	54	-2.00	export	camera_session	132	Xuất qua camera, phiên #132	2026-09-26 09:41:47+07
598	104	-2.00	export	camera_session	132	Xuất qua camera, phiên #132	2026-09-26 09:41:47+07
599	106	-3.00	export	manual	\N	Đơn DH0119 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-26 09:46:47+07
600	82	-1.00	export	manual	\N	Đơn DH0121 — Sạp Chú Hai (chợ Bình Điền)	2026-09-26 10:01:24+07
601	95	-2.00	export	manual	\N	Đơn DH0121 — Sạp Chú Hai (chợ Bình Điền)	2026-09-26 10:06:24+07
602	139	25.00	import	receipt_line	59	\N	2026-09-26 10:10:54+07
603	140	30.00	import	receipt_line	60	\N	2026-09-26 10:17:44+07
604	141	12.00	import	receipt_line	61	\N	2026-09-26 10:24:09+07
605	142	10.00	import	receipt_line	62	\N	2026-09-26 10:33:28+07
606	28	-1.00	export	manual	\N	Đơn DH0122 — Đại lý Hoàng Gia (Củ Chi)	2026-09-26 11:21:38+07
607	129	-3.00	export	manual	\N	Đơn DH0122 — Đại lý Hoàng Gia (Củ Chi)	2026-09-26 11:26:38+07
608	91	-2.00	export	manual	\N	Đơn DH0122 — Đại lý Hoàng Gia (Củ Chi)	2026-09-26 11:30:38+07
609	80	-1.00	export	manual	\N	Đơn DH0123 — Siêu thị mini Gia Hân (Q.12)	2026-09-26 15:57:43+07
610	100	-2.00	export	manual	\N	Đơn DH0123 — Siêu thị mini Gia Hân (Q.12)	2026-09-26 16:03:43+07
611	48	-2.00	export	manual	\N	Đơn DH0123 — Siêu thị mini Gia Hân (Q.12)	2026-09-26 16:07:43+07
612	127	-3.00	export	manual	\N	Đơn DH0123 — Siêu thị mini Gia Hân (Q.12)	2026-09-26 16:10:43+07
613	142	-3.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-09-26 17:06:16+07
614	123	-2.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-09-26 17:06:16+07
615	126	-1.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-09-26 17:06:16+07
616	55	-2.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-09-26 17:06:16+07
617	128	-1.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-09-26 17:06:16+07
618	93	-2.00	export	manual	\N	Đơn DH0124 — Sạp Chú Hai (chợ Bình Điền)	2026-09-28 08:31:43+07
619	126	-2.00	export	manual	\N	Đơn DH0125 — Tạp hóa Chị Ngọc (Q.6)	2026-09-28 08:31:47+07
620	99	-3.00	export	manual	\N	Đơn DH0124 — Sạp Chú Hai (chợ Bình Điền)	2026-09-28 08:35:43+07
621	93	-2.00	export	manual	\N	Đơn DH0125 — Tạp hóa Chị Ngọc (Q.6)	2026-09-28 08:36:47+07
622	1	-3.00	export	camera_session	138	Xuất qua camera, phiên #138	2026-09-28 08:38:43+07
623	130	-4.00	export	camera_session	138	Xuất qua camera, phiên #138	2026-09-28 08:38:43+07
624	38	-1.00	export	manual	\N	Đơn DH0125 — Tạp hóa Chị Ngọc (Q.6)	2026-09-28 08:40:47+07
625	39	-5.00	export	manual	\N	Đơn DH0124 — Sạp Chú Hai (chợ Bình Điền)	2026-09-28 08:41:43+07
626	39	-4.00	export	camera_session	139	Xuất qua camera, phiên #139	2026-09-28 08:44:47+07
627	143	12.00	import	receipt_line	63	\N	2026-09-28 09:14:52+07
628	98	-6.00	export	camera_session	141	Xuất qua camera, phiên #141	2026-09-28 09:35:24+07
629	127	-2.00	export	manual	\N	Đơn DH0126 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-28 09:37:24+07
630	130	-3.00	export	manual	\N	Đơn DH0126 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-28 09:40:24+07
631	93	-2.00	export	manual	\N	Đơn DH0126 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-28 09:42:24+07
632	115	-1.00	export	manual	\N	Đơn DH0126 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-09-28 09:47:24+07
633	103	-2.00	export	manual	\N	Đơn DH0127 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-28 09:49:17+07
634	57	-2.00	export	camera_session	142	Xuất qua camera, phiên #142	2026-09-28 09:52:24+07
635	139	-6.00	export	camera_session	142	Xuất qua camera, phiên #142	2026-09-28 09:52:24+07
636	90	-2.00	export	manual	\N	Đơn DH0127 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-28 09:54:17+07
637	19	-4.00	export	manual	\N	Đơn DH0127 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-28 10:00:17+07
638	71	-1.00	export	manual	\N	Đơn DH0128 — Đại lý Tân Thành (Long An)	2026-09-28 10:02:03+07
639	125	-2.00	export	manual	\N	Đơn DH0128 — Đại lý Tân Thành (Long An)	2026-09-28 10:02:03+07
640	122	-8.00	export	manual	\N	Đơn DH0129 — Tạp hóa Cô Lan (Q.7)	2026-09-28 10:05:58+07
641	139	-3.00	export	manual	\N	Đơn DH0128 — Đại lý Tân Thành (Long An)	2026-09-28 10:08:03+07
642	110	-7.00	export	camera_session	143	Xuất qua camera, phiên #143	2026-09-28 10:11:58+07
643	47	-3.00	export	manual	\N	Đơn DH0130 — Cửa hàng 24h Bình An (Q.3)	2026-09-28 10:13:04+07
644	22	-1.00	export	manual	\N	Đơn DH0129 — Tạp hóa Cô Lan (Q.7)	2026-09-28 10:17:58+07
645	89	-2.00	export	manual	\N	Đơn DH0131 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-28 11:35:11+07
646	38	-2.00	export	manual	\N	Đơn DH0131 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-28 11:40:11+07
647	90	-2.00	export	manual	\N	Đơn DH0131 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-28 11:45:11+07
648	122	-4.00	export	camera_session	144	Xuất qua camera, phiên #144	2026-09-28 11:48:11+07
649	84	-4.00	export	manual	\N	Đơn DH0131 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-28 11:54:11+07
650	137	-2.00	export	manual	\N	Đơn DH0131 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-28 11:54:11+07
651	103	-3.00	export	manual	\N	Đơn DH0131 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-28 12:00:11+07
652	129	-2.00	export	manual	\N	Đơn DH0132 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-28 13:39:59+07
653	122	-3.00	export	manual	\N	Đơn DH0132 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-28 13:44:59+07
654	139	-3.00	export	manual	\N	Đơn DH0132 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-28 13:50:59+07
655	49	-3.00	export	manual	\N	Đơn DH0132 — Tạp hóa Dì Sáu (Nhà Bè)	2026-09-28 13:54:59+07
656	94	-3.00	export	manual	\N	Đơn DH0133 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-28 14:34:56+07
657	111	-3.00	export	manual	\N	Đơn DH0133 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-28 14:36:56+07
658	130	-2.00	export	manual	\N	Đơn DH0133 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-28 14:41:56+07
659	90	-1.00	export	manual	\N	Đơn DH0133 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-28 14:43:56+07
660	63	-1.00	export	manual	\N	Đơn DH0133 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-28 14:45:56+07
661	134	-1.00	export	manual	\N	Đơn DH0133 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-28 14:49:56+07
662	144	50.00	import	receipt_line	64	\N	2026-09-29 08:30:49+07
663	96	-2.00	export	manual	\N	Đơn DH0134 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-29 08:35:06+07
664	128	-6.00	export	manual	\N	Đơn DH0134 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-29 08:39:06+07
665	85	-2.00	export	manual	\N	Đơn DH0135 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-29 08:52:18+07
666	48	-1.00	export	manual	\N	Đơn DH0135 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-29 08:55:18+07
667	128	-9.00	export	camera_session	146	Xuất qua camera, phiên #146	2026-09-29 09:00:18+07
668	145	20.00	import	receipt_line	65	\N	2026-09-29 09:51:22+07
669	146	10.00	import	receipt_line	66	\N	2026-09-29 09:57:02+07
670	56	-2.00	export	manual	\N	Đơn DH0136 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-29 10:11:45+07
671	39	-4.00	export	manual	\N	Đơn DH0137 — Đại lý Phát Lộc (Hóc Môn)	2026-09-29 10:11:48+07
672	12	-2.00	export	camera_session	149	Xuất qua camera, phiên #149	2026-09-29 10:14:48+07
673	101	-4.00	export	camera_session	149	Xuất qua camera, phiên #149	2026-09-29 10:14:48+07
674	55	-2.00	export	manual	\N	Đơn DH0136 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-29 10:15:45+07
675	20	-2.00	export	manual	\N	Đơn DH0137 — Đại lý Phát Lộc (Hóc Môn)	2026-09-29 10:16:48+07
676	95	-4.00	export	camera_session	150	Xuất qua camera, phiên #150	2026-09-29 10:18:45+07
677	139	-4.00	export	camera_session	151	Xuất qua camera, phiên #151	2026-09-29 10:22:45+07
678	120	-2.00	export	manual	\N	Đơn DH0136 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-29 10:24:45+07
679	137	-5.00	export	camera_session	152	Xuất qua camera, phiên #152	2026-09-29 10:28:16+07
680	110	-3.00	export	manual	\N	Đơn DH0136 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-09-29 10:30:45+07
681	23	-1.00	export	manual	\N	Đơn DH0138 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-29 10:32:16+07
682	85	-3.00	export	manual	\N	Đơn DH0138 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-29 10:36:16+07
683	87	-2.00	export	manual	\N	Đơn DH0138 — Tạp hóa Út Hiền (Bình Chánh)	2026-09-29 10:40:16+07
684	122	-8.00	export	camera_session	153	Xuất qua camera, phiên #153	2026-09-29 10:45:16+07
685	20	-2.00	export	manual	\N	Đơn DH0139 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-29 11:12:38+07
686	22	-3.00	export	manual	\N	Đơn DH0140 — Cửa hàng 24h Bình An (Q.3)	2026-09-29 11:15:52+07
687	88	-1.00	export	manual	\N	Đơn DH0141 — Đại lý Phát Lộc (Hóc Môn)	2026-09-29 11:16:07+07
688	105	-2.00	export	manual	\N	Đơn DH0139 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-29 11:17:38+07
689	27	-1.00	export	manual	\N	Đơn DH0141 — Đại lý Phát Lộc (Hóc Môn)	2026-09-29 11:19:07+07
690	116	-2.00	export	manual	\N	Đơn DH0141 — Đại lý Phát Lộc (Hóc Môn)	2026-09-29 11:19:07+07
691	19	-3.00	export	manual	\N	Đơn DH0139 — Cửa hàng Thanh Tâm (Tân Phú)	2026-09-29 11:19:38+07
692	100	-3.00	export	manual	\N	Đơn DH0140 — Cửa hàng 24h Bình An (Q.3)	2026-09-29 11:19:52+07
693	20	-3.00	export	manual	\N	Đơn DH0140 — Cửa hàng 24h Bình An (Q.3)	2026-09-29 11:21:52+07
694	83	-2.00	export	manual	\N	Đơn DH0141 — Đại lý Phát Lộc (Hóc Môn)	2026-09-29 11:22:07+07
695	138	-2.00	export	manual	\N	Đơn DH0142 — Cửa hàng 24h Bình An (Q.3)	2026-09-29 11:22:39+07
696	128	-11.00	export	camera_session	154	Xuất qua camera, phiên #154	2026-09-29 11:23:52+07
697	63	-1.00	export	manual	\N	Đơn DH0142 — Cửa hàng 24h Bình An (Q.3)	2026-09-29 11:28:39+07
698	120	-2.00	export	manual	\N	Đơn DH0142 — Cửa hàng 24h Bình An (Q.3)	2026-09-29 11:31:39+07
699	100	-5.00	export	manual	\N	Đơn DH0142 — Cửa hàng 24h Bình An (Q.3)	2026-09-29 11:33:39+07
700	125	-1.00	export	manual	\N	Đơn DH0143 — Sạp Chú Hai (chợ Bình Điền)	2026-09-29 11:33:40+07
701	111	-8.00	export	manual	\N	Đơn DH0144 — Cửa hàng 24h Bình An (Q.3)	2026-09-29 11:33:41+07
702	145	-4.00	export	camera_session	155	Xuất qua camera, phiên #155	2026-09-29 11:35:41+07
703	118	-1.00	export	manual	\N	Đơn DH0144 — Cửa hàng 24h Bình An (Q.3)	2026-09-29 11:37:41+07
704	128	-7.00	export	camera_session	156	Xuất qua camera, phiên #156	2026-09-29 11:38:40+07
705	122	-2.00	export	camera_session	157	Xuất qua camera, phiên #157	2026-09-29 11:40:40+07
706	98	-3.00	export	manual	\N	Đơn DH0145 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-29 13:53:31+07
707	32	-4.00	export	camera_session	158	Xuất qua camera, phiên #158	2026-09-29 13:56:31+07
708	118	-2.00	export	manual	\N	Đơn DH0145 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-29 14:01:31+07
709	104	-3.00	export	manual	\N	Đơn DH0145 — Siêu thị mini Phúc Lộc (Q.11)	2026-09-29 14:05:31+07
710	104	-1.00	export	manual	\N	Đơn DH0146 — Tạp hóa Chị Ngọc (Q.6)	2026-09-29 14:57:21+07
711	74	-2.00	export	manual	\N	Đơn DH0146 — Tạp hóa Chị Ngọc (Q.6)	2026-09-29 14:59:21+07
712	49	-3.00	export	manual	\N	Đơn DH0146 — Tạp hóa Chị Ngọc (Q.6)	2026-09-29 15:01:21+07
713	120	-1.00	export	manual	\N	Đơn DH0146 — Tạp hóa Chị Ngọc (Q.6)	2026-09-29 15:03:21+07
714	90	-1.00	export	camera_session	159	Xuất qua camera, phiên #159	2026-09-29 15:07:21+07
715	136	-3.00	export	camera_session	159	Xuất qua camera, phiên #159	2026-09-29 15:07:21+07
716	32	-4.00	export	manual	\N	Đơn DH0146 — Tạp hóa Chị Ngọc (Q.6)	2026-09-29 15:12:21+07
717	80	-2.00	export	manual	\N	Đơn DH0147 — Quán cơm Ba Miền (Gò Vấp)	2026-09-29 16:08:44+07
718	88	-3.00	export	manual	\N	Đơn DH0147 — Quán cơm Ba Miền (Gò Vấp)	2026-09-29 16:10:44+07
719	114	-2.00	export	manual	\N	Đơn DH0147 — Quán cơm Ba Miền (Gò Vấp)	2026-09-29 16:12:44+07
720	34	-2.00	export	manual	\N	Đơn DH0147 — Quán cơm Ba Miền (Gò Vấp)	2026-09-29 16:15:44+07
721	147	14.00	import	receipt_line	67	\N	2026-09-30 07:55:39+07
722	148	25.00	import	receipt_line	68	\N	2026-09-30 07:59:44+07
723	149	16.00	import	receipt_line	69	\N	2026-09-30 08:05:26+07
724	150	10.00	import	receipt_line	70	\N	2026-09-30 08:11:33+07
725	151	8.00	import	receipt_line	71	\N	2026-09-30 08:30:59+07
726	5	-2.00	export	manual	\N	Đơn DH0148 — Đại lý Phát Lộc (Hóc Môn)	2026-09-30 08:46:00+07
727	136	-2.00	export	manual	\N	Đơn DH0148 — Đại lý Phát Lộc (Hóc Môn)	2026-09-30 08:48:00+07
728	88	-2.00	export	manual	\N	Đơn DH0149 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-30 08:50:29+07
729	100	-7.00	export	manual	\N	Đơn DH0148 — Đại lý Phát Lộc (Hóc Môn)	2026-09-30 08:51:00+07
730	134	-3.00	export	manual	\N	Đơn DH0148 — Đại lý Phát Lộc (Hóc Môn)	2026-09-30 08:55:00+07
731	99	-6.00	export	manual	\N	Đơn DH0149 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-30 08:55:29+07
732	129	-3.00	export	manual	\N	Đơn DH0149 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-30 08:59:29+07
733	110	-3.00	export	manual	\N	Đơn DH0150 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-30 09:00:11+07
734	85	-3.00	export	manual	\N	Đơn DH0148 — Đại lý Phát Lộc (Hóc Môn)	2026-09-30 09:01:00+07
735	128	-12.00	export	manual	\N	Đơn DH0149 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-30 09:03:29+07
736	48	-1.00	export	manual	\N	Đơn DH0150 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-30 09:06:11+07
737	107	-2.00	export	manual	\N	Đơn DH0150 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-30 09:06:11+07
738	147	-1.00	export	manual	\N	Đơn DH0149 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-30 09:09:29+07
739	98	-3.00	export	manual	\N	Đơn DH0151 — Tạp hóa Cô Lan (Q.7)	2026-09-30 09:11:32+07
740	95	-3.00	export	manual	\N	Đơn DH0151 — Tạp hóa Cô Lan (Q.7)	2026-09-30 09:13:32+07
741	34	-1.00	export	manual	\N	Đơn DH0152 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-30 09:14:17+07
742	119	-1.00	export	manual	\N	Đơn DH0152 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-30 09:14:17+07
743	140	-3.00	export	manual	\N	Đơn DH0149 — Cửa hàng Kim Ngân (Tân Bình)	2026-09-30 09:15:29+07
744	147	-2.00	export	manual	\N	Đơn DH0152 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-30 09:17:17+07
745	105	-3.00	export	manual	\N	Đơn DH0151 — Tạp hóa Cô Lan (Q.7)	2026-09-30 09:19:32+07
746	95	-2.00	export	manual	\N	Đơn DH0152 — CH tiện lợi Sao Mai (Thủ Đức)	2026-09-30 09:23:17+07
747	98	-3.00	export	manual	\N	Đơn DH0153 — Tạp hóa Bà Tư (Q.8)	2026-09-30 10:02:43+07
748	63	-2.00	export	manual	\N	Đơn DH0154 — Tạp hóa Cô Lan (Q.7)	2026-09-30 10:06:25+07
749	107	-2.00	export	manual	\N	Đơn DH0153 — Tạp hóa Bà Tư (Q.8)	2026-09-30 10:08:43+07
750	102	-4.00	export	manual	\N	Đơn DH0154 — Tạp hóa Cô Lan (Q.7)	2026-09-30 10:10:25+07
751	115	-2.00	export	manual	\N	Đơn DH0153 — Tạp hóa Bà Tư (Q.8)	2026-09-30 10:13:43+07
752	83	-1.00	export	manual	\N	Đơn DH0154 — Tạp hóa Cô Lan (Q.7)	2026-09-30 10:16:25+07
753	147	-2.00	export	manual	\N	Đơn DH0153 — Tạp hóa Bà Tư (Q.8)	2026-09-30 10:16:43+07
754	138	-2.00	export	manual	\N	Đơn DH0154 — Tạp hóa Cô Lan (Q.7)	2026-09-30 10:18:25+07
755	152	14.00	import	receipt_line	72	\N	2026-09-30 10:28:10+07
756	153	35.00	import	receipt_line	73	\N	2026-09-30 10:35:05+07
757	154	12.00	import	receipt_line	74	\N	2026-09-30 10:39:56+07
758	155	10.00	import	receipt_line	75	\N	2026-09-30 10:47:54+07
759	156	8.00	import	receipt_line	76	\N	2026-09-30 10:52:35+07
760	157	8.00	import	receipt_line	77	\N	2026-09-30 10:59:33+07
761	145	-4.00	export	manual	\N	Đơn DH0155 — Tạp hóa Chị Ngọc (Q.6)	2026-09-30 13:33:56+07
762	104	-1.00	export	manual	\N	Đơn DH0155 — Tạp hóa Chị Ngọc (Q.6)	2026-09-30 13:35:56+07
763	73	-2.00	export	manual	\N	Đơn DH0155 — Tạp hóa Chị Ngọc (Q.6)	2026-09-30 13:37:56+07
764	38	-2.00	export	manual	\N	Đơn DH0156 — Đại lý Hoàng Gia (Củ Chi)	2026-09-30 13:56:01+07
765	134	-2.00	export	manual	\N	Đơn DH0156 — Đại lý Hoàng Gia (Củ Chi)	2026-09-30 13:58:01+07
766	85	-1.00	export	manual	\N	Đơn DH0157 — Quán cà phê Góc Phố (Q.1)	2026-09-30 15:27:25+07
767	5	-4.00	export	manual	\N	Đơn DH0157 — Quán cà phê Góc Phố (Q.1)	2026-09-30 15:31:25+07
768	102	-1.00	export	manual	\N	Đơn DH0157 — Quán cà phê Góc Phố (Q.1)	2026-09-30 15:35:25+07
769	117	-4.00	export	camera_session	172	Xuất qua camera, phiên #172	2026-09-30 15:38:25+07
770	82	-4.00	export	manual	\N	Đơn DH0158 — Đại lý Tân Thành (Long An)	2026-09-30 16:17:46+07
771	93	-2.00	export	manual	\N	Đơn DH0158 — Đại lý Tân Thành (Long An)	2026-09-30 16:19:46+07
772	105	-1.00	export	manual	\N	Đơn DH0158 — Đại lý Tân Thành (Long An)	2026-09-30 16:24:46+07
773	88	-1.00	export	manual	\N	Đơn DH0158 — Đại lý Tân Thành (Long An)	2026-09-30 16:26:46+07
774	150	-2.00	export	manual	\N	Đơn DH0158 — Đại lý Tân Thành (Long An)	2026-09-30 16:26:46+07
775	32	-2.00	export	manual	\N	Đơn DH0158 — Đại lý Tân Thành (Long An)	2026-09-30 16:28:46+07
776	148	-1.00	export	manual	\N	Đơn DH0158 — Đại lý Tân Thành (Long An)	2026-09-30 16:28:46+07
777	69	-3.00	export	manual	\N	Đơn DH0159 — Cửa hàng 24h Bình An (Q.3)	2026-10-01 09:26:10+07
778	99	-12.00	export	manual	\N	Đơn DH0159 — Cửa hàng 24h Bình An (Q.3)	2026-10-01 09:30:10+07
779	144	-5.00	export	manual	\N	Đơn DH0159 — Cửa hàng 24h Bình An (Q.3)	2026-10-01 09:30:10+07
780	116	-4.00	export	manual	\N	Đơn DH0159 — Cửa hàng 24h Bình An (Q.3)	2026-10-01 09:33:10+07
781	80	-2.00	export	manual	\N	Đơn DH0160 — Đại lý Hoàng Gia (Củ Chi)	2026-10-01 09:53:50+07
782	153	-2.00	export	manual	\N	Đơn DH0160 — Đại lý Hoàng Gia (Củ Chi)	2026-10-01 09:55:50+07
783	158	25.00	import	receipt_line	78	\N	2026-10-01 09:56:37+07
784	159	14.00	import	receipt_line	79	\N	2026-10-01 09:59:25+07
785	144	-4.00	export	manual	\N	Đơn DH0160 — Đại lý Hoàng Gia (Củ Chi)	2026-10-01 09:59:50+07
786	158	-2.00	export	manual	\N	Đơn DH0161 — Cửa hàng Minh Châu (Bình Tân)	2026-10-01 10:00:14+07
787	82	-1.00	export	manual	\N	Đơn DH0160 — Đại lý Hoàng Gia (Củ Chi)	2026-10-01 10:02:50+07
788	120	-3.00	export	manual	\N	Đơn DH0161 — Cửa hàng Minh Châu (Bình Tân)	2026-10-01 10:06:14+07
789	25	-2.00	export	manual	\N	Đơn DH0160 — Đại lý Hoàng Gia (Củ Chi)	2026-10-01 10:06:50+07
790	160	70.00	import	receipt_line	80	\N	2026-10-01 10:06:58+07
791	104	-1.00	export	manual	\N	Đơn DH0161 — Cửa hàng Minh Châu (Bình Tân)	2026-10-01 10:11:14+07
792	120	-3.00	export	manual	\N	Đơn DH0160 — Đại lý Hoàng Gia (Củ Chi)	2026-10-01 10:12:50+07
793	161	8.00	import	receipt_line	81	\N	2026-10-01 10:13:18+07
794	106	-1.00	export	manual	\N	Đơn DH0161 — Cửa hàng Minh Châu (Bình Tân)	2026-10-01 10:14:14+07
795	102	-2.00	export	manual	\N	Đơn DH0161 — Cửa hàng Minh Châu (Bình Tân)	2026-10-01 10:17:14+07
796	149	-3.00	export	manual	\N	Đơn DH0161 — Cửa hàng Minh Châu (Bình Tân)	2026-10-01 10:21:14+07
797	95	-1.00	export	manual	\N	Đơn DH0162 — Quán cơm Ba Miền (Gò Vấp)	2026-10-01 10:39:55+07
798	131	-2.00	export	manual	\N	Đơn DH0162 — Quán cơm Ba Miền (Gò Vấp)	2026-10-01 10:39:55+07
799	19	-5.00	export	camera_session	177	Xuất qua camera, phiên #177	2026-10-01 10:43:55+07
800	140	-3.00	export	manual	\N	Đơn DH0162 — Quán cơm Ba Miền (Gò Vấp)	2026-10-01 10:46:55+07
801	92	-3.00	export	manual	\N	Đơn DH0163 — Căn tin trường THPT (Q.9)	2026-10-01 10:54:09+07
802	144	-3.00	export	manual	\N	Đơn DH0163 — Căn tin trường THPT (Q.9)	2026-10-01 10:59:09+07
803	145	-4.00	export	camera_session	178	Xuất qua camera, phiên #178	2026-10-01 11:02:09+07
804	26	-1.00	export	manual	\N	Đơn DH0163 — Căn tin trường THPT (Q.9)	2026-10-01 11:06:09+07
805	125	-1.00	export	manual	\N	Đơn DH0163 — Căn tin trường THPT (Q.9)	2026-10-01 11:10:09+07
806	130	-2.00	export	manual	\N	Đơn DH0163 — Căn tin trường THPT (Q.9)	2026-10-01 11:13:09+07
807	128	-10.00	export	manual	\N	Đơn DH0164 — Cửa hàng Minh Châu (Bình Tân)	2026-10-01 11:18:54+07
808	105	-3.00	export	manual	\N	Đơn DH0164 — Cửa hàng Minh Châu (Bình Tân)	2026-10-01 11:24:54+07
809	128	-4.00	export	camera_session	179	Xuất qua camera, phiên #179	2026-10-01 11:30:12+07
810	154	-2.00	export	manual	\N	Đơn DH0165 — Siêu thị mini Gia Hân (Q.12)	2026-10-01 11:33:12+07
811	102	-1.00	export	manual	\N	Đơn DH0165 — Siêu thị mini Gia Hân (Q.12)	2026-10-01 11:36:12+07
812	63	-1.00	export	manual	\N	Đơn DH0165 — Siêu thị mini Gia Hân (Q.12)	2026-10-01 11:39:12+07
813	141	-1.00	export	manual	\N	Đơn DH0165 — Siêu thị mini Gia Hân (Q.12)	2026-10-01 11:39:12+07
814	141	-2.00	export	manual	\N	Đơn DH0166 — Quán cơm Ba Miền (Gò Vấp)	2026-10-01 13:28:18+07
815	55	-2.00	export	manual	\N	Đơn DH0166 — Quán cơm Ba Miền (Gò Vấp)	2026-10-01 13:34:18+07
816	83	-2.00	export	manual	\N	Đơn DH0167 — Đại lý Tân Thành (Long An)	2026-10-01 13:49:34+07
817	82	-1.00	export	manual	\N	Đơn DH0167 — Đại lý Tân Thành (Long An)	2026-10-01 13:54:34+07
818	26	-4.00	export	camera_session	180	Xuất qua camera, phiên #180	2026-10-01 14:32:45+07
819	111	-6.00	export	camera_session	181	Xuất qua camera, phiên #181	2026-10-01 14:36:45+07
820	117	-2.00	export	manual	\N	Đơn DH0169 — Căn tin trường THPT (Q.9)	2026-10-01 15:04:50+07
821	73	-4.00	export	manual	\N	Đơn DH0169 — Căn tin trường THPT (Q.9)	2026-10-01 15:06:50+07
822	157	-5.00	export	manual	\N	Đơn DH0169 — Căn tin trường THPT (Q.9)	2026-10-01 15:06:50+07
823	118	-2.00	export	manual	\N	Đơn DH0169 — Căn tin trường THPT (Q.9)	2026-10-01 15:12:50+07
824	26	-1.00	export	manual	\N	Đơn DH0169 — Căn tin trường THPT (Q.9)	2026-10-01 15:14:50+07
825	151	-1.00	export	manual	\N	Đơn DH0169 — Căn tin trường THPT (Q.9)	2026-10-01 15:14:50+07
826	128	-5.00	export	manual	\N	Đơn DH0170 — Cửa hàng 24h Bình An (Q.3)	2026-10-01 15:18:23+07
827	49	-5.00	export	camera_session	182	Xuất qua camera, phiên #182	2026-10-01 15:18:50+07
828	108	-1.00	export	camera_session	182	Xuất qua camera, phiên #182	2026-10-01 15:18:50+07
829	39	-1.00	export	manual	\N	Đơn DH0169 — Căn tin trường THPT (Q.9)	2026-10-01 15:20:50+07
830	109	-3.00	export	manual	\N	Đơn DH0169 — Căn tin trường THPT (Q.9)	2026-10-01 15:20:50+07
831	141	-3.00	export	manual	\N	Đơn DH0170 — Cửa hàng 24h Bình An (Q.3)	2026-10-01 15:24:23+07
832	108	-7.00	export	camera_session	183	Xuất qua camera, phiên #183	2026-10-01 15:26:23+07
833	149	-3.00	export	manual	\N	Đơn DH0170 — Cửa hàng 24h Bình An (Q.3)	2026-10-01 15:31:23+07
834	121	-1.00	export	manual	\N	Đơn DH0170 — Cửa hàng 24h Bình An (Q.3)	2026-10-01 15:37:23+07
835	145	-3.00	export	manual	\N	Đơn DH0171 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-01 16:02:21+07
836	128	-9.00	export	manual	\N	Đơn DH0171 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-01 16:06:21+07
837	108	-2.00	export	manual	\N	Đơn DH0171 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-01 16:08:21+07
838	100	-4.00	export	manual	\N	Đơn DH0171 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-01 16:12:21+07
839	144	-7.00	export	manual	\N	Đơn DH0171 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-01 16:15:21+07
840	118	-4.00	export	camera_session	184	Xuất qua camera, phiên #184	2026-10-01 16:17:21+07
841	53	-2.00	export	manual	\N	Đơn DH0172 — Đại lý Hoàng Gia (Củ Chi)	2026-10-01 16:25:09+07
842	82	-1.00	export	manual	\N	Đơn DH0172 — Đại lý Hoàng Gia (Củ Chi)	2026-10-01 16:28:09+07
843	146	-1.00	export	manual	\N	Đơn DH0172 — Đại lý Hoàng Gia (Củ Chi)	2026-10-01 16:28:09+07
844	137	-4.00	export	camera_session	185	Xuất qua camera, phiên #185	2026-10-01 16:33:09+07
845	153	-5.00	export	camera_session	186	Xuất qua camera, phiên #186	2026-10-01 16:39:09+07
846	117	-4.00	export	camera_session	187	Xuất qua camera, phiên #187	2026-10-02 08:53:18+07
847	125	-3.00	export	manual	\N	Đơn DH0173 — Siêu thị mini Gia Hân (Q.12)	2026-10-02 08:56:18+07
848	144	-6.00	export	manual	\N	Đơn DH0174 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 09:00:12+07
849	23	-2.00	export	manual	\N	Đơn DH0174 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 09:02:12+07
850	112	-2.00	export	manual	\N	Đơn DH0175 — Căn tin trường THPT (Q.9)	2026-10-02 09:02:26+07
851	117	-8.00	export	manual	\N	Đơn DH0174 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 09:05:12+07
852	140	-4.00	export	manual	\N	Đơn DH0175 — Căn tin trường THPT (Q.9)	2026-10-02 09:05:26+07
853	98	-4.00	export	camera_session	188	Xuất qua camera, phiên #188	2026-10-02 09:08:26+07
854	137	-4.00	export	camera_session	189	Xuất qua camera, phiên #189	2026-10-02 09:08:27+07
855	137	-5.00	export	camera_session	190	Xuất qua camera, phiên #190	2026-10-02 09:10:12+07
856	130	-6.00	export	manual	\N	Đơn DH0176 — Đại lý Hoàng Gia (Củ Chi)	2026-10-02 09:11:27+07
857	126	-3.00	export	manual	\N	Đơn DH0175 — Căn tin trường THPT (Q.9)	2026-10-02 09:13:26+07
858	23	-1.00	export	manual	\N	Đơn DH0175 — Căn tin trường THPT (Q.9)	2026-10-02 09:16:26+07
859	116	-2.00	export	manual	\N	Đơn DH0176 — Đại lý Hoàng Gia (Củ Chi)	2026-10-02 09:17:27+07
860	109	-4.00	export	camera_session	191	Xuất qua camera, phiên #191	2026-10-02 09:20:26+07
861	127	-1.00	export	manual	\N	Đơn DH0176 — Đại lý Hoàng Gia (Củ Chi)	2026-10-02 09:21:27+07
862	145	-4.00	export	camera_session	192	Xuất qua camera, phiên #192	2026-10-02 09:23:10+07
863	135	-2.00	export	manual	\N	Đơn DH0177 — Căn tin trường THPT (Q.9)	2026-10-02 09:26:10+07
864	128	-1.00	export	camera_session	193	Xuất qua camera, phiên #193	2026-10-02 09:29:10+07
865	160	-9.00	export	camera_session	193	Xuất qua camera, phiên #193	2026-10-02 09:29:10+07
866	162	18.00	import	receipt_line	85	\N	2026-10-02 09:29:34+07
867	163	16.00	import	receipt_line	82	\N	2026-10-02 09:32:35+07
868	5	-1.00	export	manual	\N	Đơn DH0178 — Căn tin trường THPT (Q.9)	2026-10-02 09:33:56+07
869	164	12.00	import	receipt_line	83	\N	2026-10-02 09:37:04+07
870	165	25.00	import	receipt_line	86	\N	2026-10-02 09:37:06+07
871	132	-2.00	export	manual	\N	Đơn DH0178 — Căn tin trường THPT (Q.9)	2026-10-02 09:38:56+07
872	166	50.00	import	receipt_line	87	\N	2026-10-02 09:45:03+07
873	116	-3.00	export	manual	\N	Đơn DH0179 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 09:46:07+07
874	167	10.00	import	receipt_line	84	\N	2026-10-02 09:46:52+07
875	168	50.00	import	receipt_line	88	\N	2026-10-02 09:49:28+07
876	74	-1.00	export	manual	\N	Đơn DH0179 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 09:51:07+07
877	81	-3.00	export	manual	\N	Đơn DH0179 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 09:51:07+07
878	145	-1.00	export	manual	\N	Đơn DH0180 — Đại lý Phát Lộc (Hóc Môn)	2026-10-02 09:53:51+07
879	100	-2.00	export	manual	\N	Đơn DH0179 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 09:55:07+07
880	169	40.00	import	receipt_line	89	\N	2026-10-02 09:56:19+07
881	115	-2.00	export	manual	\N	Đơn DH0179 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 09:57:07+07
882	113	-3.00	export	manual	\N	Đơn DH0180 — Đại lý Phát Lộc (Hóc Môn)	2026-10-02 09:58:51+07
883	108	-2.00	export	manual	\N	Đơn DH0179 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 10:01:07+07
884	170	30.00	import	receipt_line	90	\N	2026-10-02 10:02:40+07
885	153	-2.00	export	manual	\N	Đơn DH0180 — Đại lý Phát Lộc (Hóc Môn)	2026-10-02 10:03:51+07
886	23	-2.00	export	manual	\N	Đơn DH0180 — Đại lý Phát Lộc (Hóc Môn)	2026-10-02 10:06:51+07
887	118	-2.00	export	manual	\N	Đơn DH0180 — Đại lý Phát Lộc (Hóc Môn)	2026-10-02 10:12:51+07
888	125	-2.00	export	manual	\N	Đơn DH0181 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 10:15:29+07
889	107	-3.00	export	manual	\N	Đơn DH0181 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 10:18:29+07
890	94	-1.00	export	manual	\N	Đơn DH0181 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-02 10:23:29+07
891	102	-2.00	export	manual	\N	Đơn DH0182 — Sạp Chú Hai (chợ Bình Điền)	2026-10-02 11:12:21+07
892	167	-5.00	export	manual	\N	Đơn DH0182 — Sạp Chú Hai (chợ Bình Điền)	2026-10-02 11:17:21+07
893	151	-2.00	export	manual	\N	Đơn DH0182 — Sạp Chú Hai (chợ Bình Điền)	2026-10-02 11:20:21+07
894	111	-3.00	export	manual	\N	Đơn DH0183 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 14:19:10+07
895	148	-4.00	export	manual	\N	Đơn DH0183 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 14:22:10+07
896	101	-3.00	export	manual	\N	Đơn DH0183 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 14:25:10+07
897	121	-1.00	export	manual	\N	Đơn DH0183 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 14:28:10+07
898	127	-3.00	export	manual	\N	Đơn DH0183 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 14:33:10+07
899	103	-3.00	export	manual	\N	Đơn DH0184 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 15:15:39+07
900	112	-4.00	export	manual	\N	Đơn DH0184 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 15:19:39+07
901	98	-2.00	export	manual	\N	Đơn DH0184 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 15:25:39+07
902	165	-1.00	export	manual	\N	Đơn DH0184 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 15:25:39+07
903	125	-2.00	export	manual	\N	Đơn DH0184 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 15:30:39+07
904	101	-6.00	export	camera_session	203	Xuất qua camera, phiên #203	2026-10-02 15:32:31+07
905	111	-5.00	export	manual	\N	Đơn DH0184 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 15:32:39+07
906	126	-3.00	export	manual	\N	Đơn DH0184 — Cửa hàng 24h Bình An (Q.3)	2026-10-02 15:34:39+07
907	148	-2.00	export	manual	\N	Đơn DH0185 — Căn tin trường THPT (Q.9)	2026-10-02 15:38:31+07
908	137	-4.00	export	camera_session	204	Xuất qua camera, phiên #204	2026-10-02 15:40:48+07
909	153	-8.00	export	manual	\N	Đơn DH0185 — Căn tin trường THPT (Q.9)	2026-10-02 15:41:31+07
910	126	-2.00	export	manual	\N	Đơn DH0186 — Siêu thị mini Gia Hân (Q.12)	2026-10-02 15:43:48+07
911	125	-1.00	export	manual	\N	Đơn DH0185 — Căn tin trường THPT (Q.9)	2026-10-02 15:44:31+07
912	103	-1.00	export	manual	\N	Đơn DH0185 — Căn tin trường THPT (Q.9)	2026-10-02 15:50:31+07
913	127	-2.00	export	manual	\N	Đơn DH0185 — Căn tin trường THPT (Q.9)	2026-10-02 15:52:31+07
914	126	-4.00	export	camera_session	205	Xuất qua camera, phiên #205	2026-10-03 08:32:22+07
915	111	-7.00	export	camera_session	206	Xuất qua camera, phiên #206	2026-10-03 08:35:22+07
916	160	-12.00	export	manual	\N	Đơn DH0187 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-03 08:40:22+07
917	130	-5.00	export	camera_session	207	Xuất qua camera, phiên #207	2026-10-03 08:46:22+07
918	131	-2.00	export	manual	\N	Đơn DH0188 — Nhà hàng Hương Quê (Q.10)	2026-10-03 09:27:15+07
919	126	-2.00	export	manual	\N	Đơn DH0188 — Nhà hàng Hương Quê (Q.10)	2026-10-03 09:31:15+07
920	118	-2.00	export	manual	\N	Đơn DH0188 — Nhà hàng Hương Quê (Q.10)	2026-10-03 09:36:15+07
921	108	-3.00	export	manual	\N	Đơn DH0189 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-03 10:09:27+07
922	113	-2.00	export	manual	\N	Đơn DH0189 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-03 10:14:27+07
923	171	20.00	import	receipt_line	91	\N	2026-10-03 10:36:09+07
924	172	12.00	import	receipt_line	92	\N	2026-10-03 10:41:25+07
925	113	-3.00	export	manual	\N	Đơn DH0190 — Quán ăn Tư Béo (Q.4)	2026-10-03 10:46:29+07
926	173	20.00	import	receipt_line	93	\N	2026-10-03 10:47:13+07
927	117	-2.00	export	manual	\N	Đơn DH0190 — Quán ăn Tư Béo (Q.4)	2026-10-03 10:51:29+07
928	174	16.00	import	receipt_line	94	\N	2026-10-03 10:51:46+07
929	101	-3.00	export	manual	\N	Đơn DH0190 — Quán ăn Tư Béo (Q.4)	2026-10-03 10:54:29+07
930	114	-1.00	export	manual	\N	Đơn DH0190 — Quán ăn Tư Béo (Q.4)	2026-10-03 10:58:29+07
931	175	20.00	import	receipt_line	95	\N	2026-10-03 10:58:55+07
932	96	-3.00	export	manual	\N	Đơn DH0190 — Quán ăn Tư Béo (Q.4)	2026-10-03 11:02:29+07
933	176	20.00	import	receipt_line	96	\N	2026-10-03 11:03:49+07
934	177	12.00	import	receipt_line	97	\N	2026-10-03 11:16:29+07
935	169	-4.00	export	manual	\N	Đơn DH0191 — Cửa hàng Minh Châu (Bình Tân)	2026-10-03 14:45:08+07
936	159	-2.00	export	manual	\N	Đơn DH0191 — Cửa hàng Minh Châu (Bình Tân)	2026-10-03 14:49:08+07
937	100	-2.00	export	manual	\N	Đơn DH0192 — Tạp hóa Bà Tư (Q.8)	2026-10-03 15:04:31+07
938	103	-3.00	export	manual	\N	Đơn DH0192 — Tạp hóa Bà Tư (Q.8)	2026-10-03 15:07:31+07
939	178	16.00	import	receipt_line	98	\N	2026-10-05 07:58:46+07
940	179	25.00	import	receipt_line	99	\N	2026-10-05 08:06:12+07
941	180	35.00	import	receipt_line	100	\N	2026-10-05 08:13:47+07
942	181	12.00	import	receipt_line	101	\N	2026-10-05 08:20:46+07
943	129	-4.00	export	camera_session	220	Xuất qua camera, phiên #220	2026-10-05 08:33:46+07
944	147	-1.00	export	manual	\N	Đơn DH0194 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 08:34:15+07
945	125	-1.00	export	manual	\N	Đơn DH0194 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 08:37:15+07
946	163	-1.00	export	manual	\N	Đơn DH0194 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 08:37:15+07
947	113	-2.00	export	manual	\N	Đơn DH0193 — Sạp Chú Hai (chợ Bình Điền)	2026-10-05 08:37:46+07
948	126	-2.00	export	manual	\N	Đơn DH0194 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 08:42:15+07
949	114	-2.00	export	manual	\N	Đơn DH0193 — Sạp Chú Hai (chợ Bình Điền)	2026-10-05 08:43:46+07
950	182	35.00	import	receipt_line	102	\N	2026-10-05 08:45:44+07
951	160	-6.00	export	camera_session	222	Xuất qua camera, phiên #222	2026-10-05 08:47:15+07
952	140	-4.00	export	camera_session	223	Xuất qua camera, phiên #223	2026-10-05 09:24:15+07
953	107	-1.00	export	manual	\N	Đơn DH0195 — Sạp Chú Hai (chợ Bình Điền)	2026-10-05 09:27:15+07
954	104	-7.00	export	manual	\N	Đơn DH0195 — Sạp Chú Hai (chợ Bình Điền)	2026-10-05 09:29:15+07
955	100	-4.00	export	camera_session	224	Xuất qua camera, phiên #224	2026-10-05 09:35:15+07
956	169	-3.00	export	manual	\N	Đơn DH0196 — Nhà hàng Hương Quê (Q.10)	2026-10-05 09:40:53+07
957	38	-5.00	export	manual	\N	Đơn DH0195 — Sạp Chú Hai (chợ Bình Điền)	2026-10-05 09:41:15+07
958	160	-4.00	export	manual	\N	Đơn DH0197 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-05 09:41:56+07
959	130	-4.00	export	manual	\N	Đơn DH0196 — Nhà hàng Hương Quê (Q.10)	2026-10-05 09:45:53+07
960	19	-3.00	export	camera_session	225	Xuất qua camera, phiên #225	2026-10-05 09:46:56+07
961	18	-1.00	export	camera_session	225	Xuất qua camera, phiên #225	2026-10-05 09:46:56+07
962	132	-1.00	export	manual	\N	Đơn DH0195 — Sạp Chú Hai (chợ Bình Điền)	2026-10-05 09:47:15+07
963	169	-3.00	export	manual	\N	Đơn DH0197 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-05 09:48:56+07
964	101	-5.00	export	manual	\N	Đơn DH0196 — Nhà hàng Hương Quê (Q.10)	2026-10-05 09:49:53+07
965	160	-5.00	export	manual	\N	Đơn DH0196 — Nhà hàng Hương Quê (Q.10)	2026-10-05 09:54:53+07
966	38	-1.00	export	manual	\N	Đơn DH0197 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-05 09:54:56+07
967	133	-1.00	export	manual	\N	Đơn DH0197 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-05 09:54:56+07
968	131	-1.00	export	manual	\N	Đơn DH0198 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-05 10:01:35+07
969	121	-2.00	export	manual	\N	Đơn DH0198 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-05 10:04:35+07
970	116	-2.00	export	manual	\N	Đơn DH0199 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 10:44:03+07
971	180	-2.00	export	manual	\N	Đơn DH0199 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 10:46:03+07
972	105	-1.00	export	manual	\N	Đơn DH0199 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 10:48:03+07
973	147	-2.00	export	manual	\N	Đơn DH0199 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 10:50:03+07
974	118	-3.00	export	manual	\N	Đơn DH0200 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-05 14:02:44+07
975	69	-1.00	export	manual	\N	Đơn DH0200 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-05 14:05:44+07
976	150	-4.00	export	manual	\N	Đơn DH0200 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-05 14:09:44+07
977	165	-4.00	export	manual	\N	Đơn DH0200 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-05 14:11:44+07
978	105	-1.00	export	camera_session	226	Xuất qua camera, phiên #226	2026-10-05 14:15:44+07
979	171	-7.00	export	camera_session	226	Xuất qua camera, phiên #226	2026-10-05 14:15:44+07
980	121	-3.00	export	manual	\N	Đơn DH0201 — Cửa hàng 24h Bình An (Q.3)	2026-10-05 14:16:04+07
981	152	-3.00	export	manual	\N	Đơn DH0202 — Cửa hàng Minh Châu (Bình Tân)	2026-10-05 14:18:13+07
982	180	-4.00	export	camera_session	227	Xuất qua camera, phiên #227	2026-10-05 14:19:04+07
983	109	-4.00	export	manual	\N	Đơn DH0200 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-05 14:21:44+07
984	116	-3.00	export	manual	\N	Đơn DH0202 — Cửa hàng Minh Châu (Bình Tân)	2026-10-05 14:22:13+07
985	111	-5.00	export	manual	\N	Đơn DH0201 — Cửa hàng 24h Bình An (Q.3)	2026-10-05 14:23:04+07
986	175	-2.00	export	manual	\N	Đơn DH0202 — Cửa hàng Minh Châu (Bình Tân)	2026-10-05 14:24:13+07
987	159	-5.00	export	camera_session	228	Xuất qua camera, phiên #228	2026-10-05 14:29:13+07
988	109	-4.00	export	camera_session	229	Xuất qua camera, phiên #229	2026-10-05 14:31:13+07
989	160	-7.00	export	manual	\N	Đơn DH0202 — Cửa hàng Minh Châu (Bình Tân)	2026-10-05 14:34:13+07
990	83	-1.00	export	manual	\N	Đơn DH0203 — Tạp hóa Chị Ngọc (Q.6)	2026-10-05 14:49:42+07
991	5	-2.00	export	manual	\N	Đơn DH0203 — Tạp hóa Chị Ngọc (Q.6)	2026-10-05 14:55:42+07
992	143	-1.00	export	manual	\N	Đơn DH0203 — Tạp hóa Chị Ngọc (Q.6)	2026-10-05 14:55:42+07
993	101	-6.00	export	manual	\N	Đơn DH0203 — Tạp hóa Chị Ngọc (Q.6)	2026-10-05 15:01:42+07
994	163	-2.00	export	manual	\N	Đơn DH0204 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 16:14:52+07
995	116	-1.00	export	manual	\N	Đơn DH0204 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 16:19:52+07
996	146	-3.00	export	manual	\N	Đơn DH0204 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 16:23:52+07
997	138	-6.00	export	manual	\N	Đơn DH0204 — Siêu thị mini Gia Hân (Q.12)	2026-10-05 16:25:52+07
998	129	-4.00	export	camera_session	230	Xuất qua camera, phiên #230	2026-10-05 16:29:52+07
999	183	30.00	import	receipt_line	103	\N	2026-10-06 08:40:33+07
1000	184	60.00	import	receipt_line	104	\N	2026-10-06 08:44:17+07
1001	101	-5.00	export	manual	\N	Đơn DH0205 — Đại lý Phát Lộc (Hóc Môn)	2026-10-06 09:17:22+07
1002	177	-2.00	export	manual	\N	Đơn DH0205 — Đại lý Phát Lộc (Hóc Môn)	2026-10-06 09:21:22+07
1003	112	-2.00	export	manual	\N	Đơn DH0205 — Đại lý Phát Lộc (Hóc Môn)	2026-10-06 09:27:22+07
1004	138	-2.00	export	manual	\N	Đơn DH0205 — Đại lý Phát Lộc (Hóc Môn)	2026-10-06 09:29:22+07
1005	102	-2.00	export	manual	\N	Đơn DH0206 — Siêu thị mini Gia Hân (Q.12)	2026-10-06 10:08:02+07
1006	130	-6.00	export	manual	\N	Đơn DH0206 — Siêu thị mini Gia Hân (Q.12)	2026-10-06 10:14:02+07
1007	185	20.00	import	receipt_line	105	\N	2026-10-06 10:15:37+07
1008	115	-4.00	export	camera_session	234	Xuất qua camera, phiên #234	2026-10-06 10:19:02+07
1009	186	12.00	import	receipt_line	106	\N	2026-10-06 10:21:40+07
1010	96	-2.00	export	manual	\N	Đơn DH0207 — Quán cơm Ba Miền (Gò Vấp)	2026-10-06 10:58:25+07
1011	158	-2.00	export	manual	\N	Đơn DH0207 — Quán cơm Ba Miền (Gò Vấp)	2026-10-06 11:01:25+07
1012	143	-3.00	export	manual	\N	Đơn DH0207 — Quán cơm Ba Miền (Gò Vấp)	2026-10-06 11:05:25+07
1013	133	-4.00	export	manual	\N	Đơn DH0207 — Quán cơm Ba Miền (Gò Vấp)	2026-10-06 11:07:25+07
1014	115	-2.00	export	manual	\N	Đơn DH0208 — Đại lý Tân Thành (Long An)	2026-10-06 13:55:46+07
1015	115	-2.00	export	manual	\N	Đơn DH0209 — Tạp hóa Cô Lan (Q.7)	2026-10-06 15:06:40+07
1016	112	-1.00	export	manual	\N	Đơn DH0210 — Căn tin trường THPT (Q.9)	2026-10-06 15:13:41+07
1017	162	-1.00	export	manual	\N	Đơn DH0210 — Căn tin trường THPT (Q.9)	2026-10-06 15:18:41+07
1018	111	-4.00	export	camera_session	236	Xuất qua camera, phiên #236	2026-10-06 15:20:18+07
1019	103	-1.00	export	manual	\N	Đơn DH0211 — Tạp hóa Cô Lan (Q.7)	2026-10-06 15:23:18+07
1020	148	-2.00	export	manual	\N	Đơn DH0210 — Căn tin trường THPT (Q.9)	2026-10-06 15:24:41+07
1021	114	-2.00	export	manual	\N	Đơn DH0211 — Tạp hóa Cô Lan (Q.7)	2026-10-06 15:27:18+07
1022	127	-1.00	export	manual	\N	Đơn DH0210 — Căn tin trường THPT (Q.9)	2026-10-06 15:27:41+07
1023	115	-2.00	export	manual	\N	Đơn DH0212 — Tạp hóa Cô Lan (Q.7)	2026-10-06 15:41:13+07
1024	165	-4.00	export	manual	\N	Đơn DH0212 — Tạp hóa Cô Lan (Q.7)	2026-10-06 15:46:13+07
1025	120	-1.00	export	manual	\N	Đơn DH0212 — Tạp hóa Cô Lan (Q.7)	2026-10-06 15:51:13+07
1026	115	-3.00	export	manual	\N	Đơn DH0213 — Tạp hóa Cô Lan (Q.7)	2026-10-07 08:47:15+07
1027	139	-4.00	export	camera_session	237	Xuất qua camera, phiên #237	2026-10-07 08:50:15+07
1028	121	-4.00	export	manual	\N	Đơn DH0213 — Tạp hóa Cô Lan (Q.7)	2026-10-07 08:52:15+07
1029	187	10.00	import	receipt_line	107	\N	2026-10-07 08:53:11+07
1030	185	-3.00	export	manual	\N	Đơn DH0214 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-07 09:00:01+07
1031	188	8.00	import	receipt_line	108	\N	2026-10-07 09:00:48+07
1032	116	-2.00	export	manual	\N	Đơn DH0214 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-07 09:02:01+07
1033	100	-8.00	export	manual	\N	Đơn DH0214 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-07 09:05:01+07
1034	166	-1.00	export	manual	\N	Đơn DH0214 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-07 09:05:01+07
1035	137	-3.00	export	manual	\N	Đơn DH0214 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-07 09:08:01+07
1036	162	-2.00	export	manual	\N	Đơn DH0214 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-07 09:10:01+07
1037	171	-3.00	export	manual	\N	Đơn DH0215 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-07 09:40:09+07
1038	189	22.00	import	receipt_line	109	\N	2026-10-07 09:41:31+07
1039	167	-1.00	export	manual	\N	Đơn DH0215 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-07 09:45:09+07
1040	190	22.00	import	receipt_line	110	\N	2026-10-07 09:47:31+07
1041	143	-2.00	export	manual	\N	Đơn DH0215 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-07 09:50:09+07
1042	191	20.00	import	receipt_line	111	\N	2026-10-07 09:56:32+07
1043	192	18.00	import	receipt_line	112	\N	2026-10-07 10:03:18+07
1044	132	-1.00	export	manual	\N	Đơn DH0216 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-07 10:07:11+07
1045	193	12.00	import	receipt_line	113	\N	2026-10-07 10:10:57+07
1046	185	-2.00	export	manual	\N	Đơn DH0216 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-07 10:11:11+07
1047	120	-1.00	export	manual	\N	Đơn DH0216 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-07 10:14:11+07
1048	154	-3.00	export	manual	\N	Đơn DH0216 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-07 10:18:11+07
1049	194	10.00	import	receipt_line	114	\N	2026-10-07 10:18:41+07
1050	195	10.00	import	receipt_line	115	\N	2026-10-07 10:24:16+07
1051	196	10.00	import	receipt_line	116	\N	2026-10-07 10:33:39+07
1052	197	8.00	import	receipt_line	117	\N	2026-10-07 10:40:52+07
1053	180	-4.00	export	camera_session	249	Xuất qua camera, phiên #249	2026-10-07 10:42:28+07
1054	101	-6.00	export	manual	\N	Đơn DH0217 — Quán ăn Tư Béo (Q.4)	2026-10-07 10:47:28+07
1055	151	-2.00	export	manual	\N	Đơn DH0218 — Tạp hóa Chị Ngọc (Q.6)	2026-10-07 10:49:08+07
1056	85	-1.00	export	manual	\N	Đơn DH0217 — Quán ăn Tư Béo (Q.4)	2026-10-07 10:49:28+07
1057	159	-2.00	export	manual	\N	Đơn DH0218 — Tạp hóa Chị Ngọc (Q.6)	2026-10-07 10:53:08+07
1058	94	-2.00	export	manual	\N	Đơn DH0219 — Siêu thị mini Gia Hân (Q.12)	2026-10-07 11:09:02+07
1059	115	-2.00	export	manual	\N	Đơn DH0220 — Đại lý Hoàng Gia (Củ Chi)	2026-10-07 11:12:23+07
1060	131	-4.00	export	manual	\N	Đơn DH0219 — Siêu thị mini Gia Hân (Q.12)	2026-10-07 11:13:02+07
1061	173	-1.00	export	manual	\N	Đơn DH0219 — Siêu thị mini Gia Hân (Q.12)	2026-10-07 11:16:02+07
1062	173	-2.00	export	manual	\N	Đơn DH0221 — Đại lý Phát Lộc (Hóc Môn)	2026-10-07 11:18:03+07
1063	106	-2.00	export	manual	\N	Đơn DH0220 — Đại lý Hoàng Gia (Củ Chi)	2026-10-07 11:18:23+07
1064	92	-1.00	export	manual	\N	Đơn DH0219 — Siêu thị mini Gia Hân (Q.12)	2026-10-07 11:22:02+07
1065	137	-3.00	export	manual	\N	Đơn DH0220 — Đại lý Hoàng Gia (Củ Chi)	2026-10-07 11:23:23+07
1066	115	-1.00	export	manual	\N	Đơn DH0221 — Đại lý Phát Lộc (Hóc Môn)	2026-10-07 11:24:03+07
1067	107	-2.00	export	manual	\N	Đơn DH0221 — Đại lý Phát Lộc (Hóc Môn)	2026-10-07 11:27:03+07
1068	161	-1.00	export	manual	\N	Đơn DH0221 — Đại lý Phát Lộc (Hóc Môn)	2026-10-07 11:27:03+07
1069	114	-2.00	export	manual	\N	Đơn DH0222 — Tạp hóa Bà Tư (Q.8)	2026-10-07 13:58:28+07
1070	149	-4.00	export	camera_session	250	Xuất qua camera, phiên #250	2026-10-07 14:02:28+07
1071	140	-3.00	export	manual	\N	Đơn DH0222 — Tạp hóa Bà Tư (Q.8)	2026-10-07 14:05:28+07
1072	119	-2.00	export	manual	\N	Đơn DH0222 — Tạp hóa Bà Tư (Q.8)	2026-10-07 14:07:28+07
1073	185	-2.00	export	manual	\N	Đơn DH0223 — Cửa hàng 24h Bình An (Q.3)	2026-10-07 15:44:52+07
1074	171	-2.00	export	manual	\N	Đơn DH0223 — Cửa hàng 24h Bình An (Q.3)	2026-10-07 15:47:52+07
1075	169	-3.00	export	manual	\N	Đơn DH0223 — Cửa hàng 24h Bình An (Q.3)	2026-10-07 15:49:52+07
1076	166	-6.00	export	manual	\N	Đơn DH0224 — Tạp hóa Chị Ngọc (Q.6)	2026-10-07 16:26:05+07
1077	177	-1.00	export	manual	\N	Đơn DH0224 — Tạp hóa Chị Ngọc (Q.6)	2026-10-07 16:31:05+07
1078	111	-4.00	export	manual	\N	Đơn DH0224 — Tạp hóa Chị Ngọc (Q.6)	2026-10-07 16:36:05+07
1079	168	-4.00	export	manual	\N	Đơn DH0224 — Tạp hóa Chị Ngọc (Q.6)	2026-10-07 16:36:05+07
1080	198	16.00	import	receipt_line	118	\N	2026-10-08 08:04:06+07
1081	135	-2.00	export	manual	\N	Đơn DH0225 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-08 08:52:55+07
1082	185	-5.00	export	camera_session	253	Xuất qua camera, phiên #253	2026-10-08 08:55:55+07
1083	168	-6.00	export	camera_session	254	Xuất qua camera, phiên #254	2026-10-08 09:01:55+07
1084	171	-2.00	export	manual	\N	Đơn DH0226 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-08 09:06:19+07
1085	139	-2.00	export	manual	\N	Đơn DH0225 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-08 09:06:55+07
1086	123	-1.00	export	manual	\N	Đơn DH0226 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-08 09:10:19+07
1087	180	-2.00	export	manual	\N	Đơn DH0225 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-08 09:12:55+07
1088	199	70.00	import	receipt_line	120	\N	2026-10-08 09:14:08+07
1089	200	23.00	import	receipt_line	119	\N	2026-10-08 09:21:29+07
1090	201	20.00	import	receipt_line	122	\N	2026-10-08 09:33:07+07
1091	202	8.00	import	receipt_line	123	\N	2026-10-08 09:38:11+07
1092	203	32.00	import	receipt_line	121	\N	2026-10-08 10:07:21+07
1093	166	-3.00	export	manual	\N	Đơn DH0227 — Siêu thị mini Gia Hân (Q.12)	2026-10-08 10:37:34+07
1094	135	-1.00	export	manual	\N	Đơn DH0227 — Siêu thị mini Gia Hân (Q.12)	2026-10-08 10:43:34+07
1095	101	-9.00	export	manual	\N	Đơn DH0228 — Nhà hàng Hương Quê (Q.10)	2026-10-08 10:58:40+07
1096	106	-1.00	export	manual	\N	Đơn DH0228 — Nhà hàng Hương Quê (Q.10)	2026-10-08 11:01:40+07
1097	142	-1.00	export	manual	\N	Đơn DH0228 — Nhà hàng Hương Quê (Q.10)	2026-10-08 11:01:40+07
1098	166	-2.00	export	manual	\N	Đơn DH0228 — Nhà hàng Hương Quê (Q.10)	2026-10-08 11:06:40+07
1099	147	-2.00	export	manual	\N	Đơn DH0229 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-08 11:18:11+07
1100	185	-3.00	export	manual	\N	Đơn DH0229 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-08 11:23:11+07
1101	121	-1.00	export	manual	\N	Đơn DH0230 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-08 11:33:41+07
1102	187	-1.00	export	manual	\N	Đơn DH0230 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-08 11:33:41+07
1103	160	-9.00	export	camera_session	260	Xuất qua camera, phiên #260	2026-10-08 11:37:41+07
1104	120	-1.00	export	manual	\N	Đơn DH0230 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-08 11:40:41+07
1105	166	-5.00	export	camera_session	261	Xuất qua camera, phiên #261	2026-10-08 11:44:41+07
1106	69	-2.00	export	camera_session	262	Xuất qua camera, phiên #262	2026-10-08 11:48:41+07
1107	124	-2.00	export	camera_session	262	Xuất qua camera, phiên #262	2026-10-08 11:48:41+07
1108	133	-4.00	export	camera_session	263	Xuất qua camera, phiên #263	2026-10-08 14:28:31+07
1109	115	-1.00	export	manual	\N	Đơn DH0231 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-08 14:30:31+07
1110	180	-4.00	export	manual	\N	Đơn DH0231 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-08 14:33:31+07
1111	124	-4.00	export	camera_session	264	Xuất qua camera, phiên #264	2026-10-08 15:27:15+07
1112	173	-2.00	export	manual	\N	Đơn DH0232 — Quán cơm Ba Miền (Gò Vấp)	2026-10-08 15:30:15+07
1113	112	-2.00	export	manual	\N	Đơn DH0232 — Quán cơm Ba Miền (Gò Vấp)	2026-10-08 15:35:15+07
1114	161	-7.00	export	camera_session	265	Xuất qua camera, phiên #265	2026-10-08 15:37:15+07
1115	23	-1.00	export	manual	\N	Đơn DH0233 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-09 09:08:02+07
1116	94	-2.00	export	manual	\N	Đơn DH0234 — Sạp Chú Hai (chợ Bình Điền)	2026-10-09 09:10:49+07
1117	142	-3.00	export	manual	\N	Đơn DH0234 — Sạp Chú Hai (chợ Bình Điền)	2026-10-09 09:13:49+07
1118	119	-3.00	export	manual	\N	Đơn DH0233 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-09 09:14:02+07
1119	133	-2.00	export	manual	\N	Đơn DH0233 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-09 09:16:02+07
1120	166	-6.00	export	manual	\N	Đơn DH0234 — Sạp Chú Hai (chợ Bình Điền)	2026-10-09 09:19:49+07
1121	175	-2.00	export	manual	\N	Đơn DH0234 — Sạp Chú Hai (chợ Bình Điền)	2026-10-09 09:24:49+07
1122	130	-2.00	export	manual	\N	Đơn DH0234 — Sạp Chú Hai (chợ Bình Điền)	2026-10-09 09:29:49+07
1123	158	-5.00	export	manual	\N	Đơn DH0235 — Đại lý Hoàng Gia (Củ Chi)	2026-10-09 09:32:43+07
1124	153	-5.00	export	camera_session	266	Xuất qua camera, phiên #266	2026-10-09 09:35:43+07
1125	119	-4.00	export	camera_session	267	Xuất qua camera, phiên #267	2026-10-09 09:38:43+07
1126	189	-1.00	export	manual	\N	Đơn DH0235 — Đại lý Hoàng Gia (Củ Chi)	2026-10-09 09:40:43+07
1127	138	-3.00	export	manual	\N	Đơn DH0236 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-09 09:57:26+07
1128	131	-2.00	export	manual	\N	Đơn DH0236 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-09 10:03:26+07
1129	204	14.00	import	receipt_line	125	\N	2026-10-09 10:05:11+07
1130	143	-1.00	export	manual	\N	Đơn DH0236 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-09 10:08:26+07
1131	131	-2.00	export	manual	\N	Đơn DH0237 — Cửa hàng Minh Châu (Bình Tân)	2026-10-09 10:09:27+07
1132	205	25.00	import	receipt_line	126	\N	2026-10-09 10:11:01+07
1133	81	-1.00	export	manual	\N	Đơn DH0237 — Cửa hàng Minh Châu (Bình Tân)	2026-10-09 10:15:27+07
1134	206	10.00	import	receipt_line	127	\N	2026-10-09 10:18:47+07
1135	137	-5.00	export	manual	\N	Đơn DH0236 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-09 10:19:26+07
1136	183	-1.00	export	manual	\N	Đơn DH0236 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-09 10:19:26+07
1137	136	-4.00	export	manual	\N	Đơn DH0237 — Cửa hàng Minh Châu (Bình Tân)	2026-10-09 10:19:27+07
1138	112	-1.00	export	manual	\N	Đơn DH0237 — Cửa hàng Minh Châu (Bình Tân)	2026-10-09 10:21:27+07
1139	174	-1.00	export	manual	\N	Đơn DH0237 — Cửa hàng Minh Châu (Bình Tân)	2026-10-09 10:21:27+07
1140	207	8.00	import	receipt_line	128	\N	2026-10-09 10:25:43+07
1141	83	-2.00	export	manual	\N	Đơn DH0237 — Cửa hàng Minh Châu (Bình Tân)	2026-10-09 10:26:27+07
1142	160	-9.00	export	camera_session	273	Xuất qua camera, phiên #273	2026-10-09 10:27:33+07
1143	175	-2.00	export	manual	\N	Đơn DH0238 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-09 10:32:33+07
1144	190	-4.00	export	manual	\N	Đơn DH0238 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-09 10:35:33+07
1145	148	-5.00	export	camera_session	274	Xuất qua camera, phiên #274	2026-10-09 10:37:33+07
1146	183	-2.00	export	manual	\N	Đơn DH0239 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-09 10:38:58+07
1147	168	-7.00	export	camera_session	275	Xuất qua camera, phiên #275	2026-10-09 10:43:58+07
1148	133	-3.00	export	manual	\N	Đơn DH0239 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-09 10:47:58+07
1149	165	-3.00	export	manual	\N	Đơn DH0239 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-09 10:50:58+07
1150	138	-3.00	export	manual	\N	Đơn DH0239 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-09 10:52:58+07
1151	163	-2.00	export	manual	\N	Đơn DH0239 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-09 10:56:58+07
1152	208	38.00	import	receipt_line	124	\N	2026-10-09 11:04:08+07
1153	143	-3.00	export	manual	\N	Đơn DH0240 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-09 11:32:20+07
1154	153	-6.00	export	camera_session	276	Xuất qua camera, phiên #276	2026-10-09 11:34:20+07
1155	204	-2.00	export	manual	\N	Đơn DH0241 — Đại lý Tân Thành (Long An)	2026-10-09 13:30:27+07
1156	109	-5.00	export	manual	\N	Đơn DH0241 — Đại lý Tân Thành (Long An)	2026-10-09 13:33:27+07
1157	143	-2.00	export	manual	\N	Đơn DH0241 — Đại lý Tân Thành (Long An)	2026-10-09 13:37:27+07
1158	148	-2.00	export	manual	\N	Đơn DH0241 — Đại lý Tân Thành (Long An)	2026-10-09 13:43:27+07
1159	173	-2.00	export	manual	\N	Đơn DH0242 — Căn tin trường THPT (Q.9)	2026-10-09 13:46:54+07
1160	169	-5.00	export	manual	\N	Đơn DH0242 — Căn tin trường THPT (Q.9)	2026-10-09 13:48:54+07
1161	204	-1.00	export	manual	\N	Đơn DH0242 — Căn tin trường THPT (Q.9)	2026-10-09 13:52:54+07
1162	171	-2.00	export	manual	\N	Đơn DH0242 — Căn tin trường THPT (Q.9)	2026-10-09 13:57:54+07
1163	160	-4.00	export	camera_session	277	Xuất qua camera, phiên #277	2026-10-09 14:48:00+07
1164	168	-8.00	export	camera_session	278	Xuất qua camera, phiên #278	2026-10-09 14:53:00+07
1165	156	-2.00	export	manual	\N	Đơn DH0243 — Sạp Chú Hai (chợ Bình Điền)	2026-10-09 14:59:00+07
1166	209	18.00	import	receipt_line	129	\N	2026-10-10 08:42:21+07
1167	168	-6.00	export	camera_session	280	Xuất qua camera, phiên #280	2026-10-10 08:43:19+07
1168	173	-1.00	export	manual	\N	Đơn DH0245 — Tạp hóa Chị Ngọc (Q.6)	2026-10-10 08:45:25+07
1169	196	-2.00	export	manual	\N	Đơn DH0244 — Tạp hóa Cô Lan (Q.7)	2026-10-10 08:47:19+07
1170	210	10.00	import	receipt_line	130	\N	2026-10-10 08:47:41+07
1171	151	-3.00	export	manual	\N	Đơn DH0245 — Tạp hóa Chị Ngọc (Q.6)	2026-10-10 08:48:25+07
1172	165	-4.00	export	manual	\N	Đơn DH0245 — Tạp hóa Chị Ngọc (Q.6)	2026-10-10 08:50:25+07
1173	183	-8.00	export	camera_session	282	Xuất qua camera, phiên #282	2026-10-10 08:53:25+07
1174	211	15.00	import	receipt_line	131	\N	2026-10-10 08:55:22+07
1175	114	-3.00	export	manual	\N	Đơn DH0245 — Tạp hóa Chị Ngọc (Q.6)	2026-10-10 08:59:25+07
1176	83	-1.00	export	manual	\N	Đơn DH0246 — Quán cà phê Góc Phố (Q.1)	2026-10-10 09:33:44+07
1177	138	-3.00	export	manual	\N	Đơn DH0246 — Quán cà phê Góc Phố (Q.1)	2026-10-10 09:37:44+07
1178	162	-3.00	export	manual	\N	Đơn DH0246 — Quán cà phê Góc Phố (Q.1)	2026-10-10 09:39:44+07
1179	210	-1.00	export	manual	\N	Đơn DH0246 — Quán cà phê Góc Phố (Q.1)	2026-10-10 09:44:44+07
1180	126	-4.00	export	camera_session	284	Xuất qua camera, phiên #284	2026-10-10 09:50:44+07
1181	185	-3.00	export	manual	\N	Đơn DH0247 — Tạp hóa Bà Tư (Q.8)	2026-10-10 10:12:46+07
1182	177	-1.00	export	manual	\N	Đơn DH0248 — Cửa hàng Minh Châu (Bình Tân)	2026-10-10 10:15:00+07
1183	109	-6.00	export	camera_session	285	Xuất qua camera, phiên #285	2026-10-10 10:17:00+07
1184	171	-3.00	export	manual	\N	Đơn DH0247 — Tạp hóa Bà Tư (Q.8)	2026-10-10 10:18:46+07
1185	179	-3.00	export	manual	\N	Đơn DH0248 — Cửa hàng Minh Châu (Bình Tân)	2026-10-10 10:19:00+07
1186	158	-2.00	export	manual	\N	Đơn DH0247 — Tạp hóa Bà Tư (Q.8)	2026-10-10 10:20:46+07
1187	186	-3.00	export	manual	\N	Đơn DH0247 — Tạp hóa Bà Tư (Q.8)	2026-10-10 10:23:46+07
1188	177	-2.00	export	manual	\N	Đơn DH0249 — Tạp hóa Chị Ngọc (Q.6)	2026-10-10 13:41:32+07
1189	147	-2.00	export	manual	\N	Đơn DH0249 — Tạp hóa Chị Ngọc (Q.6)	2026-10-10 13:44:32+07
1190	160	-5.00	export	camera_session	286	Xuất qua camera, phiên #286	2026-10-10 13:46:32+07
1191	199	-4.00	export	camera_session	286	Xuất qua camera, phiên #286	2026-10-10 13:46:32+07
1192	18	-3.00	export	manual	\N	Đơn DH0249 — Tạp hóa Chị Ngọc (Q.6)	2026-10-10 13:52:32+07
1193	149	-2.00	export	manual	\N	Đơn DH0250 — Cửa hàng Minh Châu (Bình Tân)	2026-10-10 15:51:34+07
1194	132	-2.00	export	manual	\N	Đơn DH0250 — Cửa hàng Minh Châu (Bình Tân)	2026-10-10 15:53:34+07
1195	147	-2.00	export	manual	\N	Đơn DH0250 — Cửa hàng Minh Châu (Bình Tân)	2026-10-10 15:59:34+07
1196	175	-2.00	export	manual	\N	Đơn DH0250 — Cửa hàng Minh Châu (Bình Tân)	2026-10-10 16:05:34+07
1197	139	-3.00	export	manual	\N	Đơn DH0250 — Cửa hàng Minh Châu (Bình Tân)	2026-10-10 16:08:34+07
1198	176	-3.00	export	manual	\N	Đơn DH0250 — Cửa hàng Minh Châu (Bình Tân)	2026-10-10 16:08:34+07
1199	23	-1.00	export	manual	\N	Đơn DH0251 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-12 08:43:56+07
1200	131	-3.00	export	manual	\N	Đơn DH0252 — Quán ăn Tư Béo (Q.4)	2026-10-12 08:45:02+07
1201	109	-4.00	export	camera_session	287	Xuất qua camera, phiên #287	2026-10-12 08:47:56+07
1202	203	-1.00	export	camera_session	287	Xuất qua camera, phiên #287	2026-10-12 08:47:56+07
1203	171	-1.00	export	manual	\N	Đơn DH0252 — Quán ăn Tư Béo (Q.4)	2026-10-12 08:48:02+07
1204	209	-1.00	export	manual	\N	Đơn DH0252 — Quán ăn Tư Béo (Q.4)	2026-10-12 08:48:02+07
1205	208	-6.00	export	camera_session	288	Xuất qua camera, phiên #288	2026-10-12 08:50:02+07
1206	194	-1.00	export	manual	\N	Đơn DH0251 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-12 08:52:56+07
1207	163	-3.00	export	manual	\N	Đơn DH0252 — Quán ăn Tư Béo (Q.4)	2026-10-12 08:55:02+07
1208	177	-2.00	export	manual	\N	Đơn DH0251 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-12 08:56:56+07
1209	101	-3.00	export	camera_session	289	Xuất qua camera, phiên #289	2026-10-12 09:00:56+07
1210	184	-3.00	export	camera_session	289	Xuất qua camera, phiên #289	2026-10-12 09:00:56+07
1211	199	-5.00	export	camera_session	290	Xuất qua camera, phiên #290	2026-10-12 09:01:02+07
1212	131	-1.00	export	manual	\N	Đơn DH0251 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-12 09:05:56+07
1213	179	-4.00	export	manual	\N	Đơn DH0253 — Đại lý Hoàng Gia (Củ Chi)	2026-10-12 09:15:57+07
1214	173	-2.00	export	manual	\N	Đơn DH0253 — Đại lý Hoàng Gia (Củ Chi)	2026-10-12 09:21:57+07
1215	199	-2.00	export	manual	\N	Đơn DH0253 — Đại lý Hoàng Gia (Củ Chi)	2026-10-12 09:25:57+07
1216	199	-6.00	export	manual	\N	Đơn DH0254 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-12 09:50:59+07
1217	140	-6.00	export	manual	\N	Đơn DH0255 — Đại lý Hoàng Gia (Củ Chi)	2026-10-12 09:53:52+07
1218	187	-5.00	export	camera_session	291	Xuất qua camera, phiên #291	2026-10-12 09:55:59+07
1219	152	-2.00	export	manual	\N	Đơn DH0255 — Đại lý Hoàng Gia (Củ Chi)	2026-10-12 09:56:52+07
1220	129	-11.00	export	camera_session	292	Xuất qua camera, phiên #292	2026-10-12 10:00:59+07
1221	162	-2.00	export	manual	\N	Đơn DH0255 — Đại lý Hoàng Gia (Củ Chi)	2026-10-12 10:02:52+07
1222	199	-13.00	export	camera_session	293	Xuất qua camera, phiên #293	2026-10-12 10:08:52+07
1223	173	-1.00	export	manual	\N	Đơn DH0256 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-12 10:10:05+07
1224	81	-2.00	export	manual	\N	Đơn DH0256 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-12 10:15:05+07
1225	129	-3.00	export	manual	\N	Đơn DH0255 — Đại lý Hoàng Gia (Củ Chi)	2026-10-12 10:16:52+07
1226	201	-1.00	export	manual	\N	Đơn DH0255 — Đại lý Hoàng Gia (Củ Chi)	2026-10-12 10:16:52+07
1227	212	14.00	import	receipt_line	132	\N	2026-10-12 10:17:24+07
1228	116	-1.00	export	manual	\N	Đơn DH0256 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-12 10:19:05+07
1229	213	25.00	import	receipt_line	133	\N	2026-10-12 10:22:50+07
1230	177	-2.00	export	manual	\N	Đơn DH0257 — Sạp Chú Hai (chợ Bình Điền)	2026-10-12 10:49:22+07
1231	184	-10.00	export	camera_session	296	Xuất qua camera, phiên #296	2026-10-12 10:54:22+07
1232	201	-2.00	export	manual	\N	Đơn DH0258 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-12 11:02:30+07
1233	148	-4.00	export	manual	\N	Đơn DH0257 — Sạp Chú Hai (chợ Bình Điền)	2026-10-12 11:05:22+07
1234	120	-2.00	export	manual	\N	Đơn DH0258 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-12 11:06:30+07
1235	168	-5.00	export	manual	\N	Đơn DH0258 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-12 11:10:30+07
1236	127	-1.00	export	manual	\N	Đơn DH0259 — Quán cơm Ba Miền (Gò Vấp)	2026-10-12 11:32:22+07
1237	178	-1.00	export	manual	\N	Đơn DH0259 — Quán cơm Ba Miền (Gò Vấp)	2026-10-12 11:32:22+07
1238	162	-1.00	export	manual	\N	Đơn DH0259 — Quán cơm Ba Miền (Gò Vấp)	2026-10-12 11:34:22+07
1239	149	-3.00	export	manual	\N	Đơn DH0260 — Tạp hóa Bà Tư (Q.8)	2026-10-12 13:45:07+07
1240	148	-4.00	export	camera_session	297	Xuất qua camera, phiên #297	2026-10-12 13:45:24+07
1241	180	-2.00	export	manual	\N	Đơn DH0261 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-12 13:48:24+07
1242	138	-2.00	export	manual	\N	Đơn DH0260 — Tạp hóa Bà Tư (Q.8)	2026-10-12 13:50:07+07
1243	169	-5.00	export	camera_session	298	Xuất qua camera, phiên #298	2026-10-12 13:51:15+07
1244	203	-4.00	export	manual	\N	Đơn DH0260 — Tạp hóa Bà Tư (Q.8)	2026-10-12 13:52:07+07
1245	176	-2.00	export	manual	\N	Đơn DH0261 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-12 13:54:24+07
1246	85	-1.00	export	manual	\N	Đơn DH0260 — Tạp hóa Bà Tư (Q.8)	2026-10-12 13:55:07+07
1247	172	-1.00	export	manual	\N	Đơn DH0260 — Tạp hóa Bà Tư (Q.8)	2026-10-12 13:55:07+07
1248	138	-2.00	export	manual	\N	Đơn DH0262 — Siêu thị mini Gia Hân (Q.12)	2026-10-12 13:56:15+07
1249	168	-3.00	export	manual	\N	Đơn DH0262 — Siêu thị mini Gia Hân (Q.12)	2026-10-12 14:02:15+07
1250	199	-4.00	export	manual	\N	Đơn DH0263 — Sạp Chú Hai (chợ Bình Điền)	2026-10-12 14:05:51+07
1251	204	-2.00	export	manual	\N	Đơn DH0262 — Siêu thị mini Gia Hân (Q.12)	2026-10-12 14:08:15+07
1252	138	-2.00	export	manual	\N	Đơn DH0263 — Sạp Chú Hai (chợ Bình Điền)	2026-10-12 14:09:51+07
1253	184	-3.00	export	manual	\N	Đơn DH0264 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-12 14:22:43+07
1254	198	-1.00	export	manual	\N	Đơn DH0264 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-12 14:27:43+07
1255	130	-1.00	export	manual	\N	Đơn DH0265 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-12 14:31:35+07
1256	182	-1.00	export	manual	\N	Đơn DH0265 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-12 14:31:35+07
1257	83	-2.00	export	manual	\N	Đơn DH0264 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-12 14:33:43+07
1258	133	-4.00	export	manual	\N	Đơn DH0266 — Sạp Chú Hai (chợ Bình Điền)	2026-10-12 14:35:26+07
1259	154	-1.00	export	manual	\N	Đơn DH0265 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-12 14:37:35+07
1260	203	-5.00	export	manual	\N	Đơn DH0264 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-12 14:39:43+07
1261	184	-4.00	export	camera_session	299	Xuất qua camera, phiên #299	2026-10-12 14:40:35+07
1262	159	-3.00	export	manual	\N	Đơn DH0266 — Sạp Chú Hai (chợ Bình Điền)	2026-10-12 14:41:26+07
1263	83	-2.00	export	manual	\N	Đơn DH0265 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-12 14:43:35+07
1264	180	-6.00	export	camera_session	300	Xuất qua camera, phiên #300	2026-10-12 14:43:43+07
1265	96	-2.00	export	manual	\N	Đơn DH0267 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-12 14:45:17+07
1266	179	-2.00	export	manual	\N	Đơn DH0266 — Sạp Chú Hai (chợ Bình Điền)	2026-10-12 14:46:26+07
1267	194	-1.00	export	manual	\N	Đơn DH0267 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-12 14:48:17+07
1268	189	-1.00	export	manual	\N	Đơn DH0268 — Quán cà phê Góc Phố (Q.1)	2026-10-12 16:03:28+07
1269	179	-3.00	export	manual	\N	Đơn DH0268 — Quán cà phê Góc Phố (Q.1)	2026-10-12 16:07:28+07
1270	158	-2.00	export	manual	\N	Đơn DH0268 — Quán cà phê Góc Phố (Q.1)	2026-10-12 16:11:28+07
1271	172	-2.00	export	manual	\N	Đơn DH0269 — Quán cơm Ba Miền (Gò Vấp)	2026-10-12 16:12:34+07
1272	208	-3.00	export	manual	\N	Đơn DH0268 — Quán cà phê Góc Phố (Q.1)	2026-10-12 16:14:28+07
1273	176	-4.00	export	camera_session	301	Xuất qua camera, phiên #301	2026-10-12 16:17:34+07
1274	192	-1.00	export	manual	\N	Đơn DH0268 — Quán cà phê Góc Phố (Q.1)	2026-10-12 16:20:28+07
1275	186	-2.00	export	manual	\N	Đơn DH0268 — Quán cà phê Góc Phố (Q.1)	2026-10-12 16:22:28+07
1276	214	15.00	import	receipt_line	134	\N	2026-10-13 07:54:11+07
1277	215	20.00	import	receipt_line	135	\N	2026-10-13 07:59:09+07
1278	216	20.00	import	receipt_line	136	\N	2026-10-13 08:05:55+07
1279	179	-2.00	export	manual	\N	Đơn DH0270 — Đại lý Hoàng Gia (Củ Chi)	2026-10-13 08:40:17+07
1280	96	-2.00	export	manual	\N	Đơn DH0270 — Đại lý Hoàng Gia (Củ Chi)	2026-10-13 08:44:17+07
1281	190	-4.00	export	manual	\N	Đơn DH0270 — Đại lý Hoàng Gia (Củ Chi)	2026-10-13 08:49:17+07
1282	192	-4.00	export	manual	\N	Đơn DH0270 — Đại lý Hoàng Gia (Củ Chi)	2026-10-13 08:54:17+07
1283	140	-5.00	export	camera_session	305	Xuất qua camera, phiên #305	2026-10-13 09:00:17+07
1284	138	-3.00	export	camera_session	307	Xuất qua camera, phiên #307	2026-10-13 09:08:17+07
1285	217	70.00	import	receipt_line	138	\N	2026-10-13 09:11:10+07
1286	185	-2.00	export	manual	\N	Đơn DH0271 — Sạp Chú Hai (chợ Bình Điền)	2026-10-13 09:11:17+07
1287	131	-3.00	export	manual	\N	Đơn DH0272 — Tạp hóa Bà Tư (Q.8)	2026-10-13 09:12:23+07
1288	159	-2.00	export	manual	\N	Đơn DH0272 — Tạp hóa Bà Tư (Q.8)	2026-10-13 09:14:23+07
1289	134	-2.00	export	manual	\N	Đơn DH0272 — Tạp hóa Bà Tư (Q.8)	2026-10-13 09:14:23+07
1290	218	35.00	import	receipt_line	137	\N	2026-10-13 09:15:22+07
1291	186	-2.00	export	manual	\N	Đơn DH0271 — Sạp Chú Hai (chợ Bình Điền)	2026-10-13 09:16:17+07
1292	219	20.00	import	receipt_line	139	\N	2026-10-13 09:18:38+07
1293	220	12.00	import	receipt_line	140	\N	2026-10-13 09:30:13+07
1294	210	-1.00	export	manual	\N	Đơn DH0273 — Nhà hàng Hương Quê (Q.10)	2026-10-13 10:41:34+07
1295	149	-1.00	export	manual	\N	Đơn DH0273 — Nhà hàng Hương Quê (Q.10)	2026-10-13 10:43:34+07
1296	208	-3.00	export	manual	\N	Đơn DH0274 — Tạp hóa Chị Ngọc (Q.6)	2026-10-13 10:47:03+07
1297	133	-2.00	export	manual	\N	Đơn DH0273 — Nhà hàng Hương Quê (Q.10)	2026-10-13 10:48:34+07
1298	213	-1.00	export	manual	\N	Đơn DH0273 — Nhà hàng Hương Quê (Q.10)	2026-10-13 10:48:34+07
1299	135	-2.00	export	manual	\N	Đơn DH0274 — Tạp hóa Chị Ngọc (Q.6)	2026-10-13 10:49:03+07
1300	199	-4.00	export	manual	\N	Đơn DH0273 — Nhà hàng Hương Quê (Q.10)	2026-10-13 10:52:34+07
1301	135	-2.00	export	manual	\N	Đơn DH0273 — Nhà hàng Hương Quê (Q.10)	2026-10-13 10:55:34+07
1302	191	-3.00	export	manual	\N	Đơn DH0275 — Siêu thị mini Gia Hân (Q.12)	2026-10-13 11:21:49+07
1303	169	-3.00	export	manual	\N	Đơn DH0275 — Siêu thị mini Gia Hân (Q.12)	2026-10-13 11:23:49+07
1304	191	-1.00	export	manual	\N	Đơn DH0276 — Sạp Chú Hai (chợ Bình Điền)	2026-10-13 14:18:05+07
1305	96	-2.00	export	manual	\N	Đơn DH0276 — Sạp Chú Hai (chợ Bình Điền)	2026-10-13 14:21:05+07
1306	198	-3.00	export	manual	\N	Đơn DH0276 — Sạp Chú Hai (chợ Bình Điền)	2026-10-13 14:24:05+07
1307	173	-4.00	export	camera_session	313	Xuất qua camera, phiên #313	2026-10-13 14:28:29+07
1308	208	-4.00	export	camera_session	314	Xuất qua camera, phiên #314	2026-10-13 14:32:29+07
1309	219	-2.00	export	manual	\N	Đơn DH0278 — Cửa hàng Minh Châu (Bình Tân)	2026-10-13 14:46:30+07
1310	184	-6.00	export	camera_session	315	Xuất qua camera, phiên #315	2026-10-13 14:49:30+07
1311	134	-2.00	export	manual	\N	Đơn DH0278 — Cửa hàng Minh Châu (Bình Tân)	2026-10-13 14:54:30+07
1312	140	-2.00	export	manual	\N	Đơn DH0278 — Cửa hàng Minh Châu (Bình Tân)	2026-10-13 15:00:30+07
1313	198	-2.00	export	manual	\N	Đơn DH0279 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-13 16:23:24+07
1314	201	-2.00	export	manual	\N	Đơn DH0280 — Quán cà phê Góc Phố (Q.1)	2026-10-13 16:28:20+07
1315	167	-2.00	export	manual	\N	Đơn DH0279 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-13 16:30:24+07
1316	212	-3.00	export	manual	\N	Đơn DH0280 — Quán cà phê Góc Phố (Q.1)	2026-10-13 16:31:20+07
1317	174	-2.00	export	manual	\N	Đơn DH0280 — Quán cà phê Góc Phố (Q.1)	2026-10-13 16:34:20+07
1318	86	-4.00	export	camera_session	316	Xuất qua camera, phiên #316	2026-10-13 16:34:24+07
1319	175	-2.00	export	manual	\N	Đơn DH0279 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-13 16:40:24+07
1320	174	-1.00	export	manual	\N	Đơn DH0279 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-13 16:43:24+07
1321	221	6.00	import	receipt_line	141	\N	2026-10-14 08:27:48+07
1322	222	18.00	import	receipt_line	142	\N	2026-10-14 08:32:56+07
1323	223	30.00	import	receipt_line	143	\N	2026-10-14 08:38:16+07
1324	224	10.00	import	receipt_line	144	\N	2026-10-14 08:41:52+07
1325	196	-3.00	export	manual	\N	Đơn DH0282 — Quán cà phê Góc Phố (Q.1)	2026-10-14 08:44:08+07
1326	177	-2.00	export	manual	\N	Đơn DH0281 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-14 08:44:45+07
1327	141	-1.00	export	manual	\N	Đơn DH0281 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-14 08:44:45+07
1328	141	-1.00	export	manual	\N	Đơn DH0282 — Quán cà phê Góc Phố (Q.1)	2026-10-14 08:46:08+07
1329	215	-1.00	export	manual	\N	Đơn DH0282 — Quán cà phê Góc Phố (Q.1)	2026-10-14 08:48:08+07
1330	225	14.00	import	receipt_line	145	\N	2026-10-14 08:48:32+07
1331	187	-2.00	export	manual	\N	Đơn DH0281 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-14 08:50:45+07
1332	226	8.00	import	receipt_line	146	\N	2026-10-14 08:52:10+07
1333	209	-2.00	export	manual	\N	Đơn DH0283 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-14 08:57:19+07
1334	220	-2.00	export	manual	\N	Đơn DH0284 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-14 08:57:25+07
1335	208	-4.00	export	camera_session	323	Xuất qua camera, phiên #323	2026-10-14 08:59:25+07
1336	227	8.00	import	receipt_line	147	\N	2026-10-14 08:59:47+07
1337	215	-6.00	export	manual	\N	Đơn DH0283 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-14 09:02:19+07
1338	190	-2.00	export	manual	\N	Đơn DH0284 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-14 09:05:25+07
1339	228	8.00	import	receipt_line	148	\N	2026-10-14 09:06:51+07
1340	168	-5.00	export	manual	\N	Đơn DH0283 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-14 09:08:19+07
1341	203	-3.00	export	manual	\N	Đơn DH0285 — Tạp hóa Chị Ngọc (Q.6)	2026-10-14 09:16:36+07
1342	200	-5.00	export	manual	\N	Đơn DH0285 — Tạp hóa Chị Ngọc (Q.6)	2026-10-14 09:22:36+07
1343	154	-2.00	export	manual	\N	Đơn DH0285 — Tạp hóa Chị Ngọc (Q.6)	2026-10-14 09:27:36+07
1344	190	-1.00	export	manual	\N	Đơn DH0285 — Tạp hóa Chị Ngọc (Q.6)	2026-10-14 09:31:36+07
1345	135	-1.00	export	manual	\N	Đơn DH0285 — Tạp hóa Chị Ngọc (Q.6)	2026-10-14 09:36:36+07
1346	220	-3.00	export	manual	\N	Đơn DH0286 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-14 10:04:08+07
1347	189	-1.00	export	manual	\N	Đơn DH0286 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-14 10:07:08+07
1348	96	-2.00	export	manual	\N	Đơn DH0286 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-14 10:09:08+07
1349	18	-2.00	export	manual	\N	Đơn DH0287 — Quán cà phê Góc Phố (Q.1)	2026-10-14 10:45:25+07
1350	219	-5.00	export	camera_session	326	Xuất qua camera, phiên #326	2026-10-14 10:50:25+07
1351	203	-3.00	export	manual	\N	Đơn DH0288 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-14 11:02:30+07
1352	189	-3.00	export	manual	\N	Đơn DH0289 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-14 11:03:06+07
1353	173	-5.00	export	manual	\N	Đơn DH0290 — Siêu thị mini Gia Hân (Q.12)	2026-10-14 11:04:13+07
1354	174	-1.00	export	manual	\N	Đơn DH0288 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-14 11:04:30+07
1355	183	-4.00	export	manual	\N	Đơn DH0288 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-14 11:07:30+07
1356	164	-2.00	export	manual	\N	Đơn DH0289 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-14 11:09:06+07
1357	220	-2.00	export	manual	\N	Đơn DH0290 — Siêu thị mini Gia Hân (Q.12)	2026-10-14 11:10:13+07
1358	141	-1.00	export	manual	\N	Đơn DH0289 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-14 11:15:06+07
1359	191	-3.00	export	manual	\N	Đơn DH0288 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-14 11:15:30+07
1360	192	-3.00	export	manual	\N	Đơn DH0291 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-14 11:30:48+07
1361	197	-4.00	export	manual	\N	Đơn DH0291 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-14 11:35:48+07
1362	153	-2.00	export	manual	\N	Đơn DH0291 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-14 11:37:48+07
1363	164	-2.00	export	manual	\N	Đơn DH0291 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-14 11:42:48+07
1364	180	-4.00	export	camera_session	327	Xuất qua camera, phiên #327	2026-10-14 13:34:26+07
1365	180	-3.00	export	manual	\N	Đơn DH0293 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-14 13:35:46+07
1366	152	-1.00	export	manual	\N	Đơn DH0293 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-14 13:38:46+07
1367	219	-4.00	export	camera_session	328	Xuất qua camera, phiên #328	2026-10-14 13:39:26+07
1368	222	-1.00	export	manual	\N	Đơn DH0292 — Cửa hàng 24h Bình An (Q.3)	2026-10-14 13:42:26+07
1369	96	-2.00	export	manual	\N	Đơn DH0292 — Cửa hàng 24h Bình An (Q.3)	2026-10-14 13:47:26+07
1370	83	-1.00	export	manual	\N	Đơn DH0294 — Cửa hàng Minh Châu (Bình Tân)	2026-10-14 13:59:09+07
1371	181	-2.00	export	manual	\N	Đơn DH0294 — Cửa hàng Minh Châu (Bình Tân)	2026-10-14 13:59:09+07
1372	209	-6.00	export	camera_session	329	Xuất qua camera, phiên #329	2026-10-14 14:05:09+07
1373	220	-3.00	export	manual	\N	Đơn DH0294 — Cửa hàng Minh Châu (Bình Tân)	2026-10-14 14:09:09+07
1374	211	-2.00	export	manual	\N	Đơn DH0294 — Cửa hàng Minh Châu (Bình Tân)	2026-10-14 14:15:09+07
1375	194	-2.00	export	manual	\N	Đơn DH0294 — Cửa hàng Minh Châu (Bình Tân)	2026-10-14 14:21:09+07
1376	81	-2.00	export	camera_session	330	Xuất qua camera, phiên #330	2026-10-14 14:24:09+07
1377	188	-3.00	export	camera_session	330	Xuất qua camera, phiên #330	2026-10-14 14:24:09+07
1378	172	-2.00	export	manual	\N	Đơn DH0295 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-14 14:36:00+07
1379	199	-4.00	export	camera_session	331	Xuất qua camera, phiên #331	2026-10-14 14:41:00+07
1380	184	-4.00	export	manual	\N	Đơn DH0296 — Nhà hàng Hương Quê (Q.10)	2026-10-14 14:42:12+07
1381	219	-2.00	export	manual	\N	Đơn DH0296 — Nhà hàng Hương Quê (Q.10)	2026-10-14 14:45:12+07
1382	141	-1.00	export	manual	\N	Đơn DH0295 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-14 14:46:00+07
1383	203	-5.00	export	manual	\N	Đơn DH0296 — Nhà hàng Hương Quê (Q.10)	2026-10-14 14:47:12+07
1384	163	-1.00	export	manual	\N	Đơn DH0295 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-14 14:50:00+07
1385	191	-1.00	export	manual	\N	Đơn DH0296 — Nhà hàng Hương Quê (Q.10)	2026-10-14 14:52:12+07
1386	209	-1.00	export	manual	\N	Đơn DH0297 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-14 15:20:58+07
1387	156	-3.00	export	manual	\N	Đơn DH0297 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-14 15:24:58+07
1388	96	-4.00	export	camera_session	332	Xuất qua camera, phiên #332	2026-10-14 15:30:58+07
1389	211	-3.00	export	manual	\N	Đơn DH0298 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-14 15:34:05+07
1390	208	-4.00	export	camera_session	333	Xuất qua camera, phiên #333	2026-10-14 15:35:58+07
1391	190	-2.00	export	manual	\N	Đơn DH0298 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-14 15:36:05+07
1392	222	-1.00	export	manual	\N	Đơn DH0297 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-14 15:37:58+07
1393	210	-1.00	export	manual	\N	Đơn DH0298 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-14 15:39:05+07
1394	181	-2.00	export	manual	\N	Đơn DH0299 — Đại lý Hoàng Gia (Củ Chi)	2026-10-14 16:07:31+07
1395	222	-3.00	export	manual	\N	Đơn DH0299 — Đại lý Hoàng Gia (Củ Chi)	2026-10-14 16:11:31+07
1396	158	-5.00	export	manual	\N	Đơn DH0299 — Đại lý Hoàng Gia (Củ Chi)	2026-10-14 16:17:31+07
1397	194	-6.00	export	manual	\N	Đơn DH0299 — Đại lý Hoàng Gia (Củ Chi)	2026-10-14 16:21:31+07
1398	229	18.00	import	receipt_line	149	\N	2026-10-15 08:08:43+07
1399	230	30.00	import	receipt_line	150	\N	2026-10-15 08:16:16+07
1400	231	40.00	import	receipt_line	151	\N	2026-10-15 08:23:44+07
1401	232	70.00	import	receipt_line	152	\N	2026-10-15 08:32:03+07
1402	233	30.00	import	receipt_line	153	\N	2026-10-15 08:36:24+07
1403	192	-3.00	export	manual	\N	Đơn DH0300 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-15 08:38:36+07
1404	180	-3.00	export	manual	\N	Đơn DH0300 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-15 08:40:36+07
1405	234	14.00	import	receipt_line	154	\N	2026-10-15 08:41:44+07
1406	197	-3.00	export	manual	\N	Đơn DH0300 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-15 08:44:36+07
1407	235	20.00	import	receipt_line	155	\N	2026-10-15 08:48:25+07
1408	236	20.00	import	receipt_line	156	\N	2026-10-15 08:57:19+07
1409	208	-3.00	export	manual	\N	Đơn DH0301 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-15 08:58:29+07
1410	204	-2.00	export	manual	\N	Đơn DH0301 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-15 09:02:29+07
1411	18	-3.00	export	manual	\N	Đơn DH0301 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-15 09:05:29+07
1412	196	-3.00	export	manual	\N	Đơn DH0301 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-15 09:09:29+07
1413	197	-1.00	export	manual	\N	Đơn DH0302 — Cửa hàng 24h Bình An (Q.3)	2026-10-15 09:28:00+07
1414	237	15.00	import	receipt_line	157	\N	2026-10-15 09:30:56+07
1415	136	-3.00	export	camera_session	343	Xuất qua camera, phiên #343	2026-10-15 09:33:00+07
1416	155	-5.00	export	camera_session	343	Xuất qua camera, phiên #343	2026-10-15 09:33:00+07
1417	230	-1.00	export	manual	\N	Đơn DH0302 — Cửa hàng 24h Bình An (Q.3)	2026-10-15 09:35:00+07
1418	187	-1.00	export	manual	\N	Đơn DH0302 — Cửa hàng 24h Bình An (Q.3)	2026-10-15 09:39:00+07
1419	18	-5.00	export	manual	\N	Đơn DH0302 — Cửa hàng 24h Bình An (Q.3)	2026-10-15 09:44:00+07
1420	178	-2.00	export	manual	\N	Đơn DH0302 — Cửa hàng 24h Bình An (Q.3)	2026-10-15 09:47:00+07
1421	204	-1.00	export	manual	\N	Đơn DH0303 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-15 10:17:16+07
1422	168	-6.00	export	camera_session	344	Xuất qua camera, phiên #344	2026-10-15 10:21:16+07
1423	217	-2.00	export	camera_session	344	Xuất qua camera, phiên #344	2026-10-15 10:21:16+07
1424	189	-3.00	export	manual	\N	Đơn DH0304 — Tạp hóa Chị Ngọc (Q.6)	2026-10-15 10:30:14+07
1425	163	-1.00	export	manual	\N	Đơn DH0304 — Tạp hóa Chị Ngọc (Q.6)	2026-10-15 10:33:14+07
1426	191	-3.00	export	manual	\N	Đơn DH0304 — Tạp hóa Chị Ngọc (Q.6)	2026-10-15 10:37:14+07
1427	155	-2.00	export	manual	\N	Đơn DH0305 — Tạp hóa Cô Lan (Q.7)	2026-10-15 10:40:10+07
1428	217	-3.00	export	manual	\N	Đơn DH0305 — Tạp hóa Cô Lan (Q.7)	2026-10-15 10:46:10+07
1429	208	-3.00	export	manual	\N	Đơn DH0305 — Tạp hóa Cô Lan (Q.7)	2026-10-15 10:48:10+07
1430	172	-2.00	export	manual	\N	Đơn DH0305 — Tạp hóa Cô Lan (Q.7)	2026-10-15 10:52:10+07
1431	148	-1.00	export	manual	\N	Đơn DH0305 — Tạp hóa Cô Lan (Q.7)	2026-10-15 10:56:10+07
1432	223	-3.00	export	manual	\N	Đơn DH0305 — Tạp hóa Cô Lan (Q.7)	2026-10-15 10:56:10+07
1433	23	-4.00	export	camera_session	345	Xuất qua camera, phiên #345	2026-10-15 11:07:42+07
1434	193	-1.00	export	camera_session	345	Xuất qua camera, phiên #345	2026-10-15 11:07:42+07
1435	218	-1.00	export	manual	\N	Đơn DH0306 — Đại lý Hoàng Gia (Củ Chi)	2026-10-15 11:11:42+07
1436	200	-2.00	export	manual	\N	Đơn DH0306 — Đại lý Hoàng Gia (Củ Chi)	2026-10-15 11:16:42+07
1437	180	-1.00	export	camera_session	346	Xuất qua camera, phiên #346	2026-10-15 11:21:42+07
1438	108	-3.00	export	camera_session	346	Xuất qua camera, phiên #346	2026-10-15 11:21:42+07
1439	223	-5.00	export	manual	\N	Đơn DH0307 — Đại lý Phát Lộc (Hóc Môn)	2026-10-15 13:32:54+07
1440	182	-2.00	export	manual	\N	Đơn DH0307 — Đại lý Phát Lộc (Hóc Môn)	2026-10-15 13:37:54+07
1441	169	-3.00	export	manual	\N	Đơn DH0307 — Đại lý Phát Lộc (Hóc Môn)	2026-10-15 13:41:54+07
1442	189	-2.00	export	manual	\N	Đơn DH0308 — Đại lý Phát Lộc (Hóc Môn)	2026-10-15 13:47:22+07
1443	193	-2.00	export	manual	\N	Đơn DH0309 — Quán cà phê Góc Phố (Q.1)	2026-10-15 13:50:08+07
1444	169	-4.00	export	manual	\N	Đơn DH0308 — Đại lý Phát Lộc (Hóc Môn)	2026-10-15 13:53:22+07
1445	135	-1.00	export	manual	\N	Đơn DH0309 — Quán cà phê Góc Phố (Q.1)	2026-10-15 13:55:08+07
1446	155	-3.00	export	manual	\N	Đơn DH0308 — Đại lý Phát Lộc (Hóc Môn)	2026-10-15 13:58:22+07
1447	203	-11.00	export	manual	\N	Đơn DH0309 — Quán cà phê Góc Phố (Q.1)	2026-10-15 13:59:08+07
1448	231	-1.00	export	manual	\N	Đơn DH0309 — Quán cà phê Góc Phố (Q.1)	2026-10-15 13:59:08+07
1449	174	-2.00	export	manual	\N	Đơn DH0308 — Đại lý Phát Lộc (Hóc Môn)	2026-10-15 14:00:22+07
1450	141	-2.00	export	manual	\N	Đơn DH0309 — Quán cà phê Góc Phố (Q.1)	2026-10-15 14:02:08+07
1451	217	-6.00	export	manual	\N	Đơn DH0309 — Quán cà phê Góc Phố (Q.1)	2026-10-15 14:05:08+07
1452	195	-2.00	export	manual	\N	Đơn DH0310 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-15 14:16:28+07
1453	230	-2.00	export	manual	\N	Đơn DH0310 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-15 14:22:28+07
1454	186	-2.00	export	manual	\N	Đơn DH0310 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-15 14:25:28+07
1455	108	-2.00	export	manual	\N	Đơn DH0310 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-15 14:30:28+07
1456	231	-6.00	export	manual	\N	Đơn DH0311 — Đại lý Hoàng Gia (Củ Chi)	2026-10-15 14:46:46+07
1457	220	-2.00	export	manual	\N	Đơn DH0311 — Đại lý Hoàng Gia (Củ Chi)	2026-10-15 14:52:46+07
1458	162	-1.00	export	manual	\N	Đơn DH0311 — Đại lý Hoàng Gia (Củ Chi)	2026-10-15 14:52:46+07
1459	187	-1.00	export	manual	\N	Đơn DH0311 — Đại lý Hoàng Gia (Củ Chi)	2026-10-15 14:58:46+07
1460	224	-1.00	export	manual	\N	Đơn DH0311 — Đại lý Hoàng Gia (Củ Chi)	2026-10-15 14:58:46+07
1461	213	-3.00	export	manual	\N	Đơn DH0312 — Cửa hàng Minh Châu (Bình Tân)	2026-10-15 15:02:23+07
1462	162	-2.00	export	manual	\N	Đơn DH0312 — Cửa hàng Minh Châu (Bình Tân)	2026-10-15 15:05:23+07
1463	217	-2.00	export	camera_session	347	Xuất qua camera (ghi đè lệch số): Đếm lại bằng tay đúng số camera, phiếu ghi nhầm	2026-10-15 15:05:46+07
1464	215	-2.00	export	manual	\N	Đơn DH0312 — Cửa hàng Minh Châu (Bình Tân)	2026-10-15 15:08:23+07
1465	211	-2.00	export	manual	\N	Đơn DH0312 — Cửa hàng Minh Châu (Bình Tân)	2026-10-15 15:12:23+07
1466	123	-2.00	export	manual	\N	Đơn DH0312 — Cửa hàng Minh Châu (Bình Tân)	2026-10-15 15:15:23+07
1467	172	-2.00	export	manual	\N	Đơn DH0313 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-15 15:39:09+07
1468	211	-2.00	export	manual	\N	Đơn DH0313 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-15 15:43:09+07
1469	183	-4.00	export	camera_session	348	Xuất qua camera, phiên #348	2026-10-15 15:49:09+07
1470	132	-2.00	export	manual	\N	Đơn DH0314 — Nhà hàng Hương Quê (Q.10)	2026-10-16 08:50:56+07
1471	172	-2.00	export	manual	\N	Đơn DH0314 — Nhà hàng Hương Quê (Q.10)	2026-10-16 08:55:56+07
1472	196	-2.00	export	camera_session	349	Xuất qua camera, phiên #349	2026-10-16 09:13:49+07
1473	150	-2.00	export	camera_session	349	Xuất qua camera, phiên #349	2026-10-16 09:13:49+07
1474	156	-3.00	export	manual	\N	Đơn DH0315 — Cửa hàng 24h Bình An (Q.3)	2026-10-16 09:16:49+07
1475	238	30.00	import	receipt_line	161	\N	2026-10-16 09:52:25+07
1476	239	18.00	import	receipt_line	158	\N	2026-10-16 09:56:14+07
1477	181	-2.00	export	manual	\N	Đơn DH0316 — Đại lý Phát Lộc (Hóc Môn)	2026-10-16 10:00:55+07
1478	240	16.00	import	receipt_line	162	\N	2026-10-16 10:01:00+07
1479	241	8.00	import	receipt_line	159	\N	2026-10-16 10:02:12+07
1480	232	-6.00	export	manual	\N	Đơn DH0316 — Đại lý Phát Lộc (Hóc Môn)	2026-10-16 10:02:55+07
1481	123	-2.00	export	manual	\N	Đơn DH0316 — Đại lý Phát Lộc (Hóc Môn)	2026-10-16 10:08:55+07
1482	242	60.00	import	receipt_line	163	\N	2026-10-16 10:10:34+07
1483	243	8.00	import	receipt_line	160	\N	2026-10-16 10:10:38+07
1484	169	-4.00	export	camera_session	356	Xuất qua camera, phiên #356	2026-10-16 10:11:55+07
1485	189	-2.00	export	manual	\N	Đơn DH0316 — Đại lý Phát Lộc (Hóc Môn)	2026-10-16 10:14:55+07
1486	135	-1.00	export	camera_session	357	Xuất qua camera, phiên #357	2026-10-16 10:19:55+07
1487	206	-7.00	export	camera_session	357	Xuất qua camera, phiên #357	2026-10-16 10:19:55+07
1488	191	-2.00	export	manual	\N	Đơn DH0317 — Đại lý Phát Lộc (Hóc Môn)	2026-10-16 10:28:47+07
1489	123	-1.00	export	manual	\N	Đơn DH0317 — Đại lý Phát Lộc (Hóc Môn)	2026-10-16 10:31:47+07
1490	207	-2.00	export	manual	\N	Đơn DH0317 — Đại lý Phát Lộc (Hóc Môn)	2026-10-16 10:31:47+07
1491	182	-3.00	export	manual	\N	Đơn DH0317 — Đại lý Phát Lộc (Hóc Môn)	2026-10-16 10:33:47+07
1492	241	-3.00	export	manual	\N	Đơn DH0317 — Đại lý Phát Lộc (Hóc Môn)	2026-10-16 10:37:47+07
1493	192	-3.00	export	manual	\N	Đơn DH0318 — Tạp hóa Cô Lan (Q.7)	2026-10-16 11:08:39+07
1494	200	-4.00	export	camera_session	358	Xuất qua camera, phiên #358	2026-10-16 11:12:39+07
1495	186	-3.00	export	camera_session	359	Xuất qua camera, phiên #359	2026-10-16 11:15:27+07
1496	146	-2.00	export	camera_session	359	Xuất qua camera, phiên #359	2026-10-16 11:15:27+07
1497	175	-2.00	export	manual	\N	Đơn DH0318 — Tạp hóa Cô Lan (Q.7)	2026-10-16 11:16:39+07
1498	209	-2.00	export	manual	\N	Đơn DH0319 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-16 11:21:27+07
1499	191	-2.00	export	manual	\N	Đơn DH0319 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-16 11:27:27+07
1500	150	-2.00	export	manual	\N	Đơn DH0319 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-16 11:31:27+07
1501	182	-1.00	export	manual	\N	Đơn DH0320 — Sạp Chú Hai (chợ Bình Điền)	2026-10-16 13:38:41+07
1502	192	-2.00	export	manual	\N	Đơn DH0320 — Sạp Chú Hai (chợ Bình Điền)	2026-10-16 13:41:41+07
1503	169	-3.00	export	camera_session	360	Xuất qua camera, phiên #360	2026-10-16 13:43:41+07
1504	144	-7.00	export	camera_session	360	Xuất qua camera, phiên #360	2026-10-16 13:43:41+07
1505	179	-6.00	export	camera_session	361	Xuất qua camera, phiên #361	2026-10-16 13:47:41+07
1506	218	-3.00	export	manual	\N	Đơn DH0320 — Sạp Chú Hai (chợ Bình Điền)	2026-10-16 13:50:41+07
1507	244	18.00	import	receipt_line	164	\N	2026-10-17 08:46:01+07
1508	245	14.00	import	receipt_line	165	\N	2026-10-17 08:50:55+07
1509	246	14.00	import	receipt_line	166	\N	2026-10-17 08:56:03+07
1510	247	16.00	import	receipt_line	167	\N	2026-10-17 09:02:16+07
1511	248	20.00	import	receipt_line	168	\N	2026-10-17 09:06:56+07
1512	249	12.00	import	receipt_line	169	\N	2026-10-17 09:13:38+07
1513	250	15.00	import	receipt_line	170	\N	2026-10-17 09:20:29+07
1514	223	-1.00	export	manual	\N	Đơn DH0321 — Cửa hàng 24h Bình An (Q.3)	2026-10-17 09:23:03+07
1515	222	-1.00	export	manual	\N	Đơn DH0321 — Cửa hàng 24h Bình An (Q.3)	2026-10-17 09:28:03+07
1516	214	-2.00	export	manual	\N	Đơn DH0321 — Cửa hàng 24h Bình An (Q.3)	2026-10-17 09:34:03+07
1517	174	-4.00	export	manual	\N	Đơn DH0322 — Đại lý Hoàng Gia (Củ Chi)	2026-10-17 10:00:42+07
1518	208	-4.00	export	manual	\N	Đơn DH0322 — Đại lý Hoàng Gia (Củ Chi)	2026-10-17 10:03:42+07
1519	211	-2.00	export	manual	\N	Đơn DH0322 — Đại lý Hoàng Gia (Củ Chi)	2026-10-17 10:08:42+07
1520	228	-1.00	export	manual	\N	Đơn DH0323 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-17 11:09:49+07
1521	18	-3.00	export	camera_session	369	Xuất qua camera, phiên #369	2026-10-17 11:11:49+07
1522	170	-1.00	export	camera_session	369	Xuất qua camera, phiên #369	2026-10-17 11:11:49+07
1523	229	-1.00	export	manual	\N	Đơn DH0323 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-17 11:15:49+07
1524	229	-3.00	export	manual	\N	Đơn DH0324 — Quán cơm Ba Miền (Gò Vấp)	2026-10-17 11:35:15+07
1525	232	-5.00	export	camera_session	370	Xuất qua camera, phiên #370	2026-10-17 11:41:15+07
1526	178	-3.00	export	manual	\N	Đơn DH0324 — Quán cơm Ba Miền (Gò Vấp)	2026-10-17 11:45:15+07
1527	153	-3.00	export	manual	\N	Đơn DH0324 — Quán cơm Ba Miền (Gò Vấp)	2026-10-17 11:51:15+07
1528	191	-2.00	export	manual	\N	Đơn DH0324 — Quán cơm Ba Miền (Gò Vấp)	2026-10-17 11:56:15+07
1529	175	-2.00	export	manual	\N	Đơn DH0324 — Quán cơm Ba Miền (Gò Vấp)	2026-10-17 12:02:15+07
1530	214	-1.00	export	manual	\N	Đơn DH0325 — Quán cà phê Góc Phố (Q.1)	2026-10-19 08:36:46+07
1531	193	-3.00	export	manual	\N	Đơn DH0325 — Quán cà phê Góc Phố (Q.1)	2026-10-19 08:42:46+07
1532	208	-4.00	export	manual	\N	Đơn DH0325 — Quán cà phê Góc Phố (Q.1)	2026-10-19 08:47:46+07
1533	231	-2.00	export	manual	\N	Đơn DH0325 — Quán cà phê Góc Phố (Q.1)	2026-10-19 08:49:46+07
1534	182	-3.00	export	manual	\N	Đơn DH0326 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-19 08:56:11+07
1535	198	-2.00	export	manual	\N	Đơn DH0327 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-19 08:56:58+07
1536	244	-4.00	export	camera_session	371	Xuất qua camera, phiên #371	2026-10-19 09:01:11+07
1537	153	-2.00	export	manual	\N	Đơn DH0328 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-19 09:02:12+07
1538	238	-3.00	export	manual	\N	Đơn DH0327 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-19 09:02:58+07
1539	231	-10.00	export	camera_session	372	Xuất qua camera, phiên #372	2026-10-19 09:05:11+07
1540	229	-1.00	export	manual	\N	Đơn DH0327 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-19 09:05:58+07
1541	192	-2.00	export	manual	\N	Đơn DH0328 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-19 09:08:12+07
1542	166	-8.00	export	camera_session	373	Xuất qua camera, phiên #373	2026-10-19 09:09:58+07
1543	214	-2.00	export	manual	\N	Đơn DH0328 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-19 09:11:12+07
1544	206	-2.00	export	manual	\N	Đơn DH0327 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-19 09:11:58+07
1545	132	-1.00	export	manual	\N	Đơn DH0328 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-19 09:16:12+07
1546	251	25.00	import	receipt_line	171	\N	2026-10-19 09:22:06+07
1547	252	14.00	import	receipt_line	172	\N	2026-10-19 09:32:04+07
1548	217	-5.00	export	camera_session	376	Xuất qua camera, phiên #376	2026-10-19 10:09:27+07
1549	215	-4.00	export	camera_session	377	Xuất qua camera, phiên #377	2026-10-19 10:15:27+07
1550	182	-2.00	export	manual	\N	Đơn DH0329 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-19 10:19:27+07
1551	144	-3.00	export	manual	\N	Đơn DH0330 — Đại lý Tân Thành (Long An)	2026-10-19 10:29:08+07
1552	175	-4.00	export	manual	\N	Đơn DH0330 — Đại lý Tân Thành (Long An)	2026-10-19 10:35:08+07
1553	217	-6.00	export	camera_session	378	Xuất qua camera, phiên #378	2026-10-19 10:38:08+07
1554	86	-1.00	export	manual	\N	Đơn DH0331 — Sạp Chú Hai (chợ Bình Điền)	2026-10-19 10:41:21+07
1555	215	-4.00	export	manual	\N	Đơn DH0330 — Đại lý Tân Thành (Long An)	2026-10-19 10:44:08+07
1556	174	-2.00	export	manual	\N	Đơn DH0332 — Quán cơm Ba Miền (Gò Vấp)	2026-10-19 10:45:41+07
1557	232	-8.00	export	manual	\N	Đơn DH0331 — Sạp Chú Hai (chợ Bình Điền)	2026-10-19 10:47:21+07
1558	236	-1.00	export	manual	\N	Đơn DH0330 — Đại lý Tân Thành (Long An)	2026-10-19 10:48:08+07
1559	230	-1.00	export	manual	\N	Đơn DH0332 — Quán cơm Ba Miền (Gò Vấp)	2026-10-19 10:48:41+07
1560	244	-1.00	export	manual	\N	Đơn DH0330 — Đại lý Tân Thành (Long An)	2026-10-19 10:53:08+07
1561	213	-4.00	export	camera_session	379	Xuất qua camera, phiên #379	2026-10-19 10:54:41+07
1562	178	-3.00	export	manual	\N	Đơn DH0333 — Tạp hóa Bà Tư (Q.8)	2026-10-19 11:08:13+07
1563	164	-1.00	export	manual	\N	Đơn DH0333 — Tạp hóa Bà Tư (Q.8)	2026-10-19 11:13:13+07
1564	236	-3.00	export	manual	\N	Đơn DH0333 — Tạp hóa Bà Tư (Q.8)	2026-10-19 11:17:13+07
1565	217	-2.00	export	manual	\N	Đơn DH0333 — Tạp hóa Bà Tư (Q.8)	2026-10-19 11:22:13+07
1566	251	-5.00	export	manual	\N	Đơn DH0333 — Tạp hóa Bà Tư (Q.8)	2026-10-19 11:24:13+07
1567	163	-1.00	export	manual	\N	Đơn DH0333 — Tạp hóa Bà Tư (Q.8)	2026-10-19 11:26:13+07
1568	179	-3.00	export	manual	\N	Đơn DH0334 — Đại lý Hoàng Gia (Củ Chi)	2026-10-19 11:33:59+07
1569	198	-4.00	export	camera_session	380	Xuất qua camera, phiên #380	2026-10-19 11:37:59+07
1570	175	-1.00	export	manual	\N	Đơn DH0335 — Sạp Chú Hai (chợ Bình Điền)	2026-10-19 13:26:32+07
1571	205	-1.00	export	manual	\N	Đơn DH0335 — Sạp Chú Hai (chợ Bình Điền)	2026-10-19 13:30:32+07
1572	241	-3.00	export	manual	\N	Đơn DH0335 — Sạp Chú Hai (chợ Bình Điền)	2026-10-19 13:33:32+07
1573	166	-4.00	export	manual	\N	Đơn DH0336 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-19 14:39:12+07
1574	238	-3.00	export	manual	\N	Đơn DH0336 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-19 14:41:12+07
1575	211	-2.00	export	manual	\N	Đơn DH0336 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-19 14:46:12+07
1576	253	50.00	import	receipt_line	173	\N	2026-10-20 09:12:27+07
1577	254	50.00	import	receipt_line	174	\N	2026-10-20 09:21:21+07
1578	255	15.00	import	receipt_line	175	\N	2026-10-20 09:56:10+07
1579	178	-3.00	export	manual	\N	Đơn DH0337 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-20 10:05:32+07
1580	217	-12.00	export	camera_session	384	Xuất qua camera, phiên #384	2026-10-20 10:06:37+07
1581	158	-3.00	export	manual	\N	Đơn DH0339 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-20 10:10:19+07
1582	174	-2.00	export	manual	\N	Đơn DH0337 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-20 10:11:32+07
1583	205	-2.00	export	manual	\N	Đơn DH0338 — Tạp hóa Cô Lan (Q.7)	2026-10-20 10:11:37+07
1584	246	-2.00	export	manual	\N	Đơn DH0339 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-20 10:14:19+07
1585	210	-2.00	export	manual	\N	Đơn DH0337 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-20 10:16:32+07
1586	195	-3.00	export	manual	\N	Đơn DH0339 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-20 10:18:19+07
1587	222	-1.00	export	manual	\N	Đơn DH0337 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-20 10:19:32+07
1588	232	-6.00	export	manual	\N	Đơn DH0339 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-20 10:21:19+07
1589	86	-2.00	export	camera_session	385	Xuất qua camera, phiên #385	2026-10-20 10:25:32+07
1590	216	-3.00	export	camera_session	385	Xuất qua camera, phiên #385	2026-10-20 10:25:32+07
1591	189	-3.00	export	manual	\N	Đơn DH0339 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-20 10:26:19+07
1592	219	-2.00	export	manual	\N	Đơn DH0339 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-20 10:30:19+07
1593	108	-3.00	export	manual	\N	Đơn DH0337 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-20 10:31:32+07
1594	253	-7.00	export	camera_session	386	Xuất qua camera, phiên #386	2026-10-20 10:42:17+07
1595	244	-2.00	export	manual	\N	Đơn DH0340 — Sạp Chú Hai (chợ Bình Điền)	2026-10-20 10:47:17+07
1596	254	-5.00	export	camera_session	387	Xuất qua camera, phiên #387	2026-10-20 10:49:17+07
1597	218	-5.00	export	manual	\N	Đơn DH0340 — Sạp Chú Hai (chợ Bình Điền)	2026-10-20 10:54:17+07
1598	209	-1.00	export	manual	\N	Đơn DH0340 — Sạp Chú Hai (chợ Bình Điền)	2026-10-20 10:56:17+07
1599	170	-5.00	export	camera_session	388	Xuất qua camera, phiên #388	2026-10-20 10:59:17+07
1600	241	-2.00	export	manual	\N	Đơn DH0341 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-20 11:16:49+07
1601	206	-1.00	export	manual	\N	Đơn DH0341 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-20 11:19:49+07
1602	211	-2.00	export	manual	\N	Đơn DH0341 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-20 11:25:49+07
1603	113	-1.00	export	manual	\N	Đơn DH0341 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-20 11:25:49+07
1604	152	-2.00	export	manual	\N	Đơn DH0342 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-20 14:44:54+07
1605	218	-2.00	export	manual	\N	Đơn DH0342 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-20 14:50:54+07
1606	178	-1.00	export	manual	\N	Đơn DH0343 — Căn tin trường THPT (Q.9)	2026-10-20 14:58:01+07
1607	228	-1.00	export	manual	\N	Đơn DH0343 — Căn tin trường THPT (Q.9)	2026-10-20 15:01:01+07
1608	184	-4.00	export	manual	\N	Đơn DH0343 — Căn tin trường THPT (Q.9)	2026-10-20 15:04:01+07
1609	216	-3.00	export	manual	\N	Đơn DH0344 — Quán ăn Tư Béo (Q.4)	2026-10-20 15:25:09+07
1610	232	-8.00	export	manual	\N	Đơn DH0344 — Quán ăn Tư Béo (Q.4)	2026-10-20 15:27:09+07
1611	184	-2.00	export	manual	\N	Đơn DH0344 — Quán ăn Tư Béo (Q.4)	2026-10-20 15:31:09+07
1612	244	-1.00	export	manual	\N	Đơn DH0344 — Quán ăn Tư Béo (Q.4)	2026-10-20 15:36:09+07
1613	205	-4.00	export	camera_session	389	Xuất qua camera, phiên #389	2026-10-20 15:39:09+07
1614	218	-2.00	export	manual	\N	Đơn DH0344 — Quán ăn Tư Béo (Q.4)	2026-10-20 15:44:09+07
1615	232	-8.00	export	manual	\N	Đơn DH0345 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-20 16:07:54+07
1616	172	-1.00	export	manual	\N	Đơn DH0345 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-20 16:12:54+07
1617	245	-1.00	export	manual	\N	Đơn DH0345 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-20 16:12:54+07
1618	223	-4.00	export	manual	\N	Đơn DH0345 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-20 16:14:54+07
1619	175	-1.00	export	camera_session	390	Xuất qua camera, phiên #390	2026-10-20 16:20:54+07
1620	248	-3.00	export	camera_session	390	Xuất qua camera, phiên #390	2026-10-20 16:20:54+07
1621	204	-4.00	export	manual	\N	Đơn DH0346 — Quán cơm Ba Miền (Gò Vấp)	2026-10-20 16:32:06+07
1622	195	-2.00	export	manual	\N	Đơn DH0346 — Quán cơm Ba Miền (Gò Vấp)	2026-10-20 16:34:06+07
1623	182	-3.00	export	manual	\N	Đơn DH0346 — Quán cơm Ba Miền (Gò Vấp)	2026-10-20 16:40:06+07
1624	162	-1.00	export	manual	\N	Đơn DH0346 — Quán cơm Ba Miền (Gò Vấp)	2026-10-20 16:43:06+07
1625	190	-2.00	export	manual	\N	Đơn DH0347 — Đại lý Phát Lộc (Hóc Môn)	2026-10-21 09:01:47+07
1626	231	-3.00	export	manual	\N	Đơn DH0347 — Đại lý Phát Lộc (Hóc Môn)	2026-10-21 09:05:47+07
1627	256	8.00	import	receipt_line	176	\N	2026-10-21 09:06:36+07
1628	154	-3.00	export	manual	\N	Đơn DH0347 — Đại lý Phát Lộc (Hóc Môn)	2026-10-21 09:08:47+07
1629	257	14.00	import	receipt_line	177	\N	2026-10-21 09:11:21+07
1630	210	-3.00	export	manual	\N	Đơn DH0347 — Đại lý Phát Lộc (Hóc Môn)	2026-10-21 09:11:47+07
1631	195	-3.00	export	camera_session	393	Xuất qua camera, phiên #393	2026-10-21 09:17:47+07
1632	223	-4.00	export	camera_session	395	Xuất qua camera, phiên #395	2026-10-21 09:20:01+07
1633	258	14.00	import	receipt_line	178	\N	2026-10-21 09:21:56+07
1634	259	14.00	import	receipt_line	179	\N	2026-10-21 09:22:35+07
1635	258	-2.00	export	manual	\N	Đơn DH0347 — Đại lý Phát Lộc (Hóc Môn)	2026-10-21 09:23:47+07
1636	193	-3.00	export	manual	\N	Đơn DH0348 — Đại lý Phát Lộc (Hóc Môn)	2026-10-21 09:25:01+07
1637	253	-3.00	export	manual	\N	Đơn DH0349 — Sạp Chú Hai (chợ Bình Điền)	2026-10-21 09:29:48+07
1638	260	22.00	import	receipt_line	180	\N	2026-10-21 09:31:08+07
1639	228	-5.00	export	camera_session	399	Xuất qua camera, phiên #399	2026-10-21 09:34:48+07
1640	261	18.00	import	receipt_line	181	\N	2026-10-21 09:36:02+07
1641	209	-2.00	export	manual	\N	Đơn DH0349 — Sạp Chú Hai (chợ Bình Điền)	2026-10-21 09:36:48+07
1642	214	-1.00	export	manual	\N	Đơn DH0349 — Sạp Chú Hai (chợ Bình Điền)	2026-10-21 09:40:48+07
1643	262	18.00	import	receipt_line	186	\N	2026-10-21 09:43:22+07
1644	178	-2.00	export	manual	\N	Đơn DH0350 — Đại lý Tân Thành (Long An)	2026-10-21 09:45:50+07
1645	263	16.00	import	receipt_line	183	\N	2026-10-21 09:49:25+07
1646	264	12.00	import	receipt_line	187	\N	2026-10-21 09:49:53+07
1647	217	-6.00	export	camera_session	405	Xuất qua camera, phiên #405	2026-10-21 09:50:50+07
1648	238	-5.00	export	camera_session	406	Xuất qua camera, phiên #406	2026-10-21 09:53:50+07
1649	265	12.00	import	receipt_line	184	\N	2026-10-21 09:54:41+07
1650	266	10.00	import	receipt_line	188	\N	2026-10-21 09:56:36+07
1651	267	12.00	import	receipt_line	185	\N	2026-10-21 10:00:35+07
1652	268	8.00	import	receipt_line	189	\N	2026-10-21 10:05:48+07
1653	269	10.00	import	receipt_line	182	\N	2026-10-21 10:10:35+07
1654	270	8.00	import	receipt_line	190	\N	2026-10-21 10:14:01+07
1655	271	8.00	import	receipt_line	191	\N	2026-10-21 10:21:01+07
1656	223	-3.00	export	manual	\N	Đơn DH0351 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-21 10:25:01+07
1657	254	-3.00	export	manual	\N	Đơn DH0351 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-21 10:27:01+07
1658	182	-4.00	export	manual	\N	Đơn DH0351 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-21 10:29:01+07
1659	222	-1.00	export	manual	\N	Đơn DH0352 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-21 10:45:29+07
1660	205	-5.00	export	camera_session	413	Xuất qua camera, phiên #413	2026-10-21 10:50:29+07
1661	260	-3.00	export	manual	\N	Đơn DH0352 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-21 10:52:29+07
1662	179	-1.00	export	manual	\N	Đơn DH0353 — Cửa hàng 24h Bình An (Q.3)	2026-10-21 11:22:47+07
1663	231	-7.00	export	manual	\N	Đơn DH0353 — Cửa hàng 24h Bình An (Q.3)	2026-10-21 11:28:47+07
1664	236	-3.00	export	manual	\N	Đơn DH0354 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-21 14:30:25+07
1665	218	-3.00	export	manual	\N	Đơn DH0354 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-21 14:32:25+07
1666	223	-3.00	export	manual	\N	Đơn DH0354 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-21 14:36:25+07
1667	162	-2.00	export	manual	\N	Đơn DH0354 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-21 14:40:25+07
1668	230	-4.00	export	manual	\N	Đơn DH0355 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-21 15:28:32+07
1669	182	-5.00	export	manual	\N	Đơn DH0355 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-21 15:30:32+07
1670	272	40.00	import	receipt_line	192	\N	2026-10-22 08:15:58+07
1671	248	-3.00	export	manual	\N	Đơn DH0356 — Sạp Chú Hai (chợ Bình Điền)	2026-10-22 08:33:23+07
1672	198	-2.00	export	manual	\N	Đơn DH0356 — Sạp Chú Hai (chợ Bình Điền)	2026-10-22 08:39:23+07
1673	216	-2.00	export	manual	\N	Đơn DH0356 — Sạp Chú Hai (chợ Bình Điền)	2026-10-22 08:43:23+07
1674	245	-2.00	export	manual	\N	Đơn DH0356 — Sạp Chú Hai (chợ Bình Điền)	2026-10-22 08:46:23+07
1675	158	-1.00	export	manual	\N	Đơn DH0357 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-22 09:24:38+07
1676	179	-1.00	export	manual	\N	Đơn DH0357 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-22 09:29:38+07
1677	235	-6.00	export	manual	\N	Đơn DH0357 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-22 09:29:38+07
1678	216	-3.00	export	manual	\N	Đơn DH0357 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-22 09:32:38+07
1679	215	-2.00	export	manual	\N	Đơn DH0358 — Đại lý Tân Thành (Long An)	2026-10-22 10:11:51+07
1680	273	16.00	import	receipt_line	193	\N	2026-10-22 10:13:22+07
1681	184	-4.00	export	manual	\N	Đơn DH0358 — Đại lý Tân Thành (Long An)	2026-10-22 10:16:51+07
1682	274	40.00	import	receipt_line	194	\N	2026-10-22 10:19:37+07
1683	217	-7.00	export	camera_session	417	Xuất qua camera, phiên #417	2026-10-22 10:19:51+07
1684	191	-2.00	export	manual	\N	Đơn DH0359 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-22 10:49:17+07
1685	217	-4.00	export	manual	\N	Đơn DH0359 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-22 10:53:17+07
1686	231	-4.00	export	camera_session	418	Xuất qua camera, phiên #418	2026-10-22 10:59:17+07
1687	181	-1.00	export	manual	\N	Đơn DH0360 — Tạp hóa Bà Tư (Q.8)	2026-10-22 11:33:47+07
1688	174	-1.00	export	manual	\N	Đơn DH0360 — Tạp hóa Bà Tư (Q.8)	2026-10-22 11:35:47+07
1689	231	-2.00	export	manual	\N	Đơn DH0360 — Tạp hóa Bà Tư (Q.8)	2026-10-22 11:40:47+07
1690	269	-4.00	export	camera_session	419	Xuất qua camera, phiên #419	2026-10-22 11:45:47+07
1691	232	-3.00	export	manual	\N	Đơn DH0360 — Tạp hóa Bà Tư (Q.8)	2026-10-22 11:49:47+07
1692	260	-3.00	export	manual	\N	Đơn DH0360 — Tạp hóa Bà Tư (Q.8)	2026-10-22 11:52:47+07
1693	224	-2.00	export	manual	\N	Đơn DH0361 — Căn tin trường THPT (Q.9)	2026-10-22 13:27:18+07
1694	216	-5.00	export	camera_session	420	Xuất qua camera, phiên #420	2026-10-22 13:29:18+07
1695	254	-3.00	export	manual	\N	Đơn DH0361 — Căn tin trường THPT (Q.9)	2026-10-22 13:34:18+07
1696	108	-2.00	export	manual	\N	Đơn DH0362 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-22 13:50:51+07
1697	258	-1.00	export	manual	\N	Đơn DH0362 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-22 13:53:51+07
1698	162	-1.00	export	manual	\N	Đơn DH0363 — Đại lý Phát Lộc (Hóc Môn)	2026-10-22 14:06:52+07
1699	207	-2.00	export	manual	\N	Đơn DH0363 — Đại lý Phát Lộc (Hóc Môn)	2026-10-22 14:12:52+07
1700	209	-1.00	export	manual	\N	Đơn DH0363 — Đại lý Phát Lộc (Hóc Môn)	2026-10-22 14:18:52+07
1701	193	-1.00	export	manual	\N	Đơn DH0363 — Đại lý Phát Lộc (Hóc Môn)	2026-10-22 14:20:52+07
1702	222	-2.00	export	manual	\N	Đơn DH0364 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-22 14:39:50+07
1703	254	-3.00	export	manual	\N	Đơn DH0364 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-22 14:44:50+07
1704	193	-2.00	export	manual	\N	Đơn DH0364 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-22 14:50:50+07
1705	164	-2.00	export	manual	\N	Đơn DH0365 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-22 15:02:33+07
1706	219	-3.00	export	manual	\N	Đơn DH0365 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-22 15:05:33+07
1707	158	-3.00	export	manual	\N	Đơn DH0365 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-22 15:09:33+07
1708	271	-1.00	export	manual	\N	Đơn DH0366 — Quán ăn Tư Béo (Q.4)	2026-10-23 08:56:22+07
1709	239	-1.00	export	manual	\N	Đơn DH0366 — Quán ăn Tư Béo (Q.4)	2026-10-23 08:58:22+07
1710	275	60.00	import	receipt_line	195	\N	2026-10-23 09:06:48+07
1711	276	20.00	import	receipt_line	196	\N	2026-10-23 09:11:31+07
1712	113	-3.00	export	manual	\N	Đơn DH0367 — Quán cơm Ba Miền (Gò Vấp)	2026-10-23 09:59:45+07
1713	132	-1.00	export	manual	\N	Đơn DH0367 — Quán cơm Ba Miền (Gò Vấp)	2026-10-23 10:04:45+07
1714	202	-1.00	export	manual	\N	Đơn DH0367 — Quán cơm Ba Miền (Gò Vấp)	2026-10-23 10:04:45+07
1715	235	-5.00	export	camera_session	425	Xuất qua camera, phiên #425	2026-10-23 10:06:45+07
1716	251	-2.00	export	manual	\N	Đơn DH0368 — Cửa hàng Minh Châu (Bình Tân)	2026-10-23 10:06:47+07
1717	230	-2.00	export	manual	\N	Đơn DH0367 — Quán cơm Ba Miền (Gò Vấp)	2026-10-23 10:08:45+07
1718	248	-2.00	export	manual	\N	Đơn DH0368 — Cửa hàng Minh Châu (Bình Tân)	2026-10-23 10:09:47+07
1719	269	-2.00	export	manual	\N	Đơn DH0367 — Quán cơm Ba Miền (Gò Vấp)	2026-10-23 10:11:45+07
1720	254	-3.00	export	manual	\N	Đơn DH0369 — Tạp hóa Bà Tư (Q.8)	2026-10-23 10:19:34+07
1721	188	-2.00	export	manual	\N	Đơn DH0369 — Tạp hóa Bà Tư (Q.8)	2026-10-23 10:22:34+07
1722	277	25.00	import	receipt_line	197	\N	2026-10-23 10:30:15+07
1723	254	-2.00	export	manual	\N	Đơn DH0370 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-23 10:32:36+07
1724	215	-1.00	export	manual	\N	Đơn DH0370 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-23 10:34:36+07
1725	257	-3.00	export	manual	\N	Đơn DH0371 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-23 10:42:05+07
1726	218	-4.00	export	camera_session	427	Xuất qua camera, phiên #427	2026-10-23 10:47:05+07
1727	263	-2.00	export	manual	\N	Đơn DH0372 — Tạp hóa Chị Ngọc (Q.6)	2026-10-23 10:53:47+07
1728	170	-4.00	export	manual	\N	Đơn DH0372 — Tạp hóa Chị Ngọc (Q.6)	2026-10-23 10:56:47+07
1729	230	-1.00	export	manual	\N	Đơn DH0372 — Tạp hóa Chị Ngọc (Q.6)	2026-10-23 10:59:47+07
1730	216	-1.00	export	manual	\N	Đơn DH0372 — Tạp hóa Chị Ngọc (Q.6)	2026-10-23 11:04:47+07
1731	188	-2.00	export	manual	\N	Đơn DH0372 — Tạp hóa Chị Ngọc (Q.6)	2026-10-23 11:09:47+07
1732	190	-2.00	export	manual	\N	Đơn DH0373 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-23 11:11:33+07
1733	162	-2.00	export	manual	\N	Đơn DH0373 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-23 11:17:33+07
1734	240	-1.00	export	manual	\N	Đơn DH0373 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-23 11:17:33+07
1735	235	-3.00	export	manual	\N	Đơn DH0373 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-23 11:19:33+07
1736	244	-2.00	export	manual	\N	Đơn DH0374 — Đại lý Phát Lộc (Hóc Môn)	2026-10-23 15:56:59+07
1737	231	-3.00	export	manual	\N	Đơn DH0374 — Đại lý Phát Lộc (Hóc Môn)	2026-10-23 15:59:59+07
1738	258	-2.00	export	manual	\N	Đơn DH0374 — Đại lý Phát Lộc (Hóc Môn)	2026-10-23 16:05:59+07
1739	278	35.00	import	receipt_line	198	\N	2026-10-24 08:04:13+07
1740	279	8.00	import	receipt_line	200	\N	2026-10-24 08:17:32+07
1741	280	18.00	import	receipt_line	199	\N	2026-10-24 08:56:45+07
1742	263	-1.00	export	manual	\N	Đơn DH0375 — Cửa hàng Minh Châu (Bình Tân)	2026-10-24 09:52:08+07
1743	232	-6.00	export	camera_session	431	Xuất qua camera, phiên #431	2026-10-24 09:54:08+07
1744	233	-3.00	export	manual	\N	Đơn DH0375 — Cửa hàng Minh Châu (Bình Tân)	2026-10-24 09:57:08+07
1745	230	-2.00	export	manual	\N	Đơn DH0376 — Tạp hóa Chị Ngọc (Q.6)	2026-10-24 10:03:10+07
1746	236	-2.00	export	manual	\N	Đơn DH0376 — Tạp hóa Chị Ngọc (Q.6)	2026-10-24 10:09:10+07
1747	235	-6.00	export	camera_session	432	Xuất qua camera, phiên #432	2026-10-24 11:07:30+07
1748	163	-2.00	export	manual	\N	Đơn DH0377 — Tạp hóa Chị Ngọc (Q.6)	2026-10-24 11:11:30+07
1749	217	-5.00	export	manual	\N	Đơn DH0377 — Tạp hóa Chị Ngọc (Q.6)	2026-10-24 11:15:30+07
1750	244	-2.00	export	manual	\N	Đơn DH0377 — Tạp hóa Chị Ngọc (Q.6)	2026-10-24 11:21:30+07
1751	249	-2.00	export	manual	\N	Đơn DH0378 — Quán ăn Tư Béo (Q.4)	2026-10-24 13:50:42+07
1752	257	-2.00	export	manual	\N	Đơn DH0378 — Quán ăn Tư Béo (Q.4)	2026-10-24 13:54:42+07
1753	236	-3.00	export	manual	\N	Đơn DH0378 — Quán ăn Tư Béo (Q.4)	2026-10-24 13:59:42+07
1754	184	-3.00	export	manual	\N	Đơn DH0378 — Quán ăn Tư Béo (Q.4)	2026-10-24 14:04:42+07
1755	163	-1.00	export	manual	\N	Đơn DH0379 — Tạp hóa Chị Ngọc (Q.6)	2026-10-24 16:31:01+07
1756	181	-1.00	export	manual	\N	Đơn DH0379 — Tạp hóa Chị Ngọc (Q.6)	2026-10-24 16:35:01+07
1757	170	-2.00	export	manual	\N	Đơn DH0379 — Tạp hóa Chị Ngọc (Q.6)	2026-10-24 16:38:01+07
1758	248	-2.00	export	manual	\N	Đơn DH0380 — Sạp Chú Hai (chợ Bình Điền)	2026-10-26 08:41:36+07
1759	281	10.00	import	receipt_line	201	\N	2026-10-26 08:47:28+07
1760	254	-10.00	export	camera_session	434	Xuất qua camera, phiên #434	2026-10-26 08:47:36+07
1761	282	30.00	import	receipt_line	202	\N	2026-10-26 08:56:02+07
1762	248	-2.00	export	manual	\N	Đơn DH0381 — Nhà hàng Hương Quê (Q.10)	2026-10-26 09:13:38+07
1763	191	-1.00	export	manual	\N	Đơn DH0381 — Nhà hàng Hương Quê (Q.10)	2026-10-26 09:20:38+07
1764	218	-3.00	export	manual	\N	Đơn DH0382 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 09:28:49+07
1765	251	-2.00	export	manual	\N	Đơn DH0382 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 09:30:49+07
1766	236	-2.00	export	manual	\N	Đơn DH0382 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 09:36:49+07
1767	254	-4.00	export	manual	\N	Đơn DH0382 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 09:40:49+07
1768	261	-1.00	export	manual	\N	Đơn DH0382 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 09:42:49+07
1769	229	-2.00	export	manual	\N	Đơn DH0382 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 09:47:49+07
1770	164	-1.00	export	manual	\N	Đơn DH0383 — Tạp hóa Chị Ngọc (Q.6)	2026-10-26 09:52:08+07
1771	182	-4.00	export	camera_session	436	Xuất qua camera, phiên #436	2026-10-26 09:58:08+07
1772	233	-2.00	export	manual	\N	Đơn DH0383 — Tạp hóa Chị Ngọc (Q.6)	2026-10-26 10:03:08+07
1773	249	-3.00	export	manual	\N	Đơn DH0383 — Tạp hóa Chị Ngọc (Q.6)	2026-10-26 10:05:08+07
1774	207	-1.00	export	manual	\N	Đơn DH0384 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-26 10:38:10+07
1775	249	-3.00	export	manual	\N	Đơn DH0384 — Cửa hàng Thanh Tâm (Tân Phú)	2026-10-26 10:43:10+07
1776	244	-2.00	export	manual	\N	Đơn DH0385 — Tạp hóa Cô Lan (Q.7)	2026-10-26 10:48:34+07
1777	198	-1.00	export	manual	\N	Đơn DH0386 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-26 10:50:26+07
1778	184	-6.00	export	camera_session	437	Xuất qua camera, phiên #437	2026-10-26 10:53:34+07
1779	258	-1.00	export	manual	\N	Đơn DH0386 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-26 10:54:26+07
1780	213	-5.00	export	manual	\N	Đơn DH0387 — Tạp hóa Chị Ngọc (Q.6)	2026-10-26 15:18:49+07
1781	229	-3.00	export	manual	\N	Đơn DH0388 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 15:20:33+07
1782	170	-6.00	export	camera_session	438	Xuất qua camera, phiên #438	2026-10-26 15:22:49+07
1783	164	-1.00	export	manual	\N	Đơn DH0388 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 15:24:33+07
1784	237	-6.00	export	manual	\N	Đơn DH0388 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 15:30:33+07
1785	204	-2.00	export	manual	\N	Đơn DH0389 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 15:35:58+07
1786	264	-1.00	export	manual	\N	Đơn DH0389 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 15:35:58+07
1787	170	-7.00	export	camera_session	439	Xuất qua camera, phiên #439	2026-10-26 15:40:58+07
1788	233	-4.00	export	manual	\N	Đơn DH0389 — Siêu thị mini Gia Hân (Q.12)	2026-10-26 15:42:58+07
1789	258	-4.00	export	camera_session	440	Xuất qua camera, phiên #440	2026-10-26 15:45:58+07
1790	152	-3.00	export	manual	\N	Đơn DH0390 — Nhà hàng Hương Quê (Q.10)	2026-10-26 16:09:06+07
1791	202	-2.00	export	manual	\N	Đơn DH0390 — Nhà hàng Hương Quê (Q.10)	2026-10-26 16:15:06+07
1792	164	-2.00	export	manual	\N	Đơn DH0390 — Nhà hàng Hương Quê (Q.10)	2026-10-26 16:17:06+07
1793	113	-1.00	export	manual	\N	Đơn DH0390 — Nhà hàng Hương Quê (Q.10)	2026-10-26 16:21:06+07
1794	250	-1.00	export	manual	\N	Đơn DH0390 — Nhà hàng Hương Quê (Q.10)	2026-10-26 16:21:06+07
1795	249	-3.00	export	manual	\N	Đơn DH0390 — Nhà hàng Hương Quê (Q.10)	2026-10-26 16:26:06+07
1796	271	-2.00	export	manual	\N	Đơn DH0390 — Nhà hàng Hương Quê (Q.10)	2026-10-26 16:30:06+07
1797	283	45.00	import	receipt_line	203	\N	2026-10-27 09:15:01+07
1798	284	20.00	import	receipt_line	205	\N	2026-10-27 09:16:37+07
1799	285	25.00	import	receipt_line	204	\N	2026-10-27 09:22:12+07
1800	286	14.00	import	receipt_line	206	\N	2026-10-27 09:25:18+07
1801	287	20.00	import	receipt_line	207	\N	2026-10-27 09:33:05+07
1802	257	-2.00	export	manual	\N	Đơn DH0391 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-27 09:33:22+07
1803	238	-5.00	export	manual	\N	Đơn DH0391 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-27 09:38:22+07
1804	152	-2.00	export	manual	\N	Đơn DH0391 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-27 09:41:22+07
1805	240	-2.00	export	manual	\N	Đơn DH0391 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-27 09:43:22+07
1806	205	-2.00	export	manual	\N	Đơn DH0391 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-27 09:46:22+07
1807	217	-3.00	export	manual	\N	Đơn DH0392 — Quán ăn Tư Béo (Q.4)	2026-10-27 10:17:30+07
1808	231	-2.00	export	manual	\N	Đơn DH0392 — Quán ăn Tư Béo (Q.4)	2026-10-27 10:22:30+07
1809	254	-6.00	export	camera_session	446	Xuất qua camera, phiên #446	2026-10-27 10:26:30+07
1810	278	-3.00	export	manual	\N	Đơn DH0392 — Quán ăn Tư Béo (Q.4)	2026-10-27 10:29:30+07
1811	214	-1.00	export	manual	\N	Đơn DH0392 — Quán ăn Tư Béo (Q.4)	2026-10-27 10:35:30+07
1812	245	-1.00	export	manual	\N	Đơn DH0392 — Quán ăn Tư Béo (Q.4)	2026-10-27 10:41:30+07
1813	232	-4.00	export	camera_session	447	Xuất qua camera, phiên #447	2026-10-27 10:45:36+07
1814	178	-1.00	export	manual	\N	Đơn DH0394 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-27 10:46:16+07
1815	181	-2.00	export	manual	\N	Đơn DH0393 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-27 10:47:36+07
1816	250	-2.00	export	manual	\N	Đơn DH0393 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-27 10:51:36+07
1817	258	-2.00	export	manual	\N	Đơn DH0394 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-27 10:56:16+07
1818	261	-2.00	export	manual	\N	Đơn DH0393 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-27 10:57:36+07
1819	222	-3.00	export	manual	\N	Đơn DH0394 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-27 11:02:16+07
1820	254	-5.00	export	camera_session	448	Xuất qua camera, phiên #448	2026-10-27 11:20:35+07
1821	217	-7.00	export	camera_session	449	Xuất qua camera, phiên #449	2026-10-27 11:25:35+07
1822	278	-2.00	export	manual	\N	Đơn DH0396 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-27 14:11:36+07
1823	214	-1.00	export	manual	\N	Đơn DH0396 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-27 14:15:36+07
1824	184	-11.00	export	manual	\N	Đơn DH0396 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-27 14:17:36+07
1825	245	-2.00	export	manual	\N	Đơn DH0396 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-27 14:20:36+07
1826	230	-2.00	export	manual	\N	Đơn DH0396 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-27 14:23:36+07
1827	253	-9.00	export	manual	\N	Đơn DH0397 — Tạp hóa Chị Ngọc (Q.6)	2026-10-27 14:39:07+07
1828	236	-2.00	export	manual	\N	Đơn DH0398 — Cửa hàng Kim Ngân (Tân Bình)	2026-10-27 14:43:42+07
1829	207	-2.00	export	manual	\N	Đơn DH0397 — Tạp hóa Chị Ngọc (Q.6)	2026-10-27 14:44:07+07
1830	237	-4.00	export	camera_session	450	Xuất qua camera, phiên #450	2026-10-27 14:46:42+07
1831	249	-1.00	export	manual	\N	Đơn DH0397 — Tạp hóa Chị Ngọc (Q.6)	2026-10-27 14:50:07+07
1832	253	-4.00	export	camera_session	451	Xuất qua camera, phiên #451	2026-10-27 15:11:38+07
1833	214	-1.00	export	manual	\N	Đơn DH0399 — Tạp hóa Cô Lan (Q.7)	2026-10-27 15:17:38+07
1834	250	-2.00	export	manual	\N	Đơn DH0400 — Tạp hóa Cô Lan (Q.7)	2026-10-27 15:30:18+07
1835	223	-5.00	export	camera_session	452	Xuất qua camera, phiên #452	2026-10-27 15:35:18+07
1836	285	-3.00	export	manual	\N	Đơn DH0401 — Cửa hàng Minh Châu (Bình Tân)	2026-10-27 16:33:53+07
1837	242	-5.00	export	manual	\N	Đơn DH0401 — Cửa hàng Minh Châu (Bình Tân)	2026-10-27 16:35:53+07
1838	229	-2.00	export	manual	\N	Đơn DH0401 — Cửa hàng Minh Châu (Bình Tân)	2026-10-27 16:41:53+07
1839	264	-1.00	export	manual	\N	Đơn DH0401 — Cửa hàng Minh Châu (Bình Tân)	2026-10-27 16:46:53+07
1840	288	8.00	import	receipt_line	208	\N	2026-10-28 08:58:52+07
1841	269	-4.00	export	manual	\N	Đơn DH0402 — Quán cà phê Góc Phố (Q.1)	2026-10-28 09:07:56+07
1842	274	-6.00	export	manual	\N	Đơn DH0402 — Quán cà phê Góc Phố (Q.1)	2026-10-28 09:13:56+07
1843	198	-1.00	export	manual	\N	Đơn DH0402 — Quán cà phê Góc Phố (Q.1)	2026-10-28 09:19:56+07
1844	252	-1.00	export	manual	\N	Đơn DH0402 — Quán cà phê Góc Phố (Q.1)	2026-10-28 09:19:56+07
1845	182	-4.00	export	camera_session	454	Xuất qua camera, phiên #454	2026-10-28 09:24:56+07
1846	181	-2.00	export	camera_session	455	Xuất qua camera, phiên #455	2026-10-28 09:28:59+07
1847	234	-2.00	export	camera_session	455	Xuất qua camera, phiên #455	2026-10-28 09:28:59+07
1848	170	-3.00	export	manual	\N	Đơn DH0402 — Quán cà phê Góc Phố (Q.1)	2026-10-28 09:29:56+07
1849	213	-2.00	export	manual	\N	Đơn DH0403 — Đại lý Tân Thành (Long An)	2026-10-28 09:33:59+07
1850	254	-4.00	export	manual	\N	Đơn DH0402 — Quán cà phê Góc Phố (Q.1)	2026-10-28 09:35:56+07
1851	289	14.00	import	receipt_line	209	\N	2026-10-28 10:02:41+07
1852	290	14.00	import	receipt_line	210	\N	2026-10-28 10:12:19+07
1853	291	25.00	import	receipt_line	211	\N	2026-10-28 10:20:40+07
1854	292	12.00	import	receipt_line	212	\N	2026-10-28 10:28:31+07
1855	164	-1.00	export	manual	\N	Đơn DH0404 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-28 10:32:40+07
1856	293	12.00	import	receipt_line	213	\N	2026-10-28 10:37:41+07
1857	264	-4.00	export	camera_session	461	Xuất qua camera, phiên #461	2026-10-28 10:38:40+07
1858	188	-1.00	export	manual	\N	Đơn DH0404 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-28 10:41:40+07
1859	243	-2.00	export	manual	\N	Đơn DH0404 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-28 10:41:40+07
1860	280	-4.00	export	manual	\N	Đơn DH0405 — Cửa hàng Minh Châu (Bình Tân)	2026-10-28 14:11:45+07
1861	242	-4.00	export	camera_session	462	Xuất qua camera, phiên #462	2026-10-28 14:15:45+07
1862	214	-1.00	export	manual	\N	Đơn DH0405 — Cửa hàng Minh Châu (Bình Tân)	2026-10-28 14:18:45+07
1863	202	-2.00	export	manual	\N	Đơn DH0406 — Tạp hóa Bà Tư (Q.8)	2026-10-28 16:03:12+07
1864	260	-2.00	export	manual	\N	Đơn DH0406 — Tạp hóa Bà Tư (Q.8)	2026-10-28 16:05:12+07
1865	229	-3.00	export	manual	\N	Đơn DH0406 — Tạp hóa Bà Tư (Q.8)	2026-10-28 16:07:12+07
1866	285	-4.00	export	camera_session	463	Xuất qua camera, phiên #463	2026-10-28 16:21:25+07
1867	252	-1.00	export	manual	\N	Đơn DH0407 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-28 16:23:25+07
1868	294	20.00	import	receipt_line	214	\N	2026-10-29 08:11:09+07
1869	295	6.00	import	receipt_line	215	\N	2026-10-29 08:14:52+07
1870	296	14.00	import	receipt_line	216	\N	2026-10-29 08:18:49+07
1871	297	20.00	import	receipt_line	217	\N	2026-10-29 08:22:43+07
1872	298	60.00	import	receipt_line	218	\N	2026-10-29 08:28:18+07
1873	238	-8.00	export	manual	\N	Đơn DH0408 — Quán ăn Tư Béo (Q.4)	2026-10-29 08:34:56+07
1874	240	-4.00	export	camera_session	469	Xuất qua camera, phiên #469	2026-10-29 08:40:56+07
1875	265	-2.00	export	manual	\N	Đơn DH0408 — Quán ăn Tư Béo (Q.4)	2026-10-29 08:43:56+07
1876	282	-1.00	export	manual	\N	Đơn DH0409 — Đại lý Tân Thành (Long An)	2026-10-29 09:30:43+07
1877	289	-2.00	export	manual	\N	Đơn DH0409 — Đại lý Tân Thành (Long An)	2026-10-29 09:33:43+07
1878	260	-1.00	export	manual	\N	Đơn DH0409 — Đại lý Tân Thành (Long An)	2026-10-29 09:35:43+07
1879	263	-2.00	export	manual	\N	Đơn DH0409 — Đại lý Tân Thành (Long An)	2026-10-29 09:41:43+07
1880	278	-3.00	export	manual	\N	Đơn DH0409 — Đại lý Tân Thành (Long An)	2026-10-29 09:43:43+07
1881	264	-2.00	export	manual	\N	Đơn DH0409 — Đại lý Tân Thành (Long An)	2026-10-29 09:45:43+07
1882	205	-2.00	export	manual	\N	Đơn DH0410 — Đại lý Phát Lộc (Hóc Môn)	2026-10-29 10:01:39+07
1883	229	-2.00	export	manual	\N	Đơn DH0410 — Đại lý Phát Lộc (Hóc Môn)	2026-10-29 10:04:39+07
1884	261	-1.00	export	manual	\N	Đơn DH0410 — Đại lý Phát Lộc (Hóc Môn)	2026-10-29 10:09:39+07
1885	263	-2.00	export	manual	\N	Đơn DH0410 — Đại lý Phát Lộc (Hóc Môn)	2026-10-29 10:14:39+07
1886	213	-2.00	export	manual	\N	Đơn DH0411 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-29 13:34:37+07
1887	262	-2.00	export	manual	\N	Đơn DH0411 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-29 13:37:37+07
1888	253	-4.00	export	camera_session	470	Xuất qua camera, phiên #470	2026-10-29 13:41:37+07
1889	254	-2.00	export	manual	\N	Đơn DH0412 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-29 13:56:24+07
1890	166	-1.00	export	manual	\N	Đơn DH0412 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-29 13:56:24+07
1891	214	-1.00	export	manual	\N	Đơn DH0412 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-29 13:59:24+07
1892	252	-3.00	export	manual	\N	Đơn DH0412 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-29 14:03:24+07
1893	224	-2.00	export	manual	\N	Đơn DH0412 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-29 14:07:24+07
1894	239	-3.00	export	manual	\N	Đơn DH0412 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-29 14:10:24+07
1895	234	-2.00	export	manual	\N	Đơn DH0413 — Căn tin trường THPT (Q.9)	2026-10-29 14:54:39+07
1896	232	-16.00	export	camera_session	471	Xuất qua camera, phiên #471	2026-10-29 14:58:39+07
1897	199	-1.00	export	camera_session	471	Xuất qua camera, phiên #471	2026-10-29 14:58:39+07
1898	205	-2.00	export	manual	\N	Đơn DH0413 — Căn tin trường THPT (Q.9)	2026-10-29 15:02:39+07
1899	290	-1.00	export	manual	\N	Đơn DH0413 — Căn tin trường THPT (Q.9)	2026-10-29 15:04:39+07
1900	242	-3.00	export	manual	\N	Đơn DH0414 — Siêu thị mini Gia Hân (Q.12)	2026-10-29 15:12:56+07
1901	240	-2.00	export	manual	\N	Đơn DH0414 — Siêu thị mini Gia Hân (Q.12)	2026-10-29 15:18:56+07
1902	182	-2.00	export	manual	\N	Đơn DH0414 — Siêu thị mini Gia Hân (Q.12)	2026-10-29 15:20:56+07
1903	261	-3.00	export	manual	\N	Đơn DH0415 — Sạp Chú Hai (chợ Bình Điền)	2026-10-29 15:22:35+07
1904	280	-2.00	export	manual	\N	Đơn DH0415 — Sạp Chú Hai (chợ Bình Điền)	2026-10-29 15:25:35+07
1905	233	-1.00	export	manual	\N	Đơn DH0415 — Sạp Chú Hai (chợ Bình Điền)	2026-10-29 15:30:35+07
1906	229	-1.00	export	manual	\N	Đơn DH0415 — Sạp Chú Hai (chợ Bình Điền)	2026-10-29 15:35:35+07
1907	296	-1.00	export	manual	\N	Đơn DH0415 — Sạp Chú Hai (chợ Bình Điền)	2026-10-29 15:35:35+07
1908	250	-1.00	export	manual	\N	Đơn DH0416 — Cửa hàng Minh Châu (Bình Tân)	2026-10-29 15:47:49+07
1909	214	-1.00	export	manual	\N	Đơn DH0416 — Cửa hàng Minh Châu (Bình Tân)	2026-10-29 15:51:49+07
1910	287	-2.00	export	manual	\N	Đơn DH0416 — Cửa hàng Minh Châu (Bình Tân)	2026-10-29 15:54:49+07
1911	230	-2.00	export	manual	\N	Đơn DH0416 — Cửa hàng Minh Châu (Bình Tân)	2026-10-29 15:58:49+07
1912	292	-2.00	export	manual	\N	Đơn DH0416 — Cửa hàng Minh Châu (Bình Tân)	2026-10-29 16:01:49+07
1913	238	-4.00	export	camera_session	472	Xuất qua camera, phiên #472	2026-10-29 16:04:49+07
1914	274	-3.00	export	manual	\N	Đơn DH0417 — Tạp hóa Bà Tư (Q.8)	2026-10-29 16:09:37+07
1915	238	-2.00	export	manual	\N	Đơn DH0417 — Tạp hóa Bà Tư (Q.8)	2026-10-29 16:14:37+07
1916	209	-2.00	export	manual	\N	Đơn DH0417 — Tạp hóa Bà Tư (Q.8)	2026-10-29 16:16:37+07
1917	223	-2.00	export	manual	\N	Đơn DH0417 — Tạp hóa Bà Tư (Q.8)	2026-10-29 16:20:37+07
1918	291	-2.00	export	manual	\N	Đơn DH0417 — Tạp hóa Bà Tư (Q.8)	2026-10-29 16:20:37+07
1919	299	50.00	import	receipt_line	219	\N	2026-10-30 08:46:32+07
1920	300	30.00	import	receipt_line	220	\N	2026-10-30 08:51:27+07
1921	301	14.00	import	receipt_line	221	\N	2026-10-30 08:55:51+07
1922	245	-3.00	export	manual	\N	Đơn DH0418 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-30 08:59:26+07
1923	170	-2.00	export	camera_session	476	Xuất qua camera, phiên #476	2026-10-30 09:00:55+07
1924	283	-7.00	export	camera_session	476	Xuất qua camera, phiên #476	2026-10-30 09:00:55+07
1925	205	-3.00	export	manual	\N	Đơn DH0418 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-30 09:01:26+07
1926	265	-1.00	export	manual	\N	Đơn DH0418 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-30 09:06:26+07
1927	166	-5.00	export	manual	\N	Đơn DH0419 — Cửa hàng Minh Châu (Bình Tân)	2026-10-30 09:06:55+07
1928	236	-2.00	export	manual	\N	Đơn DH0419 — Cửa hàng Minh Châu (Bình Tân)	2026-10-30 09:08:55+07
1929	205	-2.00	export	manual	\N	Đơn DH0419 — Cửa hàng Minh Châu (Bình Tân)	2026-10-30 09:10:55+07
1930	302	10.00	import	receipt_line	222	\N	2026-10-30 09:24:06+07
1931	303	10.00	import	receipt_line	223	\N	2026-10-30 09:29:47+07
1932	266	-1.00	export	manual	\N	Đơn DH0420 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-30 09:38:22+07
1933	304	8.00	import	receipt_line	224	\N	2026-10-30 09:41:27+07
1934	261	-2.00	export	manual	\N	Đơn DH0420 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-30 09:43:22+07
1935	202	-1.00	export	manual	\N	Đơn DH0420 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-30 09:47:22+07
1936	283	-3.00	export	manual	\N	Đơn DH0420 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-30 09:51:22+07
1937	278	-4.00	export	camera_session	481	Xuất qua camera, phiên #481	2026-10-30 09:53:22+07
1938	242	-6.00	export	manual	\N	Đơn DH0421 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-30 10:15:30+07
1939	183	-7.00	export	camera_session	482	Xuất qua camera, phiên #482	2026-10-30 10:20:30+07
1940	273	-3.00	export	manual	\N	Đơn DH0421 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-30 10:25:30+07
1941	296	-3.00	export	manual	\N	Đơn DH0421 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-30 10:30:30+07
1942	214	-2.00	export	manual	\N	Đơn DH0421 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-30 10:34:30+07
1943	246	-2.00	export	manual	\N	Đơn DH0421 — Tạp hóa Út Hiền (Bình Chánh)	2026-10-30 10:36:30+07
1944	237	-5.00	export	camera_session	483	Xuất qua camera, phiên #483	2026-10-30 11:15:50+07
1945	110	-4.00	export	camera_session	483	Xuất qua camera, phiên #483	2026-10-30 11:15:50+07
1946	252	-2.00	export	manual	\N	Đơn DH0422 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-30 11:21:50+07
1947	183	-4.00	export	camera_session	484	Xuất qua camera, phiên #484	2026-10-30 11:23:50+07
1948	300	-2.00	export	camera_session	484	Xuất qua camera, phiên #484	2026-10-30 11:23:50+07
1949	284	-3.00	export	manual	\N	Đơn DH0423 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-10-30 11:24:34+07
1950	251	-3.00	export	manual	\N	Đơn DH0422 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-30 11:26:50+07
1951	233	-4.00	export	camera_session	485	Xuất qua camera, phiên #485	2026-10-30 11:28:34+07
1952	260	-2.00	export	manual	\N	Đơn DH0422 — Tạp hóa Dì Sáu (Nhà Bè)	2026-10-30 11:29:50+07
1953	253	-5.00	export	manual	\N	Đơn DH0424 — Cửa hàng Minh Châu (Bình Tân)	2026-10-30 13:26:32+07
1954	257	-2.00	export	manual	\N	Đơn DH0424 — Cửa hàng Minh Châu (Bình Tân)	2026-10-30 13:32:32+07
1955	219	-2.00	export	manual	\N	Đơn DH0424 — Cửa hàng Minh Châu (Bình Tân)	2026-10-30 13:34:32+07
1956	165	-4.00	export	manual	\N	Đơn DH0424 — Cửa hàng Minh Châu (Bình Tân)	2026-10-30 13:34:32+07
1957	284	-3.00	export	manual	\N	Đơn DH0424 — Cửa hàng Minh Châu (Bình Tân)	2026-10-30 13:36:32+07
1958	266	-2.00	export	manual	\N	Đơn DH0425 — Đại lý Phát Lộc (Hóc Môn)	2026-10-30 14:22:09+07
1959	291	-3.00	export	manual	\N	Đơn DH0425 — Đại lý Phát Lộc (Hóc Môn)	2026-10-30 14:26:09+07
1960	205	-2.00	export	manual	\N	Đơn DH0426 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-30 15:20:43+07
1961	277	-2.00	export	manual	\N	Đơn DH0426 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-30 15:20:43+07
1962	263	-3.00	export	manual	\N	Đơn DH0426 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-30 15:25:43+07
1963	283	-4.00	export	manual	\N	Đơn DH0426 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-10-30 15:31:43+07
1964	250	-1.00	export	manual	\N	Đơn DH0427 — Sạp Chú Hai (chợ Bình Điền)	2026-10-30 16:28:20+07
1965	260	-4.00	export	camera_session	486	Xuất qua camera, phiên #486	2026-10-30 16:31:20+07
1966	240	-2.00	export	manual	\N	Đơn DH0427 — Sạp Chú Hai (chợ Bình Điền)	2026-10-30 16:35:20+07
1967	266	-4.00	export	camera_session	487	Xuất qua camera, phiên #487	2026-10-30 16:38:20+07
1968	253	-7.00	export	manual	\N	Đơn DH0428 — Tạp hóa Bà Tư (Q.8)	2026-10-31 08:51:20+07
1969	246	-1.00	export	manual	\N	Đơn DH0428 — Tạp hóa Bà Tư (Q.8)	2026-10-31 08:54:20+07
1970	252	-2.00	export	manual	\N	Đơn DH0428 — Tạp hóa Bà Tư (Q.8)	2026-10-31 08:58:20+07
1971	233	-2.00	export	manual	\N	Đơn DH0429 — Tạp hóa Cô Lan (Q.7)	2026-10-31 09:36:54+07
1972	230	-4.00	export	camera_session	488	Xuất qua camera, phiên #488	2026-10-31 09:39:54+07
1973	284	-2.00	export	manual	\N	Đơn DH0429 — Tạp hóa Cô Lan (Q.7)	2026-10-31 09:41:54+07
1974	282	-6.00	export	manual	\N	Đơn DH0429 — Tạp hóa Cô Lan (Q.7)	2026-10-31 09:43:54+07
1975	190	-5.00	export	manual	\N	Đơn DH0429 — Tạp hóa Cô Lan (Q.7)	2026-10-31 09:49:54+07
1976	239	-4.00	export	camera_session	489	Xuất qua camera, phiên #489	2026-10-31 09:55:54+07
1977	305	20.00	import	receipt_line	225	\N	2026-10-31 10:14:10+07
1978	306	10.00	import	receipt_line	226	\N	2026-10-31 10:22:49+07
1979	246	-2.00	export	manual	\N	Đơn DH0430 — Quán ăn Tư Béo (Q.4)	2026-10-31 10:52:39+07
1980	280	-3.00	export	manual	\N	Đơn DH0430 — Quán ăn Tư Béo (Q.4)	2026-10-31 10:58:39+07
1981	283	-5.00	export	camera_session	492	Xuất qua camera, phiên #492	2026-10-31 11:03:39+07
1982	273	-2.00	export	manual	\N	Đơn DH0430 — Quán ăn Tư Béo (Q.4)	2026-10-31 11:05:39+07
1983	285	-2.00	export	manual	\N	Đơn DH0430 — Quán ăn Tư Béo (Q.4)	2026-10-31 11:09:39+07
1984	277	-2.00	export	manual	\N	Đơn DH0430 — Quán ăn Tư Béo (Q.4)	2026-10-31 11:14:39+07
1985	259	-1.00	export	manual	\N	Đơn DH0431 — Đại lý Hoàng Gia (Củ Chi)	2026-10-31 13:26:58+07
1986	290	-1.00	export	manual	\N	Đơn DH0431 — Đại lý Hoàng Gia (Củ Chi)	2026-10-31 13:32:58+07
1987	214	-1.00	export	manual	\N	Đơn DH0431 — Đại lý Hoàng Gia (Củ Chi)	2026-10-31 13:34:58+07
1988	255	-1.00	export	manual	\N	Đơn DH0431 — Đại lý Hoàng Gia (Củ Chi)	2026-10-31 13:34:58+07
1989	261	-1.00	export	manual	\N	Đơn DH0431 — Đại lý Hoàng Gia (Củ Chi)	2026-10-31 13:39:58+07
1990	222	-3.00	export	manual	\N	Đơn DH0432 — Tạp hóa Cô Lan (Q.7)	2026-10-31 14:53:37+07
1991	253	-4.00	export	manual	\N	Đơn DH0432 — Tạp hóa Cô Lan (Q.7)	2026-10-31 14:56:37+07
1992	154	-1.00	export	manual	\N	Đơn DH0432 — Tạp hóa Cô Lan (Q.7)	2026-10-31 15:02:37+07
1993	227	-2.00	export	manual	\N	Đơn DH0432 — Tạp hóa Cô Lan (Q.7)	2026-10-31 15:02:37+07
1994	213	-3.00	export	manual	\N	Đơn DH0433 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-31 15:03:15+07
1995	240	-5.00	export	camera_session	493	Xuất qua camera, phiên #493	2026-10-31 15:05:37+07
1996	166	-4.00	export	manual	\N	Đơn DH0433 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-31 15:08:15+07
1997	233	-3.00	export	manual	\N	Đơn DH0433 — CH tiện lợi Sao Mai (Thủ Đức)	2026-10-31 15:13:15+07
1998	275	-9.00	export	manual	\N	Đơn DH0434 — Đại lý Tân Thành (Long An)	2026-10-31 15:16:32+07
1999	267	-2.00	export	manual	\N	Đơn DH0434 — Đại lý Tân Thành (Long An)	2026-10-31 15:20:32+07
2000	275	-5.00	export	camera_session	494	Xuất qua camera, phiên #494	2026-10-31 15:45:17+07
2001	239	-2.00	export	manual	\N	Đơn DH0435 — Tạp hóa Bà Tư (Q.8)	2026-10-31 15:51:17+07
2002	253	-3.00	export	manual	\N	Đơn DH0436 — Quán cà phê Góc Phố (Q.1)	2026-10-31 15:56:35+07
2003	252	-1.00	export	manual	\N	Đơn DH0436 — Quán cà phê Góc Phố (Q.1)	2026-10-31 16:00:35+07
2004	300	-4.00	export	camera_session	495	Xuất qua camera, phiên #495	2026-10-31 16:06:35+07
2005	239	-3.00	export	manual	\N	Đơn DH0436 — Quán cà phê Góc Phố (Q.1)	2026-10-31 16:09:35+07
2006	212	-2.00	export	manual	\N	Đơn DH0437 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-31 16:17:14+07
2007	262	-3.00	export	manual	\N	Đơn DH0437 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-31 16:22:14+07
2008	273	-1.00	export	manual	\N	Đơn DH0437 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-31 16:25:14+07
2009	252	-1.00	export	manual	\N	Đơn DH0437 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-31 16:27:14+07
2010	251	-4.00	export	manual	\N	Đơn DH0437 — Siêu thị mini Phúc Lộc (Q.11)	2026-10-31 16:30:14+07
2011	262	-3.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-10-31 17:06:10+07
2012	280	-3.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-10-31 17:06:10+07
2013	227	-1.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-10-31 17:06:10+07
2014	300	1.00	adjustment	manual	\N	Kiểm kê cuối tháng — tìm thấy thùng để nhầm kệ	2026-10-31 17:06:10+07
2015	277	-1.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-10-31 17:06:10+07
2016	278	-3.00	export	manual	\N	Đơn DH0438 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-02 08:36:37+07
2017	274	-2.00	export	manual	\N	Đơn DH0438 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-02 08:39:37+07
2018	165	-5.00	export	manual	\N	Đơn DH0438 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-02 08:43:37+07
2019	276	-1.00	export	manual	\N	Đơn DH0438 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-02 08:43:37+07
2020	246	-2.00	export	manual	\N	Đơn DH0438 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-02 08:47:37+07
2021	282	-3.00	export	manual	\N	Đơn DH0438 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-02 08:51:37+07
2022	275	-9.00	export	manual	\N	Đơn DH0438 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-02 08:53:37+07
2023	278	-4.00	export	camera_session	496	Xuất qua camera, phiên #496	2026-11-02 09:11:29+07
2024	199	-11.00	export	manual	\N	Đơn DH0439 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-02 09:15:29+07
2025	284	-2.00	export	manual	\N	Đơn DH0439 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-02 09:19:29+07
2026	230	-2.00	export	manual	\N	Đơn DH0439 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-02 09:22:29+07
2027	307	12.00	import	receipt_line	227	\N	2026-11-02 09:22:31+07
2028	233	-5.00	export	camera_session	498	Xuất qua camera, phiên #498	2026-11-02 09:25:56+07
2029	308	12.00	import	receipt_line	228	\N	2026-11-02 09:27:34+07
2030	309	18.00	import	receipt_line	231	\N	2026-11-02 09:28:40+07
2031	265	-1.00	export	manual	\N	Đơn DH0440 — Quán cơm Ba Miền (Gò Vấp)	2026-11-02 09:28:56+07
2032	202	-1.00	export	manual	\N	Đơn DH0440 — Quán cơm Ba Miền (Gò Vấp)	2026-11-02 09:34:56+07
2033	310	30.00	import	receipt_line	229	\N	2026-11-02 09:35:22+07
2034	152	-1.00	export	manual	\N	Đơn DH0440 — Quán cơm Ba Miền (Gò Vấp)	2026-11-02 09:36:56+07
2035	268	-1.00	export	manual	\N	Đơn DH0440 — Quán cơm Ba Miền (Gò Vấp)	2026-11-02 09:36:56+07
2036	267	-2.00	export	manual	\N	Đơn DH0440 — Quán cơm Ba Miền (Gò Vấp)	2026-11-02 09:41:56+07
2037	311	20.00	import	receipt_line	230	\N	2026-11-02 09:53:05+07
2038	267	-5.00	export	camera_session	504	Xuất qua camera, phiên #504	2026-11-02 10:57:26+07
2039	233	-3.00	export	manual	\N	Đơn DH0441 — Tạp hóa Bà Tư (Q.8)	2026-11-02 11:01:26+07
2040	251	-3.00	export	manual	\N	Đơn DH0441 — Tạp hóa Bà Tư (Q.8)	2026-11-02 11:05:26+07
2041	261	-2.00	export	manual	\N	Đơn DH0441 — Tạp hóa Bà Tư (Q.8)	2026-11-02 11:11:26+07
2042	242	-4.00	export	camera_session	505	Xuất qua camera, phiên #505	2026-11-02 13:52:50+07
2043	236	-1.00	export	manual	\N	Đơn DH0442 — Tạp hóa Chị Ngọc (Q.6)	2026-11-02 13:55:50+07
2044	182	-1.00	export	manual	\N	Đơn DH0442 — Tạp hóa Chị Ngọc (Q.6)	2026-11-02 13:59:50+07
2045	272	-1.00	export	manual	\N	Đơn DH0442 — Tạp hóa Chị Ngọc (Q.6)	2026-11-02 13:59:50+07
2046	250	-2.00	export	manual	\N	Đơn DH0442 — Tạp hóa Chị Ngọc (Q.6)	2026-11-02 14:01:50+07
2047	234	-3.00	export	manual	\N	Đơn DH0442 — Tạp hóa Chị Ngọc (Q.6)	2026-11-02 14:05:50+07
2048	222	-2.00	export	manual	\N	Đơn DH0442 — Tạp hóa Chị Ngọc (Q.6)	2026-11-02 14:07:50+07
2049	301	-3.00	export	manual	\N	Đơn DH0443 — Sạp Chú Hai (chợ Bình Điền)	2026-11-02 14:44:19+07
2050	284	-1.00	export	manual	\N	Đơn DH0443 — Sạp Chú Hai (chợ Bình Điền)	2026-11-02 14:49:19+07
2051	272	-4.00	export	camera_session	506	Xuất qua camera, phiên #506	2026-11-02 14:51:19+07
2052	284	-2.00	export	manual	\N	Đơn DH0444 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-02 15:52:01+07
2053	234	-1.00	export	manual	\N	Đơn DH0444 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-02 15:55:01+07
2054	267	-3.00	export	manual	\N	Đơn DH0444 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-02 16:01:01+07
2055	312	50.00	import	receipt_line	232	\N	2026-11-03 07:58:07+07
2056	234	-2.00	export	manual	\N	Đơn DH0445 — Siêu thị mini Gia Hân (Q.12)	2026-11-03 09:06:10+07
2057	236	-1.00	export	manual	\N	Đơn DH0445 — Siêu thị mini Gia Hân (Q.12)	2026-11-03 09:09:10+07
2058	201	-2.00	export	manual	\N	Đơn DH0445 — Siêu thị mini Gia Hân (Q.12)	2026-11-03 09:09:10+07
2059	244	-1.00	export	manual	\N	Đơn DH0446 — Căn tin trường THPT (Q.9)	2026-11-03 09:40:53+07
2060	287	-2.00	export	manual	\N	Đơn DH0446 — Căn tin trường THPT (Q.9)	2026-11-03 09:42:53+07
2061	246	-2.00	export	manual	\N	Đơn DH0446 — Căn tin trường THPT (Q.9)	2026-11-03 09:44:53+07
2062	201	-3.00	export	manual	\N	Đơn DH0446 — Căn tin trường THPT (Q.9)	2026-11-03 09:47:53+07
2063	283	-3.00	export	manual	\N	Đơn DH0446 — Căn tin trường THPT (Q.9)	2026-11-03 09:51:53+07
2064	301	-2.00	export	manual	\N	Đơn DH0446 — Căn tin trường THPT (Q.9)	2026-11-03 09:55:53+07
2065	207	-1.00	export	manual	\N	Đơn DH0447 — Quán cà phê Góc Phố (Q.1)	2026-11-03 10:13:04+07
2066	270	-2.00	export	manual	\N	Đơn DH0447 — Quán cà phê Góc Phố (Q.1)	2026-11-03 10:13:04+07
2067	293	-2.00	export	manual	\N	Đơn DH0447 — Quán cà phê Góc Phố (Q.1)	2026-11-03 10:15:04+07
2068	253	-2.00	export	manual	\N	Đơn DH0447 — Quán cà phê Góc Phố (Q.1)	2026-11-03 10:19:04+07
2069	274	-4.00	export	manual	\N	Đơn DH0448 — Cửa hàng Minh Châu (Bình Tân)	2026-11-03 10:24:12+07
2070	278	-2.00	export	manual	\N	Đơn DH0447 — Quán cà phê Góc Phố (Q.1)	2026-11-03 10:25:04+07
2071	265	-1.00	export	manual	\N	Đơn DH0447 — Quán cà phê Góc Phố (Q.1)	2026-11-03 10:29:04+07
2072	257	-3.00	export	manual	\N	Đơn DH0448 — Cửa hàng Minh Châu (Bình Tân)	2026-11-03 10:30:12+07
2073	296	-2.00	export	manual	\N	Đơn DH0448 — Cửa hàng Minh Châu (Bình Tân)	2026-11-03 10:33:12+07
2074	287	-2.00	export	manual	\N	Đơn DH0448 — Cửa hàng Minh Châu (Bình Tân)	2026-11-03 10:37:12+07
2075	313	14.00	import	receipt_line	233	\N	2026-11-03 10:39:42+07
2076	284	-3.00	export	manual	\N	Đơn DH0448 — Cửa hàng Minh Châu (Bình Tân)	2026-11-03 10:42:12+07
2077	314	10.00	import	receipt_line	234	\N	2026-11-03 10:45:00+07
2078	306	-1.00	export	manual	\N	Đơn DH0449 — Căn tin trường THPT (Q.9)	2026-11-03 10:58:47+07
2079	280	-1.00	export	manual	\N	Đơn DH0449 — Căn tin trường THPT (Q.9)	2026-11-03 11:04:47+07
2080	199	-11.00	export	camera_session	511	Xuất qua camera, phiên #511	2026-11-03 11:08:47+07
2081	283	-3.00	export	manual	\N	Đơn DH0449 — Căn tin trường THPT (Q.9)	2026-11-03 11:13:47+07
2082	293	-6.00	export	manual	\N	Đơn DH0449 — Căn tin trường THPT (Q.9)	2026-11-03 11:18:47+07
2083	110	-1.00	export	manual	\N	Đơn DH0449 — Căn tin trường THPT (Q.9)	2026-11-03 11:23:47+07
2084	294	-2.00	export	manual	\N	Đơn DH0449 — Căn tin trường THPT (Q.9)	2026-11-03 11:23:47+07
2085	287	-1.00	export	manual	\N	Đơn DH0450 — Đại lý Hoàng Gia (Củ Chi)	2026-11-03 15:47:07+07
2086	250	-4.00	export	camera_session	512	Xuất qua camera, phiên #512	2026-11-03 15:51:07+07
2087	260	-2.00	export	manual	\N	Đơn DH0450 — Đại lý Hoàng Gia (Củ Chi)	2026-11-03 15:56:07+07
2088	260	-2.00	export	manual	\N	Đơn DH0451 — Tạp hóa Bà Tư (Q.8)	2026-11-03 15:59:41+07
2089	239	-3.00	export	manual	\N	Đơn DH0451 — Tạp hóa Bà Tư (Q.8)	2026-11-03 16:02:41+07
2090	166	-2.00	export	manual	\N	Đơn DH0451 — Tạp hóa Bà Tư (Q.8)	2026-11-03 16:06:41+07
2091	271	-3.00	export	manual	\N	Đơn DH0451 — Tạp hóa Bà Tư (Q.8)	2026-11-03 16:12:41+07
2092	315	9.00	import	receipt_line	235	\N	2026-11-04 08:30:00+07
2093	316	22.00	import	receipt_line	236	\N	2026-11-04 08:38:17+07
2094	317	18.00	import	receipt_line	237	\N	2026-11-04 08:44:54+07
2095	318	16.00	import	receipt_line	241	\N	2026-11-04 08:46:02+07
2096	287	-1.00	export	manual	\N	Đơn DH0452 — Siêu thị mini Gia Hân (Q.12)	2026-11-04 08:50:03+07
2097	319	14.00	import	receipt_line	242	\N	2026-11-04 08:52:53+07
2098	275	-9.00	export	camera_session	518	Xuất qua camera, phiên #518	2026-11-04 08:53:03+07
2099	320	14.00	import	receipt_line	238	\N	2026-11-04 08:53:16+07
2100	289	-2.00	export	manual	\N	Đơn DH0452 — Siêu thị mini Gia Hân (Q.12)	2026-11-04 08:58:03+07
2101	321	8.00	import	receipt_line	243	\N	2026-11-04 08:58:58+07
2102	270	-2.00	export	manual	\N	Đơn DH0452 — Siêu thị mini Gia Hân (Q.12)	2026-11-04 09:02:03+07
2103	322	16.00	import	receipt_line	239	\N	2026-11-04 09:03:05+07
2104	323	8.00	import	receipt_line	244	\N	2026-11-04 09:06:55+07
2105	324	10.00	import	receipt_line	240	\N	2026-11-04 09:09:35+07
2106	263	-2.00	export	manual	\N	Đơn DH0453 — Cửa hàng 24h Bình An (Q.3)	2026-11-04 09:12:40+07
2107	234	-3.00	export	manual	\N	Đơn DH0453 — Cửa hàng 24h Bình An (Q.3)	2026-11-04 09:14:40+07
2108	257	-2.00	export	manual	\N	Đơn DH0453 — Cửa hàng 24h Bình An (Q.3)	2026-11-04 09:16:40+07
2109	264	-2.00	export	manual	\N	Đơn DH0454 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-04 09:18:03+07
2110	166	-3.00	export	manual	\N	Đơn DH0454 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-04 09:23:03+07
2111	299	-2.00	export	manual	\N	Đơn DH0454 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-04 09:23:03+07
2112	296	-1.00	export	manual	\N	Đơn DH0454 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-04 09:29:03+07
2113	316	-2.00	export	manual	\N	Đơn DH0455 — Quán cà phê Góc Phố (Q.1)	2026-11-04 10:07:29+07
2114	253	-2.00	export	camera_session	524	Xuất qua camera, phiên #524	2026-11-04 10:10:40+07
2115	144	-2.00	export	camera_session	524	Xuất qua camera, phiên #524	2026-11-04 10:10:40+07
2116	144	-5.00	export	camera_session	525	Xuất qua camera, phiên #525	2026-11-04 10:12:29+07
2117	283	-2.00	export	manual	\N	Đơn DH0456 — Nhà hàng Hương Quê (Q.10)	2026-11-04 10:13:40+07
2118	287	-1.00	export	manual	\N	Đơn DH0455 — Quán cà phê Góc Phố (Q.1)	2026-11-04 10:17:29+07
2119	272	-3.00	export	manual	\N	Đơn DH0456 — Nhà hàng Hương Quê (Q.10)	2026-11-04 10:18:40+07
2120	163	-1.00	export	manual	\N	Đơn DH0455 — Quán cà phê Góc Phố (Q.1)	2026-11-04 10:19:29+07
2121	277	-2.00	export	manual	\N	Đơn DH0455 — Quán cà phê Góc Phố (Q.1)	2026-11-04 10:24:29+07
2122	317	-1.00	export	manual	\N	Đơn DH0455 — Quán cà phê Góc Phố (Q.1)	2026-11-04 10:30:29+07
2123	273	-2.00	export	manual	\N	Đơn DH0457 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-04 13:49:06+07
2124	255	-1.00	export	manual	\N	Đơn DH0457 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-04 13:51:06+07
2125	202	-1.00	export	manual	\N	Đơn DH0457 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-04 13:54:06+07
2126	308	-3.00	export	manual	\N	Đơn DH0457 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-04 13:54:06+07
2127	247	-2.00	export	manual	\N	Đơn DH0457 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-04 14:00:06+07
2128	247	-2.00	export	manual	\N	Đơn DH0458 — Đại lý Hoàng Gia (Củ Chi)	2026-11-04 14:12:09+07
2129	311	-3.00	export	manual	\N	Đơn DH0458 — Đại lý Hoàng Gia (Củ Chi)	2026-11-04 14:17:09+07
2130	291	-3.00	export	manual	\N	Đơn DH0458 — Đại lý Hoàng Gia (Củ Chi)	2026-11-04 14:20:09+07
2131	300	-3.00	export	manual	\N	Đơn DH0458 — Đại lý Hoàng Gia (Củ Chi)	2026-11-04 14:25:09+07
2132	268	-3.00	export	manual	\N	Đơn DH0458 — Đại lý Hoàng Gia (Củ Chi)	2026-11-04 14:30:09+07
2133	265	-1.00	export	manual	\N	Đơn DH0459 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-04 14:34:50+07
2134	250	-2.00	export	camera_session	526	Xuất qua camera, phiên #526	2026-11-04 14:37:50+07
2135	305	-2.00	export	camera_session	526	Xuất qua camera, phiên #526	2026-11-04 14:37:50+07
2136	274	-3.00	export	manual	\N	Đơn DH0459 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-04 14:42:50+07
2137	276	-3.00	export	manual	\N	Đơn DH0459 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-04 14:44:50+07
2138	275	-2.00	export	manual	\N	Đơn DH0460 — Quán cà phê Góc Phố (Q.1)	2026-11-04 15:13:15+07
2139	272	-3.00	export	manual	\N	Đơn DH0460 — Quán cà phê Góc Phố (Q.1)	2026-11-04 15:15:15+07
2140	283	-6.00	export	camera_session	527	Xuất qua camera, phiên #527	2026-11-04 15:19:15+07
2141	144	-8.00	export	manual	\N	Đơn DH0461 — Nhà hàng Hương Quê (Q.10)	2026-11-04 16:23:16+07
2142	312	-9.00	export	manual	\N	Đơn DH0461 — Nhà hàng Hương Quê (Q.10)	2026-11-04 16:23:16+07
2143	213	-3.00	export	manual	\N	Đơn DH0461 — Nhà hàng Hương Quê (Q.10)	2026-11-04 16:25:16+07
2144	261	-4.00	export	camera_session	528	Xuất qua camera, phiên #528	2026-11-05 08:48:11+07
2145	167	-2.00	export	manual	\N	Đơn DH0463 — Tạp hóa Cô Lan (Q.7)	2026-11-05 08:48:55+07
2146	273	-2.00	export	manual	\N	Đơn DH0462 — Căn tin trường THPT (Q.9)	2026-11-05 08:51:11+07
2147	252	-1.00	export	manual	\N	Đơn DH0463 — Tạp hóa Cô Lan (Q.7)	2026-11-05 08:54:55+07
2148	291	-4.00	export	camera_session	529	Xuất qua camera, phiên #529	2026-11-05 08:55:11+07
2149	251	-5.00	export	camera_session	530	Xuất qua camera, phiên #530	2026-11-05 08:59:16+07
2150	255	-2.00	export	manual	\N	Đơn DH0465 — Tạp hóa Chị Ngọc (Q.6)	2026-11-05 08:59:38+07
2151	305	-4.00	export	manual	\N	Đơn DH0465 — Tạp hóa Chị Ngọc (Q.6)	2026-11-05 09:03:38+07
2152	263	-2.00	export	manual	\N	Đơn DH0464 — Quán ăn Tư Béo (Q.4)	2026-11-05 09:05:16+07
2153	263	-2.00	export	manual	\N	Đơn DH0465 — Tạp hóa Chị Ngọc (Q.6)	2026-11-05 09:09:38+07
2154	189	-1.00	export	manual	\N	Đơn DH0465 — Tạp hóa Chị Ngọc (Q.6)	2026-11-05 09:09:38+07
2155	273	-2.00	export	manual	\N	Đơn DH0466 — Tạp hóa Cô Lan (Q.7)	2026-11-05 09:20:11+07
2156	266	-2.00	export	manual	\N	Đơn DH0467 — Siêu thị mini Gia Hân (Q.12)	2026-11-05 09:22:05+07
2157	265	-3.00	export	manual	\N	Đơn DH0466 — Tạp hóa Cô Lan (Q.7)	2026-11-05 09:22:11+07
2158	311	-2.00	export	manual	\N	Đơn DH0466 — Tạp hóa Cô Lan (Q.7)	2026-11-05 09:24:11+07
2159	233	-2.00	export	manual	\N	Đơn DH0467 — Siêu thị mini Gia Hân (Q.12)	2026-11-05 09:27:05+07
2160	255	-3.00	export	manual	\N	Đơn DH0466 — Tạp hóa Cô Lan (Q.7)	2026-11-05 09:27:11+07
2161	262	-2.00	export	manual	\N	Đơn DH0467 — Siêu thị mini Gia Hân (Q.12)	2026-11-05 09:32:05+07
2162	233	-1.00	export	manual	\N	Đơn DH0466 — Tạp hóa Cô Lan (Q.7)	2026-11-05 09:33:11+07
2163	310	-3.00	export	manual	\N	Đơn DH0466 — Tạp hóa Cô Lan (Q.7)	2026-11-05 09:33:11+07
2164	271	-2.00	export	manual	\N	Đơn DH0468 — Đại lý Tân Thành (Long An)	2026-11-05 09:33:27+07
2165	294	-2.00	export	manual	\N	Đơn DH0466 — Tạp hóa Cô Lan (Q.7)	2026-11-05 09:35:11+07
2166	293	-3.00	export	manual	\N	Đơn DH0467 — Siêu thị mini Gia Hân (Q.12)	2026-11-05 09:36:05+07
2167	285	-1.00	export	manual	\N	Đơn DH0468 — Đại lý Tân Thành (Long An)	2026-11-05 09:36:27+07
2168	251	-1.00	export	manual	\N	Đơn DH0467 — Siêu thị mini Gia Hân (Q.12)	2026-11-05 09:40:05+07
2169	200	-5.00	export	manual	\N	Đơn DH0467 — Siêu thị mini Gia Hân (Q.12)	2026-11-05 09:40:05+07
2170	264	-2.00	export	manual	\N	Đơn DH0468 — Đại lý Tân Thành (Long An)	2026-11-05 09:42:27+07
2171	306	-2.00	export	manual	\N	Đơn DH0468 — Đại lý Tân Thành (Long An)	2026-11-05 09:44:27+07
2172	163	-1.00	export	manual	\N	Đơn DH0468 — Đại lý Tân Thành (Long An)	2026-11-05 09:49:27+07
2173	225	-1.00	export	manual	\N	Đơn DH0468 — Đại lý Tân Thành (Long An)	2026-11-05 09:49:27+07
2174	265	-3.00	export	manual	\N	Đơn DH0468 — Đại lý Tân Thành (Long An)	2026-11-05 09:54:27+07
2175	318	-6.00	export	manual	\N	Đơn DH0469 — Quán ăn Tư Béo (Q.4)	2026-11-05 10:00:25+07
2176	312	-5.00	export	manual	\N	Đơn DH0469 — Quán ăn Tư Béo (Q.4)	2026-11-05 10:05:25+07
2177	325	20.00	import	receipt_line	245	\N	2026-11-05 10:12:39+07
2178	252	-2.00	export	manual	\N	Đơn DH0470 — Căn tin trường THPT (Q.9)	2026-11-05 10:19:17+07
2179	309	-1.00	export	manual	\N	Đơn DH0470 — Căn tin trường THPT (Q.9)	2026-11-05 10:19:17+07
2180	326	14.00	import	receipt_line	246	\N	2026-11-05 10:19:54+07
2181	277	-4.00	export	manual	\N	Đơn DH0470 — Căn tin trường THPT (Q.9)	2026-11-05 10:25:17+07
2182	327	25.00	import	receipt_line	247	\N	2026-11-05 10:26:42+07
2183	300	-1.00	export	manual	\N	Đơn DH0470 — Căn tin trường THPT (Q.9)	2026-11-05 10:29:17+07
2184	328	10.00	import	receipt_line	248	\N	2026-11-05 10:31:24+07
2185	294	-2.00	export	manual	\N	Đơn DH0471 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-05 10:34:09+07
2186	274	-2.00	export	manual	\N	Đơn DH0471 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-05 10:39:09+07
2187	329	30.00	import	receipt_line	249	\N	2026-11-05 10:39:36+07
2188	294	-2.00	export	manual	\N	Đơn DH0472 — Sạp Chú Hai (chợ Bình Điền)	2026-11-05 11:32:48+07
2189	242	-2.00	export	manual	\N	Đơn DH0472 — Sạp Chú Hai (chợ Bình Điền)	2026-11-05 11:36:48+07
2190	291	-2.00	export	manual	\N	Đơn DH0473 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-05 14:24:50+07
2191	200	-3.00	export	manual	\N	Đơn DH0473 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-05 14:28:50+07
2192	284	-3.00	export	manual	\N	Đơn DH0474 — Đại lý Phát Lộc (Hóc Môn)	2026-11-05 14:36:15+07
2193	285	-3.00	export	manual	\N	Đơn DH0474 — Đại lý Phát Lộc (Hóc Môn)	2026-11-05 14:38:15+07
2194	234	-1.00	export	manual	\N	Đơn DH0474 — Đại lý Phát Lộc (Hóc Môn)	2026-11-05 14:40:15+07
2195	247	-2.00	export	manual	\N	Đơn DH0474 — Đại lý Phát Lộc (Hóc Môn)	2026-11-05 14:43:15+07
2196	275	-11.00	export	manual	\N	Đơn DH0474 — Đại lý Phát Lộc (Hóc Môn)	2026-11-05 14:48:15+07
2197	274	-3.00	export	manual	\N	Đơn DH0475 — Quán cơm Ba Miền (Gò Vấp)	2026-11-05 16:06:12+07
2198	300	-6.00	export	manual	\N	Đơn DH0475 — Quán cơm Ba Miền (Gò Vấp)	2026-11-05 16:11:12+07
2199	226	-3.00	export	manual	\N	Đơn DH0475 — Quán cơm Ba Miền (Gò Vấp)	2026-11-05 16:16:12+07
2200	310	-3.00	export	manual	\N	Đơn DH0476 — Cửa hàng 24h Bình An (Q.3)	2026-11-06 09:02:37+07
2201	316	-8.00	export	camera_session	536	Xuất qua camera, phiên #536	2026-11-06 09:08:37+07
2202	247	-1.00	export	manual	\N	Đơn DH0476 — Cửa hàng 24h Bình An (Q.3)	2026-11-06 09:12:37+07
2203	268	-3.00	export	manual	\N	Đơn DH0476 — Cửa hàng 24h Bình An (Q.3)	2026-11-06 09:18:37+07
2204	330	60.00	import	receipt_line	250	\N	2026-11-06 09:21:57+07
2205	331	10.00	import	receipt_line	255	\N	2026-11-06 09:24:12+07
2206	243	-2.00	export	manual	\N	Đơn DH0476 — Cửa hàng 24h Bình An (Q.3)	2026-11-06 09:24:37+07
2207	332	40.00	import	receipt_line	251	\N	2026-11-06 09:28:54+07
2208	330	-4.00	export	manual	\N	Đơn DH0476 — Cửa hàng 24h Bình An (Q.3)	2026-11-06 09:29:37+07
2209	333	20.00	import	receipt_line	256	\N	2026-11-06 09:31:01+07
2210	334	30.00	import	receipt_line	252	\N	2026-11-06 09:37:51+07
2211	290	-1.00	export	manual	\N	Đơn DH0477 — Cửa hàng Minh Châu (Bình Tân)	2026-11-06 09:41:34+07
2212	335	50.00	import	receipt_line	253	\N	2026-11-06 09:46:33+07
2213	224	-2.00	export	manual	\N	Đơn DH0477 — Cửa hàng Minh Châu (Bình Tân)	2026-11-06 09:46:34+07
2214	210	-2.00	export	manual	\N	Đơn DH0477 — Cửa hàng Minh Châu (Bình Tân)	2026-11-06 09:52:34+07
2215	142	-1.00	export	manual	\N	Đơn DH0477 — Cửa hàng Minh Châu (Bình Tân)	2026-11-06 09:52:34+07
2216	336	12.00	import	receipt_line	254	\N	2026-11-06 09:52:35+07
2217	277	-7.00	export	camera_session	544	Xuất qua camera, phiên #544	2026-11-06 09:56:34+07
2218	317	-4.00	export	camera_session	545	Xuất qua camera, phiên #545	2026-11-06 09:57:34+07
2219	310	-1.00	export	manual	\N	Đơn DH0478 — Tạp hóa Cô Lan (Q.7)	2026-11-06 09:59:34+07
2220	305	-1.00	export	manual	\N	Đơn DH0477 — Cửa hàng Minh Châu (Bình Tân)	2026-11-06 10:01:34+07
2221	316	-3.00	export	manual	\N	Đơn DH0478 — Tạp hóa Cô Lan (Q.7)	2026-11-06 10:02:34+07
2222	293	-1.00	export	manual	\N	Đơn DH0478 — Tạp hóa Cô Lan (Q.7)	2026-11-06 10:07:34+07
2223	320	-2.00	export	manual	\N	Đơn DH0478 — Tạp hóa Cô Lan (Q.7)	2026-11-06 10:07:34+07
2224	276	-4.00	export	manual	\N	Đơn DH0478 — Tạp hóa Cô Lan (Q.7)	2026-11-06 10:13:34+07
2225	312	-5.00	export	camera_session	546	Xuất qua camera, phiên #546	2026-11-06 10:19:34+07
2226	280	-2.00	export	manual	\N	Đơn DH0479 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-06 14:53:27+07
2227	300	-3.00	export	manual	\N	Đơn DH0479 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-06 14:55:27+07
2228	242	-6.00	export	camera_session	547	Xuất qua camera, phiên #547	2026-11-06 14:58:27+07
2229	201	-4.00	export	camera_session	548	Xuất qua camera, phiên #548	2026-11-06 15:01:16+07
2230	306	-1.00	export	manual	\N	Đơn DH0480 — Đại lý Hoàng Gia (Củ Chi)	2026-11-06 15:05:16+07
2231	200	-4.00	export	manual	\N	Đơn DH0480 — Đại lý Hoàng Gia (Củ Chi)	2026-11-06 15:10:16+07
2232	266	-1.00	export	manual	\N	Đơn DH0480 — Đại lý Hoàng Gia (Củ Chi)	2026-11-06 15:13:16+07
2233	319	-1.00	export	manual	\N	Đơn DH0480 — Đại lý Hoàng Gia (Củ Chi)	2026-11-06 15:13:16+07
2234	296	-1.00	export	manual	\N	Đơn DH0480 — Đại lý Hoàng Gia (Củ Chi)	2026-11-06 15:19:16+07
2235	318	-3.00	export	manual	\N	Đơn DH0481 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-06 15:32:25+07
2236	310	-2.00	export	manual	\N	Đơn DH0481 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-06 15:34:25+07
2237	300	-2.00	export	manual	\N	Đơn DH0481 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-06 15:40:25+07
2238	299	-4.00	export	camera_session	549	Xuất qua camera (ghi đè lệch số): Đếm lại bằng tay đúng số camera, phiếu ghi nhầm	2026-11-06 15:50:25+07
2239	332	-3.00	export	manual	\N	Đơn DH0482 — Căn tin trường THPT (Q.9)	2026-11-06 15:59:42+07
2240	301	-1.00	export	manual	\N	Đơn DH0482 — Căn tin trường THPT (Q.9)	2026-11-06 16:05:42+07
2241	262	-1.00	export	manual	\N	Đơn DH0482 — Căn tin trường THPT (Q.9)	2026-11-06 16:11:42+07
2242	287	-1.00	export	manual	\N	Đơn DH0483 — Đại lý Tân Thành (Long An)	2026-11-06 16:32:16+07
2243	308	-2.00	export	manual	\N	Đơn DH0483 — Đại lý Tân Thành (Long An)	2026-11-06 16:34:16+07
2244	199	-4.00	export	camera_session	550	Xuất qua camera, phiên #550	2026-11-06 16:39:16+07
2245	337	20.00	import	receipt_line	257	\N	2026-11-07 07:54:16+07
2246	338	12.00	import	receipt_line	258	\N	2026-11-07 07:59:36+07
2247	294	-3.00	export	manual	\N	Đơn DH0484 — Căn tin trường THPT (Q.9)	2026-11-07 09:07:52+07
2248	308	-1.00	export	manual	\N	Đơn DH0484 — Căn tin trường THPT (Q.9)	2026-11-07 09:09:52+07
2249	296	-2.00	export	manual	\N	Đơn DH0484 — Căn tin trường THPT (Q.9)	2026-11-07 09:15:52+07
2250	317	-2.00	export	manual	\N	Đơn DH0485 — Sạp Chú Hai (chợ Bình Điền)	2026-11-07 10:57:11+07
2251	242	-5.00	export	manual	\N	Đơn DH0485 — Sạp Chú Hai (chợ Bình Điền)	2026-11-07 11:01:11+07
2252	292	-2.00	export	manual	\N	Đơn DH0485 — Sạp Chú Hai (chợ Bình Điền)	2026-11-07 11:06:11+07
2253	242	-5.00	export	manual	\N	Đơn DH0486 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-07 11:08:56+07
2254	291	-3.00	export	manual	\N	Đơn DH0485 — Sạp Chú Hai (chợ Bình Điền)	2026-11-07 11:10:11+07
2255	311	-2.00	export	manual	\N	Đơn DH0486 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-07 11:10:56+07
2256	337	-2.00	export	manual	\N	Đơn DH0485 — Sạp Chú Hai (chợ Bình Điền)	2026-11-07 11:15:11+07
2257	261	-1.00	export	manual	\N	Đơn DH0486 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-07 11:16:56+07
2258	201	-2.00	export	manual	\N	Đơn DH0487 — Sạp Chú Hai (chợ Bình Điền)	2026-11-07 15:00:10+07
2259	312	-4.00	export	camera_session	553	Xuất qua camera, phiên #553	2026-11-07 15:06:10+07
2260	339	35.00	import	receipt_line	259	\N	2026-11-09 08:57:21+07
2261	340	20.00	import	receipt_line	260	\N	2026-11-09 09:01:54+07
2262	282	-3.00	export	manual	\N	Đơn DH0488 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-09 09:32:13+07
2263	332	-2.00	export	manual	\N	Đơn DH0489 — Tạp hóa Cô Lan (Q.7)	2026-11-09 09:32:36+07
2264	310	-3.00	export	manual	\N	Đơn DH0489 — Tạp hóa Cô Lan (Q.7)	2026-11-09 09:34:36+07
2265	301	-1.00	export	manual	\N	Đơn DH0488 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-09 09:38:13+07
2266	302	-1.00	export	manual	\N	Đơn DH0488 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-09 09:43:13+07
2267	337	-2.00	export	manual	\N	Đơn DH0490 — Đại lý Phát Lộc (Hóc Môn)	2026-11-09 09:47:05+07
2268	277	-2.00	export	manual	\N	Đơn DH0488 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-09 09:48:13+07
2269	280	-3.00	export	manual	\N	Đơn DH0490 — Đại lý Phát Lộc (Hóc Môn)	2026-11-09 09:49:05+07
2270	176	-2.00	export	manual	\N	Đơn DH0490 — Đại lý Phát Lộc (Hóc Môn)	2026-11-09 09:49:05+07
2271	341	8.00	import	receipt_line	261	\N	2026-11-09 09:51:46+07
2272	289	-3.00	export	manual	\N	Đơn DH0490 — Đại lý Phát Lộc (Hóc Môn)	2026-11-09 09:54:05+07
2273	213	-2.00	export	manual	\N	Đơn DH0488 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-09 09:54:13+07
2274	297	-2.00	export	manual	\N	Đơn DH0488 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-09 09:54:13+07
2275	285	-2.00	export	manual	\N	Đơn DH0488 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-09 10:00:13+07
2276	310	-3.00	export	manual	\N	Đơn DH0491 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-09 10:12:10+07
2277	285	-4.00	export	manual	\N	Đơn DH0491 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-09 10:18:10+07
2278	301	-2.00	export	manual	\N	Đơn DH0491 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-09 10:24:10+07
2279	317	-1.00	export	manual	\N	Đơn DH0492 — Đại lý Phát Lộc (Hóc Môn)	2026-11-09 10:29:14+07
2280	297	-4.00	export	manual	\N	Đơn DH0492 — Đại lý Phát Lộc (Hóc Môn)	2026-11-09 10:33:14+07
2281	309	-2.00	export	manual	\N	Đơn DH0492 — Đại lý Phát Lộc (Hóc Môn)	2026-11-09 10:39:14+07
2282	199	-1.00	export	camera_session	558	Xuất qua camera, phiên #558	2026-11-09 10:41:03+07
2283	298	-8.00	export	camera_session	558	Xuất qua camera, phiên #558	2026-11-09 10:41:03+07
2284	337	-4.00	export	manual	\N	Đơn DH0492 — Đại lý Phát Lộc (Hóc Môn)	2026-11-09 10:43:14+07
2285	272	-6.00	export	camera_session	559	Xuất qua camera, phiên #559	2026-11-09 10:44:03+07
2286	189	-3.00	export	manual	\N	Đơn DH0492 — Đại lý Phát Lộc (Hóc Môn)	2026-11-09 10:45:14+07
2287	301	-3.00	export	manual	\N	Đơn DH0493 — Quán ăn Tư Béo (Q.4)	2026-11-09 10:50:03+07
2288	282	-5.00	export	manual	\N	Đơn DH0494 — Quán ăn Tư Béo (Q.4)	2026-11-09 10:53:24+07
2289	273	-3.00	export	manual	\N	Đơn DH0493 — Quán ăn Tư Béo (Q.4)	2026-11-09 10:54:03+07
2290	305	-2.00	export	manual	\N	Đơn DH0494 — Quán ăn Tư Béo (Q.4)	2026-11-09 10:58:24+07
2291	289	-2.00	export	manual	\N	Đơn DH0493 — Quán ăn Tư Béo (Q.4)	2026-11-09 10:59:03+07
2292	332	-16.00	export	manual	\N	Đơn DH0494 — Quán ăn Tư Béo (Q.4)	2026-11-09 11:01:24+07
2293	311	-2.00	export	manual	\N	Đơn DH0493 — Quán ăn Tư Béo (Q.4)	2026-11-09 11:04:03+07
2294	337	-1.00	export	manual	\N	Đơn DH0495 — Tạp hóa Bà Tư (Q.8)	2026-11-09 13:52:51+07
2295	325	-2.00	export	manual	\N	Đơn DH0495 — Tạp hóa Bà Tư (Q.8)	2026-11-09 13:55:51+07
2296	330	-6.00	export	manual	\N	Đơn DH0495 — Tạp hóa Bà Tư (Q.8)	2026-11-09 14:01:51+07
2297	298	-17.00	export	manual	\N	Đơn DH0495 — Tạp hóa Bà Tư (Q.8)	2026-11-09 14:03:51+07
2298	294	-3.00	export	manual	\N	Đơn DH0496 — Quán cơm Ba Miền (Gò Vấp)	2026-11-09 14:13:40+07
2299	273	-1.00	export	manual	\N	Đơn DH0496 — Quán cơm Ba Miền (Gò Vấp)	2026-11-09 14:16:40+07
2300	326	-1.00	export	manual	\N	Đơn DH0496 — Quán cơm Ba Miền (Gò Vấp)	2026-11-09 14:16:40+07
2301	242	-2.00	export	manual	\N	Đơn DH0496 — Quán cơm Ba Miền (Gò Vấp)	2026-11-09 14:18:40+07
2302	284	-1.00	export	manual	\N	Đơn DH0496 — Quán cơm Ba Miền (Gò Vấp)	2026-11-09 14:21:40+07
2303	313	-2.00	export	manual	\N	Đơn DH0496 — Quán cơm Ba Miền (Gò Vấp)	2026-11-09 14:21:40+07
2304	342	15.00	import	receipt_line	262	\N	2026-11-10 08:39:58+07
2305	343	40.00	import	receipt_line	263	\N	2026-11-10 08:46:39+07
2306	305	-4.00	export	camera_session	562	Xuất qua camera, phiên #562	2026-11-10 09:27:42+07
2307	339	-4.00	export	camera_session	563	Xuất qua camera, phiên #563	2026-11-10 09:32:42+07
2308	344	20.00	import	receipt_line	264	\N	2026-11-10 10:13:11+07
2309	345	20.00	import	receipt_line	265	\N	2026-11-10 10:19:29+07
2310	287	-1.00	export	manual	\N	Đơn DH0498 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-10 10:30:15+07
2311	330	-11.00	export	camera_session	566	Xuất qua camera, phiên #566	2026-11-10 10:32:15+07
2312	274	-2.00	export	manual	\N	Đơn DH0498 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-10 10:36:15+07
2313	285	-2.00	export	manual	\N	Đơn DH0498 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-10 10:38:15+07
2314	325	-2.00	export	manual	\N	Đơn DH0499 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-10 10:59:37+07
2315	310	-5.00	export	camera_session	567	Xuất qua camera, phiên #567	2026-11-10 11:01:00+07
2316	242	-2.00	export	manual	\N	Đơn DH0499 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-10 11:01:37+07
2317	337	-2.00	export	manual	\N	Đơn DH0500 — Sạp Chú Hai (chợ Bình Điền)	2026-11-10 11:05:00+07
2318	296	-3.00	export	manual	\N	Đơn DH0500 — Sạp Chú Hai (chợ Bình Điền)	2026-11-10 11:08:00+07
2319	325	-4.00	export	manual	\N	Đơn DH0500 — Sạp Chú Hai (chợ Bình Điền)	2026-11-10 11:11:00+07
2320	313	-2.00	export	manual	\N	Đơn DH0500 — Sạp Chú Hai (chợ Bình Điền)	2026-11-10 11:15:00+07
2321	298	-2.00	export	manual	\N	Đơn DH0501 — Nhà hàng Hương Quê (Q.10)	2026-11-10 11:29:58+07
2322	176	-9.00	export	camera_session	568	Xuất qua camera, phiên #568	2026-11-10 11:32:58+07
2323	345	-2.00	export	camera_session	568	Xuất qua camera, phiên #568	2026-11-10 11:32:58+07
2324	246	-2.00	export	manual	\N	Đơn DH0501 — Nhà hàng Hương Quê (Q.10)	2026-11-10 11:37:58+07
2325	242	-6.00	export	camera_session	569	Xuất qua camera, phiên #569	2026-11-10 11:39:58+07
2326	330	-6.00	export	manual	\N	Đơn DH0502 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-10 14:20:57+07
2327	338	-1.00	export	manual	\N	Đơn DH0503 — Tạp hóa Chị Ngọc (Q.6)	2026-11-10 14:23:52+07
2328	297	-5.00	export	manual	\N	Đơn DH0502 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-10 14:24:57+07
2329	305	-1.00	export	manual	\N	Đơn DH0503 — Tạp hóa Chị Ngọc (Q.6)	2026-11-10 14:25:52+07
2330	319	-2.00	export	manual	\N	Đơn DH0502 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-10 14:29:57+07
2331	277	-2.00	export	manual	\N	Đơn DH0503 — Tạp hóa Chị Ngọc (Q.6)	2026-11-10 14:31:52+07
2332	287	-3.00	export	manual	\N	Đơn DH0504 — Tạp hóa Bà Tư (Q.8)	2026-11-10 15:35:28+07
2333	338	-3.00	export	manual	\N	Đơn DH0504 — Tạp hóa Bà Tư (Q.8)	2026-11-10 15:39:28+07
2334	285	-3.00	export	manual	\N	Đơn DH0504 — Tạp hóa Bà Tư (Q.8)	2026-11-10 15:43:28+07
2335	342	-3.00	export	manual	\N	Đơn DH0505 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-10 15:54:39+07
2336	282	-1.00	export	manual	\N	Đơn DH0505 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-10 15:57:39+07
2337	309	-2.00	export	manual	\N	Đơn DH0505 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-10 16:02:39+07
2338	316	-2.00	export	manual	\N	Đơn DH0506 — Cửa hàng 24h Bình An (Q.3)	2026-11-10 16:21:06+07
2339	332	-3.00	export	manual	\N	Đơn DH0506 — Cửa hàng 24h Bình An (Q.3)	2026-11-10 16:23:06+07
2340	201	-2.00	export	manual	\N	Đơn DH0507 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-11 08:48:15+07
2341	272	-4.00	export	manual	\N	Đơn DH0507 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-11 08:51:15+07
2342	342	-7.00	export	camera_session	570	Xuất qua camera, phiên #570	2026-11-11 08:53:15+07
2343	326	-3.00	export	manual	\N	Đơn DH0507 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-11 08:59:15+07
2344	282	-3.00	export	manual	\N	Đơn DH0508 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 08:59:37+07
2345	288	-3.00	export	manual	\N	Đơn DH0508 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 09:01:37+07
2346	294	-2.00	export	manual	\N	Đơn DH0508 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 09:07:37+07
2347	244	-2.00	export	manual	\N	Đơn DH0508 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 09:12:37+07
2348	277	-2.00	export	manual	\N	Đơn DH0509 — Tạp hóa Chị Ngọc (Q.6)	2026-11-11 09:34:11+07
2349	201	-2.00	export	camera_session	571	Xuất qua camera, phiên #571	2026-11-11 09:36:11+07
2350	327	-3.00	export	camera_session	571	Xuất qua camera, phiên #571	2026-11-11 09:36:11+07
2351	346	14.00	import	receipt_line	266	\N	2026-11-11 09:36:14+07
2352	297	-3.00	export	manual	\N	Đơn DH0510 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-11 09:36:35+07
2353	297	-3.00	export	manual	\N	Đơn DH0509 — Tạp hóa Chị Ngọc (Q.6)	2026-11-11 09:39:11+07
2354	310	-3.00	export	manual	\N	Đơn DH0510 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-11 09:39:35+07
2355	296	-1.00	export	manual	\N	Đơn DH0510 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-11 09:42:35+07
2356	328	-3.00	export	manual	\N	Đơn DH0510 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-11 09:42:35+07
2357	274	-11.00	export	manual	\N	Đơn DH0509 — Tạp hóa Chị Ngọc (Q.6)	2026-11-11 09:44:11+07
2358	347	20.00	import	receipt_line	267	\N	2026-11-11 09:44:20+07
2359	348	20.00	import	receipt_line	268	\N	2026-11-11 09:52:20+07
2360	349	14.00	import	receipt_line	269	\N	2026-11-11 09:58:01+07
2361	350	10.00	import	receipt_line	270	\N	2026-11-11 10:01:45+07
2362	309	-1.00	export	manual	\N	Đơn DH0511 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 10:04:44+07
2363	268	-1.00	export	manual	\N	Đơn DH0511 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 10:07:44+07
2364	331	-1.00	export	manual	\N	Đơn DH0511 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 10:07:44+07
2365	287	-2.00	export	manual	\N	Đơn DH0511 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 10:10:44+07
2366	319	-2.00	export	manual	\N	Đơn DH0511 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 10:12:44+07
2367	351	10.00	import	receipt_line	271	\N	2026-11-11 10:29:59+07
2368	352	8.00	import	receipt_line	272	\N	2026-11-11 10:37:48+07
2369	306	-2.00	export	manual	\N	Đơn DH0512 — Tạp hóa Chị Ngọc (Q.6)	2026-11-11 10:50:15+07
2370	342	-5.00	export	camera_session	579	Xuất qua camera, phiên #579	2026-11-11 10:56:15+07
2371	327	-2.00	export	manual	\N	Đơn DH0512 — Tạp hóa Chị Ngọc (Q.6)	2026-11-11 10:59:15+07
2372	346	-3.00	export	manual	\N	Đơn DH0513 — Sạp Chú Hai (chợ Bình Điền)	2026-11-11 11:00:38+07
2373	317	-2.00	export	manual	\N	Đơn DH0513 — Sạp Chú Hai (chợ Bình Điền)	2026-11-11 11:02:38+07
2374	274	-4.00	export	manual	\N	Đơn DH0514 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-11 11:34:04+07
2375	306	-2.00	export	manual	\N	Đơn DH0514 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-11 11:40:04+07
2376	311	-1.00	export	manual	\N	Đơn DH0514 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-11 11:43:04+07
2377	270	-3.00	export	manual	\N	Đơn DH0515 — Đại lý Hoàng Gia (Củ Chi)	2026-11-11 15:08:17+07
2378	297	-3.00	export	camera_session	580	Xuất qua camera, phiên #580	2026-11-11 15:13:17+07
2379	302	-1.00	export	manual	\N	Đơn DH0516 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 16:33:27+07
2380	323	-2.00	export	manual	\N	Đơn DH0516 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-11 16:39:27+07
2381	332	-5.00	export	camera_session	582	Xuất qua camera, phiên #582	2026-11-12 09:12:07+07
2382	246	-1.00	export	manual	\N	Đơn DH0517 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-12 09:15:07+07
2383	146	-1.00	export	manual	\N	Đơn DH0517 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-12 09:15:07+07
2384	290	-2.00	export	manual	\N	Đơn DH0517 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-12 09:21:07+07
2385	262	-1.00	export	manual	\N	Đơn DH0517 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-12 09:25:07+07
2386	278	-4.00	export	camera_session	583	Xuất qua camera, phiên #583	2026-11-12 09:30:27+07
2387	299	-2.00	export	manual	\N	Đơn DH0518 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-12 09:36:27+07
2388	327	-2.00	export	manual	\N	Đơn DH0518 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-12 09:40:27+07
2389	353	31.00	import	receipt_line	273	\N	2026-11-12 09:41:44+07
2390	317	-4.00	export	manual	\N	Đơn DH0518 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-12 09:43:27+07
2391	259	-4.00	export	camera_session	584	Xuất qua camera, phiên #584	2026-11-12 09:44:24+07
2392	142	-1.00	export	manual	\N	Đơn DH0519 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-12 09:47:24+07
2393	354	30.00	import	receipt_line	274	\N	2026-11-12 10:19:51+07
2394	355	35.00	import	receipt_line	275	\N	2026-11-12 10:24:33+07
2395	356	20.00	import	receipt_line	276	\N	2026-11-12 10:28:38+07
2396	357	70.00	import	receipt_line	277	\N	2026-11-12 10:33:10+07
2397	358	10.00	import	receipt_line	278	\N	2026-11-12 10:41:08+07
2398	308	-2.00	export	manual	\N	Đơn DH0520 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-12 10:41:24+07
2399	339	-3.00	export	manual	\N	Đơn DH0520 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-12 10:44:24+07
2400	285	-1.00	export	camera_session	590	Xuất qua camera, phiên #590	2026-11-12 10:49:24+07
2401	218	-3.00	export	camera_session	590	Xuất qua camera, phiên #590	2026-11-12 10:49:24+07
2402	302	-2.00	export	manual	\N	Đơn DH0521 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-12 10:57:10+07
2403	312	-5.00	export	manual	\N	Đơn DH0521 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-12 11:00:10+07
2404	226	-1.00	export	manual	\N	Đơn DH0521 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-12 11:03:10+07
2405	317	-3.00	export	manual	\N	Đơn DH0521 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-12 11:07:10+07
2406	331	-3.00	export	manual	\N	Đơn DH0521 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-12 11:10:10+07
2407	309	-2.00	export	manual	\N	Đơn DH0521 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-12 11:15:10+07
2408	354	-5.00	export	camera_session	591	Xuất qua camera, phiên #591	2026-11-12 13:34:37+07
2409	298	-11.00	export	manual	\N	Đơn DH0522 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-12 13:40:37+07
2410	329	-5.00	export	camera_session	592	Xuất qua camera, phiên #592	2026-11-12 13:45:37+07
2411	242	-4.00	export	camera_session	593	Xuất qua camera, phiên #593	2026-11-12 13:48:37+07
2412	326	-2.00	export	manual	\N	Đơn DH0523 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-12 13:49:50+07
2413	339	-4.00	export	manual	\N	Đơn DH0522 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-12 13:54:37+07
2414	277	-1.00	export	manual	\N	Đơn DH0523 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-12 13:54:50+07
2415	333	-2.00	export	manual	\N	Đơn DH0523 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-12 13:54:50+07
2416	298	-7.00	export	camera_session	594	Xuất qua camera, phiên #594	2026-11-12 13:56:50+07
2417	348	-3.00	export	manual	\N	Đơn DH0524 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-12 14:00:43+07
2418	306	-2.00	export	camera_session	595	Xuất qua camera, phiên #595	2026-11-12 14:05:43+07
2419	245	-2.00	export	camera_session	595	Xuất qua camera, phiên #595	2026-11-12 14:05:43+07
2420	242	-6.00	export	camera_session	596	Xuất qua camera, phiên #596	2026-11-12 14:10:43+07
2421	335	-5.00	export	camera_session	596	Xuất qua camera, phiên #596	2026-11-12 14:10:43+07
2422	272	-1.00	export	manual	\N	Đơn DH0525 — Cửa hàng 24h Bình An (Q.3)	2026-11-12 14:21:25+07
2423	319	-2.00	export	manual	\N	Đơn DH0525 — Cửa hàng 24h Bình An (Q.3)	2026-11-12 14:25:25+07
2424	282	-4.00	export	manual	\N	Đơn DH0526 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-12 14:26:44+07
2425	358	-3.00	export	manual	\N	Đơn DH0526 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-12 14:32:44+07
2426	272	-2.00	export	manual	\N	Đơn DH0526 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-12 14:37:44+07
2427	308	-2.00	export	manual	\N	Đơn DH0526 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-12 14:43:44+07
2428	301	-2.00	export	manual	\N	Đơn DH0527 — Tạp hóa Cô Lan (Q.7)	2026-11-12 15:44:50+07
2429	333	-3.00	export	manual	\N	Đơn DH0527 — Tạp hóa Cô Lan (Q.7)	2026-11-12 15:50:50+07
2430	313	-1.00	export	manual	\N	Đơn DH0527 — Tạp hóa Cô Lan (Q.7)	2026-11-12 15:55:50+07
2431	218	-3.00	export	manual	\N	Đơn DH0528 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-12 16:00:10+07
2432	300	-3.00	export	manual	\N	Đơn DH0527 — Tạp hóa Cô Lan (Q.7)	2026-11-12 16:00:50+07
2433	298	-7.00	export	manual	\N	Đơn DH0528 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-12 16:03:10+07
2434	359	10.00	import	receipt_line	279	\N	2026-11-13 08:12:35+07
2435	360	8.00	import	receipt_line	280	\N	2026-11-13 08:17:32+07
2436	361	20.00	import	receipt_line	282	\N	2026-11-13 08:30:29+07
2437	362	8.00	import	receipt_line	281	\N	2026-11-13 08:33:31+07
2438	330	-5.00	export	camera_session	602	Xuất qua camera, phiên #602	2026-11-13 08:36:19+07
2439	326	-4.00	export	camera_session	603	Xuất qua camera, phiên #603	2026-11-13 08:41:19+07
2440	312	-7.00	export	camera_session	604	Xuất qua camera, phiên #604	2026-11-13 08:46:35+07
2441	313	-2.00	export	manual	\N	Đơn DH0530 — Siêu thị mini Gia Hân (Q.12)	2026-11-13 08:49:35+07
2442	325	-2.00	export	manual	\N	Đơn DH0531 — Nhà hàng Hương Quê (Q.10)	2026-11-13 08:51:51+07
2443	324	-3.00	export	manual	\N	Đơn DH0530 — Siêu thị mini Gia Hân (Q.12)	2026-11-13 08:55:35+07
2444	346	-4.00	export	manual	\N	Đơn DH0531 — Nhà hàng Hương Quê (Q.10)	2026-11-13 08:56:51+07
2445	310	-5.00	export	manual	\N	Đơn DH0532 — Sạp Chú Hai (chợ Bình Điền)	2026-11-13 08:58:56+07
2446	317	-1.00	export	manual	\N	Đơn DH0532 — Sạp Chú Hai (chợ Bình Điền)	2026-11-13 09:03:56+07
2447	260	-1.00	export	manual	\N	Đơn DH0532 — Sạp Chú Hai (chợ Bình Điền)	2026-11-13 09:03:56+07
2448	282	-4.00	export	manual	\N	Đơn DH0532 — Sạp Chú Hai (chợ Bình Điền)	2026-11-13 09:07:56+07
2449	356	-1.00	export	manual	\N	Đơn DH0532 — Sạp Chú Hai (chợ Bình Điền)	2026-11-13 09:07:56+07
2450	363	30.00	import	receipt_line	283	\N	2026-11-13 09:09:05+07
2451	305	-1.00	export	manual	\N	Đơn DH0532 — Sạp Chú Hai (chợ Bình Điền)	2026-11-13 09:13:56+07
2452	335	-3.00	export	manual	\N	Đơn DH0532 — Sạp Chú Hai (chợ Bình Điền)	2026-11-13 09:15:56+07
2453	364	15.00	import	receipt_line	284	\N	2026-11-13 09:16:59+07
2454	346	-4.00	export	manual	\N	Đơn DH0532 — Sạp Chú Hai (chợ Bình Điền)	2026-11-13 09:17:56+07
2455	244	-1.00	export	manual	\N	Đơn DH0533 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-13 09:19:11+07
2456	286	-1.00	export	manual	\N	Đơn DH0533 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-13 09:19:11+07
2457	332	-3.00	export	manual	\N	Đơn DH0533 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-13 09:21:11+07
2458	272	-4.00	export	camera_session	607	Xuất qua camera, phiên #607	2026-11-13 09:26:11+07
2459	327	-2.00	export	manual	\N	Đơn DH0534 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-13 09:30:56+07
2460	338	-2.00	export	manual	\N	Đơn DH0533 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-13 09:32:11+07
2461	272	-5.00	export	manual	\N	Đơn DH0534 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-13 09:35:56+07
2462	348	-3.00	export	manual	\N	Đơn DH0533 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-13 09:37:11+07
2463	312	-6.00	export	manual	\N	Đơn DH0533 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-13 09:39:11+07
2464	313	-2.00	export	manual	\N	Đơn DH0535 — Siêu thị mini Gia Hân (Q.12)	2026-11-13 10:21:36+07
2465	335	-9.00	export	manual	\N	Đơn DH0535 — Siêu thị mini Gia Hân (Q.12)	2026-11-13 10:26:36+07
2466	336	-6.00	export	camera_session	608	Xuất qua camera, phiên #608	2026-11-13 10:30:42+07
2467	287	-2.00	export	manual	\N	Đơn DH0535 — Siêu thị mini Gia Hân (Q.12)	2026-11-13 10:32:36+07
2468	324	-2.00	export	manual	\N	Đơn DH0535 — Siêu thị mini Gia Hân (Q.12)	2026-11-13 10:34:36+07
2469	338	-3.00	export	manual	\N	Đơn DH0536 — Cửa hàng Minh Châu (Bình Tân)	2026-11-13 10:34:42+07
2470	310	-2.00	export	manual	\N	Đơn DH0536 — Cửa hàng Minh Châu (Bình Tân)	2026-11-13 10:39:42+07
2471	337	-3.00	export	manual	\N	Đơn DH0535 — Siêu thị mini Gia Hân (Q.12)	2026-11-13 10:40:36+07
2472	311	-2.00	export	manual	\N	Đơn DH0536 — Cửa hàng Minh Châu (Bình Tân)	2026-11-13 10:43:42+07
2473	189	-2.00	export	manual	\N	Đơn DH0536 — Cửa hàng Minh Châu (Bình Tân)	2026-11-13 10:45:42+07
2474	355	-4.00	export	camera_session	609	Xuất qua camera, phiên #609	2026-11-13 11:10:39+07
2475	270	-1.00	export	camera_session	610	Xuất qua camera, phiên #610	2026-11-13 11:13:39+07
2476	321	-3.00	export	camera_session	610	Xuất qua camera, phiên #610	2026-11-13 11:13:39+07
2477	305	-2.00	export	manual	\N	Đơn DH0537 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-13 11:18:39+07
2478	294	-2.00	export	manual	\N	Đơn DH0537 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-13 11:20:39+07
2479	324	-3.00	export	manual	\N	Đơn DH0538 — Căn tin trường THPT (Q.9)	2026-11-13 14:36:31+07
2480	261	-1.00	export	manual	\N	Đơn DH0538 — Căn tin trường THPT (Q.9)	2026-11-13 14:41:31+07
2481	278	-4.00	export	manual	\N	Đơn DH0538 — Căn tin trường THPT (Q.9)	2026-11-13 14:44:31+07
2482	226	-2.00	export	manual	\N	Đơn DH0538 — Căn tin trường THPT (Q.9)	2026-11-13 14:47:31+07
2483	309	-1.00	export	manual	\N	Đơn DH0538 — Căn tin trường THPT (Q.9)	2026-11-13 14:50:31+07
2484	298	-8.00	export	camera_session	611	Xuất qua camera, phiên #611	2026-11-13 15:24:57+07
2485	357	-2.00	export	camera_session	611	Xuất qua camera, phiên #611	2026-11-13 15:24:57+07
2486	278	-3.00	export	manual	\N	Đơn DH0539 — Quán cà phê Góc Phố (Q.1)	2026-11-13 15:28:57+07
2487	338	-2.00	export	manual	\N	Đơn DH0539 — Quán cà phê Góc Phố (Q.1)	2026-11-13 15:31:57+07
2488	335	-3.00	export	manual	\N	Đơn DH0540 — Tạp hóa Bà Tư (Q.8)	2026-11-14 08:41:41+07
2489	289	-5.00	export	camera_session	612	Xuất qua camera, phiên #612	2026-11-14 08:43:41+07
2490	311	-4.00	export	camera_session	613	Xuất qua camera, phiên #613	2026-11-14 08:48:41+07
2491	338	-1.00	export	manual	\N	Đơn DH0540 — Tạp hóa Bà Tư (Q.8)	2026-11-14 08:54:41+07
2492	247	-2.00	export	manual	\N	Đơn DH0540 — Tạp hóa Bà Tư (Q.8)	2026-11-14 08:54:41+07
2493	365	12.00	import	receipt_line	286	\N	2026-11-14 08:55:32+07
2494	309	-1.00	export	manual	\N	Đơn DH0540 — Tạp hóa Bà Tư (Q.8)	2026-11-14 09:00:41+07
2495	366	16.00	import	receipt_line	287	\N	2026-11-14 09:04:26+07
2496	367	15.00	import	receipt_line	288	\N	2026-11-14 09:13:18+07
2497	368	27.00	import	receipt_line	285	\N	2026-11-14 09:47:52+07
2498	247	-2.00	export	manual	\N	Đơn DH0541 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-14 10:10:55+07
2499	327	-3.00	export	manual	\N	Đơn DH0541 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-14 10:14:55+07
2500	286	-3.00	export	manual	\N	Đơn DH0541 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-14 10:20:55+07
2501	300	-7.00	export	manual	\N	Đơn DH0541 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-14 10:23:55+07
2502	335	-4.00	export	camera_session	618	Xuất qua camera, phiên #618	2026-11-14 10:29:15+07
2503	339	-2.00	export	manual	\N	Đơn DH0542 — Quán cà phê Góc Phố (Q.1)	2026-11-14 10:31:15+07
2504	346	-1.00	export	manual	\N	Đơn DH0542 — Quán cà phê Góc Phố (Q.1)	2026-11-14 10:36:15+07
2505	347	-1.00	export	manual	\N	Đơn DH0542 — Quán cà phê Góc Phố (Q.1)	2026-11-14 10:39:15+07
2506	272	-2.00	export	manual	\N	Đơn DH0542 — Quán cà phê Góc Phố (Q.1)	2026-11-14 10:42:15+07
2507	146	-2.00	export	manual	\N	Đơn DH0542 — Quán cà phê Góc Phố (Q.1)	2026-11-14 10:44:15+07
2508	218	-2.00	export	manual	\N	Đơn DH0543 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-14 13:47:16+07
2509	357	-5.00	export	manual	\N	Đơn DH0543 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-14 13:49:16+07
2510	348	-4.00	export	camera_session	619	Xuất qua camera, phiên #619	2026-11-14 13:51:16+07
2511	325	-2.00	export	manual	\N	Đơn DH0544 — Căn tin trường THPT (Q.9)	2026-11-14 13:54:33+07
2512	324	-2.00	export	manual	\N	Đơn DH0544 — Căn tin trường THPT (Q.9)	2026-11-14 14:00:33+07
2513	311	-2.00	export	manual	\N	Đơn DH0544 — Căn tin trường THPT (Q.9)	2026-11-14 14:05:33+07
2514	308	-2.00	export	manual	\N	Đơn DH0544 — Căn tin trường THPT (Q.9)	2026-11-14 14:07:33+07
2515	326	-4.00	export	manual	\N	Đơn DH0545 — Sạp Chú Hai (chợ Bình Điền)	2026-11-14 14:29:02+07
2516	260	-2.00	export	manual	\N	Đơn DH0545 — Sạp Chú Hai (chợ Bình Điền)	2026-11-14 14:31:02+07
2517	350	-3.00	export	manual	\N	Đơn DH0545 — Sạp Chú Hai (chợ Bình Điền)	2026-11-14 14:34:02+07
2518	369	20.00	import	receipt_line	290	\N	2026-11-16 08:06:31+07
2519	370	25.00	import	receipt_line	291	\N	2026-11-16 08:11:59+07
2520	371	14.00	import	receipt_line	292	\N	2026-11-16 08:18:28+07
2521	331	-2.00	export	manual	\N	Đơn DH0546 — Sạp Chú Hai (chợ Bình Điền)	2026-11-16 08:48:56+07
2522	142	-1.00	export	camera_session	624	Xuất qua camera, phiên #624	2026-11-16 08:51:56+07
2523	279	-3.00	export	camera_session	624	Xuất qua camera, phiên #624	2026-11-16 08:51:56+07
2524	332	-3.00	export	manual	\N	Đơn DH0546 — Sạp Chú Hai (chợ Bình Điền)	2026-11-16 08:57:56+07
2525	312	-9.00	export	camera_session	625	Xuất qua camera, phiên #625	2026-11-16 09:05:56+07
2526	343	-5.00	export	camera_session	625	Xuất qua camera, phiên #625	2026-11-16 09:05:56+07
2527	372	19.00	import	receipt_line	289	\N	2026-11-16 09:07:29+07
2528	373	14.00	import	receipt_line	293	\N	2026-11-16 09:47:44+07
2529	299	-3.00	export	manual	\N	Đơn DH0547 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-16 09:48:58+07
2530	336	-6.00	export	manual	\N	Đơn DH0547 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-16 09:51:58+07
2531	279	-4.00	export	camera_session	627	Xuất qua camera, phiên #627	2026-11-16 09:57:58+07
2532	318	-2.00	export	manual	\N	Đơn DH0548 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-16 10:01:39+07
2533	286	-1.00	export	manual	\N	Đơn DH0547 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-16 10:01:58+07
2534	292	-4.00	export	camera_session	628	Xuất qua camera, phiên #628	2026-11-16 10:04:39+07
2535	245	-1.00	export	manual	\N	Đơn DH0547 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-16 10:06:58+07
2536	305	-2.00	export	manual	\N	Đơn DH0548 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-16 10:09:39+07
2537	357	-8.00	export	camera_session	629	Xuất qua camera, phiên #629	2026-11-16 10:13:39+07
3197	445	20.00	import	receipt_line	368	\N	2026-12-01 08:04:57+07
2538	272	-3.00	export	manual	\N	Đơn DH0549 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-16 10:55:19+07
2539	343	-4.00	export	camera_session	630	Xuất qua camera, phiên #630	2026-11-16 11:01:19+07
2540	226	-2.00	export	manual	\N	Đơn DH0549 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-16 11:04:19+07
2541	157	-1.00	export	manual	\N	Đơn DH0549 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-16 11:04:19+07
2542	311	-2.00	export	manual	\N	Đơn DH0549 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-16 11:08:19+07
2543	230	-1.00	export	manual	\N	Đơn DH0549 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-16 11:08:19+07
2544	321	-1.00	export	manual	\N	Đơn DH0549 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-16 11:10:19+07
2545	329	-14.00	export	manual	\N	Đơn DH0550 — Cửa hàng 24h Bình An (Q.3)	2026-11-16 11:35:21+07
2546	355	-2.00	export	manual	\N	Đơn DH0550 — Cửa hàng 24h Bình An (Q.3)	2026-11-16 11:40:21+07
2547	337	-4.00	export	manual	\N	Đơn DH0550 — Cửa hàng 24h Bình An (Q.3)	2026-11-16 11:42:21+07
2548	334	-2.00	export	manual	\N	Đơn DH0550 — Cửa hàng 24h Bình An (Q.3)	2026-11-16 11:48:21+07
2549	299	-10.00	export	camera_session	631	Xuất qua camera, phiên #631	2026-11-16 15:04:40+07
2550	287	-2.00	export	camera_session	632	Xuất qua camera, phiên #632	2026-11-16 15:13:40+07
2551	248	-2.00	export	camera_session	632	Xuất qua camera, phiên #632	2026-11-16 15:13:40+07
2552	292	-2.00	export	manual	\N	Đơn DH0551 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-16 15:18:40+07
2553	374	22.00	import	receipt_line	294	\N	2026-11-17 08:37:44+07
2554	225	-3.00	export	manual	\N	Đơn DH0552 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-17 08:46:44+07
2555	375	35.00	import	receipt_line	296	\N	2026-11-17 08:49:15+07
2556	331	-2.00	export	manual	\N	Đơn DH0552 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-17 08:51:44+07
2557	376	60.00	import	receipt_line	295	\N	2026-11-17 08:54:19+07
2558	218	-2.00	export	manual	\N	Đơn DH0553 — Sạp Chú Hai (chợ Bình Điền)	2026-11-17 09:20:30+07
2559	230	-2.00	export	manual	\N	Đơn DH0553 — Sạp Chú Hai (chợ Bình Điền)	2026-11-17 09:30:30+07
2560	347	-3.00	export	manual	\N	Đơn DH0554 — Đại lý Phát Lộc (Hóc Môn)	2026-11-17 09:32:52+07
2561	332	-3.00	export	manual	\N	Đơn DH0553 — Sạp Chú Hai (chợ Bình Điền)	2026-11-17 09:33:30+07
2562	347	-1.00	export	manual	\N	Đơn DH0553 — Sạp Chú Hai (chợ Bình Điền)	2026-11-17 09:35:30+07
2563	332	-2.00	export	camera_session	637	Xuất qua camera, phiên #637	2026-11-17 09:36:52+07
2564	283	-8.00	export	camera_session	637	Xuất qua camera, phiên #637	2026-11-17 09:36:52+07
2565	313	-1.00	export	manual	\N	Đơn DH0555 — Tạp hóa Cô Lan (Q.7)	2026-11-17 09:41:04+07
2566	339	-2.00	export	manual	\N	Đơn DH0554 — Đại lý Phát Lộc (Hóc Môn)	2026-11-17 09:41:52+07
2567	320	-2.00	export	manual	\N	Đơn DH0555 — Tạp hóa Cô Lan (Q.7)	2026-11-17 09:43:04+07
2568	355	-3.00	export	manual	\N	Đơn DH0555 — Tạp hóa Cô Lan (Q.7)	2026-11-17 09:47:04+07
2569	259	-3.00	export	manual	\N	Đơn DH0556 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-17 10:05:19+07
2570	357	-4.00	export	camera_session	638	Xuất qua camera, phiên #638	2026-11-17 10:10:19+07
2571	225	-2.00	export	manual	\N	Đơn DH0557 — Quán cơm Ba Miền (Gò Vấp)	2026-11-17 10:15:07+07
2572	276	-5.00	export	manual	\N	Đơn DH0556 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-17 10:15:19+07
2573	345	-3.00	export	manual	\N	Đơn DH0556 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-17 10:19:19+07
2574	334	-3.00	export	manual	\N	Đơn DH0557 — Quán cơm Ba Miền (Gò Vấp)	2026-11-17 10:20:07+07
2575	272	-2.00	export	manual	\N	Đơn DH0557 — Quán cơm Ba Miền (Gò Vấp)	2026-11-17 10:23:07+07
2576	353	-1.00	export	manual	\N	Đơn DH0557 — Quán cơm Ba Miền (Gò Vấp)	2026-11-17 10:23:07+07
2577	377	12.00	import	receipt_line	297	\N	2026-11-17 10:36:27+07
2578	378	16.00	import	receipt_line	298	\N	2026-11-17 10:41:46+07
2579	379	15.00	import	receipt_line	299	\N	2026-11-17 10:48:43+07
2580	350	-2.00	export	manual	\N	Đơn DH0558 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-17 11:19:51+07
2581	292	-2.00	export	manual	\N	Đơn DH0559 — Cửa hàng Minh Châu (Bình Tân)	2026-11-17 11:21:29+07
2582	248	-2.00	export	manual	\N	Đơn DH0558 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-17 11:22:51+07
2583	218	-2.00	export	manual	\N	Đơn DH0559 — Cửa hàng Minh Châu (Bình Tân)	2026-11-17 11:24:29+07
2584	316	-3.00	export	manual	\N	Đơn DH0558 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-17 11:24:51+07
2585	353	-2.00	export	manual	\N	Đơn DH0559 — Cửa hàng Minh Châu (Bình Tân)	2026-11-17 11:27:29+07
2586	230	-2.00	export	manual	\N	Đơn DH0560 — Đại lý Hoàng Gia (Củ Chi)	2026-11-17 11:29:43+07
2587	247	-3.00	export	manual	\N	Đơn DH0559 — Cửa hàng Minh Châu (Bình Tân)	2026-11-17 11:32:29+07
2588	286	-2.00	export	manual	\N	Đơn DH0560 — Đại lý Hoàng Gia (Củ Chi)	2026-11-17 11:33:43+07
2589	354	-2.00	export	manual	\N	Đơn DH0560 — Đại lý Hoàng Gia (Củ Chi)	2026-11-17 11:36:43+07
2590	353	-3.00	export	manual	\N	Đơn DH0560 — Đại lý Hoàng Gia (Củ Chi)	2026-11-17 11:39:43+07
2591	230	-1.00	export	manual	\N	Đơn DH0561 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-17 14:24:32+07
2592	305	-1.00	export	manual	\N	Đơn DH0561 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-17 14:28:32+07
2593	344	-1.00	export	manual	\N	Đơn DH0561 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-17 14:28:32+07
2594	259	-2.00	export	manual	\N	Đơn DH0561 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-17 14:32:32+07
2595	333	-2.00	export	manual	\N	Đơn DH0561 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-17 14:35:32+07
2596	319	-1.00	export	manual	\N	Đơn DH0561 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-17 14:41:32+07
2597	374	-2.00	export	manual	\N	Đơn DH0562 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-17 14:45:14+07
2598	339	-2.00	export	manual	\N	Đơn DH0562 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-17 14:48:14+07
2599	335	-9.00	export	camera_session	642	Xuất qua camera, phiên #642	2026-11-17 14:53:14+07
2600	350	-1.00	export	manual	\N	Đơn DH0562 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-17 14:58:14+07
2601	299	-5.00	export	camera_session	643	Xuất qua camera, phiên #643	2026-11-17 15:02:14+07
2602	230	-1.00	export	manual	\N	Đơn DH0562 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-17 15:05:14+07
2603	369	-1.00	export	manual	\N	Đơn DH0562 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-17 15:05:14+07
2604	335	-7.00	export	camera_session	644	Xuất qua camera, phiên #644	2026-11-17 16:01:31+07
2605	262	-1.00	export	manual	\N	Đơn DH0563 — Đại lý Phát Lộc (Hóc Môn)	2026-11-17 16:05:31+07
2606	345	-3.00	export	manual	\N	Đơn DH0563 — Đại lý Phát Lộc (Hóc Môn)	2026-11-17 16:10:31+07
2607	294	-2.00	export	manual	\N	Đơn DH0563 — Đại lý Phát Lộc (Hóc Môn)	2026-11-17 16:15:31+07
2608	354	-3.00	export	manual	\N	Đơn DH0563 — Đại lý Phát Lộc (Hóc Môn)	2026-11-17 16:17:31+07
2609	262	-2.00	export	manual	\N	Đơn DH0564 — Quán cà phê Góc Phố (Q.1)	2026-11-17 16:31:04+07
2610	299	-6.00	export	manual	\N	Đơn DH0564 — Quán cà phê Góc Phố (Q.1)	2026-11-17 16:37:04+07
2611	380	18.00	import	receipt_line	300	\N	2026-11-18 08:10:02+07
2612	381	22.00	import	receipt_line	301	\N	2026-11-18 08:18:52+07
2613	382	12.00	import	receipt_line	302	\N	2026-11-18 08:28:21+07
2614	383	12.00	import	receipt_line	306	\N	2026-11-18 08:33:40+07
2615	384	14.00	import	receipt_line	307	\N	2026-11-18 08:37:24+07
2616	327	-3.00	export	manual	\N	Đơn DH0565 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 08:38:21+07
2617	283	-4.00	export	manual	\N	Đơn DH0565 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 08:41:21+07
2618	375	-1.00	export	manual	\N	Đơn DH0565 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 08:41:21+07
2619	385	10.00	import	receipt_line	308	\N	2026-11-18 08:44:08+07
2620	340	-3.00	export	manual	\N	Đơn DH0565 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 08:44:21+07
2621	386	12.00	import	receipt_line	303	\N	2026-11-18 08:46:12+07
2622	353	-8.00	export	camera_session	654	Xuất qua camera, phiên #654	2026-11-18 08:46:21+07
2623	363	-3.00	export	manual	\N	Đơn DH0565 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 08:49:21+07
2624	387	10.00	import	receipt_line	309	\N	2026-11-18 08:49:41+07
2625	356	-3.00	export	manual	\N	Đơn DH0565 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 08:55:21+07
2626	388	10.00	import	receipt_line	305	\N	2026-11-18 08:55:34+07
2627	343	-2.00	export	manual	\N	Đơn DH0566 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-18 08:56:57+07
2628	357	-9.00	export	manual	\N	Đơn DH0566 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-18 09:02:57+07
2629	247	-1.00	export	manual	\N	Đơn DH0566 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-18 09:05:57+07
2630	389	7.00	import	receipt_line	304	\N	2026-11-18 09:27:39+07
2631	358	-5.00	export	manual	\N	Đơn DH0567 — Cửa hàng Minh Châu (Bình Tân)	2026-11-18 09:38:04+07
2632	323	-1.00	export	manual	\N	Đơn DH0567 — Cửa hàng Minh Châu (Bình Tân)	2026-11-18 09:44:04+07
2633	357	-3.00	export	manual	\N	Đơn DH0567 — Cửa hàng Minh Châu (Bình Tân)	2026-11-18 09:49:04+07
2634	262	-3.00	export	camera_session	658	Xuất qua camera, phiên #658	2026-11-18 10:01:39+07
2635	351	-1.00	export	camera_session	658	Xuất qua camera, phiên #658	2026-11-18 10:01:39+07
2636	313	-2.00	export	manual	\N	Đơn DH0569 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-18 10:02:19+07
2637	278	-3.00	export	manual	\N	Đơn DH0569 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-18 10:06:19+07
2638	216	-1.00	export	manual	\N	Đơn DH0569 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-18 10:06:19+07
2639	247	-1.00	export	manual	\N	Đơn DH0568 — Quán cà phê Góc Phố (Q.1)	2026-11-18 10:07:39+07
2640	302	-2.00	export	manual	\N	Đơn DH0568 — Quán cà phê Góc Phố (Q.1)	2026-11-18 10:13:39+07
2641	356	-2.00	export	manual	\N	Đơn DH0570 — Tạp hóa Chị Ngọc (Q.6)	2026-11-18 10:30:04+07
2642	341	-3.00	export	manual	\N	Đơn DH0570 — Tạp hóa Chị Ngọc (Q.6)	2026-11-18 10:33:04+07
2643	212	-2.00	export	manual	\N	Đơn DH0570 — Tạp hóa Chị Ngọc (Q.6)	2026-11-18 10:37:04+07
2644	248	-2.00	export	manual	\N	Đơn DH0570 — Tạp hóa Chị Ngọc (Q.6)	2026-11-18 10:43:04+07
2645	243	-1.00	export	manual	\N	Đơn DH0571 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 10:57:38+07
2646	344	-2.00	export	manual	\N	Đơn DH0571 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 11:01:38+07
2647	355	-3.00	export	manual	\N	Đơn DH0571 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 11:07:38+07
2648	216	-2.00	export	camera_session	659	Xuất qua camera, phiên #659	2026-11-18 11:10:38+07
2649	368	-4.00	export	camera_session	659	Xuất qua camera, phiên #659	2026-11-18 11:10:38+07
2650	321	-3.00	export	manual	\N	Đơn DH0572 — Quán ăn Tư Béo (Q.4)	2026-11-18 13:53:30+07
2651	157	-2.00	export	manual	\N	Đơn DH0572 — Quán ăn Tư Béo (Q.4)	2026-11-18 13:55:30+07
2652	383	-1.00	export	manual	\N	Đơn DH0572 — Quán ăn Tư Béo (Q.4)	2026-11-18 13:55:30+07
2653	347	-2.00	export	manual	\N	Đơn DH0572 — Quán ăn Tư Béo (Q.4)	2026-11-18 13:57:30+07
2654	319	-1.00	export	manual	\N	Đơn DH0572 — Quán ăn Tư Béo (Q.4)	2026-11-18 14:01:30+07
2655	319	-3.00	export	manual	\N	Đơn DH0573 — Tạp hóa Cô Lan (Q.7)	2026-11-18 14:21:54+07
2656	258	-2.00	export	manual	\N	Đơn DH0573 — Tạp hóa Cô Lan (Q.7)	2026-11-18 14:23:54+07
2657	245	-1.00	export	manual	\N	Đơn DH0573 — Tạp hóa Cô Lan (Q.7)	2026-11-18 14:28:54+07
2658	369	-2.00	export	manual	\N	Đơn DH0574 — Đại lý Phát Lộc (Hóc Môn)	2026-11-18 14:59:02+07
2659	316	-3.00	export	manual	\N	Đơn DH0574 — Đại lý Phát Lộc (Hóc Môn)	2026-11-18 15:04:02+07
2660	344	-2.00	export	manual	\N	Đơn DH0574 — Đại lý Phát Lộc (Hóc Môn)	2026-11-18 15:06:02+07
2661	243	-1.00	export	manual	\N	Đơn DH0575 — Quán cà phê Góc Phố (Q.1)	2026-11-18 16:22:28+07
2662	350	-4.00	export	camera_session	660	Xuất qua camera, phiên #660	2026-11-18 16:26:17+07
2663	389	-1.00	export	camera_session	660	Xuất qua camera, phiên #660	2026-11-18 16:26:17+07
2664	146	-1.00	export	manual	\N	Đơn DH0575 — Quán cà phê Góc Phố (Q.1)	2026-11-18 16:28:28+07
2665	314	-2.00	export	manual	\N	Đơn DH0575 — Quán cà phê Góc Phố (Q.1)	2026-11-18 16:28:28+07
2666	345	-3.00	export	manual	\N	Đơn DH0575 — Quán cà phê Góc Phố (Q.1)	2026-11-18 16:30:28+07
2667	343	-3.00	export	manual	\N	Đơn DH0576 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 16:32:17+07
2668	368	-2.00	export	manual	\N	Đơn DH0575 — Quán cà phê Góc Phố (Q.1)	2026-11-18 16:33:28+07
2669	351	-2.00	export	manual	\N	Đơn DH0575 — Quán cà phê Góc Phố (Q.1)	2026-11-18 16:36:28+07
2670	335	-2.00	export	manual	\N	Đơn DH0576 — Cửa hàng 24h Bình An (Q.3)	2026-11-18 16:38:17+07
2671	390	35.00	import	receipt_line	310	\N	2026-11-19 08:01:08+07
2672	286	-1.00	export	manual	\N	Đơn DH0577 — Sạp Chú Hai (chợ Bình Điền)	2026-11-19 08:48:39+07
2673	313	-2.00	export	manual	\N	Đơn DH0577 — Sạp Chú Hai (chợ Bình Điền)	2026-11-19 08:51:39+07
2674	325	-2.00	export	manual	\N	Đơn DH0577 — Sạp Chú Hai (chợ Bình Điền)	2026-11-19 08:56:39+07
2675	320	-1.00	export	manual	\N	Đơn DH0577 — Sạp Chú Hai (chợ Bình Điền)	2026-11-19 09:01:39+07
2676	316	-1.00	export	manual	\N	Đơn DH0577 — Sạp Chú Hai (chợ Bình Điền)	2026-11-19 09:04:39+07
2677	349	-2.00	export	manual	\N	Đơn DH0577 — Sạp Chú Hai (chợ Bình Điền)	2026-11-19 09:04:39+07
2678	391	40.00	import	receipt_line	311	\N	2026-11-19 09:26:57+07
2679	392	60.00	import	receipt_line	312	\N	2026-11-19 09:32:05+07
2680	335	-7.00	export	camera_session	664	Xuất qua camera, phiên #664	2026-11-19 09:40:32+07
2681	393	8.00	import	receipt_line	313	\N	2026-11-19 09:41:16+07
2682	330	-3.00	export	manual	\N	Đơn DH0578 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-19 09:44:32+07
2683	354	-4.00	export	camera_session	666	Xuất qua camera, phiên #666	2026-11-19 09:49:32+07
2684	325	-1.00	export	manual	\N	Đơn DH0579 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-19 11:07:30+07
2685	259	-1.00	export	manual	\N	Đơn DH0579 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-19 11:13:30+07
2686	375	-4.00	export	camera_session	667	Xuất qua camera, phiên #667	2026-11-19 11:16:30+07
2687	343	-5.00	export	camera_session	668	Xuất qua camera, phiên #668	2026-11-19 11:21:30+07
2688	331	-2.00	export	manual	\N	Đơn DH0579 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-19 11:23:30+07
2689	330	-5.00	export	camera_session	669	Xuất qua camera, phiên #669	2026-11-19 13:49:25+07
2690	392	-3.00	export	manual	\N	Đơn DH0580 — Đại lý Hoàng Gia (Củ Chi)	2026-11-19 13:54:25+07
2691	392	-10.00	export	camera_session	670	Xuất qua camera, phiên #670	2026-11-19 14:58:15+07
2692	330	-5.00	export	manual	\N	Đơn DH0581 — Tạp hóa Bà Tư (Q.8)	2026-11-19 15:01:15+07
2693	355	-5.00	export	camera_session	671	Xuất qua camera, phiên #671	2026-11-20 09:08:53+07
2694	349	-1.00	export	manual	\N	Đơn DH0582 — Quán ăn Tư Béo (Q.4)	2026-11-20 09:10:53+07
2695	392	-5.00	export	camera_session	672	Xuất qua camera, phiên #672	2026-11-20 09:15:13+07
2696	325	-4.00	export	camera_session	673	Xuất qua camera, phiên #673	2026-11-20 09:16:53+07
2697	358	-2.00	export	manual	\N	Đơn DH0582 — Quán ăn Tư Béo (Q.4)	2026-11-20 09:18:53+07
2698	394	10.00	import	receipt_line	314	\N	2026-11-20 09:20:53+07
2699	374	-5.00	export	manual	\N	Đơn DH0583 — Căn tin trường THPT (Q.9)	2026-11-20 09:21:13+07
2700	375	-7.00	export	manual	\N	Đơn DH0584 — Đại lý Tân Thành (Long An)	2026-11-20 09:22:15+07
2701	382	-2.00	export	manual	\N	Đơn DH0583 — Căn tin trường THPT (Q.9)	2026-11-20 09:24:13+07
2702	321	-1.00	export	manual	\N	Đơn DH0584 — Đại lý Tân Thành (Long An)	2026-11-20 09:24:15+07
2703	385	-2.00	export	manual	\N	Đơn DH0584 — Đại lý Tân Thành (Long An)	2026-11-20 09:24:15+07
2704	381	-4.00	export	camera_session	675	Xuất qua camera, phiên #675	2026-11-20 09:27:15+07
2705	345	-3.00	export	manual	\N	Đơn DH0585 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 09:55:04+07
2706	340	-3.00	export	manual	\N	Đơn DH0585 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 10:01:04+07
2707	395	50.00	import	receipt_line	315	\N	2026-11-20 10:03:46+07
2708	392	-9.00	export	camera_session	677	Xuất qua camera, phiên #677	2026-11-20 10:06:04+07
2709	396	40.00	import	receipt_line	316	\N	2026-11-20 10:09:24+07
2710	386	-1.00	export	manual	\N	Đơn DH0585 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 10:12:04+07
2711	397	50.00	import	receipt_line	317	\N	2026-11-20 10:14:08+07
2712	391	-4.00	export	camera_session	680	Xuất qua camera, phiên #680	2026-11-20 10:18:04+07
2713	366	-1.00	export	manual	\N	Đơn DH0586 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-20 10:41:47+07
2714	333	-4.00	export	manual	\N	Đơn DH0587 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-20 10:44:35+07
2715	334	-7.00	export	manual	\N	Đơn DH0587 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-20 10:46:35+07
2716	348	-3.00	export	manual	\N	Đơn DH0586 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-20 10:46:47+07
2717	381	-2.00	export	manual	\N	Đơn DH0588 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 11:00:38+07
2718	299	-6.00	export	manual	\N	Đơn DH0588 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 11:04:38+07
2719	347	-1.00	export	manual	\N	Đơn DH0588 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 11:07:38+07
2720	245	-1.00	export	manual	\N	Đơn DH0588 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 11:11:38+07
2721	365	-1.00	export	manual	\N	Đơn DH0588 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 11:11:38+07
2722	325	-1.00	export	manual	\N	Đơn DH0588 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 11:13:38+07
2723	371	-1.00	export	manual	\N	Đơn DH0588 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 11:13:38+07
2724	391	-4.00	export	manual	\N	Đơn DH0588 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-20 11:19:38+07
2725	392	-5.00	export	manual	\N	Đơn DH0589 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-20 11:19:51+07
2726	320	-2.00	export	manual	\N	Đơn DH0589 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-20 11:25:51+07
2727	371	-2.00	export	manual	\N	Đơn DH0589 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-20 11:31:51+07
2728	391	-4.00	export	manual	\N	Đơn DH0589 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-20 11:35:51+07
2729	335	-1.00	export	manual	\N	Đơn DH0590 — Quán ăn Tư Béo (Q.4)	2026-11-20 13:42:43+07
2730	376	-5.00	export	manual	\N	Đơn DH0590 — Quán ăn Tư Béo (Q.4)	2026-11-20 13:42:43+07
2731	371	-1.00	export	manual	\N	Đơn DH0590 — Quán ăn Tư Béo (Q.4)	2026-11-20 13:48:43+07
2732	330	-12.00	export	camera_session	681	Xuất qua camera, phiên #681	2026-11-20 14:11:49+07
2733	371	-3.00	export	manual	\N	Đơn DH0591 — Đại lý Tân Thành (Long An)	2026-11-20 14:16:49+07
2734	290	-1.00	export	manual	\N	Đơn DH0592 — Nhà hàng Hương Quê (Q.10)	2026-11-20 15:11:38+07
2735	376	-5.00	export	manual	\N	Đơn DH0592 — Nhà hàng Hương Quê (Q.10)	2026-11-20 15:17:38+07
2736	333	-2.00	export	manual	\N	Đơn DH0592 — Nhà hàng Hương Quê (Q.10)	2026-11-20 15:20:38+07
2737	259	-1.00	export	manual	\N	Đơn DH0593 — Căn tin trường THPT (Q.9)	2026-11-20 15:25:24+07
2738	391	-8.00	export	manual	\N	Đơn DH0593 — Căn tin trường THPT (Q.9)	2026-11-20 15:29:24+07
2739	345	-2.00	export	manual	\N	Đơn DH0593 — Căn tin trường THPT (Q.9)	2026-11-20 15:32:24+07
2740	286	-2.00	export	manual	\N	Đơn DH0593 — Căn tin trường THPT (Q.9)	2026-11-20 15:37:24+07
2741	339	-3.00	export	manual	\N	Đơn DH0594 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:10:58+07
2742	348	-2.00	export	manual	\N	Đơn DH0595 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:11:44+07
2743	248	-1.00	export	manual	\N	Đơn DH0594 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:12:58+07
2744	345	-4.00	export	manual	\N	Đơn DH0594 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:15:58+07
2745	337	-1.00	export	manual	\N	Đơn DH0595 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:16:44+07
2746	365	-3.00	export	manual	\N	Đơn DH0594 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:17:58+07
2747	339	-6.00	export	camera_session	682	Xuất qua camera, phiên #682	2026-11-20 16:20:42+07
2748	224	-3.00	export	manual	\N	Đơn DH0596 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:23:42+07
2749	303	-1.00	export	manual	\N	Đơn DH0596 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:23:42+07
2750	299	-8.00	export	manual	\N	Đơn DH0596 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:28:42+07
2751	396	-4.00	export	manual	\N	Đơn DH0596 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:32:42+07
2752	319	-2.00	export	manual	\N	Đơn DH0596 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:37:42+07
2753	359	-1.00	export	manual	\N	Đơn DH0596 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:37:42+07
2754	330	-3.00	export	manual	\N	Đơn DH0596 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:43:42+07
2755	275	-1.00	export	manual	\N	Đơn DH0596 — Quán cà phê Góc Phố (Q.1)	2026-11-20 16:43:42+07
2756	337	-1.00	export	manual	\N	Đơn DH0597 — Quán ăn Tư Béo (Q.4)	2026-11-21 08:53:08+07
2757	372	-3.00	export	manual	\N	Đơn DH0597 — Quán ăn Tư Béo (Q.4)	2026-11-21 08:55:08+07
2758	360	-2.00	export	manual	\N	Đơn DH0597 — Quán ăn Tư Béo (Q.4)	2026-11-21 09:01:08+07
2759	353	-4.00	export	camera_session	683	Xuất qua camera, phiên #683	2026-11-21 09:05:31+07
2760	382	-2.00	export	manual	\N	Đơn DH0598 — Siêu thị mini Gia Hân (Q.12)	2026-11-21 09:10:31+07
2761	376	-3.00	export	manual	\N	Đơn DH0598 — Siêu thị mini Gia Hân (Q.12)	2026-11-21 09:15:31+07
2762	339	-3.00	export	manual	\N	Đơn DH0598 — Siêu thị mini Gia Hân (Q.12)	2026-11-21 09:21:31+07
2763	398	30.00	import	receipt_line	318	\N	2026-11-21 09:40:31+07
2764	399	14.00	import	receipt_line	319	\N	2026-11-21 09:50:20+07
2765	381	-2.00	export	manual	\N	Đơn DH0599 — Cửa hàng 24h Bình An (Q.3)	2026-11-21 10:10:16+07
2766	339	-5.00	export	camera_session	686	Xuất qua camera, phiên #686	2026-11-21 10:14:16+07
2767	318	-3.00	export	manual	\N	Đơn DH0599 — Cửa hàng 24h Bình An (Q.3)	2026-11-21 10:20:16+07
2768	328	-1.00	export	manual	\N	Đơn DH0599 — Cửa hàng 24h Bình An (Q.3)	2026-11-21 10:25:16+07
2769	322	-1.00	export	manual	\N	Đơn DH0599 — Cửa hàng 24h Bình An (Q.3)	2026-11-21 10:27:16+07
2770	368	-2.00	export	manual	\N	Đơn DH0600 — Quán cơm Ba Miền (Gò Vấp)	2026-11-21 10:32:17+07
2771	322	-2.00	export	manual	\N	Đơn DH0600 — Quán cơm Ba Miền (Gò Vấp)	2026-11-21 10:34:17+07
2772	248	-1.00	export	manual	\N	Đơn DH0601 — Đại lý Tân Thành (Long An)	2026-11-21 10:34:19+07
2773	380	-2.00	export	manual	\N	Đơn DH0601 — Đại lý Tân Thành (Long An)	2026-11-21 10:38:19+07
2774	392	-6.00	export	manual	\N	Đơn DH0602 — Quán cà phê Góc Phố (Q.1)	2026-11-21 10:59:45+07
2775	299	-4.00	export	manual	\N	Đơn DH0602 — Quán cà phê Góc Phố (Q.1)	2026-11-21 11:05:45+07
2776	395	-2.00	export	manual	\N	Đơn DH0602 — Quán cà phê Góc Phố (Q.1)	2026-11-21 11:05:45+07
2777	353	-5.00	export	camera_session	687	Xuất qua camera, phiên #687	2026-11-21 11:10:45+07
2778	286	-2.00	export	manual	\N	Đơn DH0602 — Quán cà phê Góc Phố (Q.1)	2026-11-21 11:15:45+07
2779	398	-1.00	export	manual	\N	Đơn DH0602 — Quán cà phê Góc Phố (Q.1)	2026-11-21 11:17:45+07
2780	328	-3.00	export	manual	\N	Đơn DH0602 — Quán cà phê Góc Phố (Q.1)	2026-11-21 11:21:45+07
2781	366	-2.00	export	manual	\N	Đơn DH0603 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-21 15:23:05+07
2782	363	-3.00	export	manual	\N	Đơn DH0603 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-21 15:27:05+07
2783	391	-1.00	export	manual	\N	Đơn DH0603 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-21 15:33:05+07
2784	389	-4.00	export	manual	\N	Đơn DH0604 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-21 16:00:12+07
2785	380	-3.00	export	manual	\N	Đơn DH0604 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-21 16:03:12+07
2786	400	35.00	import	receipt_line	320	\N	2026-11-23 09:11:38+07
2787	385	-2.00	export	manual	\N	Đơn DH0605 — Quán cơm Ba Miền (Gò Vấp)	2026-11-23 09:12:20+07
2788	318	-2.00	export	manual	\N	Đơn DH0605 — Quán cơm Ba Miền (Gò Vấp)	2026-11-23 09:14:20+07
2789	398	-2.00	export	manual	\N	Đơn DH0605 — Quán cơm Ba Miền (Gò Vấp)	2026-11-23 09:16:20+07
2790	333	-2.00	export	manual	\N	Đơn DH0605 — Quán cơm Ba Miền (Gò Vấp)	2026-11-23 09:19:20+07
2791	392	-5.00	export	camera_session	689	Xuất qua camera, phiên #689	2026-11-23 09:34:40+07
2792	354	-4.00	export	manual	\N	Đơn DH0607 — Cửa hàng Minh Châu (Bình Tân)	2026-11-23 09:35:08+07
2793	353	-3.00	export	manual	\N	Đơn DH0606 — Quán ăn Tư Béo (Q.4)	2026-11-23 09:36:40+07
2794	212	-1.00	export	manual	\N	Đơn DH0607 — Cửa hàng Minh Châu (Bình Tân)	2026-11-23 09:41:08+07
2795	385	-2.00	export	manual	\N	Đơn DH0608 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-23 09:43:38+07
2796	391	-7.00	export	manual	\N	Đơn DH0607 — Cửa hàng Minh Châu (Bình Tân)	2026-11-23 09:45:08+07
2797	286	-2.00	export	manual	\N	Đơn DH0608 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-23 09:45:38+07
2798	392	-8.00	export	camera_session	690	Xuất qua camera, phiên #690	2026-11-23 09:50:08+07
2799	354	-4.00	export	camera_session	691	Xuất qua camera, phiên #691	2026-11-23 09:51:38+07
2800	276	-1.00	export	manual	\N	Đơn DH0608 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-23 09:54:38+07
2801	401	14.00	import	receipt_line	321	\N	2026-11-23 10:06:01+07
2802	402	14.00	import	receipt_line	322	\N	2026-11-23 10:12:01+07
2803	403	15.00	import	receipt_line	323	\N	2026-11-23 10:21:06+07
2804	386	-4.00	export	manual	\N	Đơn DH0609 — Cửa hàng 24h Bình An (Q.3)	2026-11-23 10:22:13+07
2805	404	25.00	import	receipt_line	324	\N	2026-11-23 10:26:01+07
2806	371	-2.00	export	manual	\N	Đơn DH0609 — Cửa hàng 24h Bình An (Q.3)	2026-11-23 10:28:13+07
2807	405	8.00	import	receipt_line	325	\N	2026-11-23 10:30:48+07
2808	360	-3.00	export	manual	\N	Đơn DH0609 — Cửa hàng 24h Bình An (Q.3)	2026-11-23 10:31:13+07
2809	279	-1.00	export	manual	\N	Đơn DH0609 — Cửa hàng 24h Bình An (Q.3)	2026-11-23 10:37:13+07
2810	334	-3.00	export	manual	\N	Đơn DH0610 — Quán ăn Tư Béo (Q.4)	2026-11-23 10:37:26+07
2811	376	-8.00	export	camera_session	697	Xuất qua camera, phiên #697	2026-11-23 10:40:13+07
2812	212	-2.00	export	manual	\N	Đơn DH0610 — Quán ăn Tư Béo (Q.4)	2026-11-23 10:40:26+07
2813	314	-3.00	export	manual	\N	Đơn DH0610 — Quán ăn Tư Béo (Q.4)	2026-11-23 10:43:26+07
2814	320	-4.00	export	manual	\N	Đơn DH0609 — Cửa hàng 24h Bình An (Q.3)	2026-11-23 10:44:13+07
2815	275	-8.00	export	manual	\N	Đơn DH0610 — Quán ăn Tư Béo (Q.4)	2026-11-23 10:45:26+07
2816	363	-1.00	export	manual	\N	Đơn DH0610 — Quán ăn Tư Béo (Q.4)	2026-11-23 10:50:26+07
2817	303	-2.00	export	manual	\N	Đơn DH0611 — Sạp Chú Hai (chợ Bình Điền)	2026-11-23 10:50:46+07
2818	401	-2.00	export	manual	\N	Đơn DH0611 — Sạp Chú Hai (chợ Bình Điền)	2026-11-23 10:53:46+07
2819	225	-1.00	export	manual	\N	Đơn DH0611 — Sạp Chú Hai (chợ Bình Điền)	2026-11-23 10:57:46+07
2820	340	-4.00	export	camera_session	698	Xuất qua camera, phiên #698	2026-11-23 11:01:46+07
2821	399	-2.00	export	manual	\N	Đơn DH0612 — Quán ăn Tư Béo (Q.4)	2026-11-23 11:03:23+07
2822	371	-2.00	export	manual	\N	Đơn DH0611 — Sạp Chú Hai (chợ Bình Điền)	2026-11-23 11:04:46+07
2823	398	-5.00	export	manual	\N	Đơn DH0612 — Quán ăn Tư Béo (Q.4)	2026-11-23 11:07:23+07
2824	404	-4.00	export	manual	\N	Đơn DH0612 — Quán ăn Tư Béo (Q.4)	2026-11-23 11:11:23+07
2825	340	-3.00	export	manual	\N	Đơn DH0612 — Quán ăn Tư Béo (Q.4)	2026-11-23 11:14:23+07
2826	349	-5.00	export	camera_session	699	Xuất qua camera, phiên #699	2026-11-23 11:17:23+07
2827	348	-4.00	export	manual	\N	Đơn DH0613 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-23 11:20:43+07
2828	339	-1.00	export	camera_session	700	Xuất qua camera, phiên #700	2026-11-23 11:22:43+07
2829	400	-5.00	export	camera_session	700	Xuất qua camera, phiên #700	2026-11-23 11:22:43+07
2830	375	-5.00	export	manual	\N	Đơn DH0613 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-23 11:28:43+07
2831	369	-1.00	export	manual	\N	Đơn DH0614 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-23 11:32:51+07
2832	360	-1.00	export	manual	\N	Đơn DH0613 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-23 11:33:43+07
2833	353	-4.00	export	manual	\N	Đơn DH0614 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-23 11:37:51+07
2834	322	-2.00	export	manual	\N	Đơn DH0615 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-23 14:53:08+07
2835	349	-3.00	export	manual	\N	Đơn DH0615 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-23 14:57:08+07
2836	243	-1.00	export	manual	\N	Đơn DH0615 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-23 15:03:08+07
2837	368	-4.00	export	manual	\N	Đơn DH0616 — Quán cà phê Góc Phố (Q.1)	2026-11-23 15:47:30+07
2838	378	-2.00	export	manual	\N	Đơn DH0616 — Quán cà phê Góc Phố (Q.1)	2026-11-23 15:53:30+07
2839	340	-2.00	export	manual	\N	Đơn DH0617 — Đại lý Hoàng Gia (Củ Chi)	2026-11-23 15:54:15+07
2840	376	-8.00	export	camera_session	701	Xuất qua camera, phiên #701	2026-11-23 15:56:37+07
2841	348	-1.00	export	manual	\N	Đơn DH0617 — Đại lý Hoàng Gia (Củ Chi)	2026-11-23 15:57:15+07
2842	291	-2.00	export	manual	\N	Đơn DH0617 — Đại lý Hoàng Gia (Củ Chi)	2026-11-23 15:57:15+07
2843	255	-1.00	export	manual	\N	Đơn DH0618 — Quán cơm Ba Miền (Gò Vấp)	2026-11-23 15:59:37+07
2844	399	-1.00	export	manual	\N	Đơn DH0618 — Quán cơm Ba Miền (Gò Vấp)	2026-11-23 16:05:37+07
2845	395	-6.00	export	camera_session	702	Xuất qua camera, phiên #702	2026-11-23 16:10:08+07
2846	356	-2.00	export	manual	\N	Đơn DH0619 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-23 16:12:08+07
2847	340	-2.00	export	manual	\N	Đơn DH0620 — Quán ăn Tư Béo (Q.4)	2026-11-23 16:26:53+07
2848	353	-1.00	export	manual	\N	Đơn DH0620 — Quán ăn Tư Béo (Q.4)	2026-11-23 16:31:53+07
2849	390	-1.00	export	manual	\N	Đơn DH0620 — Quán ăn Tư Béo (Q.4)	2026-11-23 16:31:53+07
2850	367	-2.00	export	manual	\N	Đơn DH0620 — Quán ăn Tư Béo (Q.4)	2026-11-23 16:35:53+07
2851	406	12.00	import	receipt_line	326	\N	2026-11-24 08:25:22+07
2852	407	20.00	import	receipt_line	327	\N	2026-11-24 08:33:00+07
2853	408	30.00	import	receipt_line	328	\N	2026-11-24 08:37:21+07
2854	409	30.00	import	receipt_line	329	\N	2026-11-24 08:46:53+07
2855	410	50.00	import	receipt_line	330	\N	2026-11-24 08:50:54+07
2856	390	-1.00	export	manual	\N	Đơn DH0621 — Nhà hàng Hương Quê (Q.10)	2026-11-24 09:13:05+07
2857	354	-3.00	export	manual	\N	Đơn DH0621 — Nhà hàng Hương Quê (Q.10)	2026-11-24 09:19:05+07
2858	382	-1.00	export	manual	\N	Đơn DH0622 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-24 09:21:07+07
2859	303	-2.00	export	manual	\N	Đơn DH0622 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-24 09:26:07+07
2860	369	-1.00	export	manual	\N	Đơn DH0622 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-24 09:28:07+07
2861	375	-8.00	export	manual	\N	Đơn DH0622 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-24 09:34:07+07
2862	349	-3.00	export	manual	\N	Đơn DH0623 — Tạp hóa Chị Ngọc (Q.6)	2026-11-24 09:36:03+07
2863	400	-2.00	export	manual	\N	Đơn DH0623 — Tạp hóa Chị Ngọc (Q.6)	2026-11-24 09:38:03+07
2864	386	-2.00	export	manual	\N	Đơn DH0623 — Tạp hóa Chị Ngọc (Q.6)	2026-11-24 09:43:03+07
2865	314	-3.00	export	manual	\N	Đơn DH0624 — Cửa hàng 24h Bình An (Q.3)	2026-11-24 10:30:26+07
2866	395	-4.00	export	camera_session	708	Xuất qua camera, phiên #708	2026-11-24 10:36:26+07
2867	390	-2.00	export	manual	\N	Đơn DH0624 — Cửa hàng 24h Bình An (Q.3)	2026-11-24 10:40:26+07
2868	225	-3.00	export	manual	\N	Đơn DH0624 — Cửa hàng 24h Bình An (Q.3)	2026-11-24 10:44:26+07
2869	369	-2.00	export	manual	\N	Đơn DH0624 — Cửa hàng 24h Bình An (Q.3)	2026-11-24 10:46:26+07
2870	360	-2.00	export	manual	\N	Đơn DH0625 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 11:16:42+07
2871	367	-2.00	export	manual	\N	Đơn DH0626 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-24 11:17:57+07
2872	288	-2.00	export	manual	\N	Đơn DH0626 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-24 11:20:57+07
2873	322	-1.00	export	manual	\N	Đơn DH0625 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 11:22:42+07
2874	340	-1.00	export	manual	\N	Đơn DH0626 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-24 11:26:57+07
2875	376	-5.00	export	camera_session	709	Xuất qua camera, phiên #709	2026-11-24 11:27:42+07
2876	344	-1.00	export	manual	\N	Đơn DH0625 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 11:32:42+07
2877	291	-3.00	export	manual	\N	Đơn DH0627 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 11:35:17+07
2878	381	-2.00	export	manual	\N	Đơn DH0627 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 11:40:17+07
2879	288	-3.00	export	manual	\N	Đơn DH0627 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 11:45:17+07
2880	386	-1.00	export	manual	\N	Đơn DH0627 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 11:49:17+07
2881	376	-4.00	export	manual	\N	Đơn DH0628 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 14:38:39+07
2882	225	-2.00	export	manual	\N	Đơn DH0628 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 14:42:39+07
2883	390	-3.00	export	manual	\N	Đơn DH0628 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 14:46:39+07
2884	322	-2.00	export	manual	\N	Đơn DH0628 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 14:51:39+07
2885	369	-2.00	export	manual	\N	Đơn DH0628 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-24 14:57:39+07
2886	275	-6.00	export	camera_session	710	Xuất qua camera, phiên #710	2026-11-24 15:00:39+07
2887	397	-2.00	export	camera_session	710	Xuất qua camera, phiên #710	2026-11-24 15:00:39+07
2888	347	-3.00	export	manual	\N	Đơn DH0629 — Tạp hóa Cô Lan (Q.7)	2026-11-24 15:16:35+07
2889	322	-2.00	export	manual	\N	Đơn DH0629 — Tạp hóa Cô Lan (Q.7)	2026-11-24 15:18:35+07
2890	340	-2.00	export	manual	\N	Đơn DH0629 — Tạp hóa Cô Lan (Q.7)	2026-11-24 15:24:35+07
2891	322	-2.00	export	manual	\N	Đơn DH0630 — Tạp hóa Cô Lan (Q.7)	2026-11-24 15:50:56+07
2892	401	-3.00	export	manual	\N	Đơn DH0630 — Tạp hóa Cô Lan (Q.7)	2026-11-24 15:53:56+07
2893	411	22.00	import	receipt_line	331	\N	2026-11-25 07:58:30+07
2894	412	25.00	import	receipt_line	332	\N	2026-11-25 08:05:25+07
2895	413	12.00	import	receipt_line	333	\N	2026-11-25 08:10:25+07
2896	414	14.00	import	receipt_line	334	\N	2026-11-25 08:17:25+07
2897	415	18.00	import	receipt_line	335	\N	2026-11-25 08:26:22+07
2898	416	10.00	import	receipt_line	336	\N	2026-11-25 08:35:05+07
2899	417	12.00	import	receipt_line	337	\N	2026-11-25 08:40:44+07
2900	363	-5.00	export	camera_session	718	Xuất qua camera, phiên #718	2026-11-25 08:55:41+07
2901	276	-5.00	export	manual	\N	Đơn DH0631 — Cửa hàng 24h Bình An (Q.3)	2026-11-25 08:57:41+07
2902	375	-4.00	export	camera_session	719	Xuất qua camera, phiên #719	2026-11-25 09:01:41+07
2903	374	-1.00	export	manual	\N	Đơn DH0632 — Sạp Chú Hai (chợ Bình Điền)	2026-11-25 09:02:03+07
2904	309	-2.00	export	manual	\N	Đơn DH0631 — Cửa hàng 24h Bình An (Q.3)	2026-11-25 09:04:41+07
2905	327	-2.00	export	manual	\N	Đơn DH0632 — Sạp Chú Hai (chợ Bình Điền)	2026-11-25 09:08:03+07
2906	356	-3.00	export	manual	\N	Đơn DH0631 — Cửa hàng 24h Bình An (Q.3)	2026-11-25 09:10:41+07
2907	398	-6.00	export	manual	\N	Đơn DH0633 — Tạp hóa Chị Ngọc (Q.6)	2026-11-25 09:33:40+07
2908	333	-4.00	export	camera_session	720	Xuất qua camera, phiên #720	2026-11-25 09:37:40+07
2909	369	-1.00	export	manual	\N	Đơn DH0633 — Tạp hóa Chị Ngọc (Q.6)	2026-11-25 09:39:40+07
2910	404	-3.00	export	manual	\N	Đơn DH0633 — Tạp hóa Chị Ngọc (Q.6)	2026-11-25 09:44:40+07
2911	401	-3.00	export	manual	\N	Đơn DH0634 — Cửa hàng Minh Châu (Bình Tân)	2026-11-25 10:05:39+07
2912	359	-2.00	export	manual	\N	Đơn DH0634 — Cửa hàng Minh Châu (Bình Tân)	2026-11-25 10:09:39+07
2913	369	-2.00	export	manual	\N	Đơn DH0634 — Cửa hàng Minh Châu (Bình Tân)	2026-11-25 10:11:39+07
2914	416	-3.00	export	manual	\N	Đơn DH0635 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-25 10:13:22+07
2915	397	-3.00	export	manual	\N	Đơn DH0634 — Cửa hàng Minh Châu (Bình Tân)	2026-11-25 10:13:39+07
2916	397	-11.00	export	camera_session	721	Xuất qua camera, phiên #721	2026-11-25 10:17:22+07
2917	327	-2.00	export	manual	\N	Đơn DH0634 — Cửa hàng Minh Châu (Bình Tân)	2026-11-25 10:18:39+07
2918	378	-1.00	export	manual	\N	Đơn DH0635 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-25 10:21:22+07
2919	418	14.00	import	receipt_line	338	\N	2026-11-25 10:23:20+07
2920	309	-3.00	export	manual	\N	Đơn DH0634 — Cửa hàng Minh Châu (Bình Tân)	2026-11-25 10:24:39+07
2921	419	10.00	import	receipt_line	339	\N	2026-11-25 10:28:32+07
2922	420	10.00	import	receipt_line	340	\N	2026-11-25 10:41:24+07
2923	354	-4.00	export	manual	\N	Đơn DH0636 — Quán cà phê Góc Phố (Q.1)	2026-11-25 11:00:37+07
2924	323	-3.00	export	manual	\N	Đơn DH0636 — Quán cà phê Góc Phố (Q.1)	2026-11-25 11:05:37+07
2925	374	-2.00	export	manual	\N	Đơn DH0636 — Quán cà phê Góc Phố (Q.1)	2026-11-25 11:10:37+07
2926	344	-2.00	export	manual	\N	Đơn DH0636 — Quán cà phê Góc Phố (Q.1)	2026-11-25 11:16:37+07
2927	400	-6.00	export	camera_session	726	Xuất qua camera, phiên #726	2026-11-25 11:22:37+07
2928	387	-4.00	export	camera_session	727	Xuất qua camera, phiên #727	2026-11-25 11:32:00+07
2929	392	-9.00	export	camera_session	728	Xuất qua camera, phiên #728	2026-11-25 11:37:00+07
2930	357	-8.00	export	camera_session	728	Xuất qua camera, phiên #728	2026-11-25 11:37:00+07
2931	411	-5.00	export	manual	\N	Đơn DH0638 — Đại lý Tân Thành (Long An)	2026-11-25 13:32:01+07
2932	408	-5.00	export	manual	\N	Đơn DH0638 — Đại lý Tân Thành (Long An)	2026-11-25 13:38:01+07
2933	398	-5.00	export	manual	\N	Đơn DH0638 — Đại lý Tân Thành (Long An)	2026-11-25 13:42:01+07
2934	228	-1.00	export	manual	\N	Đơn DH0638 — Đại lý Tân Thành (Long An)	2026-11-25 13:46:01+07
2935	352	-2.00	export	manual	\N	Đơn DH0638 — Đại lý Tân Thành (Long An)	2026-11-25 13:46:01+07
2936	327	-2.00	export	manual	\N	Đơn DH0639 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-25 14:31:52+07
2937	369	-3.00	export	manual	\N	Đơn DH0639 — Cửa hàng Kim Ngân (Tân Bình)	2026-11-25 14:34:52+07
2938	374	-2.00	export	manual	\N	Đơn DH0640 — Nhà hàng Hương Quê (Q.10)	2026-11-25 15:24:45+07
2939	255	-3.00	export	manual	\N	Đơn DH0641 — CH tiện lợi Sao Mai (Thủ Đức)	2026-11-25 15:28:25+07
2940	416	-1.00	export	manual	\N	Đơn DH0640 — Nhà hàng Hương Quê (Q.10)	2026-11-25 15:30:45+07
2941	363	-4.00	export	camera_session	729	Xuất qua camera, phiên #729	2026-11-25 15:32:25+07
2942	354	-1.00	export	camera_session	730	Xuất qua camera, phiên #730	2026-11-25 15:33:45+07
2943	403	-4.00	export	camera_session	730	Xuất qua camera, phiên #730	2026-11-25 15:33:45+07
2944	418	-1.00	export	manual	\N	Đơn DH0640 — Nhà hàng Hương Quê (Q.10)	2026-11-25 15:38:45+07
2945	400	-1.00	export	manual	\N	Đơn DH0642 — Đại lý Tân Thành (Long An)	2026-11-26 08:42:17+07
2946	366	-4.00	export	camera_session	731	Xuất qua camera, phiên #731	2026-11-26 08:42:57+07
2947	374	-3.00	export	manual	\N	Đơn DH0643 — Cửa hàng Minh Châu (Bình Tân)	2026-11-26 08:44:57+07
2948	381	-3.00	export	manual	\N	Đơn DH0642 — Đại lý Tân Thành (Long An)	2026-11-26 08:45:17+07
2949	408	-5.00	export	manual	\N	Đơn DH0642 — Đại lý Tân Thành (Long An)	2026-11-26 08:48:17+07
2950	396	-4.00	export	manual	\N	Đơn DH0643 — Cửa hàng Minh Châu (Bình Tân)	2026-11-26 08:49:57+07
2951	407	-4.00	export	manual	\N	Đơn DH0644 — Tạp hóa Chị Ngọc (Q.6)	2026-11-26 08:56:57+07
2952	418	-1.00	export	manual	\N	Đơn DH0644 — Tạp hóa Chị Ngọc (Q.6)	2026-11-26 08:58:57+07
2953	357	-6.00	export	manual	\N	Đơn DH0644 — Tạp hóa Chị Ngọc (Q.6)	2026-11-26 09:03:57+07
2954	390	-4.00	export	camera_session	732	Xuất qua camera, phiên #732	2026-11-26 09:05:57+07
2955	421	25.00	import	receipt_line	341	\N	2026-11-26 09:11:17+07
2956	422	70.00	import	receipt_line	342	\N	2026-11-26 09:20:08+07
2957	320	-3.00	export	manual	\N	Đơn DH0645 — Đại lý Phát Lộc (Hóc Môn)	2026-11-26 09:26:39+07
2958	423	20.00	import	receipt_line	343	\N	2026-11-26 09:26:43+07
2959	376	-7.00	export	manual	\N	Đơn DH0645 — Đại lý Phát Lộc (Hóc Môn)	2026-11-26 09:30:39+07
2960	424	20.00	import	receipt_line	344	\N	2026-11-26 09:32:53+07
2961	407	-3.00	export	manual	\N	Đơn DH0645 — Đại lý Phát Lộc (Hóc Môn)	2026-11-26 09:35:39+07
2962	259	-2.00	export	manual	\N	Đơn DH0645 — Đại lý Phát Lộc (Hóc Môn)	2026-11-26 09:39:39+07
2963	399	-2.00	export	manual	\N	Đơn DH0646 — Đại lý Tân Thành (Long An)	2026-11-26 09:55:15+07
2964	327	-3.00	export	manual	\N	Đơn DH0646 — Đại lý Tân Thành (Long An)	2026-11-26 09:57:15+07
2965	408	-7.00	export	camera_session	737	Xuất qua camera, phiên #737	2026-11-26 10:03:15+07
2966	351	-3.00	export	manual	\N	Đơn DH0647 — Cửa hàng Minh Châu (Bình Tân)	2026-11-26 10:06:06+07
2967	397	-3.00	export	manual	\N	Đơn DH0648 — Đại lý Tân Thành (Long An)	2026-11-26 10:07:22+07
2968	314	-1.00	export	manual	\N	Đơn DH0647 — Cửa hàng Minh Châu (Bình Tân)	2026-11-26 10:08:06+07
2969	393	-2.00	export	manual	\N	Đơn DH0648 — Đại lý Tân Thành (Long An)	2026-11-26 10:09:22+07
2970	380	-7.00	export	camera_session	738	Xuất qua camera, phiên #738	2026-11-26 10:09:52+07
2971	404	-3.00	export	manual	\N	Đơn DH0647 — Cửa hàng Minh Châu (Bình Tân)	2026-11-26 10:12:06+07
2972	382	-3.00	export	manual	\N	Đơn DH0649 — Đại lý Phát Lộc (Hóc Môn)	2026-11-26 10:14:52+07
2973	423	-5.00	export	camera_session	740	Xuất qua camera, phiên #740	2026-11-26 10:15:22+07
2974	351	-1.00	export	manual	\N	Đơn DH0650 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-26 10:16:09+07
2975	423	-8.00	export	camera_session	741	Xuất qua camera, phiên #741	2026-11-26 10:18:52+07
2976	347	-1.00	export	manual	\N	Đơn DH0649 — Đại lý Phát Lộc (Hóc Môn)	2026-11-26 10:20:52+07
2977	327	-1.00	export	camera_session	742	Xuất qua camera, phiên #742	2026-11-26 10:22:09+07
2978	370	-5.00	export	camera_session	742	Xuất qua camera, phiên #742	2026-11-26 10:22:09+07
2979	376	-15.00	export	camera_session	743	Xuất qua camera, phiên #743	2026-11-26 10:23:52+07
3198	446	60.00	import	receipt_line	365	\N	2026-12-01 08:05:50+07
2980	375	-4.00	export	camera_session	744	Xuất qua camera, phiên #744	2026-11-26 10:25:09+07
2981	333	-1.00	export	manual	\N	Đơn DH0650 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-26 10:28:09+07
2982	361	-2.00	export	manual	\N	Đơn DH0650 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-26 10:28:09+07
2983	369	-3.00	export	manual	\N	Đơn DH0650 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-26 10:33:09+07
2984	322	-1.00	export	manual	\N	Đơn DH0651 — Tạp hóa Bà Tư (Q.8)	2026-11-26 10:35:31+07
2985	396	-5.00	export	camera_session	745	Xuất qua camera, phiên #745	2026-11-26 10:40:31+07
2986	391	-2.00	export	manual	\N	Đơn DH0651 — Tạp hóa Bà Tư (Q.8)	2026-11-26 10:42:31+07
2987	390	-5.00	export	manual	\N	Đơn DH0651 — Tạp hóa Bà Tư (Q.8)	2026-11-26 10:44:31+07
2988	425	27.00	import	receipt_line	345	\N	2026-11-26 10:44:43+07
2989	378	-5.00	export	camera_session	746	Xuất qua camera, phiên #746	2026-11-26 10:49:31+07
2990	363	-3.00	export	manual	\N	Đơn DH0652 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-26 11:02:56+07
2991	347	-2.00	export	manual	\N	Đơn DH0652 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-26 11:04:56+07
2992	366	-7.00	export	manual	\N	Đơn DH0652 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-26 11:07:56+07
2993	381	-2.00	export	manual	\N	Đơn DH0652 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-26 11:10:56+07
2994	410	-6.00	export	manual	\N	Đơn DH0653 — Tạp hóa Bà Tư (Q.8)	2026-11-26 11:16:10+07
2995	397	-4.00	export	camera_session	747	Xuất qua camera, phiên #747	2026-11-26 11:20:10+07
2996	407	-3.00	export	manual	\N	Đơn DH0653 — Tạp hóa Bà Tư (Q.8)	2026-11-26 11:22:10+07
2997	395	-3.00	export	manual	\N	Đơn DH0654 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-26 11:24:02+07
2998	395	-5.00	export	manual	\N	Đơn DH0653 — Tạp hóa Bà Tư (Q.8)	2026-11-26 11:25:10+07
2999	309	-3.00	export	manual	\N	Đơn DH0654 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-26 11:30:02+07
3000	255	-3.00	export	manual	\N	Đơn DH0654 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-26 11:32:02+07
3001	383	-2.00	export	manual	\N	Đơn DH0655 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-26 14:15:07+07
3002	382	-1.00	export	manual	\N	Đơn DH0655 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-26 14:17:07+07
3003	397	-10.00	export	manual	\N	Đơn DH0656 — Tạp hóa Cô Lan (Q.7)	2026-11-26 14:18:29+07
3004	370	-2.00	export	manual	\N	Đơn DH0655 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-26 14:19:07+07
3005	396	-6.00	export	camera_session	748	Xuất qua camera, phiên #748	2026-11-26 14:21:29+07
3006	403	-3.00	export	manual	\N	Đơn DH0656 — Tạp hóa Cô Lan (Q.7)	2026-11-26 14:23:29+07
3007	411	-3.00	export	manual	\N	Đơn DH0655 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-26 14:25:07+07
3008	351	-1.00	export	manual	\N	Đơn DH0656 — Tạp hóa Cô Lan (Q.7)	2026-11-26 14:27:29+07
3009	291	-1.00	export	manual	\N	Đơn DH0656 — Tạp hóa Cô Lan (Q.7)	2026-11-26 14:30:29+07
3010	367	-2.00	export	manual	\N	Đơn DH0655 — Tạp hóa Dì Sáu (Nhà Bè)	2026-11-26 14:31:07+07
3011	397	-7.00	export	camera_session	749	Xuất qua camera, phiên #749	2026-11-26 14:41:20+07
3012	388	-1.00	export	manual	\N	Đơn DH0658 — Căn tin trường THPT (Q.9)	2026-11-26 14:44:56+07
3013	378	-3.00	export	manual	\N	Đơn DH0657 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-26 14:46:20+07
3014	291	-2.00	export	manual	\N	Đơn DH0658 — Căn tin trường THPT (Q.9)	2026-11-26 14:48:56+07
3015	381	-2.00	export	manual	\N	Đơn DH0657 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-26 14:50:20+07
3016	425	-6.00	export	manual	\N	Đơn DH0657 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-26 14:53:20+07
3017	403	-3.00	export	manual	\N	Đơn DH0658 — Căn tin trường THPT (Q.9)	2026-11-26 14:53:56+07
3018	369	-1.00	export	manual	\N	Đơn DH0657 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-26 14:59:20+07
3019	365	-2.00	export	manual	\N	Đơn DH0657 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-26 15:01:20+07
3020	344	-1.00	export	manual	\N	Đơn DH0659 — Nhà hàng Hương Quê (Q.10)	2026-11-26 15:57:10+07
3021	302	-3.00	export	manual	\N	Đơn DH0659 — Nhà hàng Hương Quê (Q.10)	2026-11-26 16:02:10+07
3022	370	-3.00	export	manual	\N	Đơn DH0659 — Nhà hàng Hương Quê (Q.10)	2026-11-26 16:08:10+07
3023	366	-2.00	export	manual	\N	Đơn DH0659 — Nhà hàng Hương Quê (Q.10)	2026-11-26 16:10:10+07
3024	426	10.00	import	receipt_line	349	\N	2026-11-27 07:49:47+07
3025	427	70.00	import	receipt_line	346	\N	2026-11-27 07:52:36+07
3026	428	8.00	import	receipt_line	350	\N	2026-11-27 07:58:24+07
3027	429	25.00	import	receipt_line	347	\N	2026-11-27 08:00:20+07
3028	430	14.00	import	receipt_line	348	\N	2026-11-27 08:09:34+07
3029	401	-3.00	export	manual	\N	Đơn DH0660 — Siêu thị mini Gia Hân (Q.12)	2026-11-27 09:01:40+07
3030	391	-4.00	export	manual	\N	Đơn DH0660 — Siêu thị mini Gia Hân (Q.12)	2026-11-27 09:06:40+07
3031	378	-1.00	export	manual	\N	Đơn DH0661 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-27 09:08:20+07
3032	400	-3.00	export	manual	\N	Đơn DH0661 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-27 09:11:20+07
3033	225	-1.00	export	manual	\N	Đơn DH0660 — Siêu thị mini Gia Hân (Q.12)	2026-11-27 09:12:40+07
3034	344	-2.00	export	manual	\N	Đơn DH0661 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-27 09:17:20+07
3035	416	-2.00	export	manual	\N	Đơn DH0660 — Siêu thị mini Gia Hân (Q.12)	2026-11-27 09:17:40+07
3036	363	-3.00	export	manual	\N	Đơn DH0662 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-27 09:19:32+07
3037	323	-2.00	export	manual	\N	Đơn DH0662 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-27 09:22:32+07
3038	227	-1.00	export	manual	\N	Đơn DH0662 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-27 09:22:32+07
3039	408	-5.00	export	camera_session	755	Xuất qua camera, phiên #755	2026-11-27 09:25:32+07
3040	357	-6.00	export	camera_session	756	Xuất qua camera, phiên #756	2026-11-27 09:28:32+07
3041	351	-2.00	export	camera_session	757	Xuất qua camera, phiên #757	2026-11-27 10:24:57+07
3042	394	-2.00	export	camera_session	757	Xuất qua camera, phiên #757	2026-11-27 10:24:57+07
3043	225	-1.00	export	manual	\N	Đơn DH0663 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-27 10:29:57+07
3044	384	-1.00	export	manual	\N	Đơn DH0663 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-27 10:29:57+07
3045	212	-1.00	export	manual	\N	Đơn DH0663 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-27 10:34:57+07
3046	389	-2.00	export	manual	\N	Đơn DH0663 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-27 10:40:57+07
3047	302	-1.00	export	manual	\N	Đơn DH0664 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-27 10:58:40+07
3048	362	-2.00	export	manual	\N	Đơn DH0664 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-27 10:58:40+07
3049	395	-4.00	export	manual	\N	Đơn DH0665 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-27 11:14:39+07
3050	322	-2.00	export	manual	\N	Đơn DH0665 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-27 11:16:39+07
3051	372	-3.00	export	manual	\N	Đơn DH0666 — Đại lý Tân Thành (Long An)	2026-11-27 11:18:58+07
3052	416	-2.00	export	manual	\N	Đơn DH0665 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-27 11:21:39+07
3053	413	-2.00	export	manual	\N	Đơn DH0666 — Đại lý Tân Thành (Long An)	2026-11-27 11:22:58+07
3054	383	-3.00	export	manual	\N	Đơn DH0665 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-27 11:23:39+07
3055	347	-5.00	export	camera_session	758	Xuất qua camera, phiên #758	2026-11-27 11:27:39+07
3056	414	-1.00	export	manual	\N	Đơn DH0667 — Đại lý Tân Thành (Long An)	2026-11-27 13:27:22+07
3057	370	-4.00	export	manual	\N	Đơn DH0667 — Đại lý Tân Thành (Long An)	2026-11-27 13:33:22+07
3058	403	-3.00	export	manual	\N	Đơn DH0667 — Đại lý Tân Thành (Long An)	2026-11-27 13:35:22+07
3059	423	-2.00	export	manual	\N	Đơn DH0667 — Đại lý Tân Thành (Long An)	2026-11-27 13:37:22+07
3060	382	-1.00	export	manual	\N	Đơn DH0667 — Đại lý Tân Thành (Long An)	2026-11-27 13:43:22+07
3061	396	-6.00	export	camera_session	759	Xuất qua camera, phiên #759	2026-11-27 14:16:16+07
3062	425	-6.00	export	manual	\N	Đơn DH0668 — Sạp Chú Hai (chợ Bình Điền)	2026-11-27 14:22:16+07
3063	361	-2.00	export	manual	\N	Đơn DH0668 — Sạp Chú Hai (chợ Bình Điền)	2026-11-27 14:25:16+07
3064	357	-5.00	export	camera_session	760	Xuất qua camera, phiên #760	2026-11-27 14:27:16+07
3065	361	-2.00	export	manual	\N	Đơn DH0669 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-27 14:35:31+07
3066	410	-11.00	export	camera_session	761	Xuất qua camera, phiên #761	2026-11-27 14:40:07+07
3067	380	-2.00	export	manual	\N	Đơn DH0669 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-27 14:40:31+07
3068	243	-1.00	export	manual	\N	Đơn DH0670 — Quán cà phê Góc Phố (Q.1)	2026-11-27 14:45:07+07
3069	413	-2.00	export	manual	\N	Đơn DH0669 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-11-27 14:45:31+07
3070	378	-1.00	export	manual	\N	Đơn DH0670 — Quán cà phê Góc Phố (Q.1)	2026-11-27 14:47:07+07
3071	363	-2.00	export	manual	\N	Đơn DH0671 — Đại lý Phát Lộc (Hóc Môn)	2026-11-27 16:21:03+07
3072	384	-1.00	export	manual	\N	Đơn DH0671 — Đại lý Phát Lộc (Hóc Môn)	2026-11-27 16:24:03+07
3073	400	-5.00	export	manual	\N	Đơn DH0671 — Đại lý Phát Lộc (Hóc Môn)	2026-11-27 16:30:03+07
3074	414	-2.00	export	manual	\N	Đơn DH0672 — Nhà hàng Hương Quê (Q.10)	2026-11-28 08:40:00+07
3075	416	-2.00	export	manual	\N	Đơn DH0672 — Nhà hàng Hương Quê (Q.10)	2026-11-28 08:45:00+07
3076	386	-1.00	export	manual	\N	Đơn DH0672 — Nhà hàng Hương Quê (Q.10)	2026-11-28 08:45:00+07
3077	423	-2.00	export	manual	\N	Đơn DH0672 — Nhà hàng Hương Quê (Q.10)	2026-11-28 08:47:00+07
3078	381	-2.00	export	manual	\N	Đơn DH0672 — Nhà hàng Hương Quê (Q.10)	2026-11-28 08:52:00+07
3079	395	-4.00	export	manual	\N	Đơn DH0672 — Nhà hàng Hương Quê (Q.10)	2026-11-28 08:56:00+07
3080	400	-7.00	export	manual	\N	Đơn DH0672 — Nhà hàng Hương Quê (Q.10)	2026-11-28 08:59:00+07
3081	431	22.00	import	receipt_line	351	\N	2026-11-28 09:50:07+07
3082	432	18.00	import	receipt_line	352	\N	2026-11-28 09:53:45+07
3083	361	-6.00	export	camera_session	764	Xuất qua camera, phiên #764	2026-11-28 10:01:01+07
3084	433	15.00	import	receipt_line	353	\N	2026-11-28 10:03:12+07
3085	383	-3.00	export	manual	\N	Đơn DH0674 — Đại lý Hoàng Gia (Củ Chi)	2026-11-28 10:03:48+07
3086	418	-2.00	export	manual	\N	Đơn DH0673 — Cửa hàng 24h Bình An (Q.3)	2026-11-28 10:06:01+07
3087	384	-2.00	export	manual	\N	Đơn DH0675 — Tạp hóa Chị Ngọc (Q.6)	2026-11-28 10:06:41+07
3088	344	-1.00	export	manual	\N	Đơn DH0674 — Đại lý Hoàng Gia (Củ Chi)	2026-11-28 10:08:48+07
3089	434	15.00	import	receipt_line	354	\N	2026-11-28 10:08:50+07
3090	431	-2.00	export	manual	\N	Đơn DH0673 — Cửa hàng 24h Bình An (Q.3)	2026-11-28 10:09:01+07
3091	370	-4.00	export	camera_session	767	Xuất qua camera, phiên #767	2026-11-28 10:10:41+07
3092	347	-1.00	export	manual	\N	Đơn DH0674 — Đại lý Hoàng Gia (Củ Chi)	2026-11-28 10:12:48+07
3093	394	-1.00	export	manual	\N	Đơn DH0673 — Cửa hàng 24h Bình An (Q.3)	2026-11-28 10:14:01+07
3094	435	20.00	import	receipt_line	355	\N	2026-11-28 10:15:41+07
3095	390	-6.00	export	camera_session	769	Xuất qua camera, phiên #769	2026-11-28 10:15:48+07
3096	400	-6.00	export	manual	\N	Đơn DH0675 — Tạp hóa Chị Ngọc (Q.6)	2026-11-28 10:16:41+07
3097	369	-1.00	export	manual	\N	Đơn DH0673 — Cửa hàng 24h Bình An (Q.3)	2026-11-28 10:18:01+07
3098	421	-2.00	export	manual	\N	Đơn DH0673 — Cửa hàng 24h Bình An (Q.3)	2026-11-28 10:18:01+07
3099	436	8.00	import	receipt_line	356	\N	2026-11-28 10:24:41+07
3100	395	-6.00	export	manual	\N	Đơn DH0676 — Quán cà phê Góc Phố (Q.1)	2026-11-28 10:30:16+07
3101	390	-3.00	export	manual	\N	Đơn DH0677 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-28 10:33:08+07
3102	410	-5.00	export	manual	\N	Đơn DH0676 — Quán cà phê Góc Phố (Q.1)	2026-11-28 10:33:16+07
3103	427	-7.00	export	camera_session	771	Xuất qua camera, phiên #771	2026-11-28 10:35:16+07
3104	413	-2.00	export	manual	\N	Đơn DH0677 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-28 10:36:08+07
3105	255	-1.00	export	manual	\N	Đơn DH0676 — Quán cà phê Góc Phố (Q.1)	2026-11-28 10:39:16+07
3106	379	-2.00	export	manual	\N	Đơn DH0676 — Quán cà phê Góc Phố (Q.1)	2026-11-28 10:39:16+07
3107	384	-1.00	export	manual	\N	Đơn DH0677 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-28 10:41:08+07
3108	371	-1.00	export	manual	\N	Đơn DH0678 — Quán ăn Tư Béo (Q.4)	2026-11-28 10:59:17+07
3109	379	-3.00	export	manual	\N	Đơn DH0678 — Quán ăn Tư Béo (Q.4)	2026-11-28 11:02:17+07
3110	410	-5.00	export	camera_session	772	Xuất qua camera, phiên #772	2026-11-28 11:04:17+07
3111	379	-1.00	export	manual	\N	Đơn DH0679 — Nhà hàng Hương Quê (Q.10)	2026-11-28 11:06:14+07
3112	374	-2.00	export	manual	\N	Đơn DH0679 — Nhà hàng Hương Quê (Q.10)	2026-11-28 11:11:14+07
3113	431	-2.00	export	manual	\N	Đơn DH0679 — Nhà hàng Hương Quê (Q.10)	2026-11-28 11:14:14+07
3114	410	-5.00	export	manual	\N	Đơn DH0679 — Nhà hàng Hương Quê (Q.10)	2026-11-28 11:16:14+07
3115	425	-3.00	export	manual	\N	Đơn DH0679 — Nhà hàng Hương Quê (Q.10)	2026-11-28 11:20:14+07
3116	410	-6.00	export	camera_session	773	Xuất qua camera, phiên #773	2026-11-28 13:37:53+07
3117	403	-2.00	export	manual	\N	Đơn DH0680 — Cửa hàng 24h Bình An (Q.3)	2026-11-28 13:41:53+07
3118	424	-1.00	export	manual	\N	Đơn DH0680 — Cửa hàng 24h Bình An (Q.3)	2026-11-28 13:41:53+07
3119	431	-2.00	export	manual	\N	Đơn DH0680 — Cửa hàng 24h Bình An (Q.3)	2026-11-28 13:45:53+07
3120	414	-2.00	export	manual	\N	Đơn DH0680 — Cửa hàng 24h Bình An (Q.3)	2026-11-28 13:50:53+07
3121	365	-2.00	export	manual	\N	Đơn DH0681 — Đại lý Phát Lộc (Hóc Môn)	2026-11-28 13:53:39+07
3122	427	-25.00	export	camera_session	774	Xuất qua camera, phiên #774	2026-11-28 13:53:53+07
3123	370	-2.00	export	manual	\N	Đơn DH0681 — Đại lý Phát Lộc (Hóc Môn)	2026-11-28 13:56:39+07
3124	417	-2.00	export	manual	\N	Đơn DH0681 — Đại lý Phát Lộc (Hóc Môn)	2026-11-28 14:00:39+07
3125	396	-5.00	export	camera_session	775	Xuất qua camera, phiên #775	2026-11-28 14:02:39+07
3126	372	-1.00	export	manual	\N	Đơn DH0681 — Đại lý Phát Lộc (Hóc Môn)	2026-11-28 14:08:39+07
3127	425	-2.00	export	manual	\N	Đơn DH0682 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-28 14:13:27+07
3128	375	-2.00	export	camera_session	776	Xuất qua camera, phiên #776	2026-11-28 14:18:27+07
3129	409	-5.00	export	camera_session	776	Xuất qua camera, phiên #776	2026-11-28 14:18:27+07
3130	352	-2.00	export	manual	\N	Đơn DH0682 — Cửa hàng Thanh Tâm (Tân Phú)	2026-11-28 14:24:27+07
3131	410	-11.00	export	camera_session	777	Xuất qua camera, phiên #777	2026-11-28 15:15:07+07
3132	371	-2.00	export	manual	\N	Đơn DH0683 — Cửa hàng Minh Châu (Bình Tân)	2026-11-28 15:17:07+07
3133	404	-5.00	export	camera_session	778	Xuất qua camera, phiên #778	2026-11-28 15:19:07+07
3134	276	-1.00	export	manual	\N	Đơn DH0683 — Cửa hàng Minh Châu (Bình Tân)	2026-11-28 15:21:07+07
3135	364	-1.00	export	manual	\N	Đơn DH0683 — Cửa hàng Minh Châu (Bình Tân)	2026-11-28 15:21:07+07
3136	365	-4.00	export	camera_session	779	Xuất qua camera, phiên #779	2026-11-28 15:23:07+07
3137	424	-1.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-11-28 17:06:50+07
3138	377	-2.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-11-28 17:06:50+07
3139	415	1.00	adjustment	manual	\N	Kiểm kê cuối tháng — tìm thấy thùng để nhầm kệ	2026-11-28 17:06:50+07
3140	432	1.00	adjustment	manual	\N	Kiểm kê cuối tháng — tìm thấy thùng để nhầm kệ	2026-11-28 17:06:50+07
3141	343	-2.00	adjustment	manual	\N	Kiểm kê cuối tháng — hao hụt do vỡ/móp bao bì	2026-11-28 17:06:50+07
3142	437	35.00	import	receipt_line	357	\N	2026-11-30 08:17:59+07
3143	438	40.00	import	receipt_line	358	\N	2026-11-30 08:24:11+07
3144	439	20.00	import	receipt_line	359	\N	2026-11-30 08:33:16+07
3145	322	-1.00	export	manual	\N	Đơn DH0684 — Quán cà phê Góc Phố (Q.1)	2026-11-30 09:05:52+07
3146	421	-1.00	export	manual	\N	Đơn DH0685 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-30 09:07:50+07
3147	408	-4.00	export	camera_session	783	Xuất qua camera, phiên #783	2026-11-30 09:08:52+07
3148	398	-2.00	export	manual	\N	Đơn DH0685 — Bếp ăn công ty Việt Phát (KCN Tân Bình)	2026-11-30 09:10:50+07
3149	395	-3.00	export	manual	\N	Đơn DH0684 — Quán cà phê Góc Phố (Q.1)	2026-11-30 09:11:52+07
3150	364	-3.00	export	manual	\N	Đơn DH0684 — Quán cà phê Góc Phố (Q.1)	2026-11-30 09:15:52+07
3151	382	-1.00	export	manual	\N	Đơn DH0684 — Quán cà phê Góc Phố (Q.1)	2026-11-30 09:18:52+07
3152	439	-3.00	export	manual	\N	Đơn DH0684 — Quán cà phê Góc Phố (Q.1)	2026-11-30 09:24:52+07
3153	390	-3.00	export	manual	\N	Đơn DH0686 — Tạp hóa Cô Lan (Q.7)	2026-11-30 09:28:39+07
3154	407	-7.00	export	camera_session	784	Xuất qua camera, phiên #784	2026-11-30 09:33:39+07
3155	290	-2.00	export	manual	\N	Đơn DH0686 — Tạp hóa Cô Lan (Q.7)	2026-11-30 09:39:39+07
3156	396	-5.00	export	camera_session	785	Xuất qua camera, phiên #785	2026-11-30 09:45:39+07
3157	290	-4.00	export	camera_session	787	Xuất qua camera, phiên #787	2026-11-30 10:16:18+07
3158	440	12.00	import	receipt_line	361	\N	2026-11-30 10:19:22+07
3159	410	-1.00	export	manual	\N	Đơn DH0687 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-30 10:20:18+07
3160	441	30.00	import	receipt_line	360	\N	2026-11-30 10:22:52+07
3161	442	35.00	import	receipt_line	362	\N	2026-11-30 10:25:16+07
3162	379	-1.00	export	manual	\N	Đơn DH0687 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-30 10:25:18+07
3163	437	-5.00	export	manual	\N	Đơn DH0687 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-30 10:27:18+07
3164	363	-4.00	export	camera_session	791	Xuất qua camera, phiên #791	2026-11-30 10:29:18+07
3165	415	-1.00	export	manual	\N	Đơn DH0687 — Siêu thị mini Phúc Lộc (Q.11)	2026-11-30 10:35:18+07
3166	413	-4.00	export	camera_session	793	Xuất qua camera, phiên #793	2026-11-30 10:38:25+07
3167	412	-4.00	export	manual	\N	Đơn DH0688 — Tạp hóa Bà Tư (Q.8)	2026-11-30 10:44:25+07
3168	357	-6.00	export	manual	\N	Đơn DH0688 — Tạp hóa Bà Tư (Q.8)	2026-11-30 10:47:25+07
3169	412	-5.00	export	camera_session	794	Xuất qua camera, phiên #794	2026-11-30 11:21:37+07
3170	344	-1.00	export	manual	\N	Đơn DH0689 — Cửa hàng 24h Bình An (Q.3)	2026-11-30 11:23:37+07
3171	415	-2.00	export	manual	\N	Đơn DH0689 — Cửa hàng 24h Bình An (Q.3)	2026-11-30 11:25:37+07
3172	443	13.00	import	receipt_line	363	\N	2026-11-30 11:40:11+07
3173	417	-3.00	export	manual	\N	Đơn DH0690 — Siêu thị mini Gia Hân (Q.12)	2026-11-30 13:40:40+07
3174	431	-1.00	export	manual	\N	Đơn DH0691 — Quán cà phê Góc Phố (Q.1)	2026-11-30 14:16:31+07
3175	386	-3.00	export	manual	\N	Đơn DH0691 — Quán cà phê Góc Phố (Q.1)	2026-11-30 14:20:31+07
3176	398	-2.00	export	manual	\N	Đơn DH0692 — Đại lý Hoàng Gia (Củ Chi)	2026-11-30 14:34:13+07
3177	415	-4.00	export	camera_session	795	Xuất qua camera, phiên #795	2026-11-30 14:38:13+07
3178	395	-4.00	export	manual	\N	Đơn DH0693 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-30 14:53:49+07
3179	407	-3.00	export	camera_session	796	Xuất qua camera, phiên #796	2026-11-30 14:57:49+07
3180	368	-2.00	export	camera_session	796	Xuất qua camera, phiên #796	2026-11-30 14:57:49+07
3181	421	-1.00	export	manual	\N	Đơn DH0693 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-30 15:00:49+07
3182	424	-3.00	export	manual	\N	Đơn DH0693 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-30 15:05:49+07
3183	436	-2.00	export	manual	\N	Đơn DH0693 — Tạp hóa Út Hiền (Bình Chánh)	2026-11-30 15:07:49+07
3184	363	-2.00	export	manual	\N	Đơn DH0695 — Tạp hóa Chị Ngọc (Q.6)	2026-11-30 16:04:34+07
3185	429	-1.00	export	manual	\N	Đơn DH0695 — Tạp hóa Chị Ngọc (Q.6)	2026-11-30 16:04:34+07
3186	393	-3.00	export	manual	\N	Đơn DH0695 — Tạp hóa Chị Ngọc (Q.6)	2026-11-30 16:06:34+07
3187	303	-2.00	export	manual	\N	Đơn DH0695 — Tạp hóa Chị Ngọc (Q.6)	2026-11-30 16:08:34+07
3188	429	-3.00	export	manual	\N	Đơn DH0694 — Quán cà phê Góc Phố (Q.1)	2026-11-30 16:09:21+07
3189	415	-2.00	export	manual	\N	Đơn DH0695 — Tạp hóa Chị Ngọc (Q.6)	2026-11-30 16:10:34+07
3190	344	-5.00	export	manual	\N	Đơn DH0694 — Quán cà phê Góc Phố (Q.1)	2026-11-30 16:13:21+07
3191	396	-5.00	export	camera_session	797	Xuất qua camera, phiên #797	2026-11-30 16:13:34+07
3192	343	-1.00	export	camera_session	797	Xuất qua camera, phiên #797	2026-11-30 16:13:34+07
3193	401	-2.00	export	manual	\N	Đơn DH0694 — Quán cà phê Góc Phố (Q.1)	2026-11-30 16:17:21+07
3194	424	-3.00	export	manual	\N	Đơn DH0696 — Quán cơm Ba Miền (Gò Vấp)	2026-11-30 16:23:29+07
3195	290	-2.00	export	manual	\N	Đơn DH0696 — Quán cơm Ba Miền (Gò Vấp)	2026-11-30 16:29:29+07
3196	444	90.00	import	receipt_line	364	\N	2026-12-01 07:57:30+07
3199	447	25.00	import	receipt_line	369	\N	2026-12-01 08:11:48+07
3200	448	50.00	import	receipt_line	366	\N	2026-12-01 08:15:18+07
3201	449	8.00	import	receipt_line	370	\N	2026-12-01 08:20:35+07
3202	450	20.00	import	receipt_line	367	\N	2026-12-01 08:22:51+07
3203	437	-2.00	export	manual	\N	Đơn DH0697 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-01 08:34:15+07
3204	387	-3.00	export	manual	\N	Đơn DH0697 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-01 08:37:15+07
3205	314	-1.00	export	manual	\N	Đơn DH0698 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-01 09:39:57+07
3206	406	-1.00	export	manual	\N	Đơn DH0698 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-01 09:39:57+07
3207	446	-4.00	export	manual	\N	Đơn DH0698 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-01 09:45:57+07
3208	433	-2.00	export	manual	\N	Đơn DH0698 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-01 09:47:57+07
3209	361	-4.00	export	manual	\N	Đơn DH0698 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-01 09:50:57+07
3210	429	-6.00	export	camera_session	805	Xuất qua camera, phiên #805	2026-12-01 09:55:57+07
3211	411	-2.00	export	manual	\N	Đơn DH0699 — Căn tin trường THPT (Q.9)	2026-12-01 10:05:05+07
3212	372	-2.00	export	manual	\N	Đơn DH0699 — Căn tin trường THPT (Q.9)	2026-12-01 10:11:05+07
3213	429	-3.00	export	manual	\N	Đơn DH0699 — Căn tin trường THPT (Q.9)	2026-12-01 10:17:05+07
3214	436	-2.00	export	manual	\N	Đơn DH0700 — Siêu thị mini Phúc Lộc (Q.11)	2026-12-01 10:27:04+07
3215	368	-5.00	export	camera_session	806	Xuất qua camera, phiên #806	2026-12-01 10:29:37+07
3216	359	-1.00	export	manual	\N	Đơn DH0701 — Đại lý Hoàng Gia (Củ Chi)	2026-12-01 10:33:37+07
3217	364	-3.00	export	manual	\N	Đơn DH0700 — Siêu thị mini Phúc Lộc (Q.11)	2026-12-01 10:35:04+07
3218	378	-1.00	export	manual	\N	Đơn DH0701 — Đại lý Hoàng Gia (Củ Chi)	2026-12-01 10:36:37+07
3219	384	-2.00	export	manual	\N	Đơn DH0701 — Đại lý Hoàng Gia (Củ Chi)	2026-12-01 10:41:37+07
3220	409	-4.00	export	manual	\N	Đơn DH0702 — Tạp hóa Bà Tư (Q.8)	2026-12-01 10:42:28+07
3221	352	-3.00	export	manual	\N	Đơn DH0702 — Tạp hóa Bà Tư (Q.8)	2026-12-01 10:44:28+07
3222	444	-13.00	export	camera_session	807	Xuất qua camera, phiên #807	2026-12-01 10:47:28+07
3223	421	-2.00	export	manual	\N	Đơn DH0702 — Tạp hóa Bà Tư (Q.8)	2026-12-01 10:51:28+07
3224	370	-4.00	export	manual	\N	Đơn DH0703 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-01 10:52:49+07
3225	429	-2.00	export	manual	\N	Đơn DH0702 — Tạp hóa Bà Tư (Q.8)	2026-12-01 10:56:28+07
3226	378	-1.00	export	manual	\N	Đơn DH0703 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-01 10:58:49+07
3227	423	-3.00	export	manual	\N	Đơn DH0704 — Nhà hàng Hương Quê (Q.10)	2026-12-01 11:03:32+07
3228	391	-2.00	export	manual	\N	Đơn DH0703 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-01 11:03:49+07
3229	372	-2.00	export	manual	\N	Đơn DH0704 — Nhà hàng Hương Quê (Q.10)	2026-12-01 11:05:32+07
3230	344	-1.00	export	manual	\N	Đơn DH0704 — Nhà hàng Hương Quê (Q.10)	2026-12-01 11:08:32+07
3231	417	-2.00	export	manual	\N	Đơn DH0705 — Tạp hóa Bà Tư (Q.8)	2026-12-01 11:14:13+07
3232	357	-5.00	export	manual	\N	Đơn DH0705 — Tạp hóa Bà Tư (Q.8)	2026-12-01 11:18:13+07
3233	398	-3.00	export	manual	\N	Đơn DH0706 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-01 11:18:56+07
3234	384	-2.00	export	manual	\N	Đơn DH0706 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-01 11:20:56+07
3235	406	-1.00	export	manual	\N	Đơn DH0705 — Tạp hóa Bà Tư (Q.8)	2026-12-01 11:23:13+07
3236	359	-3.00	export	manual	\N	Đơn DH0707 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-01 11:23:55+07
3237	404	-2.00	export	manual	\N	Đơn DH0706 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-01 11:25:56+07
3238	352	-1.00	export	manual	\N	Đơn DH0708 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-01 11:27:04+07
3239	428	-1.00	export	manual	\N	Đơn DH0708 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-01 11:27:04+07
3240	406	-2.00	export	manual	\N	Đơn DH0707 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-01 11:27:55+07
3241	437	-2.00	export	manual	\N	Đơn DH0705 — Tạp hóa Bà Tư (Q.8)	2026-12-01 11:29:13+07
3242	408	-4.00	export	manual	\N	Đơn DH0706 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-01 11:29:56+07
3243	334	-1.00	export	manual	\N	Đơn DH0706 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-01 11:29:56+07
3244	444	-4.00	export	manual	\N	Đơn DH0708 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-01 11:33:04+07
3245	417	-2.00	export	manual	\N	Đơn DH0708 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-01 11:36:04+07
3246	227	-1.00	export	manual	\N	Đơn DH0708 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-01 11:38:04+07
3247	444	-1.00	export	manual	\N	Đơn DH0709 — Siêu thị mini Gia Hân (Q.12)	2026-12-01 14:23:12+07
3248	401	-1.00	export	manual	\N	Đơn DH0709 — Siêu thị mini Gia Hân (Q.12)	2026-12-01 14:26:12+07
3249	428	-2.00	export	manual	\N	Đơn DH0709 — Siêu thị mini Gia Hân (Q.12)	2026-12-01 14:29:12+07
3250	379	-3.00	export	manual	\N	Đơn DH0710 — Tạp hóa Bà Tư (Q.8)	2026-12-01 15:34:05+07
3251	420	-4.00	export	manual	\N	Đơn DH0710 — Tạp hóa Bà Tư (Q.8)	2026-12-01 15:39:05+07
3252	427	-2.00	export	manual	\N	Đơn DH0710 — Tạp hóa Bà Tư (Q.8)	2026-12-01 15:41:05+07
3253	429	-4.00	export	manual	\N	Đơn DH0711 — Siêu thị mini Phúc Lộc (Q.11)	2026-12-01 16:00:55+07
3254	446	-5.00	export	camera_session	808	Xuất qua camera, phiên #808	2026-12-01 16:05:55+07
3255	402	-2.00	export	manual	\N	Đơn DH0711 — Siêu thị mini Phúc Lộc (Q.11)	2026-12-01 16:11:55+07
3256	451	14.00	import	receipt_line	374	\N	2026-12-02 08:09:40+07
3257	452	18.00	import	receipt_line	375	\N	2026-12-02 08:16:31+07
3258	453	18.00	import	receipt_line	376	\N	2026-12-02 08:24:51+07
3259	454	12.00	import	receipt_line	377	\N	2026-12-02 08:31:32+07
3260	455	12.00	import	receipt_line	378	\N	2026-12-02 08:40:18+07
3261	212	-3.00	export	manual	\N	Đơn DH0712 — Cửa hàng Minh Châu (Bình Tân)	2026-12-02 08:40:45+07
3262	405	-2.00	export	manual	\N	Đơn DH0712 — Cửa hàng Minh Châu (Bình Tân)	2026-12-02 08:40:45+07
3263	404	-3.00	export	manual	\N	Đơn DH0712 — Cửa hàng Minh Châu (Bình Tân)	2026-12-02 08:44:45+07
3264	356	-3.00	export	manual	\N	Đơn DH0712 — Cửa hàng Minh Châu (Bình Tân)	2026-12-02 08:47:45+07
3265	456	14.00	import	receipt_line	379	\N	2026-12-02 08:48:39+07
3266	387	-3.00	export	manual	\N	Đơn DH0712 — Cửa hàng Minh Châu (Bình Tân)	2026-12-02 08:51:45+07
3267	239	-1.00	export	manual	\N	Đơn DH0712 — Cửa hàng Minh Châu (Bình Tân)	2026-12-02 08:51:45+07
3268	373	-1.00	export	manual	\N	Đơn DH0713 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-02 08:52:30+07
3269	370	-1.00	export	manual	\N	Đơn DH0713 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-02 08:58:30+07
3270	441	-1.00	export	manual	\N	Đơn DH0713 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-02 08:58:30+07
3271	457	11.00	import	receipt_line	373	\N	2026-12-02 09:01:45+07
3272	304	-2.00	export	manual	\N	Đơn DH0713 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-02 09:02:30+07
3273	328	-3.00	export	manual	\N	Đơn DH0713 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-02 09:06:30+07
3274	446	-6.00	export	manual	\N	Đơn DH0714 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-02 09:21:54+07
3275	431	-3.00	export	manual	\N	Đơn DH0714 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-02 09:26:54+07
3276	405	-2.00	export	manual	\N	Đơn DH0714 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-02 09:28:54+07
3277	421	-3.00	export	manual	\N	Đơn DH0714 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-02 09:31:54+07
3278	391	-3.00	export	manual	\N	Đơn DH0715 — Nhà hàng Hương Quê (Q.10)	2026-12-02 09:49:48+07
3279	378	-1.00	export	manual	\N	Đơn DH0715 — Nhà hàng Hương Quê (Q.10)	2026-12-02 09:55:48+07
3280	458	16.00	import	receipt_line	380	\N	2026-12-02 09:57:12+07
3281	361	-4.00	export	camera_session	817	Xuất qua camera, phiên #817	2026-12-02 09:59:48+07
3282	303	-3.00	export	camera_session	818	Xuất qua camera, phiên #818	2026-12-02 10:01:48+07
3283	419	-1.00	export	camera_session	818	Xuất qua camera, phiên #818	2026-12-02 10:01:48+07
3284	459	30.00	import	receipt_line	381	\N	2026-12-02 10:02:47+07
3285	411	-3.00	export	manual	\N	Đơn DH0715 — Nhà hàng Hương Quê (Q.10)	2026-12-02 10:03:48+07
3286	343	-8.00	export	camera_session	820	Xuất qua camera, phiên #820	2026-12-02 10:05:39+07
3287	227	-2.00	export	manual	\N	Đơn DH0716 — Nhà hàng Hương Quê (Q.10)	2026-12-02 10:07:39+07
3288	460	16.00	import	receipt_line	382	\N	2026-12-02 10:12:30+07
3289	357	-3.00	export	manual	\N	Đơn DH0716 — Nhà hàng Hương Quê (Q.10)	2026-12-02 10:12:39+07
3290	422	-3.00	export	manual	\N	Đơn DH0716 — Nhà hàng Hương Quê (Q.10)	2026-12-02 10:12:39+07
3291	428	-2.00	export	manual	\N	Đơn DH0716 — Nhà hàng Hương Quê (Q.10)	2026-12-02 10:14:39+07
3292	461	10.00	import	receipt_line	383	\N	2026-12-02 10:20:14+07
3293	462	10.00	import	receipt_line	384	\N	2026-12-02 10:25:01+07
3294	463	10.00	import	receipt_line	385	\N	2026-12-02 10:33:53+07
3295	464	8.00	import	receipt_line	387	\N	2026-12-02 10:47:04+07
3296	465	8.00	import	receipt_line	388	\N	2026-12-02 10:52:09+07
3297	466	8.00	import	receipt_line	386	\N	2026-12-02 10:52:28+07
3298	334	-4.00	export	camera_session	829	Xuất qua camera, phiên #829	2026-12-02 11:10:31+07
3299	427	-3.00	export	manual	\N	Đơn DH0717 — Cửa hàng Minh Châu (Bình Tân)	2026-12-02 11:16:31+07
3300	398	-4.00	export	manual	\N	Đơn DH0718 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-02 11:21:05+07
3301	402	-2.00	export	manual	\N	Đơn DH0718 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-02 11:24:05+07
3302	390	-3.00	export	manual	\N	Đơn DH0719 — Quán cà phê Góc Phố (Q.1)	2026-12-02 11:29:06+07
3303	441	-4.00	export	manual	\N	Đơn DH0718 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-02 11:30:05+07
3304	437	-2.00	export	manual	\N	Đơn DH0718 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-02 11:32:05+07
3305	362	-2.00	export	manual	\N	Đơn DH0719 — Quán cà phê Góc Phố (Q.1)	2026-12-02 11:34:06+07
3306	437	-3.00	export	manual	\N	Đơn DH0719 — Quán cà phê Góc Phố (Q.1)	2026-12-02 11:39:06+07
3307	419	-1.00	export	manual	\N	Đơn DH0719 — Quán cà phê Góc Phố (Q.1)	2026-12-02 11:42:06+07
3308	446	-4.00	export	manual	\N	Đơn DH0720 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-02 14:22:12+07
3309	374	-2.00	export	manual	\N	Đơn DH0720 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-02 14:27:12+07
3310	446	-4.00	export	manual	\N	Đơn DH0721 — Đại lý Hoàng Gia (Củ Chi)	2026-12-02 14:38:56+07
3311	432	-1.00	export	manual	\N	Đơn DH0722 — Nhà hàng Hương Quê (Q.10)	2026-12-02 14:40:42+07
3312	429	-4.00	export	manual	\N	Đơn DH0721 — Đại lý Hoàng Gia (Củ Chi)	2026-12-02 14:44:56+07
3313	421	-2.00	export	manual	\N	Đơn DH0723 — Tạp hóa Cô Lan (Q.7)	2026-12-02 14:46:33+07
3314	344	-1.00	export	manual	\N	Đơn DH0722 — Nhà hàng Hương Quê (Q.10)	2026-12-02 14:46:42+07
3315	434	-1.00	export	manual	\N	Đơn DH0722 — Nhà hàng Hương Quê (Q.10)	2026-12-02 14:46:42+07
3316	411	-3.00	export	manual	\N	Đơn DH0722 — Nhà hàng Hương Quê (Q.10)	2026-12-02 14:50:42+07
3317	414	-2.00	export	manual	\N	Đơn DH0723 — Tạp hóa Cô Lan (Q.7)	2026-12-02 14:51:33+07
3318	373	-5.00	export	manual	\N	Đơn DH0724 — Đại lý Tân Thành (Long An)	2026-12-02 14:54:24+07
3319	440	-2.00	export	manual	\N	Đơn DH0723 — Tạp hóa Cô Lan (Q.7)	2026-12-02 14:57:33+07
3320	394	-3.00	export	manual	\N	Đơn DH0724 — Đại lý Tân Thành (Long An)	2026-12-02 15:00:24+07
3321	428	-2.00	export	manual	\N	Đơn DH0724 — Đại lý Tân Thành (Long An)	2026-12-02 15:04:24+07
3322	441	-3.00	export	manual	\N	Đơn DH0724 — Đại lý Tân Thành (Long An)	2026-12-02 15:08:24+07
3323	418	-3.00	export	manual	\N	Đơn DH0724 — Đại lý Tân Thành (Long An)	2026-12-02 15:11:24+07
3324	411	-3.00	export	manual	\N	Đơn DH0725 — Cửa hàng 24h Bình An (Q.3)	2026-12-02 15:51:35+07
3325	390	-2.00	export	manual	\N	Đơn DH0725 — Cửa hàng 24h Bình An (Q.3)	2026-12-02 15:54:35+07
3326	421	-3.00	export	manual	\N	Đơn DH0726 — Cửa hàng 24h Bình An (Q.3)	2026-12-02 15:59:10+07
3327	343	-3.00	export	manual	\N	Đơn DH0726 — Cửa hàng 24h Bình An (Q.3)	2026-12-02 16:04:10+07
3328	429	-2.00	export	manual	\N	Đơn DH0727 — Quán cơm Ba Miền (Gò Vấp)	2026-12-02 16:25:58+07
3329	411	-2.00	export	manual	\N	Đơn DH0727 — Quán cơm Ba Miền (Gò Vấp)	2026-12-02 16:31:58+07
3330	368	-1.00	export	manual	\N	Đơn DH0727 — Quán cơm Ba Miền (Gò Vấp)	2026-12-02 16:34:58+07
3331	457	-3.00	export	manual	\N	Đơn DH0727 — Quán cơm Ba Miền (Gò Vấp)	2026-12-02 16:37:58+07
3332	406	-1.00	export	manual	\N	Đơn DH0727 — Quán cơm Ba Miền (Gò Vấp)	2026-12-02 16:39:58+07
3333	467	10.00	import	receipt_line	389	\N	2026-12-03 08:09:35+07
3334	468	20.00	import	receipt_line	390	\N	2026-12-03 08:19:05+07
3335	469	15.00	import	receipt_line	391	\N	2026-12-03 08:23:19+07
3336	457	-2.00	export	manual	\N	Đơn DH0728 — Tạp hóa Cô Lan (Q.7)	2026-12-03 08:30:47+07
3337	413	-2.00	export	camera_session	833	Xuất qua camera, phiên #833	2026-12-03 08:34:47+07
3338	454	-3.00	export	camera_session	833	Xuất qua camera, phiên #833	2026-12-03 08:34:47+07
3339	446	-8.00	export	manual	\N	Đơn DH0728 — Tạp hóa Cô Lan (Q.7)	2026-12-03 08:39:47+07
3340	364	-3.00	export	manual	\N	Đơn DH0728 — Tạp hóa Cô Lan (Q.7)	2026-12-03 08:41:47+07
3341	436	-3.00	export	manual	\N	Đơn DH0729 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-03 08:52:56+07
3342	404	-5.00	export	camera_session	834	Xuất qua camera, phiên #834	2026-12-03 08:56:56+07
3343	440	-2.00	export	manual	\N	Đơn DH0730 — Sạp Chú Hai (chợ Bình Điền)	2026-12-03 09:00:13+07
3344	390	-2.00	export	manual	\N	Đơn DH0729 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-03 09:01:56+07
3345	438	-2.00	export	manual	\N	Đơn DH0729 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-03 09:01:56+07
3346	343	-5.00	export	camera_session	835	Xuất qua camera, phiên #835	2026-12-03 09:02:13+07
3347	441	-3.00	export	manual	\N	Đơn DH0731 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-03 09:19:44+07
3348	414	-2.00	export	manual	\N	Đơn DH0731 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-03 09:24:44+07
3349	415	-2.00	export	manual	\N	Đơn DH0731 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-03 09:26:44+07
3350	432	-2.00	export	manual	\N	Đơn DH0732 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-03 09:29:28+07
3351	459	-5.00	export	manual	\N	Đơn DH0732 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-03 09:35:28+07
3352	372	-1.00	export	manual	\N	Đơn DH0732 — CH tiện lợi Sao Mai (Thủ Đức)	2026-12-03 09:38:28+07
3353	444	-8.00	export	camera_session	836	Xuất qua camera, phiên #836	2026-12-03 09:43:28+07
3354	454	-2.00	export	manual	\N	Đơn DH0733 — Căn tin trường THPT (Q.9)	2026-12-03 09:56:48+07
3355	343	-2.00	export	manual	\N	Đơn DH0733 — Căn tin trường THPT (Q.9)	2026-12-03 10:01:48+07
3356	448	-2.00	export	manual	\N	Đơn DH0733 — Căn tin trường THPT (Q.9)	2026-12-03 10:01:48+07
3357	438	-2.00	export	manual	\N	Đơn DH0733 — Căn tin trường THPT (Q.9)	2026-12-03 10:03:48+07
3358	415	-2.00	export	manual	\N	Đơn DH0733 — Căn tin trường THPT (Q.9)	2026-12-03 10:08:48+07
3359	439	-1.00	export	manual	\N	Đơn DH0733 — Căn tin trường THPT (Q.9)	2026-12-03 10:13:48+07
3360	470	14.00	import	receipt_line	392	\N	2026-12-03 10:19:36+07
3361	422	-4.00	export	manual	\N	Đơn DH0734 — Quán ăn Tư Béo (Q.4)	2026-12-03 10:26:39+07
3362	427	-7.00	export	camera_session	838	Xuất qua camera, phiên #838	2026-12-03 10:31:39+07
3363	459	-1.00	export	manual	\N	Đơn DH0734 — Quán ăn Tư Béo (Q.4)	2026-12-03 10:36:39+07
3364	379	-3.00	export	manual	\N	Đơn DH0735 — Quán ăn Tư Béo (Q.4)	2026-12-03 10:37:45+07
3365	391	-1.00	export	manual	\N	Đơn DH0736 — Đại lý Hoàng Gia (Củ Chi)	2026-12-03 10:39:08+07
3366	368	-3.00	export	manual	\N	Đơn DH0737 — Sạp Chú Hai (chợ Bình Điền)	2026-12-03 10:39:53+07
3367	438	-3.00	export	manual	\N	Đơn DH0736 — Đại lý Hoàng Gia (Củ Chi)	2026-12-03 10:42:08+07
3368	433	-2.00	export	manual	\N	Đơn DH0735 — Quán ăn Tư Béo (Q.4)	2026-12-03 10:42:45+07
3369	381	-2.00	export	manual	\N	Đơn DH0737 — Sạp Chú Hai (chợ Bình Điền)	2026-12-03 10:43:53+07
3370	399	-2.00	export	manual	\N	Đơn DH0736 — Đại lý Hoàng Gia (Củ Chi)	2026-12-03 10:45:08+07
3371	451	-3.00	export	manual	\N	Đơn DH0737 — Sạp Chú Hai (chợ Bình Điền)	2026-12-03 10:45:53+07
3372	422	-4.00	export	manual	\N	Đơn DH0735 — Quán ăn Tư Béo (Q.4)	2026-12-03 10:48:45+07
3373	402	-4.00	export	manual	\N	Đơn DH0736 — Đại lý Hoàng Gia (Củ Chi)	2026-12-03 10:50:08+07
3374	372	-2.00	export	manual	\N	Đơn DH0735 — Quán ăn Tư Béo (Q.4)	2026-12-03 10:50:45+07
3375	422	-10.00	export	camera_session	839	Xuất qua camera, phiên #839	2026-12-03 10:56:08+07
3376	227	-1.00	export	manual	\N	Đơn DH0736 — Đại lý Hoàng Gia (Củ Chi)	2026-12-03 11:00:08+07
3377	434	-2.00	export	manual	\N	Đơn DH0738 — Quán cơm Ba Miền (Gò Vấp)	2026-12-03 11:31:04+07
3378	419	-1.00	export	manual	\N	Đơn DH0738 — Quán cơm Ba Miền (Gò Vấp)	2026-12-03 11:34:04+07
3379	422	-9.00	export	manual	\N	Đơn DH0738 — Quán cơm Ba Miền (Gò Vấp)	2026-12-03 11:39:04+07
3380	372	-3.00	export	manual	\N	Đơn DH0738 — Quán cơm Ba Miền (Gò Vấp)	2026-12-03 11:44:04+07
3381	418	-1.00	export	manual	\N	Đơn DH0738 — Quán cơm Ba Miền (Gò Vấp)	2026-12-03 11:47:04+07
3382	448	-5.00	export	manual	\N	Đơn DH0739 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-03 13:48:52+07
3383	239	-1.00	export	manual	\N	Đơn DH0739 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-03 13:52:52+07
3384	458	-1.00	export	manual	\N	Đơn DH0739 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-03 13:52:52+07
3385	368	-3.00	export	manual	\N	Đơn DH0740 — Quán ăn Tư Béo (Q.4)	2026-12-03 14:35:08+07
3386	444	-4.00	export	manual	\N	Đơn DH0740 — Quán ăn Tư Béo (Q.4)	2026-12-03 14:39:08+07
3387	380	-2.00	export	manual	\N	Đơn DH0740 — Quán ăn Tư Béo (Q.4)	2026-12-03 14:41:08+07
3388	379	-2.00	export	manual	\N	Đơn DH0741 — Đại lý Tân Thành (Long An)	2026-12-04 08:59:13+07
3389	381	-1.00	export	manual	\N	Đơn DH0741 — Đại lý Tân Thành (Long An)	2026-12-04 09:02:13+07
3390	453	-1.00	export	manual	\N	Đơn DH0741 — Đại lý Tân Thành (Long An)	2026-12-04 09:02:13+07
3391	414	-1.00	export	manual	\N	Đơn DH0741 — Đại lý Tân Thành (Long An)	2026-12-04 09:07:13+07
3392	388	-1.00	export	manual	\N	Đơn DH0741 — Đại lý Tân Thành (Long An)	2026-12-04 09:11:13+07
3393	438	-3.00	export	manual	\N	Đơn DH0742 — Căn tin trường THPT (Q.9)	2026-12-04 09:41:16+07
3394	460	-2.00	export	manual	\N	Đơn DH0742 — Căn tin trường THPT (Q.9)	2026-12-04 09:46:16+07
3395	434	-6.00	export	manual	\N	Đơn DH0742 — Căn tin trường THPT (Q.9)	2026-12-04 09:52:16+07
3396	446	-3.00	export	manual	\N	Đơn DH0742 — Căn tin trường THPT (Q.9)	2026-12-04 09:55:16+07
3397	452	-1.00	export	manual	\N	Đơn DH0742 — Căn tin trường THPT (Q.9)	2026-12-04 10:01:16+07
3398	445	-3.00	export	manual	\N	Đơn DH0743 — Sạp Chú Hai (chợ Bình Điền)	2026-12-04 10:02:21+07
3399	445	-2.00	export	manual	\N	Đơn DH0744 — Cửa hàng Minh Châu (Bình Tân)	2026-12-04 10:03:23+07
3400	427	-6.00	export	camera_session	841	Xuất qua camera, phiên #841	2026-12-04 10:06:21+07
3401	452	-2.00	export	manual	\N	Đơn DH0744 — Cửa hàng Minh Châu (Bình Tân)	2026-12-04 10:06:23+07
3402	380	-1.00	export	manual	\N	Đơn DH0742 — Căn tin trường THPT (Q.9)	2026-12-04 10:07:16+07
3403	393	-2.00	export	manual	\N	Đơn DH0744 — Cửa hàng Minh Châu (Bình Tân)	2026-12-04 10:11:23+07
3404	444	-4.00	export	camera_session	842	Xuất qua camera, phiên #842	2026-12-04 10:12:21+07
3405	329	-6.00	export	camera_session	843	Xuất qua camera, phiên #843	2026-12-04 10:44:10+07
3406	452	-1.00	export	manual	\N	Đơn DH0746 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-04 10:48:20+07
3407	364	-4.00	export	camera_session	844	Xuất qua camera, phiên #844	2026-12-04 10:50:10+07
3408	356	-6.00	export	camera_session	845	Xuất qua camera, phiên #845	2026-12-04 10:53:10+07
3409	441	-7.00	export	camera_session	846	Xuất qua camera, phiên #846	2026-12-04 10:53:20+07
3410	355	-3.00	export	manual	\N	Đơn DH0745 — Tạp hóa Chị Ngọc (Q.6)	2026-12-04 10:55:10+07
3411	368	-1.00	export	camera_session	847	Xuất qua camera, phiên #847	2026-12-04 10:58:20+07
3412	447	-3.00	export	camera_session	847	Xuất qua camera, phiên #847	2026-12-04 10:58:20+07
3413	406	-1.00	export	manual	\N	Đơn DH0747 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-04 11:00:33+07
3414	414	-2.00	export	manual	\N	Đơn DH0746 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-04 11:02:20+07
3415	355	-4.00	export	manual	\N	Đơn DH0747 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-04 11:05:33+07
3416	364	-1.00	export	manual	\N	Đơn DH0747 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-04 11:11:33+07
3417	450	-1.00	export	manual	\N	Đơn DH0747 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-04 11:11:33+07
3418	469	-5.00	export	camera_session	848	Xuất qua camera, phiên #848	2026-12-04 11:12:15+07
3419	432	-2.00	export	manual	\N	Đơn DH0749 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:16:48+07
3420	468	-2.00	export	manual	\N	Đơn DH0748 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:17:15+07
3421	445	-1.00	export	manual	\N	Đơn DH0747 — Cửa hàng Kim Ngân (Tân Bình)	2026-12-04 11:17:33+07
3422	422	-6.00	export	manual	\N	Đơn DH0748 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:21:15+07
3423	444	-3.00	export	manual	\N	Đơn DH0749 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:21:48+07
3424	459	-3.00	export	manual	\N	Đơn DH0749 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:24:48+07
3425	382	-1.00	export	manual	\N	Đơn DH0748 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:27:15+07
3426	455	-2.00	export	manual	\N	Đơn DH0748 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:27:15+07
3427	434	-3.00	export	manual	\N	Đơn DH0748 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:29:15+07
3428	373	-2.00	export	manual	\N	Đơn DH0749 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:29:48+07
3429	452	-1.00	export	manual	\N	Đơn DH0748 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:31:15+07
3430	402	-2.00	export	manual	\N	Đơn DH0749 — Quán cà phê Góc Phố (Q.1)	2026-12-04 11:35:48+07
3431	435	-6.00	export	camera_session	849	Xuất qua camera, phiên #849	2026-12-04 11:39:48+07
3432	458	-2.00	export	manual	\N	Đơn DH0750 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-04 13:32:56+07
3433	469	-3.00	export	manual	\N	Đơn DH0750 — Tạp hóa Út Hiền (Bình Chánh)	2026-12-04 13:38:56+07
3434	447	-4.00	export	camera_session	850	Xuất qua camera, phiên #850	2026-12-04 13:40:56+07
3435	460	-2.00	export	manual	\N	Đơn DH0751 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-04 14:04:28+07
3436	431	-3.00	export	manual	\N	Đơn DH0751 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-04 14:09:28+07
3437	362	-2.00	export	manual	\N	Đơn DH0751 — Tạp hóa Dì Sáu (Nhà Bè)	2026-12-04 14:13:28+07
3438	433	-4.00	export	camera_session	851	Xuất qua camera, phiên #851	2026-12-04 14:24:00+07
3439	452	-2.00	export	manual	\N	Đơn DH0752 — Siêu thị mini Gia Hân (Q.12)	2026-12-04 14:27:00+07
3440	444	-3.00	export	manual	\N	Đơn DH0752 — Siêu thị mini Gia Hân (Q.12)	2026-12-04 14:33:00+07
3441	420	-3.00	export	manual	\N	Đơn DH0752 — Siêu thị mini Gia Hân (Q.12)	2026-12-04 14:39:00+07
3442	448	-2.00	export	manual	\N	Đơn DH0752 — Siêu thị mini Gia Hân (Q.12)	2026-12-04 14:44:00+07
3443	409	-7.00	export	manual	\N	Đơn DH0753 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-12-04 15:03:25+07
3444	412	-3.00	export	manual	\N	Đơn DH0754 — Căn tin trường THPT (Q.9)	2026-12-04 15:06:37+07
3445	433	-3.00	export	manual	\N	Đơn DH0753 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-12-04 15:08:25+07
3446	445	-3.00	export	manual	\N	Đơn DH0754 — Căn tin trường THPT (Q.9)	2026-12-04 15:09:37+07
3447	453	-2.00	export	manual	\N	Đơn DH0753 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-12-04 15:11:25+07
3448	374	-1.00	export	manual	\N	Đơn DH0754 — Căn tin trường THPT (Q.9)	2026-12-04 15:11:37+07
3449	420	-1.00	export	manual	\N	Đơn DH0755 — Tạp hóa Cô Lan (Q.7)	2026-12-04 15:11:47+07
3450	374	-2.00	export	manual	\N	Đơn DH0753 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-12-04 15:13:25+07
3451	430	-1.00	export	manual	\N	Đơn DH0753 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-12-04 15:13:25+07
3452	446	-2.00	export	manual	\N	Đơn DH0753 — Tạp hóa Anh Khoa (Bình Thạnh)	2026-12-04 15:15:25+07
3453	438	-3.00	export	manual	\N	Đơn DH0755 — Tạp hóa Cô Lan (Q.7)	2026-12-04 15:16:47+07
3454	471	35.00	import	receipt_line	393	\N	2026-12-04 18:09:23.622284+07
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.products (id, sku, name, category, unit, low_stock_threshold, created_at) FROM stdin;
1	SP-001	Sữa tươi Vinamilk 100% có đường 1L	Sữa & đồ uống	thùng	10.00	2026-09-11 07:00:20+07
2	SP-002	Sữa tươi TH True Milk ít đường 1L	Sữa & đồ uống	thùng	5.00	2026-09-11 07:00:20+07
3	SP-003	Sữa đặc Ông Thọ lon 380g	Sữa & đồ uống	thùng	5.00	2026-09-11 07:00:20+07
4	SP-004	Sữa đậu nành Fami 200ml	Sữa & đồ uống	thùng	5.00	2026-09-11 07:00:20+07
5	SP-005	Nước suối Lavie 500ml	Sữa & đồ uống	thùng	15.00	2026-09-11 07:00:20+07
6	SP-006	Nước suối Aquafina 500ml	Sữa & đồ uống	thùng	10.00	2026-09-11 07:00:20+07
7	SP-007	Nước khoáng Vĩnh Hảo 500ml	Sữa & đồ uống	thùng	5.00	2026-09-11 07:00:20+07
8	SP-008	Coca-Cola lon 330ml	Sữa & đồ uống	thùng	15.00	2026-09-11 07:00:20+07
9	SP-009	Coca-Cola chai 390ml	Sữa & đồ uống	thùng	10.00	2026-09-11 07:00:20+07
10	SP-010	Pepsi lon 330ml	Sữa & đồ uống	thùng	10.00	2026-09-11 07:00:20+07
11	SP-011	Nước tăng lực Sting dâu 330ml	Sữa & đồ uống	thùng	10.00	2026-09-11 07:00:20+07
12	SP-012	Trà xanh không độ 455ml	Sữa & đồ uống	thùng	5.00	2026-09-11 07:00:20+07
13	SP-013	Cà phê hòa tan G7 3in1	Sữa & đồ uống	thùng	5.00	2026-09-11 07:00:20+07
14	SP-014	Bánh Oreo hộp 133g	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
15	SP-015	Bánh Cosy quy bơ	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
16	SP-016	Bánh Solite hộp	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
17	SP-017	Bánh AFC dinh dưỡng	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
18	SP-018	Bánh gạo One One	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
19	SP-019	Kẹo Mentos bạc hà	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
20	SP-020	Kẹo Alpenliebe	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
21	SP-021	Kẹo Cool Air bạc hà	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
22	SP-022	Snack Oishi khoai tây	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
23	SP-023	Snack Lay's vị tự nhiên	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
24	SP-024	Sô-cô-la KitKat 4 finger	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
25	SP-025	Bánh Chocopie hộp 12 cái	Bánh kẹo	thùng	5.00	2026-09-11 07:00:20+07
26	SP-026	Mì Hảo Hảo tôm chua cay	Thực phẩm khô	thùng	20.00	2026-09-11 07:00:20+07
27	SP-027	Mì Hảo Hảo sa tế hành	Thực phẩm khô	thùng	5.00	2026-09-11 07:00:20+07
28	SP-028	Mì Omachi sốt bò hầm	Thực phẩm khô	thùng	10.00	2026-09-11 07:00:20+07
29	SP-029	Mì Kokomi tôm chua cay	Thực phẩm khô	thùng	5.00	2026-09-11 07:00:20+07
30	SP-030	Mì 3 Miền gà	Thực phẩm khô	thùng	5.00	2026-09-11 07:00:20+07
31	SP-031	Mì ly Modern lẩu thái	Thực phẩm khô	thùng	5.00	2026-09-11 07:00:20+07
32	SP-032	Phở bò ăn liền Vifon	Thực phẩm khô	thùng	5.00	2026-09-11 07:00:20+07
33	SP-033	Hủ tiếu Nam Vang Vifon	Thực phẩm khô	thùng	5.00	2026-09-11 07:00:20+07
34	SP-034	Cháo ăn liền Gấu Đỏ	Thực phẩm khô	thùng	5.00	2026-09-11 07:00:20+07
35	SP-035	Gạo ST25 túi 5kg	Thực phẩm khô	bao	10.00	2026-09-11 07:00:20+07
36	SP-036	Gạo thơm Jasmine bao 10kg	Thực phẩm khô	bao	5.00	2026-09-11 07:00:20+07
37	SP-037	Miến dong Phú Hương	Thực phẩm khô	thùng	5.00	2026-09-11 07:00:20+07
38	SP-038	Dầu ăn Simply 1L	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
39	SP-039	Dầu ăn Neptune 1L	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
40	SP-040	Dầu ăn Tường An Cooking 1L	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
41	SP-041	Nước mắm Nam Ngư 500ml	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
42	SP-042	Nước mắm Chinsu 500ml	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
43	SP-043	Nước tương Maggi 300ml	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
44	SP-044	Tương ớt Chinsu 250g	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
45	SP-045	Hạt nêm Knorr thịt thăn xương ống 900g	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
46	SP-046	Bột ngọt Ajinomoto 400g	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
47	SP-047	Muối i-ốt Bạc Liêu 500g	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
48	SP-048	Đường cát trắng Biên Hòa 1kg	Gia vị	thùng	5.00	2026-09-11 07:00:20+07
49	SP-049	Bột giặt Omo 3kg	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
50	SP-050	Bột giặt Ariel 3kg	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
51	SP-051	Bột giặt Surf hương nước hoa 3kg	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
52	SP-052	Nước xả Comfort 1.5L	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
53	SP-053	Nước rửa chén Sunlight 750g	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
54	SP-054	Nước lau sàn Sunlight 1L	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
55	SP-055	Nước tẩy bồn cầu Vim 880ml	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
56	SP-056	Dầu gội Clear men 630g	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
57	SP-057	Dầu gội Sunsilk 650g	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
58	SP-058	Sữa tắm Lifebuoy 850g	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
59	SP-059	Kem đánh răng P/S 230g	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
60	SP-060	Giấy vệ sinh Pulppy 10 cuộn	Hoá phẩm	lốc	5.00	2026-09-11 07:00:20+07
61	SP-061	Khăn giấy rút Bless You	Hoá phẩm	thùng	5.00	2026-09-11 07:00:20+07
\.


--
-- Data for Name: push_subscriptions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.push_subscriptions (id, endpoint, p256dh, auth, label, created_at) FROM stdin;
\.


--
-- Data for Name: receipt_line_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.receipt_line_items (id, receipt_id, line_no, product_name_raw, product_id, quantity, batch_code, expiry_date, match_score, field_confidence, created_at) FROM stdin;
1	1	1	Dầu gội Clear men 630g	56	8.00	L260811A	2029-08-09	1.0000	{"quantity": 0.9458, "batch": 0.8756, "expiry": 0.9676}	2026-09-11 08:22:07+07
2	2	1	Tương ớt Chinsu 250g	44	10.00	L260818A	2028-02-12	1.0000	{"quantity": 0.9862, "batch": 0.9541, "expiry": 0.9743}	2026-09-12 08:31:39+07
3	3	1	Mì ly Modern lẩu thái	31	14.00	L260805A	2027-01-26	1.0000	{"quantity": 0.9775, "batch": 0.9454, "expiry": 0.8867}	2026-09-14 08:53:14+07
4	4	1	Coca-Cola chai 390ml	9	30.00	L260808A	2027-05-02	1.0000	{"quantity": 0.9659, "batch": 0.9493, "expiry": 0.9155}	2026-09-15 08:27:34+07
5	5	1	Nuoc tuong Maggi 300ml	43	12.00	L260817A	2028-01-31	0.9999	{"quantity": 0.9487, "batch": 0.9063, "expiry": 0.9617}	2026-09-15 08:33:05+07
6	5	2	Duong cat trang Bien Hoa 1kg	48	20.00	L260810A	2028-08-09	0.9999	{"quantity": 0.9618, "batch": 0.8909, "expiry": 0.9215}	2026-09-15 08:33:05+07
7	6	1	Snack Lay's vị tự nhiên	23	14.00	L260814A	2027-03-17	1.0000	{"quantity": 0.9407, "batch": 0.8689, "expiry": 0.9584}	2026-09-16 08:44:22+07
8	6	2	Kẹo Cool Air bạc hà	21	8.00	L260820A	2028-02-04	1.0000	{"quantity": 0.9403, "batch": 0.9055, "expiry": 0.8986}	2026-09-16 08:44:22+07
9	7	1	Bột giặt oriel 3kg	50	12.00	L260809A	2029-08-12	0.9444	{"quantity": 0.9002, "batch": 0.8858, "expiry": 0.9454}	2026-09-16 09:13:56+07
10	7	2	Nuoc xa Comfort 1.5L	52	10.00	L260824A	2029-08-26	0.9999	{"quantity": 0.9692, "batch": 0.9848, "expiry": 0.8935}	2026-09-16 09:13:56+07
11	7	3	Kem đánh răng P/S 230g	59	12.00	L260826A	2029-08-21	1.0000	{"quantity": 0.9615, "batch": 0.9396, "expiry": 0.947}	2026-09-16 09:13:56+07
12	7	4	Nuoc lau san Sunlight 1L	54	10.00	L260814A	2029-08-08	0.9999	{"quantity": 0.9927, "batch": 0.973, "expiry": 0.9892}	2026-09-16 09:13:56+07
13	7	5	DẦU GỘI SUNSILK 650G	57	8.00	L260820A	2029-08-25	0.9999	{"quantity": 0.943, "batch": 0.9022, "expiry": 0.9215}	2026-09-16 09:13:56+07
14	7	6	Sữa tắm Lifebuoy 850g	58	8.00	L260823A	2029-08-20	1.0000	{"quantity": 0.9338, "batch": 0.9556, "expiry": 0.9672}	2026-09-16 09:13:56+07
15	8	1	Sua tuoi TH True Milk it duong 1L	2	20.00	L260823A	2027-02-16	0.9999	{"quantity": 0.9013, "batch": 0.8968, "expiry": 0.8987}	2026-09-17 08:38:27+07
16	9	1	Gạo thơm Jasmine bao 10kg	36	25.00	L260811A	2027-08-16	1.0000	{"quantity": 0.9399, "batch": 0.9524, "expiry": 0.9739}	2026-09-17 09:00:12+07
17	9	2	Mì Kokorni tôm chua cay	29	20.00	L260815A	2027-02-17	0.9333	{"quantity": 0.9381, "batch": 0.9062, "expiry": 0.8888}	2026-09-17 09:00:12+07
18	10	1	Nước khoáng Vĩnh Hảo 500ml	7	25.00	L260814A	2028-08-03	1.0000	null	2026-09-18 08:16:25+07
19	10	2	Nước suối Aquafina 500ml	6	50.00	L260820A	2028-08-15	1.0000	null	2026-09-18 08:16:25+07
20	10	3	Pepsi lon 330ml	10	40.00	L260820A	2027-08-21	1.0000	null	2026-09-18 08:16:25+07
21	10	4	Coca-Cola lon 330ml	8	50.00	L260908A	2027-09-11	1.0000	null	2026-09-18 08:16:25+07
22	10	5	Cà phê hòa tan G7 3in1	13	12.00	L260825A	2028-02-23	1.0000	null	2026-09-18 08:16:25+07
23	11	1	Nước mắm Chinsu 500ml	42	25.00	L260907A	2028-09-06	1.0000	{"quantity": 0.926, "batch": 0.9501, "expiry": 0.9341}	2026-09-19 08:14:49+07
24	11	2	Hạt nêm Knorr thịt thăn xương ống 900g	45	14.00	L260826A	2028-08-11	1.0000	{"quantity": 0.9421, "batch": 0.8853, "expiry": 0.9777}	2026-09-19 08:14:49+07
25	11	3	Dau an Simply 1L	38	15.00	L260830A	2028-02-13	0.9999	{"quantity": 0.9611, "batch": 0.9449, "expiry": 0.888}	2026-09-19 08:14:49+07
26	11	4	Muối i-ốt Bạc Liêu 500g	47	8.00	L260816A	2029-08-09	1.0000	{"quantity": 0.9704, "batch": 0.9717, "expiry": 0.9099}	2026-09-19 08:14:49+07
27	12	1	Cháo ăn liền Gấu Đỏ	34	10.00	L260830A	2027-05-25	1.0000	{"quantity": 0.9164, "batch": 0.8808, "expiry": 0.9865}	2026-09-21 08:46:05+07
28	12	2	Gạ0 ST25 túi 5kg	35	25.00	L260916A	2027-09-15	0.9375	{"quantity": 0.9789, "batch": 0.9843, "expiry": 0.9713}	2026-09-21 08:46:05+07
29	12	3	Mì Omachi sốt bò hầm	28	30.00	L260902A	2027-02-20	1.0000	{"quantity": 0.9548, "batch": 0.9745, "expiry": 0.9363}	2026-09-21 08:46:05+07
30	13	1	Sữa đậu nành Fami	4	20.00	L260906A	2027-06-12	0.8500	{"quantity": 0.9082, "batch": 0.8659, "expiry": 0.9615}	2026-09-21 09:22:22+07
31	14	1	Nước suối Lavie	5	70.00	L260915A	2028-09-02	0.8333	{"quantity": 0.9524, "batch": 0.9438, "expiry": 0.9616}	2026-09-22 08:47:29+07
32	15	1	Dầu ăn Neptune 1L	39	15.00	L260907A	2028-03-03	1.0000	{"quantity": 0.9568, "batch": 0.9757, "expiry": 0.9888}	2026-09-22 08:51:48+07
33	15	2	Dầu ăn Tường An C0oking 1L	40	12.00	L260826A	2028-02-18	0.9615	{"quantity": 0.9014, "batch": 0.8794, "expiry": 0.8984}	2026-09-22 08:51:48+07
34	16	1	Kẹo Alpenliebe	20	14.00	L260911A	2028-03-07	1.0000	null	2026-09-23 07:46:36+07
35	16	2	Bánh Chocopie hộp 12 cái	25	22.00	L260820A	2027-05-19	1.0000	null	2026-09-23 07:46:36+07
36	16	3	Bánh gạo One One	18	20.00	L260828A	2027-04-15	1.0000	null	2026-09-23 07:46:36+07
37	16	4	Snack Lay's vị tự nhiên	23	20.00	L260828A	2027-03-20	1.0000	null	2026-09-23 07:46:36+07
38	16	5	Bánh Cosy quy bơ	15	16.00	L260823A	2027-06-19	1.0000	null	2026-09-23 07:46:36+07
39	16	6	Sô-cô-la KitKat 4 finger	24	10.00	L260913A	2027-09-12	1.0000	null	2026-09-23 07:46:36+07
40	17	1	Bột giặt Omo 3kg	49	16.00	L260916A	2029-09-10	1.0000	{"quantity": 0.9853, "batch": 0.9749, "expiry": 0.8985}	2026-09-23 08:35:44+07
41	17	2	Nuoc xa Comfort 1.5L	52	12.00	L260905A	2029-09-09	0.9999	{"quantity": 0.9519, "batch": 0.8948, "expiry": 0.9382}	2026-09-23 08:35:44+07
42	17	3	Giấy vệ sinh Pulppy 10 cuộn	60	25.00	L260825A	\N	1.0000	{"quantity": 0.9162, "batch": 0.9602, "expiry": 0.9679}	2026-09-23 08:35:44+07
43	17	4	Nuoc rua chen Sunlight 750g	53	14.00	L260825A	2029-08-16	0.9999	{"quantity": 0.913, "batch": 0.929, "expiry": 0.9815}	2026-09-23 08:35:44+07
44	17	5	Bot giat Surf huong nuoc hoa 3kg	51	8.00	L260903A	2029-08-26	0.9999	{"quantity": 0.9554, "batch": 0.9267, "expiry": 0.9479}	2026-09-23 08:35:44+07
45	17	6	Nước lou sàn Sunlight 1L	54	8.00	L260819A	2029-08-25	0.9583	{"quantity": 0.9134, "batch": 0.909, "expiry": 0.9626}	2026-09-23 08:35:44+07
46	18	1	Mi 3 Mien ga	30	30.00	L260830A	2027-02-16	0.9999	{"quantity": 0.9614, "batch": 0.8742, "expiry": 0.9444}	2026-09-24 09:30:43+07
47	18	2	Phở bò ăn liền Vifon	32	16.00	L260830A	2027-02-24	1.0000	{"quantity": 0.9654, "batch": 0.9598, "expiry": 0.9106}	2026-09-24 09:30:43+07
48	18	3	MÌ HẢO HẢO TÔM CHUA CAY	26	80.00	L260905A	2027-03-02	0.9999	{"quantity": 0.9324, "batch": 0.9679, "expiry": 0.9007}	2026-09-24 09:30:43+07
49	18	4	Mi Kokomi tom chua cay	29	30.00	L260831A	2027-02-21	0.9999	{"quantity": 0.9883, "batch": 0.8868, "expiry": 0.9613}	2026-09-24 09:30:43+07
50	18	5	Miến dong Phú Hương	37	10.00	L260830A	2028-02-18	1.0000	{"quantity": 0.9897, "batch": 0.9807, "expiry": 0.9337}	2026-09-24 09:30:43+07
51	18	6	Mì Hảo Hảo sa tế hành	27	20.00	L260913A	2027-03-07	1.0000	{"quantity": 0.9917, "batch": 0.9087, "expiry": 0.9718}	2026-09-24 09:30:43+07
52	18	7	Hủ tiếu Nam Vang Vifon	33	10.00	L260919A	2027-03-11	1.0000	{"quantity": 0.9477, "batch": 0.8782, "expiry": 0.9751}	2026-09-24 09:30:43+07
53	19	1	Sữa tươl Vinamilk 100% có đường 1L	1	35.00	L260901A	2027-02-04	0.9706	{"quantity": 0.9456, "batch": 0.9319, "expiry": 0.8842}	2026-09-24 09:58:26+07
54	19	2	Sữa tươi TH True Milk ít đường	2	20.00	L260817A	2027-02-21	0.9524	{"quantity": 0.9852, "batch": 0.9402, "expiry": 0.9112}	2026-09-24 09:58:26+07
55	20	1	Khăn giấy rút Bless You	61	12.00	L260812A	\N	1.0000	{"quantity": 0.9691, "batch": 0.9341, "expiry": 0.9141}	2026-09-25 08:30:55+07
56	20	2	Kem danh rang P/S 230g	59	12.00	L260827A	2029-08-25	0.9999	{"quantity": 0.9889, "batch": 0.9776, "expiry": 0.9556}	2026-09-25 08:30:55+07
57	21	1	Coca-Cola chai 390ml	9	35.00	L260910A	2027-05-29	1.0000	{"quantity": 0.9889, "batch": 0.9017, "expiry": 0.9328}	2026-09-25 10:10:22+07
58	21	2	Trà xanh không độ 455ml	12	30.00	L260918A	2027-09-12	1.0000	{"quantity": 0.9661, "batch": 0.8816, "expiry": 0.9708}	2026-09-25 10:10:22+07
59	22	1	Nuoc mam Nam Ngu 500ml	41	25.00	L260822A	2028-08-13	0.9999	{"quantity": 0.9443, "batch": 0.9366, "expiry": 0.89}	2026-09-26 09:54:34+07
60	22	2	Đường cát trắng Biên Hòa 1kg	48	30.00	L260817A	2028-07-29	1.0000	{"quantity": 0.9092, "batch": 0.876, "expiry": 0.8844}	2026-09-26 09:54:34+07
61	22	3	Bột ngọt ojinomoto 400g	46	12.00	L260914A	2029-09-06	0.9565	{"quantity": 0.9448, "batch": 0.9138, "expiry": 0.9509}	2026-09-26 09:54:34+07
62	22	4	Muoi i-ot Bac Lieu 500g	47	10.00	L260916A	2029-09-10	0.9999	{"quantity": 0.9109, "batch": 0.8667, "expiry": 0.9225}	2026-09-26 09:54:34+07
63	23	1	Sữa đặc Ông Thọ lon 380g	3	12.00	L260917A	2028-03-03	1.0000	{"quantity": 0.9093, "batch": 0.9717, "expiry": 0.9215}	2026-09-28 08:49:16+07
64	24	1	Nước suối Aquafina 500ml	6	50.00	L260922A	2028-09-10	1.0000	{"quantity": 0.9646, "batch": 0.9413, "expiry": 0.8937}	2026-09-29 08:10:01+07
65	25	1	Nuoc mam Chinsu 500ml	42	20.00	L260913A	2028-09-03	0.9999	{"quantity": 0.991, "batch": 0.8667, "expiry": 0.8838}	2026-09-29 09:27:40+07
66	25	2	Tương ớt Chinsu	44	10.00	L260920A	2028-03-23	0.8571	{"quantity": 0.9322, "batch": 0.9732, "expiry": 0.907}	2026-09-29 09:27:40+07
67	26	1	Kẹo Mentos bạc hà	19	14.00	L260916A	2028-03-01	1.0000	{"quantity": 0.9111, "batch": 0.9292, "expiry": 0.9882}	2026-09-30 07:39:55+07
68	26	2	Snack Oishi khoai tây	22	25.00	L260822A	2027-03-21	1.0000	{"quantity": 0.9738, "batch": 0.9327, "expiry": 0.9723}	2026-09-30 07:39:55+07
69	26	3	Bánh Solite hộp	16	16.00	L260915A	2027-06-07	1.0000	{"quantity": 0.9006, "batch": 0.9309, "expiry": 0.984}	2026-09-30 07:39:55+07
70	26	4	Kẹo Cool Air bạc hà	21	10.00	L260918A	2028-03-08	1.0000	{"quantity": 0.9063, "batch": 0.8953, "expiry": 0.9519}	2026-09-30 07:39:55+07
71	26	5	Banh AFC dinh duong	17	8.00	L260901A	2027-07-03	0.9999	{"quantity": 0.9533, "batch": 0.9655, "expiry": 0.8819}	2026-09-30 07:39:55+07
72	27	1	Bột giặt Ariel 3kg	50	14.00	L260827A	2029-08-16	1.0000	{"quantity": 0.9016, "batch": 0.9154, "expiry": 0.9609}	2026-09-30 10:11:36+07
73	27	2	GIẤY VỆ SINH PULPPY 10 CUỘN	60	35.00	L260726A	\N	0.9999	{"quantity": 0.9311, "batch": 0.9846, "expiry": 0.9252}	2026-09-30 10:11:36+07
74	27	3	DẦU GỘI SUNSILK 650G	57	12.00	L260908A	2029-09-09	0.9999	{"quantity": 0.9647, "batch": 0.9645, "expiry": 0.894}	2026-09-30 10:11:36+07
75	27	4	Kem danh rang P/S 230g	59	10.00	L260917A	2029-09-07	0.9999	{"quantity": 0.9444, "batch": 0.8632, "expiry": 0.9447}	2026-09-30 10:11:36+07
76	27	5	Sữa tắm Lifebuoy 850g	58	8.00	L260830A	2029-09-05	1.0000	{"quantity": 0.9497, "batch": 0.9223, "expiry": 0.9291}	2026-09-30 10:11:36+07
77	27	6	Nuoc tay bon cau Vim 880ml	55	8.00	L260911A	2029-09-17	0.9999	{"quantity": 0.9032, "batch": 0.9157, "expiry": 0.9355}	2026-09-30 10:11:36+07
78	28	1	Sua dau nanh Fami 200ml	4	25.00	L260918A	2027-06-05	0.9999	{"quantity": 0.9819, "batch": 0.9815, "expiry": 0.8902}	2026-10-01 09:29:10+07
79	29	1	Hủ tiếu Nam Vang Vifon	33	14.00	L260902A	2027-02-19	1.0000	{"quantity": 0.9145, "batch": 0.9047, "expiry": 0.9242}	2026-10-01 09:33:28+07
80	29	2	Mì Hảo Hảo tôrn chua cay	26	70.00	L260826A	2027-03-03	0.9362	{"quantity": 0.9067, "batch": 0.9894, "expiry": 0.8918}	2026-10-01 09:33:28+07
81	29	3	Cháo ăn liền Gấu Đỏ	34	8.00	L260910A	2027-05-31	1.0000	{"quantity": 0.9129, "batch": 0.9312, "expiry": 0.8997}	2026-10-01 09:33:28+07
82	30	1	Nước rửa chén Sunllght 750g	53	16.00	L260905A	2029-09-01	0.9630	{"quantity": 0.9612, "batch": 0.9753, "expiry": 0.9417}	2026-10-02 09:04:22+07
83	30	2	Bot giat Omo 3kg	49	12.00	L260923A	2029-09-16	0.9999	{"quantity": 0.9859, "batch": 0.8608, "expiry": 0.8912}	2026-10-02 09:04:22+07
84	30	3	Nước tẩy bồn cầu Vim 880ml	55	10.00	L260904A	2029-09-12	1.0000	{"quantity": 0.9897, "batch": 0.8757, "expiry": 0.9388}	2026-10-02 09:04:22+07
85	31	1	Cà phê hòa tan G7 3in1	13	18.00	L260905A	2028-03-04	1.0000	{"quantity": 0.9552, "batch": 0.8673, "expiry": 0.9551}	2026-10-02 09:05:05+07
86	31	2	NƯỚC KHOÁNG VĨNH HẢO 500ML	7	25.00	L260903A	2028-08-26	0.9999	{"quantity": 0.9312, "batch": 0.9849, "expiry": 0.8874}	2026-10-02 09:05:05+07
87	31	3	Pepsi lon 330ml	10	50.00	L260927A	2027-09-29	1.0000	{"quantity": 0.9642, "batch": 0.9018, "expiry": 0.937}	2026-10-02 09:05:05+07
88	31	4	Nuoc suoi Lavie 500ml	5	50.00	L260925A	2028-09-15	0.9999	{"quantity": 0.9902, "batch": 0.9187, "expiry": 0.9046}	2026-10-02 09:05:05+07
89	31	5	Nước suối Aquafina 500ml	6	40.00	L260920A	2028-09-02	1.0000	{"quantity": 0.9859, "batch": 0.9456, "expiry": 0.9142}	2026-10-02 09:05:05+07
90	31	6	Nước tăng lực Sting dâu 330ml	11	30.00	L260914A	2027-09-09	1.0000	{"quantity": 0.9145, "batch": 0.906, "expiry": 0.9647}	2026-10-02 09:05:05+07
91	32	1	Hạt nêm Knorr thịt thăn xương ống 900g	45	20.00	L260910A	2028-08-26	1.0000	{"quantity": 0.9536, "batch": 0.9454, "expiry": 0.9067}	2026-10-03 10:11:23+07
92	32	2	Nước tương Maggi 300ml	43	12.00	L260825A	2028-02-14	1.0000	{"quantity": 0.978, "batch": 0.8855, "expiry": 0.971}	2026-10-03 10:11:23+07
93	32	3	NƯỚC MẮM CHINSU 500ML	42	20.00	L260928A	2028-09-12	0.9999	{"quantity": 0.9517, "batch": 0.9872, "expiry": 0.9039}	2026-10-03 10:11:23+07
94	32	4	Dầu ăn Tường An Cooking 1L	40	16.00	L260910A	2028-03-12	1.0000	{"quantity": 0.9086, "batch": 0.8892, "expiry": 0.9483}	2026-10-03 10:11:23+07
95	32	5	Dầu ăn Simply 1L	38	20.00	L260928A	2028-03-18	1.0000	{"quantity": 0.9829, "batch": 0.9337, "expiry": 0.9651}	2026-10-03 10:11:23+07
96	32	6	Nước mắm Nam Ngư 500ml	41	20.00	L260921A	2028-09-19	1.0000	{"quantity": 0.9879, "batch": 0.8884, "expiry": 0.9476}	2026-10-03 10:11:23+07
97	32	7	Bột ngọt Ajinomot0 400g	46	12.00	L260915A	2029-09-01	0.9565	{"quantity": 0.917, "batch": 0.8678, "expiry": 0.9891}	2026-10-03 10:11:23+07
98	33	1	Phở bò ăn liền Vifon	32	16.00	L260906A	2027-03-12	1.0000	{"quantity": 0.988, "batch": 0.8868, "expiry": 0.9279}	2026-10-05 07:37:42+07
99	33	2	Mi 3 Mien ga	30	25.00	L260826A	2027-03-03	0.9999	{"quantity": 0.9623, "batch": 0.9668, "expiry": 0.9058}	2026-10-05 07:37:42+07
100	33	3	Gạo ST25 túi 5kg	35	35.00	L260911A	2027-09-10	1.0000	{"quantity": 0.9439, "batch": 0.8719, "expiry": 0.9099}	2026-10-05 07:37:42+07
101	33	4	Mi ly Modern lau thai	31	12.00	L260901A	2027-02-23	0.9999	{"quantity": 0.9608, "batch": 0.9489, "expiry": 0.9512}	2026-10-05 07:37:42+07
102	34	1	Sữa tươi Vinamilk 100% có đường 1L	1	35.00	L260912A	2027-02-11	1.0000	{"quantity": 0.9761, "batch": 0.9766, "expiry": 0.8839}	2026-10-05 08:26:11+07
103	35	1	Coca-Cola chai 390ml	9	30.00	L260908A	2027-06-14	1.0000	{"quantity": 0.9782, "batch": 0.9813, "expiry": 0.9758}	2026-10-06 08:25:36+07
104	35	2	Coca-Cola lon 330ml	8	60.00	L260923A	2027-09-27	1.0000	{"quantity": 0.9932, "batch": 0.8953, "expiry": 0.951}	2026-10-06 08:25:36+07
105	36	1	Dầu ăn Neptune 1L	39	20.00	L260910A	2028-02-22	1.0000	{"quantity": 0.9764, "batch": 0.8893, "expiry": 0.8995}	2026-10-06 09:55:40+07
106	36	2	Tương ớt Chinsu 250g	44	12.00	L260911A	2028-02-27	1.0000	{"quantity": 0.9503, "batch": 0.9663, "expiry": 0.9614}	2026-10-06 09:55:40+07
107	37	1	Nước xả Comfort 1.5L	52	10.00	L260929A	2029-10-03	1.0000	null	2026-10-07 08:28:09+07
108	37	2	Dầu gội Clear men 630g	56	8.00	L260917A	2029-09-12	1.0000	null	2026-10-07 08:28:09+07
109	38	1	Bánh Cosy quy bơ	15	22.00	L260925A	2027-07-18	1.0000	null	2026-10-07 09:19:49+07
110	38	2	Snack Lay's vị tự nhiên	23	22.00	L260829A	2027-03-18	1.0000	null	2026-10-07 09:19:49+07
111	38	3	Bánh gạo One One	18	20.00	L260922A	2027-05-23	1.0000	null	2026-10-07 09:19:49+07
112	38	4	Bánh Chocopie hộp 12 cái	25	18.00	L260906A	2027-06-05	1.0000	null	2026-10-07 09:19:49+07
113	38	5	Bánh Oreo hộp 133g	14	12.00	L260915A	2027-07-19	1.0000	null	2026-10-07 09:19:49+07
114	38	6	Bánh AFC dinh dưỡng	17	10.00	L260916A	2027-07-15	1.0000	null	2026-10-07 09:19:49+07
115	38	7	Kẹo Alpenliebe	20	10.00	L260917A	2028-03-11	1.0000	null	2026-10-07 09:19:49+07
116	38	8	Kẹo Cool Air bạc hà	21	10.00	L260915A	2028-03-04	1.0000	null	2026-10-07 09:19:49+07
117	38	9	Kẹo Mentos bạc hà	19	8.00	L260923A	2028-03-13	1.0000	null	2026-10-07 09:19:49+07
118	39	1	Sữa đặc Ông Thọ lon 380g	3	16.00	L260923A	2028-03-10	1.0000	{"quantity": 0.9576, "batch": 0.9113, "expiry": 0.952}	2026-10-08 07:46:43+07
119	39	2	Sua tuoi TH True Milk it duong 1L	2	25.00	L260922A	2027-03-18	0.9999	{"quantity": 0.9185, "batch": 0.8748, "expiry": 0.9041}	2026-10-08 07:46:43+07
120	40	1	Mì Hảo Hảo tôm chua cay	26	70.00	L260928A	2027-03-17	1.0000	null	2026-10-08 08:52:55+07
121	40	2	Mì Omachi sốt bò hầm	28	35.00	L260904A	2027-03-08	1.0000	null	2026-10-08 08:52:55+07
122	40	3	Mì Kokomi tôm chua cay	29	20.00	L260916A	2027-03-14	1.0000	null	2026-10-08 08:52:55+07
123	40	4	Miến dong Phú Hương	37	8.00	L260902A	2028-02-26	1.0000	null	2026-10-08 08:52:55+07
124	41	1	Pepsi lon 330ml	10	40.00	L261003A	2027-09-26	1.0000	{"quantity": 0.9065, "batch": 0.9891, "expiry": 0.9576}	2026-10-09 09:40:49+07
125	42	1	Bột giặt Surf hương nước hoa 3kg	51	14.00	L260921A	2029-09-16	1.0000	null	2026-10-09 09:51:40+07
126	42	2	Giấy vệ sinh Pulppy 10 cuộn	60	25.00	L260724A	\N	1.0000	null	2026-10-09 09:51:40+07
127	42	3	Khăn giấy rút Bless You	61	10.00	L260910A	\N	1.0000	null	2026-10-09 09:51:40+07
128	42	4	Nước lau sàn Sunlight 1L	54	8.00	L260911A	2029-08-31	1.0000	null	2026-10-09 09:51:40+07
129	43	1	Hạt nêm Knorr thịt thăh xương ống 900g	45	18.00	L260913A	2028-09-11	0.9737	{"quantity": 0.9034, "batch": 0.8835, "expiry": 0.9899}	2026-10-10 08:23:01+07
130	43	2	Muối i-ốt Bạc Liêu 500g	47	10.00	L260926A	2029-09-05	1.0000	{"quantity": 0.9235, "batch": 0.9081, "expiry": 0.9616}	2026-10-10 08:23:01+07
131	43	3	Dầu ăn Neptune 1L	39	15.00	L260905A	2028-02-27	1.0000	{"quantity": 0.9061, "batch": 0.9194, "expiry": 0.8843}	2026-10-10 08:23:01+07
132	44	1	Chá0 ăn liền Gấu Đỏ	34	14.00	L260929A	2027-07-02	0.9474	{"quantity": 0.9491, "batch": 0.9301, "expiry": 0.8846}	2026-10-12 09:51:39+07
133	44	2	Mì Hảo Hả0 sa tế hành	27	25.00	L261005A	2027-03-29	0.9524	{"quantity": 0.9672, "batch": 0.9055, "expiry": 0.9721}	2026-10-12 09:51:39+07
134	45	1	Nước mắm Chinsu 500ml	42	15.00	L260922A	2028-09-18	1.0000	null	2026-10-13 07:35:01+07
135	45	2	Nước mắm Nam Ngư 500ml	41	20.00	L260913A	2028-09-11	1.0000	null	2026-10-13 07:35:01+07
136	45	3	Đường cát trắng Biên Hòa 1kg	48	20.00	L260925A	2028-09-04	1.0000	null	2026-10-13 07:35:01+07
137	46	1	Tra xanh khong do 455ml	12	35.00	L261008A	2027-10-07	0.9999	{"quantity": 0.971, "batch": 0.9435, "expiry": 0.9008}	2026-10-13 08:40:54+07
138	46	2	Nước suốl Lavie 500ml	5	70.00	L261006A	2028-09-17	0.9524	{"quantity": 0.9279, "batch": 0.8981, "expiry": 0.9567}	2026-10-13 08:40:54+07
139	46	3	Nuoc khoang Vinh Hao 500ml	7	20.00	L260907A	2028-08-18	0.9999	{"quantity": 0.9601, "batch": 0.9361, "expiry": 0.9401}	2026-10-13 08:40:54+07
140	46	4	Cà phê hòa tan G7 3in1	13	12.00	L260904A	2028-02-21	1.0000	{"quantity": 0.953, "batch": 0.885, "expiry": 0.9747}	2026-10-13 08:40:54+07
141	47	1	So-co-la KitKat 4 finger	24	6.00	L260605A	2026-12-02	0.9999	{"quantity": 0.958, "batch": 0.9775, "expiry": 0.9654}	2026-10-14 08:09:39+07
142	47	2	Banh Solite hop	16	18.00	L260911A	2027-06-05	0.9999	{"quantity": 0.9581, "batch": 0.9191, "expiry": 0.9087}	2026-10-14 08:09:39+07
143	47	3	SNACK OISHI KHOAI TÂY	22	30.00	L260922A	2027-04-20	0.9999	{"quantity": 0.9225, "batch": 0.8617, "expiry": 0.9816}	2026-10-14 08:09:39+07
144	48	1	Nước xả Comfort 1.5L	52	10.00	L261002A	2029-10-10	1.0000	{"quantity": 0.9634, "batch": 0.9281, "expiry": 0.9276}	2026-10-14 08:14:19+07
145	48	2	Nước rửa chén Sunlight 750g	53	14.00	L260926A	2029-10-05	1.0000	{"quantity": 0.9693, "batch": 0.9015, "expiry": 0.9187}	2026-10-14 08:14:19+07
146	48	3	Nuoc tay bon cau Vim 880ml	55	8.00	L260908A	2029-09-13	0.9999	{"quantity": 0.962, "batch": 0.936, "expiry": 0.9417}	2026-10-14 08:14:19+07
147	48	4	Dau goi Sunsilk 650g	57	8.00	L261003A	2029-09-24	0.9999	{"quantity": 0.9372, "batch": 0.8893, "expiry": 0.9421}	2026-10-14 08:14:19+07
148	48	5	Sữa tắm Lifebuoy 850g	58	8.00	L260926A	2029-09-29	1.0000	{"quantity": 0.9184, "batch": 0.9009, "expiry": 0.9097}	2026-10-14 08:14:19+07
149	49	1	Hủ tiếu Nam Vang Vifon	33	18.00	L260906A	2027-03-04	1.0000	{"quantity": 0.9065, "batch": 0.9645, "expiry": 0.9513}	2026-10-15 07:40:13+07
150	49	2	Gạo thơm Jasmine bao 10kg	36	30.00	L261002A	2027-10-12	1.0000	{"quantity": 0.9251, "batch": 0.9146, "expiry": 0.9499}	2026-10-15 07:40:13+07
151	49	3	Mì Omachi sốt bò hầm	28	40.00	L260912A	2027-03-19	1.0000	{"quantity": 0.9426, "batch": 0.9141, "expiry": 0.8905}	2026-10-15 07:40:13+07
152	49	4	Mi Hao Hao tom chua cay	26	70.00	L260906A	2027-03-14	0.9999	{"quantity": 0.9638, "batch": 0.8964, "expiry": 0.8994}	2026-10-15 07:40:13+07
153	49	5	Gạo ST25 túi 5kg	35	30.00	L260928A	2027-09-26	1.0000	{"quantity": 0.9851, "batch": 0.9015, "expiry": 0.9219}	2026-10-15 07:40:13+07
154	49	6	Mì ly Modern lẩu	31	14.00	L260910A	2027-02-28	0.8649	{"quantity": 0.9351, "batch": 0.9546, "expiry": 0.9146}	2026-10-15 07:40:13+07
155	49	7	Mì 3 Miền gà	30	20.00	L260921A	2027-03-18	1.0000	{"quantity": 0.9383, "batch": 0.9042, "expiry": 0.9436}	2026-10-15 07:40:13+07
156	49	8	Mì Kokomi tôm chua cay	29	20.00	L260914A	2027-03-05	1.0000	{"quantity": 0.9596, "batch": 0.9041, "expiry": 0.966}	2026-10-15 07:40:13+07
157	50	1	Sua dau nanh Fami 200ml	4	15.00	L260910A	2027-06-08	0.9999	{"quantity": 0.9708, "batch": 0.9005, "expiry": 0.9574}	2026-10-15 09:07:20+07
158	51	1	Kem đánh răng P/S	59	18.00	L261004A	2029-10-05	0.8718	{"quantity": 0.9816, "batch": 0.9306, "expiry": 0.8951}	2026-10-16 09:30:07+07
159	51	2	Bột giặt Surf hương nước hoa 3kg	51	8.00	L260917A	2029-09-14	1.0000	{"quantity": 0.9835, "batch": 0.8603, "expiry": 0.9211}	2026-10-16 09:30:07+07
160	51	3	Dầu gội Clear men 630g	56	8.00	L261003A	2029-10-11	1.0000	{"quantity": 0.9586, "batch": 0.9227, "expiry": 0.9515}	2026-10-16 09:30:07+07
161	52	1	Coca-Cola chai 390ml	9	30.00	L260913A	2027-06-06	1.0000	{"quantity": 0.993, "batch": 0.8652, "expiry": 0.9311}	2026-10-16 09:34:11+07
162	52	2	Cà phê hòa tan G7 3in1	13	16.00	L260925A	2028-03-18	1.0000	{"quantity": 0.92, "batch": 0.9578, "expiry": 0.9099}	2026-10-16 09:34:11+07
163	52	3	Coca-Cola 1on 330ml	8	60.00	L260923B	2027-09-28	0.9474	{"quantity": 0.907, "batch": 0.9817, "expiry": 0.8824}	2026-10-16 09:34:11+07
164	53	1	Bột ngọt Ajinomoto 400g	46	18.00	L261006A	2029-09-15	1.0000	{"quantity": 0.934, "batch": 0.8858, "expiry": 0.9162}	2026-10-17 08:23:01+07
165	53	2	Nước tương Maggi 300ml	43	14.00	L261008A	2028-03-30	1.0000	{"quantity": 0.9327, "batch": 0.9083, "expiry": 0.9875}	2026-10-17 08:23:01+07
166	53	3	Tuong ot Chinsu 250g	44	14.00	L260928A	2028-03-21	0.9999	{"quantity": 0.9595, "batch": 0.8844, "expiry": 0.9845}	2026-10-17 08:23:01+07
167	53	4	Hạt nêm Knorr thịt thăh xương ống 900g	45	16.00	L261010A	2028-09-25	0.9737	{"quantity": 0.9757, "batch": 0.9247, "expiry": 0.9452}	2026-10-17 08:23:01+07
168	53	5	Dầu ăn Simply 1L	38	20.00	L260930A	2028-03-28	1.0000	{"quantity": 0.9886, "batch": 0.9777, "expiry": 0.9813}	2026-10-17 08:23:01+07
169	53	6	Dầu ăn Tường An Cooking 1L	40	12.00	L260924A	2028-03-16	1.0000	{"quantity": 0.9414, "batch": 0.9507, "expiry": 0.9246}	2026-10-17 08:23:01+07
170	53	7	DẦU ĂN NEPTUNE 1L	39	15.00	L260924A	2028-03-21	0.9999	{"quantity": 0.9878, "batch": 0.9163, "expiry": 0.8842}	2026-10-17 08:23:01+07
171	54	1	Sữa tươi TH True Milk ít đường 1L	2	25.00	L260909A	2027-03-09	1.0000	null	2026-10-19 08:59:22+07
172	54	2	Sữa đặc Ông Thọ lon 380g	3	14.00	L261005A	2028-03-29	1.0000	null	2026-10-19 08:59:22+07
173	55	1	Nuoc suoi Aquafina 500ml	6	50.00	L260913A	2028-09-09	0.9999	{"quantity": 0.9435, "batch": 0.9458, "expiry": 0.9233}	2026-10-20 08:50:51+07
174	55	2	PEPSI LON 330ML	10	50.00	L260912A	2027-09-09	0.9999	{"quantity": 0.9672, "batch": 0.9313, "expiry": 0.9504}	2026-10-20 08:50:51+07
175	56	1	Nước mắm Chinsu 500ml	42	15.00	L261007A	2028-09-29	1.0000	{"quantity": 0.9291, "batch": 0.944, "expiry": 0.9867}	2026-10-20 09:40:21+07
176	57	1	Kẹo Coo1 Air bạc hà	21	8.00	L260308A	2026-12-03	0.9474	{"quantity": 0.9136, "batch": 0.8643, "expiry": 0.899}	2026-10-21 08:48:52+07
177	57	2	Banh AFC dinh duong	17	14.00	L260919A	2027-07-08	0.9999	{"quantity": 0.9303, "batch": 0.8753, "expiry": 0.9206}	2026-10-21 08:48:52+07
178	57	3	Kẹo Mentos bạc hà	19	14.00	L261014A	2028-04-05	1.0000	{"quantity": 0.96, "batch": 0.8708, "expiry": 0.9187}	2026-10-21 08:48:52+07
179	57	4	Sô-cô-la KitKat 4 finger	24	14.00	L260929A	2027-09-23	1.0000	{"quantity": 0.984, "batch": 0.9317, "expiry": 0.9776}	2026-10-21 08:48:52+07
180	57	5	Bánh Chocopie hộp 12 cái	25	22.00	L261016A	2027-07-23	1.0000	{"quantity": 0.9042, "batch": 0.9463, "expiry": 0.9823}	2026-10-21 08:48:52+07
181	57	6	Bánh gạo One One	18	18.00	L261004A	2027-05-26	1.0000	{"quantity": 0.984, "batch": 0.9397, "expiry": 0.9361}	2026-10-21 08:48:52+07
182	57	7	Kẹo Alpenliebe	20	12.00	L260915A	2028-03-06	1.0000	{"quantity": 0.9132, "batch": 0.919, "expiry": 0.9797}	2026-10-21 08:48:52+07
183	57	8	Banh Cosy quy bo	15	16.00	L260914A	2027-07-09	0.9999	{"quantity": 0.9709, "batch": 0.8802, "expiry": 0.9799}	2026-10-21 08:48:52+07
184	57	9	Bánh Orco hộp 133g	14	12.00	L261007A	2027-07-29	0.9444	{"quantity": 0.9782, "batch": 0.9688, "expiry": 0.9885}	2026-10-21 08:48:52+07
185	57	10	Snack Lay's vị tự nhiên	23	12.00	L261008A	2027-04-29	1.0000	{"quantity": 0.9699, "batch": 0.9897, "expiry": 0.889}	2026-10-21 08:48:52+07
186	58	1	Khăn giấy rút Bless You	61	18.00	L260803A	\N	1.0000	null	2026-10-21 09:29:45+07
187	58	2	Bột giặt Surf hương nước hoa 3kg	51	12.00	L260925A	2029-09-27	1.0000	null	2026-10-21 09:29:45+07
188	58	3	Bột giặt Omo 3kg	49	10.00	L261012A	2029-10-02	1.0000	null	2026-10-21 09:29:45+07
189	58	4	Bột giặt Ariel 3kg	50	8.00	L260917A	2029-09-13	1.0000	null	2026-10-21 09:29:45+07
190	58	5	Nước lau sàn Sunlight 1L	54	8.00	L260912A	2029-09-09	1.0000	null	2026-10-21 09:29:45+07
191	58	6	Sữa tắm Lifebuoy 850g	58	8.00	L260921A	2029-09-23	1.0000	null	2026-10-21 09:29:45+07
192	59	1	Sua tuoi Vinamilk 100% co duong 1L	1	40.00	L261010A	2027-03-03	0.9999	{"quantity": 0.9375, "batch": 0.985, "expiry": 0.8867}	2026-10-22 08:00:32+07
193	60	1	Pho bo an lien Vifon	32	16.00	L261002A	2027-04-09	0.9999	{"quantity": 0.9503, "batch": 0.8781, "expiry": 0.9066}	2026-10-22 09:52:01+07
194	60	2	Mì Omachi sốt bò hầm	28	40.00	L261016A	2027-04-11	1.0000	{"quantity": 0.9272, "batch": 0.8676, "expiry": 0.9339}	2026-10-22 09:52:01+07
195	61	1	Nước suối Lavie 500ml	5	60.00	L261008A	2028-10-07	1.0000	{"quantity": 0.9875, "batch": 0.9203, "expiry": 0.9331}	2026-10-23 08:34:34+07
196	61	2	Nước khoáng Vĩnh Hảo 500ml	7	20.00	L261010A	2028-09-23	1.0000	{"quantity": 0.9441, "batch": 0.9545, "expiry": 0.9777}	2026-10-23 08:34:34+07
197	62	1	Giấy vệ sinh Pulppy 10 cuộn	60	25.00	L260929A	\N	1.0000	{"quantity": 0.9283, "batch": 0.8724, "expiry": 0.9388}	2026-10-23 10:06:02+07
198	63	1	Duong cat trang Bien Hoa 1kg	48	35.00	L260923A	2028-09-03	0.9999	{"quantity": 0.9394, "batch": 0.9183, "expiry": 0.973}	2026-10-24 07:41:17+07
199	63	2	Nước mắm Nam Ngư 500ml	41	20.00	L261001A	2028-09-10	1.0000	{"quantity": 0.9808, "batch": 0.9584, "expiry": 0.9309}	2026-10-24 07:41:17+07
200	63	3	Muối i-ốt Bạc Liêu 500g	47	8.00	L261013A	2029-09-17	1.0000	{"quantity": 0.9929, "batch": 0.9709, "expiry": 0.9752}	2026-10-24 07:41:17+07
201	64	1	Cháo ăn liền Gấu Đỏ	34	10.00	L260728A	2026-12-10	1.0000	null	2026-10-26 08:25:12+07
202	64	2	Mì 3 Miền gà	30	30.00	L261010A	2027-03-31	1.0000	null	2026-10-26 08:25:12+07
203	65	1	Nước tăng lực Sting dâu 330ml	11	45.00	L261010A	2027-10-07	1.0000	{"quantity": 0.9467, "batch": 0.9214, "expiry": 0.8977}	2026-10-27 08:47:49+07
204	65	2	Trà xanh không độ 455ml	12	25.00	L260922A	2027-09-25	1.0000	{"quantity": 0.967, "batch": 0.9817, "expiry": 0.9725}	2026-10-27 08:47:49+07
205	66	1	Dầu ăn Tường An Cooking 1L	40	20.00	L261015A	2028-04-10	1.0000	{"quantity": 0.9547, "batch": 0.9138, "expiry": 0.9277}	2026-10-27 09:00:54+07
206	66	2	Bột ngọt Ajinomoto 400g	46	14.00	L261012A	2029-09-27	1.0000	{"quantity": 0.9159, "batch": 0.9277, "expiry": 0.9757}	2026-10-27 09:00:54+07
207	66	3	Dầu ăn Simply 1L	38	20.00	L260927A	2028-03-22	1.0000	{"quantity": 0.9001, "batch": 0.905, "expiry": 0.8919}	2026-10-27 09:00:54+07
208	67	1	Sữa tắm Lifebuoy 850g	58	8.00	L261001A	2029-09-24	1.0000	null	2026-10-28 08:32:46+07
209	68	1	Kẹo Alpenliebe	20	14.00	L260928A	2028-03-26	1.0000	{"quantity": 0.9473, "batch": 0.9066, "expiry": 0.9132}	2026-10-28 09:38:00+07
210	68	2	KẸO COOL AIR BẠC HÀ	21	14.00	L261001A	2028-03-29	0.9999	{"quantity": 0.967, "batch": 0.8744, "expiry": 0.9018}	2026-10-28 09:38:00+07
211	68	3	Snack Oishi khoai tây	22	25.00	L261017A	2027-05-15	1.0000	{"quantity": 0.9912, "batch": 0.8627, "expiry": 0.8869}	2026-10-28 09:38:00+07
212	68	4	Kẹ0 Mentos bạc hà	19	12.00	L260927A	2028-03-28	0.9412	{"quantity": 0.9846, "batch": 0.9207, "expiry": 0.9029}	2026-10-28 09:38:00+07
213	68	5	Banh Solite hop	16	12.00	L261016A	2027-07-15	0.9999	{"quantity": 0.9299, "batch": 0.927, "expiry": 0.8978}	2026-10-28 09:38:00+07
214	69	1	Sữa đậu nành Fami	4	20.00	L260920A	2027-06-27	0.8500	{"quantity": 0.9872, "batch": 0.9218, "expiry": 0.9764}	2026-10-29 07:51:38+07
215	70	1	MIẾN DONG PHÚ HƯƠNG	37	6.00	L260318A	2026-12-13	0.9999	{"quantity": 0.9898, "batch": 0.8846, "expiry": 0.8829}	2026-10-29 07:53:35+07
216	70	2	Hủ tiếu Nam Vang	33	14.00	L261023A	2027-04-22	0.8421	{"quantity": 0.9278, "batch": 0.8914, "expiry": 0.9684}	2026-10-29 07:53:35+07
217	70	3	Mi Hao Hao sa te hanh	27	20.00	L261024A	2027-04-15	0.9999	{"quantity": 0.9414, "batch": 0.9851, "expiry": 0.883}	2026-10-29 07:53:35+07
218	70	4	Mì Hảo Hảo tôm chua cay	26	60.00	L261023A	2027-04-28	1.0000	{"quantity": 0.9498, "batch": 0.9283, "expiry": 0.8852}	2026-10-29 07:53:35+07
219	71	1	Pepsi lon 330ml	10	50.00	L260924A	2027-10-01	1.0000	null	2026-10-30 08:30:52+07
220	71	2	Coca-Cola chai 390ml	9	30.00	L261002A	2027-06-23	1.0000	null	2026-10-30 08:30:52+07
221	71	3	Cà phê hòa tan G7 3in1	13	14.00	L261001A	2028-03-22	1.0000	null	2026-10-30 08:30:52+07
222	72	1	Bột giặt Surf hương nước hoa 3kg	51	10.00	L261014A	2029-10-13	1.0000	{"quantity": 0.9346, "batch": 0.9584, "expiry": 0.9252}	2026-10-30 09:07:14+07
223	72	2	Nuoc xa Comfort 1.5L	52	10.00	L261023A	2029-10-23	0.9999	{"quantity": 0.9054, "batch": 0.9628, "expiry": 0.9531}	2026-10-30 09:07:14+07
224	72	3	Dau goi Clear men 630g	56	8.00	L261015A	2029-10-13	0.9999	{"quantity": 0.9894, "batch": 0.9432, "expiry": 0.889}	2026-10-30 09:07:14+07
225	73	1	Dầu ăn Neptune 1L	39	20.00	L261007A	2028-04-01	1.0000	{"quantity": 0.9765, "batch": 0.9591, "expiry": 0.972}	2026-10-31 09:47:11+07
226	73	2	Nước tương Maggi 300ml	43	10.00	L261002A	2028-03-23	1.0000	{"quantity": 0.9917, "batch": 0.9887, "expiry": 0.9154}	2026-10-31 09:47:11+07
227	74	1	Mì ly Modern lẩu thái	31	12.00	L260922A	2026-12-21	1.0000	{"quantity": 0.9568, "batch": 0.9741, "expiry": 0.8817}	2026-11-02 09:08:19+07
228	74	2	Miến dong Phú Hương	37	12.00	L261027A	2028-04-13	1.0000	{"quantity": 0.9393, "batch": 0.8717, "expiry": 0.9384}	2026-11-02 09:08:19+07
229	74	3	Gạo ST25 túi 5kg	35	30.00	L261005A	2027-10-12	1.0000	{"quantity": 0.9017, "batch": 0.9785, "expiry": 0.9462}	2026-11-02 09:08:19+07
230	74	4	GẠO THƠM JASMINE BAO 10KG	36	20.00	L261007A	2027-10-03	0.9999	{"quantity": 0.9259, "batch": 0.8805, "expiry": 0.9168}	2026-11-02 09:08:19+07
231	75	1	Sữa đặc Ông Thọ lon 380g	3	18.00	L261014A	2028-04-04	1.0000	{"quantity": 0.9838, "batch": 0.954, "expiry": 0.9079}	2026-11-02 09:12:30+07
232	76	1	NƯỚC SUỐI AQUAFINA 500ML	6	50.00	L261021A	2028-10-11	0.9999	{"quantity": 0.9403, "batch": 0.9168, "expiry": 0.9308}	2026-11-03 07:30:36+07
233	77	1	Dau an Tuong An Cooking 1L	40	14.00	L261014A	2028-04-13	0.9999	{"quantity": 0.9256, "batch": 0.8893, "expiry": 0.8801}	2026-11-03 10:10:44+07
234	77	2	Tương ớt Chinsu	44	10.00	L260926A	2028-03-26	0.8571	{"quantity": 0.9487, "batch": 0.9249, "expiry": 0.9016}	2026-11-03 10:10:44+07
235	78	1	Bánh AFC dinh dưỡng	17	9.00	L260802A	2026-12-30	1.0000	null	2026-11-04 08:10:33+07
236	78	2	Snack Lay's vị tự nhiên	23	22.00	L261007A	2027-04-30	1.0000	null	2026-11-04 08:10:33+07
237	78	3	Bánh Chocopie hộp 12 cái	25	18.00	L261025A	2027-07-12	1.0000	null	2026-11-04 08:10:33+07
238	78	4	Bánh Solite hộp	16	14.00	L261011A	2027-07-16	1.0000	null	2026-11-04 08:10:33+07
239	78	5	Bánh gạo One One	18	16.00	L261007A	2027-06-07	1.0000	null	2026-11-04 08:10:33+07
240	78	6	Bánh Oreo hộp 133g	14	10.00	L261016A	2027-08-21	1.0000	null	2026-11-04 08:10:33+07
241	79	1	Kem đánh răng P/S 230g	59	16.00	L261015A	2029-10-04	1.0000	{"quantity": 0.9936, "batch": 0.8798, "expiry": 0.9836}	2026-11-04 08:23:23+07
242	79	2	Bột giặt Omo	49	14.00	L260928A	2029-10-03	0.8571	{"quantity": 0.9462, "batch": 0.935, "expiry": 0.9318}	2026-11-04 08:23:23+07
243	79	3	Nuoc lau san Sunlight 1L	54	8.00	L261026A	2029-10-21	0.9999	{"quantity": 0.9498, "batch": 0.928, "expiry": 0.9588}	2026-11-04 08:23:23+07
244	79	4	Dau goi Sunsilk 650g	57	8.00	L260929A	2029-09-22	0.9999	{"quantity": 0.942, "batch": 0.9365, "expiry": 0.9604}	2026-11-04 08:23:23+07
245	80	1	Mi ly Modern lau thai	31	20.00	L260930A	2027-04-03	0.9999	{"quantity": 0.9742, "batch": 0.9804, "expiry": 0.952}	2026-11-05 09:46:05+07
246	80	2	Phở bò ăn liền Vifon	32	14.00	L261015A	2027-04-14	1.0000	{"quantity": 0.9819, "batch": 0.9141, "expiry": 0.8817}	2026-11-05 09:46:05+07
247	80	3	MÌ KOKOMI TÔM CHUA CAY	29	25.00	L260929A	2027-03-28	0.9999	{"quantity": 0.9776, "batch": 0.9299, "expiry": 0.9466}	2026-11-05 09:46:05+07
248	80	4	Hủ tiếu Nam Vang	33	10.00	L261028A	2027-05-03	0.8421	{"quantity": 0.9485, "batch": 0.9487, "expiry": 0.9685}	2026-11-05 09:46:05+07
249	80	5	Mì Omachi sốt bò hầm	28	30.00	L261013A	2027-04-21	1.0000	{"quantity": 0.939, "batch": 0.9632, "expiry": 0.9293}	2026-11-05 09:46:05+07
250	81	1	Nước suối Lavie 500ml	5	60.00	L261008B	2028-09-27	1.0000	{"quantity": 0.9341, "batch": 0.9387, "expiry": 0.8948}	2026-11-06 08:56:08+07
251	81	2	Nước tăng lực Sting dâu 330ml	11	40.00	L260928A	2027-09-29	1.0000	{"quantity": 0.984, "batch": 0.9734, "expiry": 0.9441}	2026-11-06 08:56:08+07
252	81	3	Coca-Cola chai 390ml	9	30.00	L261101A	2027-07-20	1.0000	{"quantity": 0.9513, "batch": 0.9896, "expiry": 0.9471}	2026-11-06 08:56:08+07
253	81	4	Coca-Cola lon 330ml	8	50.00	L261014A	2027-10-04	1.0000	{"quantity": 0.9094, "batch": 0.9223, "expiry": 0.9224}	2026-11-06 08:56:08+07
254	81	5	Cà phê hòa tan G7 3in1	13	12.00	L261001B	2028-03-26	1.0000	{"quantity": 0.9557, "batch": 0.897, "expiry": 0.9169}	2026-11-06 08:56:08+07
255	82	1	Bột giặt Ariel 3kg	50	10.00	L261019A	2029-10-10	1.0000	{"quantity": 0.9885, "batch": 0.9206, "expiry": 0.9155}	2026-11-06 09:04:30+07
256	82	2	Giấy vệ sinh Pulppy 10	60	20.00	L260913A	\N	0.8980	{"quantity": 0.9442, "batch": 0.874, "expiry": 0.884}	2026-11-06 09:04:30+07
257	83	1	Nước mắm Chinsu 500ml	42	20.00	L260929A	2028-09-17	1.0000	{"quantity": 0.9896, "batch": 0.9195, "expiry": 0.9672}	2026-11-07 07:31:46+07
258	83	2	Hat nem Knorr thit than xuong ong 900g	45	12.00	L260930A	2028-09-23	0.9999	{"quantity": 0.9154, "batch": 0.889, "expiry": 0.8862}	2026-11-07 07:31:46+07
259	84	1	Sữa tươi TH True rnilk ít đường 1L	2	35.00	L261104A	2027-04-26	0.9552	{"quantity": 0.9367, "batch": 0.9612, "expiry": 0.973}	2026-11-09 08:31:07+07
260	84	2	Sữa đậu nành Fami	4	20.00	L261024A	2027-07-14	0.8500	{"quantity": 0.9336, "batch": 0.9109, "expiry": 0.9082}	2026-11-09 08:31:07+07
261	85	1	Miến dong Phú Hương	37	8.00	L261024A	2028-04-19	1.0000	{"quantity": 0.9059, "batch": 0.9721, "expiry": 0.8928}	2026-11-09 09:21:39+07
262	86	1	Nước khoáng Vĩnh Hảo 500ml	7	15.00	L261010B	2028-09-20	1.0000	{"quantity": 0.9581, "batch": 0.9539, "expiry": 0.9141}	2026-11-10 08:20:07+07
263	86	2	Nước suối Aquofina 500ml	6	40.00	L261020A	2028-10-11	0.9583	{"quantity": 0.9757, "batch": 0.9266, "expiry": 0.8966}	2026-11-10 08:20:07+07
264	87	1	Dầu ăn Neptune 1L	39	20.00	L261016A	2028-04-03	1.0000	{"quantity": 0.9614, "batch": 0.9373, "expiry": 0.8886}	2026-11-10 09:52:35+07
265	87	2	Nước mắm Nam Ngư 500ml	41	20.00	L261023A	2028-10-18	1.0000	{"quantity": 0.9326, "batch": 0.9371, "expiry": 0.9309}	2026-11-10 09:52:35+07
266	88	1	Bánh AFC dinh dưỡng	17	14.00	L261030A	2027-08-18	1.0000	{"quantity": 0.9323, "batch": 0.9069, "expiry": 0.9012}	2026-11-11 09:09:03+07
267	88	2	Bánh Cosy quy bơ	15	20.00	L261005A	2027-08-06	1.0000	{"quantity": 0.9172, "batch": 0.9866, "expiry": 0.9809}	2026-11-11 09:09:03+07
268	88	3	Snack Oishi khoai tây	22	20.00	L261018A	2027-05-14	1.0000	{"quantity": 0.9934, "batch": 0.9154, "expiry": 0.8963}	2026-11-11 09:09:03+07
269	88	4	Snack Lay's vi tu nhien	23	14.00	L261028A	2027-05-19	0.9999	{"quantity": 0.9013, "batch": 0.8666, "expiry": 0.9826}	2026-11-11 09:09:03+07
270	88	5	Kẹo Alpenliebe	20	10.00	L261005A	2028-04-05	1.0000	{"quantity": 0.9594, "batch": 0.9662, "expiry": 0.9001}	2026-11-11 09:09:03+07
271	89	1	Khăn giấy rút Bless You	61	10.00	L260826A	\N	1.0000	{"quantity": 0.9044, "batch": 0.9025, "expiry": 0.9366}	2026-11-11 10:07:38+07
272	89	2	Sua tam Lifebuoy 850g	58	8.00	L261007A	2029-10-05	0.9999	{"quantity": 0.9038, "batch": 0.9699, "expiry": 0.902}	2026-11-11 10:07:38+07
273	90	1	Sua tuoi Vinamilk 100% co duong 1L	1	30.00	L261014A	2027-03-13	0.9999	{"quantity": 0.9279, "batch": 0.8902, "expiry": 0.9627}	2026-11-12 08:18:44+07
274	91	1	MÌ HẢO HẢO SA TẾ HÀNH	27	30.00	L261025A	2027-04-28	0.9999	{"quantity": 0.9246, "batch": 0.9038, "expiry": 0.9702}	2026-11-12 10:02:26+07
275	91	2	Gạo ST25 túi	35	35.00	L261027A	2027-10-17	0.8571	{"quantity": 0.9075, "batch": 0.8639, "expiry": 0.9329}	2026-11-12 10:02:26+07
276	91	3	Mì 3 Miền gà	30	20.00	L261030A	2027-05-07	1.0000	{"quantity": 0.968, "batch": 0.9182, "expiry": 0.9727}	2026-11-12 10:02:26+07
277	91	4	Mi Hao Hao tom chua cay	26	70.00	L261030A	2027-05-01	0.9999	{"quantity": 0.9726, "batch": 0.8688, "expiry": 0.8803}	2026-11-12 10:02:26+07
278	91	5	Hủ tiếu Nam Vang	33	10.00	L261020A	2027-04-20	0.8421	{"quantity": 0.9798, "batch": 0.9355, "expiry": 0.8863}	2026-11-12 10:02:26+07
279	92	1	Bột giặt Omo 3kg	49	10.00	L261010A	2029-10-04	1.0000	null	2026-11-13 07:50:11+07
280	92	2	Bột giặt Ariel 3kg	50	8.00	L261103A	2029-11-08	1.0000	null	2026-11-13 07:50:11+07
281	92	3	Bột giặt Surf hương nước hoa 3kg	51	8.00	L261020A	2029-10-25	1.0000	null	2026-11-13 07:50:11+07
282	92	4	Giấy vệ sinh Pulppy 10 cuộn	60	20.00	L261011A	\N	1.0000	null	2026-11-13 07:50:11+07
283	93	1	Tra xanh khong do 455ml	12	30.00	L261022A	2027-10-29	0.9999	{"quantity": 0.9669, "batch": 0.9084, "expiry": 0.9184}	2026-11-13 08:44:46+07
284	93	2	Nước khoáng Vĩnh Hảo 500ml	7	15.00	L261016A	2028-10-07	1.0000	{"quantity": 0.906, "batch": 0.9394, "expiry": 0.9107}	2026-11-13 08:44:46+07
285	94	1	Đường cát trắng Biên Hòa 1kg	48	30.00	L261005A	2028-10-01	1.0000	{"quantity": 0.9659, "batch": 0.8675, "expiry": 0.97}	2026-11-14 08:21:23+07
286	94	2	Nuoc tuong Maggi 300ml	43	12.00	L261031A	2028-04-29	0.9999	{"quantity": 0.9049, "batch": 0.8656, "expiry": 0.9048}	2026-11-14 08:21:23+07
287	94	3	Dau an Tuong An Cooking 1L	40	16.00	L261018A	2028-04-17	0.9999	{"quantity": 0.9631, "batch": 0.9894, "expiry": 0.9736}	2026-11-14 08:21:23+07
288	94	4	DẦU ĂN SIMPLY 1L	38	15.00	L261103A	2028-04-29	0.9999	{"quantity": 0.9184, "batch": 0.8762, "expiry": 0.8841}	2026-11-14 08:21:23+07
289	95	1	Phở bò ăn liền Vifon	32	18.00	L261017A	2027-04-15	1.0000	{"quantity": 0.9289, "batch": 0.9531, "expiry": 0.9269}	2026-11-16 07:44:34+07
290	95	2	Gao thom Jasmine bao 10kg	36	20.00	L261028A	2027-10-29	0.9999	{"quantity": 0.9177, "batch": 0.8625, "expiry": 0.9626}	2026-11-16 07:44:34+07
291	95	3	Mì Kokomi tôm chua cay	29	25.00	L261031A	2027-05-05	1.0000	{"quantity": 0.9674, "batch": 0.9748, "expiry": 0.9685}	2026-11-16 07:44:34+07
292	95	4	Mi ly Modern lau thai	31	14.00	L261019A	2027-04-12	0.9999	{"quantity": 0.9662, "batch": 0.9077, "expiry": 0.9791}	2026-11-16 07:44:34+07
293	96	1	Sữa đặc Ông Thọ lon 380g	3	14.00	L261015A	2028-04-05	1.0000	{"quantity": 0.9859, "batch": 0.9801, "expiry": 0.9037}	2026-11-16 09:28:31+07
294	97	1	Cà phê hòa tan G7 3in1	13	22.00	L261018A	2028-04-07	1.0000	null	2026-11-17 08:12:20+07
295	97	2	Coca-Cola lon 330ml	8	60.00	L261109A	2027-10-30	1.0000	null	2026-11-17 08:12:20+07
296	97	3	Nước tăng lực Sting dâu 330ml	11	35.00	L261022A	2027-10-14	1.0000	null	2026-11-17 08:12:20+07
297	98	1	Muối i-ốt Bạc Liêu 500g	47	12.00	L261105A	2029-10-21	1.0000	{"quantity": 0.9164, "batch": 0.951, "expiry": 0.9711}	2026-11-17 10:09:39+07
298	98	2	Hat nem Knorr thit than xuong ong 900g	45	16.00	L261010B	2028-10-09	0.9999	{"quantity": 0.9857, "batch": 0.893, "expiry": 0.952}	2026-11-17 10:09:39+07
299	98	3	Nuoc mam Chinsu 500ml	42	15.00	L261020A	2028-09-30	0.9999	{"quantity": 0.9171, "batch": 0.9054, "expiry": 0.8943}	2026-11-17 10:09:39+07
300	99	1	Bánh Oreo hộp	14	18.00	L261023A	2027-08-14	0.8387	{"quantity": 0.9915, "batch": 0.8766, "expiry": 0.9513}	2026-11-18 07:54:15+07
301	99	2	Banh Chocopie hop 12 cai	25	22.00	L261010A	2027-07-03	0.9999	{"quantity": 0.9334, "batch": 0.9719, "expiry": 0.9836}	2026-11-18 07:54:15+07
302	99	3	Bánh AFC dinh dưỡng	17	12.00	L261017A	2027-08-05	1.0000	{"quantity": 0.9405, "batch": 0.9608, "expiry": 0.9529}	2026-11-18 07:54:15+07
303	99	4	Keo Mentos bac ha	19	12.00	L261110A	2028-05-06	0.9999	{"quantity": 0.9781, "batch": 0.8627, "expiry": 0.9014}	2026-11-18 07:54:15+07
304	99	5	Kẹo olpenliebe	20	10.00	L261012A	2028-04-08	0.9286	{"quantity": 0.9036, "batch": 0.9664, "expiry": 0.9574}	2026-11-18 07:54:15+07
305	99	6	Sô-cô-la KitKat 4 finger	24	10.00	L261113A	2027-11-16	1.0000	{"quantity": 0.9846, "batch": 0.8921, "expiry": 0.9541}	2026-11-18 07:54:15+07
306	100	1	Nước tẩy bồn cầu Vim 880ml	55	12.00	L261021A	2029-10-22	1.0000	null	2026-11-18 08:08:58+07
307	100	2	Nước rửa chén Sunlight 750g	53	14.00	L261017A	2029-10-22	1.0000	null	2026-11-18 08:08:58+07
308	100	3	Nước lau sàn Sunlight 1L	54	10.00	L261104A	2029-11-08	1.0000	null	2026-11-18 08:08:58+07
309	100	4	Kem đánh răng P/S 230g	59	10.00	L261015B	2029-10-04	1.0000	null	2026-11-18 08:08:58+07
310	101	1	Sữa tươi Vinamilk 100% có đường 1L	1	35.00	L261026A	2027-03-23	1.0000	null	2026-11-19 07:38:49+07
311	102	1	Mi Omachi sot bo ham	28	40.00	L261013B	2027-04-03	0.9999	{"quantity": 0.986, "batch": 0.9874, "expiry": 0.8842}	2026-11-19 09:06:46+07
312	102	2	MÌ HẢO HẢO TÔM CHUA CAY	26	60.00	L261105A	2027-04-24	0.9999	{"quantity": 0.9333, "batch": 0.9671, "expiry": 0.8837}	2026-11-19 09:06:46+07
313	102	3	Miến dong Phú Hương	37	8.00	L261027B	2028-04-12	1.0000	{"quantity": 0.9375, "batch": 0.9638, "expiry": 0.8877}	2026-11-19 09:06:46+07
314	103	1	Khăn giấy rút Bless You	61	10.00	L260909A	\N	1.0000	{"quantity": 0.9656, "batch": 0.9173, "expiry": 0.9463}	2026-11-20 09:07:05+07
315	104	1	Pepsi lon 330ml	10	50.00	L261115A	2027-11-25	1.0000	{"quantity": 0.933, "batch": 0.8917, "expiry": 0.8937}	2026-11-20 09:47:37+07
316	104	2	Nước suối Aquafina 500ml	6	40.00	L261024A	2028-10-04	1.0000	{"quantity": 0.9316, "batch": 0.9159, "expiry": 0.908}	2026-11-20 09:47:37+07
317	104	3	Nuoc suoi Lavie 500ml	5	50.00	L261101A	2028-10-23	0.9999	{"quantity": 0.9548, "batch": 0.897, "expiry": 0.9191}	2026-11-20 09:47:37+07
318	105	1	NƯỚC MẮM NAM NGƯ 500ML	41	30.00	L261024A	2028-10-13	0.9999	{"quantity": 0.9707, "batch": 0.8998, "expiry": 0.8869}	2026-11-21 09:24:55+07
319	105	2	Bột ngọt Ajinomoto 400g	46	14.00	L261114A	2029-11-03	1.0000	{"quantity": 0.9199, "batch": 0.8672, "expiry": 0.9864}	2026-11-21 09:24:55+07
320	106	1	Sữa tươi TH True Milk ít đường 1L	2	35.00	L261111A	2027-05-07	1.0000	{"quantity": 0.9175, "batch": 0.9152, "expiry": 0.9471}	2026-11-23 08:55:01+07
321	107	1	Hủ tiếu Nam Vang Vifon	33	14.00	L261015A	2027-04-11	1.0000	{"quantity": 0.9222, "batch": 0.866, "expiry": 0.9892}	2026-11-23 09:41:19+07
322	107	2	Mì ly Modern lẩu thái	31	14.00	L261115A	2027-05-10	1.0000	{"quantity": 0.9099, "batch": 0.8837, "expiry": 0.8917}	2026-11-23 09:41:19+07
323	107	3	Mì Hảo Hảo sa tế hành	27	15.00	L261109A	2027-05-10	1.0000	{"quantity": 0.9181, "batch": 0.8857, "expiry": 0.9663}	2026-11-23 09:41:19+07
324	107	4	Gạo ST25 túi	35	25.00	L261014A	2027-10-10	0.8571	{"quantity": 0.9275, "batch": 0.8942, "expiry": 0.9842}	2026-11-23 09:41:19+07
325	107	5	Cháo ăn liền Gấu Đỏ	34	8.00	L261104A	2027-07-28	1.0000	{"quantity": 0.9174, "batch": 0.8789, "expiry": 0.9426}	2026-11-23 09:41:19+07
326	108	1	Tương ớt Chinsu	44	12.00	L261119A	2028-05-11	0.8571	{"quantity": 0.988, "batch": 0.9581, "expiry": 0.9512}	2026-11-24 08:10:25+07
327	108	2	Duong cat trang Bien Hoa 1kg	48	20.00	L261016A	2028-09-28	0.9999	{"quantity": 0.9522, "batch": 0.9833, "expiry": 0.9864}	2026-11-24 08:10:25+07
328	109	1	Coca-C0la chai 390ml	9	30.00	L261017A	2027-07-17	0.9500	{"quantity": 0.9633, "batch": 0.9347, "expiry": 0.8819}	2026-11-24 08:10:50+07
329	109	2	Nước tăng lực Sting dâu 330ml	11	30.00	L261115A	2027-11-06	1.0000	{"quantity": 0.9465, "batch": 0.9272, "expiry": 0.8919}	2026-11-24 08:10:50+07
330	109	3	Coca-Cola lon 330ml	8	50.00	L261104A	2027-11-06	1.0000	{"quantity": 0.9805, "batch": 0.9671, "expiry": 0.8831}	2026-11-24 08:10:50+07
331	110	1	Snack Lay's vị tự nhiên	23	22.00	L261109A	2027-06-08	1.0000	{"quantity": 0.9138, "batch": 0.9182, "expiry": 0.9274}	2026-11-25 07:41:01+07
332	110	2	Snack Oishi khoai tây	22	25.00	L261025A	2027-05-15	1.0000	{"quantity": 0.9949, "batch": 0.952, "expiry": 0.9466}	2026-11-25 07:41:01+07
333	110	3	Kẹo Alpenliebe	20	12.00	L261022A	2028-04-19	1.0000	{"quantity": 0.9362, "batch": 0.9683, "expiry": 0.9422}	2026-11-25 07:41:01+07
334	110	4	Bánh So1ite hộp	16	14.00	L261027A	2027-07-29	0.9333	{"quantity": 0.9472, "batch": 0.9345, "expiry": 0.9168}	2026-11-25 07:41:01+07
335	110	5	Banh gao One One	18	18.00	L261110A	2027-07-11	0.9999	{"quantity": 0.9884, "batch": 0.9585, "expiry": 0.9428}	2026-11-25 07:41:01+07
336	110	6	KẸO MENTOS BẠC HÀ	19	10.00	L261020A	2028-04-02	0.9999	{"quantity": 0.9463, "batch": 0.9604, "expiry": 0.8957}	2026-11-25 07:41:01+07
337	110	7	Bánh Cosy quy bơ	15	12.00	L261113A	2027-09-19	1.0000	{"quantity": 0.9118, "batch": 0.8839, "expiry": 0.9196}	2026-11-25 07:41:01+07
338	111	1	Bột giặt Ariel 3kg	50	14.00	L261031A	2029-10-20	1.0000	{"quantity": 0.9019, "batch": 0.8867, "expiry": 0.966}	2026-11-25 09:57:23+07
339	111	2	Nước xả Comfort 1.5L	52	10.00	L261102A	2029-10-29	1.0000	{"quantity": 0.9695, "batch": 0.8927, "expiry": 0.8882}	2026-11-25 09:57:23+07
340	111	3	Nước lau sàn Suhlight 1L	54	10.00	L261024A	2029-10-30	0.9583	{"quantity": 0.9806, "batch": 0.8785, "expiry": 0.9725}	2026-11-25 09:57:23+07
341	112	1	Gạo thơm Jasmine bao 10kg	36	25.00	L261113A	2027-11-23	1.0000	null	2026-11-26 08:55:21+07
342	112	2	Mì Hảo Hảo tôm chua cay	26	70.00	L261107A	2027-05-02	1.0000	null	2026-11-26 08:55:21+07
343	112	3	Mì 3 Miền gà	30	20.00	L261101A	2027-04-21	1.0000	null	2026-11-26 08:55:21+07
344	112	4	Mì Hảo Hảo sa tế hành	27	20.00	L261121A	2027-05-22	1.0000	null	2026-11-26 08:55:21+07
345	113	1	Sữa đậu nành Fami 200ml	4	30.00	L261020A	2027-07-26	1.0000	null	2026-11-26 09:55:36+07
346	114	1	NƯỚC SUỐI LAVIE 500ML	5	70.00	L261022A	2028-10-19	0.9999	{"quantity": 0.9897, "batch": 0.9448, "expiry": 0.9817}	2026-11-27 07:31:30+07
347	114	2	Tra xanh khong do 455ml	12	25.00	L261112A	2027-11-14	0.9999	{"quantity": 0.9096, "batch": 0.8823, "expiry": 0.893}	2026-11-27 07:31:30+07
348	114	3	Cà phê hòa tan G7 3in1	13	14.00	L261119A	2028-05-07	1.0000	{"quantity": 0.9576, "batch": 0.8761, "expiry": 0.9701}	2026-11-27 07:31:30+07
349	115	1	Bột giặt Omo 3kg	49	10.00	L261031A	2029-10-28	1.0000	null	2026-11-27 07:33:25+07
350	115	2	Sữa tắm Lifebuoy 850g	58	8.00	L261029A	2029-10-27	1.0000	null	2026-11-27 07:33:25+07
351	116	1	DẦU ĂN TƯỜNG AN COOKING 1L	40	22.00	L261102A	2028-04-20	0.9999	{"quantity": 0.954, "batch": 0.9562, "expiry": 0.9642}	2026-11-28 09:30:08+07
352	116	2	Hạt nêm Knorr thịt thăn xương ống 900g	45	18.00	L261123A	2028-11-21	1.0000	{"quantity": 0.9065, "batch": 0.9119, "expiry": 0.9278}	2026-11-28 09:30:08+07
353	116	3	Dầu ăn Simply 1L	38	15.00	L261025A	2028-04-08	1.0000	{"quantity": 0.9426, "batch": 0.8903, "expiry": 0.9512}	2026-11-28 09:30:08+07
354	116	4	DẦU ĂN NEPTUNE 1L	39	15.00	L261103A	2028-04-28	0.9999	{"quantity": 0.9461, "batch": 0.8894, "expiry": 0.9733}	2026-11-28 09:30:08+07
355	116	5	Nước mắm Nam Ngư	41	20.00	L261030A	2028-10-14	0.8421	{"quantity": 0.9338, "batch": 0.8737, "expiry": 0.9336}	2026-11-28 09:30:08+07
356	116	6	Nước tương Maggi	43	8.00	L261120A	2028-05-03	0.8421	{"quantity": 0.9044, "batch": 0.9288, "expiry": 0.9736}	2026-11-28 09:30:08+07
357	117	1	Sữa tươi TH True Milk ít đường 11	2	35.00	L261025A	2027-04-15	0.9697	{"quantity": 0.9212, "batch": 0.983, "expiry": 0.8974}	2026-11-30 07:50:25+07
358	117	2	Sữa tươi Vinamilk 100% có đường 1L	1	40.00	L261111A	2027-04-18	1.0000	{"quantity": 0.9765, "batch": 0.9095, "expiry": 0.8994}	2026-11-30 07:50:25+07
359	117	3	Sữa đậu nành Fami 200ml	4	20.00	L261031A	2027-07-25	1.0000	{"quantity": 0.9035, "batch": 0.9402, "expiry": 0.8924}	2026-11-30 07:50:25+07
360	118	1	MÌ KOKOMI TÔM CHUA CAY	29	30.00	L261123A	2027-05-12	0.9999	{"quantity": 0.9423, "batch": 0.8836, "expiry": 0.9628}	2026-11-30 09:50:03+07
361	118	2	HỦ TIẾU NAM VANG VIFON	33	12.00	L261031A	2027-05-04	0.9999	{"quantity": 0.9139, "batch": 0.9863, "expiry": 0.9542}	2026-11-30 09:50:03+07
362	118	3	Mi Omachi sot bo ham	28	35.00	L261114A	2027-05-14	0.9999	{"quantity": 0.9453, "batch": 0.8634, "expiry": 0.9057}	2026-11-30 09:50:03+07
363	118	4	Mi 3 Mien ga	30	15.00	L261113A	2027-05-17	0.9999	{"quantity": 0.9063, "batch": 0.8615, "expiry": 0.9758}	2026-11-30 09:50:03+07
364	119	1	Coca-Cola lon 330ml	8	90.00	L261111A	2027-11-13	1.0000	{"quantity": 0.9946, "batch": 0.979, "expiry": 0.9584}	2026-12-01 07:32:01+07
365	119	2	Pepsi lon 330ml	10	60.00	L261026A	2027-10-24	1.0000	{"quantity": 0.9224, "batch": 0.9824, "expiry": 0.9716}	2026-12-01 07:32:01+07
366	119	3	Nước suối Aquafina	6	50.00	L261027A	2028-10-13	0.8571	{"quantity": 0.9678, "batch": 0.953, "expiry": 0.9768}	2026-12-01 07:32:01+07
367	119	4	Nước khoáng Vĩnh Hảo	7	20.00	L261116A	2028-11-15	0.8696	{"quantity": 0.9667, "batch": 0.9236, "expiry": 0.8956}	2026-12-01 07:32:01+07
368	120	1	Nước mắm Chinsu 500ml	42	20.00	L261126A	2028-11-21	1.0000	{"quantity": 0.9108, "batch": 0.8721, "expiry": 0.9552}	2026-12-01 07:43:13+07
369	120	2	Đường cát trắng Biên Hòa 1kg	48	25.00	L261114A	2028-11-08	1.0000	{"quantity": 0.947, "batch": 0.9895, "expiry": 0.9071}	2026-12-01 07:43:13+07
370	120	3	Nuoc tuong Maggi 300ml	43	8.00	L261104A	2028-05-07	0.9999	{"quantity": 0.9279, "batch": 0.8975, "expiry": 0.9356}	2026-12-01 07:43:13+07
371	121	1	Banh keo dua	\N	15.00	\N	\N	0.6112	{"quantity": 0.71, "batch": 0.2, "expiry": 0.18}	2026-12-01 08:12:01+07
372	121	2	Nuoc mam Nam N9u	\N	8.00	\N	\N	0.4383	{"quantity": 0.71, "batch": 0.2, "expiry": 0.18}	2026-12-01 08:12:01+07
373	122	1	Kẹo Mentos bạc hà	19	14.00	L261029A	2028-04-14	1.0000	{"quantity": 0.9457, "batch": 0.9539, "expiry": 0.9552}	2026-12-02 07:45:35+07
374	122	2	Kẹo Cool Air bạc hà	21	14.00	L261029A	2028-04-30	1.0000	{"quantity": 0.9574, "batch": 0.9166, "expiry": 0.9551}	2026-12-02 07:45:35+07
375	122	3	Bánh Cosy quy bơ	15	18.00	L261117A	2027-09-15	1.0000	{"quantity": 0.9404, "batch": 0.9236, "expiry": 0.9434}	2026-12-02 07:45:35+07
376	122	4	Bánh Chocopic hộp 12 cái	25	18.00	L261112A	2027-08-12	0.9583	{"quantity": 0.9147, "batch": 0.9363, "expiry": 0.9653}	2026-12-02 07:45:35+07
377	122	5	Kẹo Alpcnliebe	20	12.00	L261106A	2028-04-25	0.9286	{"quantity": 0.9788, "batch": 0.9582, "expiry": 0.9779}	2026-12-02 07:45:35+07
378	122	6	Bánh oFC dinh dưỡng	17	12.00	L261025A	2027-08-13	0.9474	{"quantity": 0.9477, "batch": 0.9546, "expiry": 0.9867}	2026-12-02 07:45:35+07
379	122	7	Bánh Oreo hộp 133g	14	14.00	L261126A	2027-09-27	1.0000	{"quantity": 0.9263, "batch": 0.9245, "expiry": 0.8868}	2026-12-02 07:45:35+07
380	123	1	Kem đánh răng P/S 230g	59	16.00	L261123A	2029-11-19	1.0000	{"quantity": 0.9383, "batch": 0.9861, "expiry": 0.971}	2026-12-02 09:31:36+07
381	123	2	Giấy vệ sinh Pulppy 10 cuộn	60	30.00	L261115A	\N	1.0000	{"quantity": 0.9198, "batch": 0.9234, "expiry": 0.9346}	2026-12-02 09:31:36+07
382	123	3	Nước rửa chén Sunlight 750g	53	16.00	L261023A	2029-10-17	1.0000	{"quantity": 0.9524, "batch": 0.9005, "expiry": 0.9647}	2026-12-02 09:31:36+07
383	123	4	Nước tẩy bồn cầu Vlm 880ml	55	10.00	L261028A	2029-11-06	0.9615	{"quantity": 0.937, "batch": 0.8856, "expiry": 0.9022}	2026-12-02 09:31:36+07
384	123	5	Dầu gội Sunsilk 650g	57	10.00	L261125A	2029-11-17	1.0000	{"quantity": 0.9868, "batch": 0.8789, "expiry": 0.9687}	2026-12-02 09:31:36+07
385	123	6	Khăn giấy rút Bless You	61	10.00	L260903A	\N	1.0000	{"quantity": 0.9564, "batch": 0.9258, "expiry": 0.9161}	2026-12-02 09:31:36+07
386	123	7	Bột giặt Surf hương nước h0a 3kg	51	8.00	L261118A	2029-11-09	0.9688	{"quantity": 0.9587, "batch": 0.9663, "expiry": 0.9807}	2026-12-02 09:31:36+07
387	123	8	Sữa tắm Lifebuoy	58	8.00	L261113A	2029-11-15	0.8649	{"quantity": 0.9581, "batch": 0.9878, "expiry": 0.9661}	2026-12-02 09:31:36+07
388	123	9	DẦU GỘI CLEAR MEN 630G	56	8.00	L261109A	2029-11-18	0.9999	{"quantity": 0.9415, "batch": 0.9391, "expiry": 0.9802}	2026-12-02 09:31:36+07
389	124	1	Cháo ăn liền Gấu Đỏ	34	10.00	L261123A	2027-08-13	1.0000	{"quantity": 0.9084, "batch": 0.8665, "expiry": 0.9439}	2026-12-03 07:46:52+07
390	124	2	Gao thom Jasmine bao 10kg	36	20.00	L261114A	2027-11-14	0.9999	{"quantity": 0.9667, "batch": 0.9193, "expiry": 0.9693}	2026-12-03 07:46:52+07
391	124	3	Mì Hảo Hảo sa tế hành	27	15.00	L261026A	2027-04-30	1.0000	{"quantity": 0.9812, "batch": 0.9709, "expiry": 0.9333}	2026-12-03 07:46:52+07
392	125	1	Sữa đặc Ông Thọ lon	3	14.00	L261120A	2028-05-09	0.8837	{"quantity": 0.9391, "batch": 0.9692, "expiry": 0.9331}	2026-12-03 09:58:06+07
393	126	1	Trà xanh không độ 455ml	12	35.00	L261129A	2027-12-09	1.0000	{"quantity": 0.9329, "batch": 0.8748, "expiry": 0.9429}	2026-12-04 17:49:37.622284+07
394	126	2	Coca-Cola chai 390ml	9	35.00	L261111A	2027-08-07	1.0000	{"quantity": 0.9019, "batch": 0.8662, "expiry": 0.9034}	2026-12-04 17:49:37.622284+07
395	126	3	NƯỚC TĂNG LỰC STING DÂU 330ML	11	35.00	L261101A	2027-11-04	0.9999	{"quantity": 0.948, "batch": 0.8921, "expiry": 0.9566}	2026-12-04 17:49:37.622284+07
396	126	4	NƯỚC SUỐI LAVIE 500ML	5	50.00	L261129A	2028-11-27	0.9999	{"quantity": 0.9653, "batch": 0.965, "expiry": 0.9275}	2026-12-04 17:49:37.622284+07
397	127	1	BỘT GIẶT ARIEL 3KG	50	8.00	L261120A	2029-11-21	0.9999	{"quantity": 0.9302, "batch": 0.945, "expiry": 0.9807}	2026-12-04 18:49:37.622284+07
398	127	2	Nước xả C0mfort 1.5L	52	8.00	L261120A	2029-11-16	0.9500	{"quantity": 0.961, "batch": 0.9761, "expiry": 0.8962}	2026-12-04 18:49:37.622284+07
399	127	3	Nước lau sàn Sunlight	54	8.00	L261125A	2029-11-18	0.9333	{"quantity": 0.9208, "batch": 0.971, "expiry": 0.937}	2026-12-04 18:49:37.622284+07
400	127	4	Sữa tươi Vinamilk Green Farm 1L	\N	6.00	L261122A	2027-04-13	0.5800	{"quantity": 0.93, "batch": 0.88, "expiry": 0.9}	2026-12-04 18:49:37.622284+07
\.


--
-- Data for Name: reconciliations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.reconciliations (id, receipt_id, receipt_line_item_id, product_id, session_id, receipt_total, camera_total, confirmed_quantity, difference, threshold_used, status, resolved_by, resolved_note, resolved_at, created_at) FROM stdin;
1	1	1	56	1	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-11 08:48:47+07
2	\N	\N	23	2	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-11 09:04:11+07
3	\N	\N	44	3	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-11 09:10:11+07
4	\N	\N	9	4	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-11 09:47:05+07
5	2	2	44	5	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-12 08:52:29+07
6	\N	\N	48	6	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-12 08:59:49+07
7	\N	\N	60	7	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-12 16:02:49+07
8	\N	\N	50	8	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 08:54:35+07
9	3	3	31	9	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 09:16:52+07
10	\N	\N	9	10	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 09:29:21+07
11	\N	\N	2	11	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 09:38:32+07
12	\N	\N	10	12	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 10:02:05+07
13	\N	\N	7	13	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 10:09:54+07
14	\N	\N	36	14	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 10:17:54+07
15	\N	\N	2	15	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 10:51:42+07
16	\N	\N	26	16	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 10:58:42+07
17	\N	\N	8	17	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 14:18:48+07
18	\N	\N	48	18	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-14 14:40:13+07
19	4	4	9	19	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-15 08:50:24+07
20	5	5	43	20	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-15 08:50:52+07
21	5	6	48	21	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-15 09:00:47+07
22	\N	\N	26	22	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-15 11:08:08+07
23	6	7	23	23	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 09:11:28+07
24	6	8	21	24	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 09:18:04+07
25	7	9	50	25	12.00	11	\N	-1.00	0.0000	flagged	\N	\N	\N	2026-09-16 09:41:28+07
26	7	10	52	26	10.00	9	\N	-1.00	0.0000	flagged	\N	\N	\N	2026-09-16 09:49:57+07
27	7	9	50	27	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 09:53:28+07
28	7	11	59	28	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 09:54:42+07
29	7	10	52	29	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 10:01:57+07
30	7	12	54	30	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 10:02:25+07
31	7	13	57	31	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 10:09:45+07
32	7	14	58	32	8.00	7	\N	-1.00	0.0000	flagged	\N	\N	\N	2026-09-16 10:16:20+07
33	7	14	58	33	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 10:22:20+07
34	\N	\N	8	34	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 10:55:27+07
35	\N	\N	4	35	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 16:20:35+07
36	\N	\N	1	36	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 16:29:35+07
37	\N	\N	26	37	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-16 16:32:35+07
38	8	15	2	38	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-17 08:58:00+07
39	\N	\N	10	39	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-17 09:11:17+07
40	9	16	36	40	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-17 09:15:49+07
41	9	17	29	41	20.00	18	\N	-2.00	0.0000	flagged	\N	\N	\N	2026-09-17 09:20:28+07
42	9	17	29	42	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-17 09:32:28+07
43	\N	\N	6	43	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-17 09:33:46+07
44	\N	\N	23	44	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-17 09:42:33+07
45	\N	\N	7	45	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-17 09:50:33+07
46	\N	\N	29	46	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-17 10:40:17+07
47	\N	\N	2	47	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-17 11:26:51+07
48	\N	\N	5	48	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-17 11:30:51+07
49	10	18	7	49	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-18 08:40:09+07
50	10	19	6	50	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-18 08:47:05+07
51	10	20	10	51	40.00	40	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-18 08:51:43+07
52	10	21	8	52	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-18 09:01:06+07
53	10	22	13	53	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-18 09:07:39+07
54	\N	\N	25	54	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-18 09:23:25+07
55	\N	\N	5	55	13.00	13	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-18 09:25:11+07
56	\N	\N	28	56	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-18 10:00:06+07
57	\N	\N	26	57	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-18 10:02:06+07
58	11	23	42	58	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-19 08:38:09+07
59	11	24	45	59	14.00	16	\N	2.00	0.0000	flagged	\N	\N	\N	2026-09-19 08:43:43+07
60	11	25	38	60	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-19 08:51:33+07
61	11	24	45	61	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-19 08:53:43+07
62	11	26	47	62	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-19 08:56:29+07
63	\N	\N	23	63	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-19 09:37:26+07
64	\N	\N	10	64	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-19 15:33:34+07
65	12	27	34	65	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-21 09:12:27+07
66	12	28	35	66	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-21 09:17:11+07
67	12	29	28	67	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-21 09:24:42+07
68	\N	\N	26	68	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-21 09:29:07+07
70	\N	\N	9	70	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-21 10:02:08+07
69	13	30	4	69	20.00	22	\N	2.00	0.0000	resolved_override	Trần Thị Mai	Nhà cung cấp giao thiếu so với phiếu, đã xác nhận qua điện thoại	2026-09-21 10:18:36+07	2026-09-21 09:48:36+07
71	\N	\N	26	71	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-21 11:03:50+07
72	\N	\N	2	72	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-21 11:08:50+07
73	14	31	5	73	70.00	70	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 09:09:06+07
74	15	32	39	74	15.00	16	\N	1.00	0.0000	flagged	\N	\N	\N	2026-09-22 09:16:06+07
75	15	33	40	75	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 09:23:38+07
76	15	32	39	76	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 09:27:06+07
77	\N	\N	48	77	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 09:56:57+07
78	\N	\N	30	78	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 10:10:12+07
79	\N	\N	6	79	13.00	13	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 14:04:47+07
80	\N	\N	50	80	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 14:38:11+07
81	\N	\N	10	81	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 14:56:44+07
82	\N	\N	5	82	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 15:12:43+07
83	\N	\N	27	83	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 16:06:18+07
84	\N	\N	26	84	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 16:08:18+07
85	\N	\N	9	85	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 16:18:08+07
86	\N	\N	41	86	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-22 16:27:08+07
87	16	34	20	87	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 08:04:55+07
88	16	35	25	88	22.00	22	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 08:14:05+07
89	16	36	18	89	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 08:23:16+07
90	16	37	23	90	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 08:28:34+07
91	16	38	15	91	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 08:37:17+07
92	16	39	24	92	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 08:45:42+07
93	17	40	49	93	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 08:50:27+07
94	17	41	52	94	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 08:54:14+07
95	17	42	60	95	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 08:58:19+07
98	17	45	54	98	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 09:18:53+07
97	17	44	51	97	8.00	6	\N	-2.00	0.0000	resolved_override	Nguyễn Văn Hùng	Thùng móp rách, đã loại ra khỏi lô nhập — lập biên bản với nhà cung cấp	2026-09-23 09:55:36+07	2026-09-23 09:11:36+07
96	17	43	53	96	14.00	13	\N	-1.00	0.0000	resolved_override	Lê Quốc Bảo	Nhà cung cấp giao thiếu so với phiếu, đã xác nhận qua điện thoại	2026-09-23 10:05:25+07	2026-09-23 09:04:25+07
99	\N	\N	6	99	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 13:56:13+07
100	\N	\N	41	100	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 14:00:13+07
101	\N	\N	11	101	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 14:34:42+07
102	\N	\N	32	102	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 15:48:32+07
103	\N	\N	38	103	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-23 16:40:27+07
104	\N	\N	4	104	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 08:36:41+07
105	\N	\N	48	105	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 08:40:41+07
106	\N	\N	8	106	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 09:13:42+07
107	\N	\N	26	107	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 09:25:34+07
108	18	46	30	108	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 09:50:43+07
109	18	47	32	109	16.00	17	\N	1.00	0.0000	flagged	\N	\N	\N	2026-09-24 09:58:07+07
110	18	47	32	110	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 10:02:07+07
111	18	48	26	111	80.00	80	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 10:05:59+07
112	18	49	29	112	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 10:13:39+07
113	19	53	1	113	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 10:13:41+07
114	19	54	2	114	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 10:19:57+07
115	18	50	37	115	10.00	11	\N	1.00	0.0000	flagged	\N	\N	\N	2026-09-24 10:21:35+07
116	18	50	37	116	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 10:26:35+07
117	18	51	27	117	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 10:30:32+07
118	18	52	33	118	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 10:37:55+07
119	\N	\N	48	119	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 11:24:37+07
120	\N	\N	26	120	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 11:30:37+07
121	\N	\N	12	121	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 11:43:39+07
122	\N	\N	9	122	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-24 14:14:46+07
123	20	55	61	123	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-25 08:52:23+07
124	20	56	59	124	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-25 09:00:41+07
125	\N	\N	7	125	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-25 10:23:14+07
126	\N	\N	1	126	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-25 10:36:14+07
127	21	57	9	127	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-25 10:37:40+07
128	21	58	12	128	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-25 10:46:43+07
129	\N	\N	60	129	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-26 09:04:50+07
130	\N	\N	8	130	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-26 09:26:47+07
131	\N	\N	26	131	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-26 09:35:47+07
132	\N	\N	38	132	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-26 09:41:47+07
133	22	59	41	133	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-26 10:10:54+07
134	22	60	48	134	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-26 10:17:44+07
135	22	61	46	135	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-26 10:24:09+07
136	22	62	47	136	10.00	9	\N	-1.00	0.0000	flagged	\N	\N	\N	2026-09-26 10:28:28+07
137	22	62	47	137	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-26 10:33:28+07
138	\N	\N	1	138	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-28 08:38:43+07
139	\N	\N	28	139	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-28 08:44:47+07
140	23	63	3	140	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-28 09:14:52+07
141	\N	\N	7	141	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-28 09:35:24+07
142	\N	\N	41	142	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-28 09:52:24+07
143	\N	\N	4	143	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-28 10:11:58+07
144	\N	\N	60	144	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-28 11:48:11+07
145	24	64	6	145	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 08:30:49+07
146	\N	\N	26	146	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 09:00:18+07
147	25	65	42	147	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 09:51:22+07
148	25	66	44	148	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 09:57:02+07
149	\N	\N	8	149	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 10:14:48+07
150	\N	\N	2	150	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 10:18:45+07
151	\N	\N	41	151	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 10:22:45+07
152	\N	\N	9	152	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 10:28:16+07
153	\N	\N	60	153	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 10:45:16+07
154	\N	\N	26	154	11.00	11	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 11:23:52+07
155	\N	\N	42	155	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 11:35:41+07
156	\N	\N	26	156	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 11:38:40+07
157	\N	\N	60	157	2.00	2	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 11:40:40+07
158	\N	\N	22	158	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 13:56:31+07
159	\N	\N	59	159	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-29 15:07:21+07
160	26	67	19	160	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 07:55:39+07
161	26	68	22	161	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 07:59:44+07
162	26	69	16	162	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 08:05:26+07
163	26	70	21	163	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 08:11:33+07
164	26	71	17	164	8.00	10	\N	2.00	0.0000	flagged	\N	\N	\N	2026-09-30 08:19:59+07
165	26	71	17	165	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 08:30:59+07
166	27	72	50	166	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 10:28:10+07
167	27	73	60	167	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 10:35:05+07
168	27	74	57	168	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 10:39:56+07
169	27	75	59	169	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 10:47:54+07
170	27	76	58	170	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 10:52:35+07
171	27	77	55	171	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 10:59:33+07
172	\N	\N	23	172	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-09-30 15:38:25+07
173	28	78	4	173	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 09:56:37+07
174	29	79	33	174	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 09:59:25+07
175	29	80	26	175	70.00	70	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 10:06:58+07
176	29	81	34	176	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 10:13:18+07
177	\N	\N	11	177	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 10:43:55+07
178	\N	\N	42	178	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 11:02:09+07
179	\N	\N	26	179	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 11:30:12+07
180	\N	\N	17	180	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 14:32:45+07
181	\N	\N	5	181	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 14:36:45+07
182	\N	\N	35	182	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 15:18:50+07
183	\N	\N	35	183	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 15:26:23+07
184	\N	\N	15	184	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 16:17:21+07
185	\N	\N	9	185	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 16:33:09+07
186	\N	\N	60	186	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-01 16:39:09+07
187	\N	\N	23	187	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 08:53:18+07
188	\N	\N	7	188	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:08:26+07
189	\N	\N	9	189	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:08:27+07
190	\N	\N	9	190	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:10:12+07
191	\N	\N	28	191	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:20:26+07
192	\N	\N	42	192	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:23:10+07
193	\N	\N	26	193	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:29:10+07
194	31	85	13	194	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:29:34+07
195	30	82	53	195	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:32:35+07
196	30	83	49	196	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:37:04+07
197	31	86	7	197	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:37:06+07
198	31	87	10	198	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:45:03+07
199	30	84	55	199	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:46:52+07
200	31	88	5	200	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:49:28+07
201	31	89	6	201	40.00	40	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 09:56:19+07
202	31	90	11	202	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 10:02:40+07
203	\N	\N	8	203	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 15:32:31+07
204	\N	\N	9	204	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-02 15:40:48+07
205	\N	\N	30	205	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-03 08:32:22+07
206	\N	\N	5	206	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-03 08:35:22+07
207	\N	\N	1	207	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-03 08:46:22+07
208	32	91	45	208	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-03 10:36:09+07
209	32	92	43	209	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-03 10:41:25+07
210	32	93	42	210	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-03 10:47:13+07
211	32	94	40	211	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-03 10:51:46+07
212	32	95	38	212	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-03 10:58:55+07
213	32	96	41	213	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-03 11:03:49+07
214	32	97	46	214	12.00	11	\N	-1.00	0.0000	flagged	\N	\N	\N	2026-10-03 11:09:29+07
215	32	97	46	215	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-03 11:16:29+07
216	33	98	32	216	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 07:58:46+07
217	33	99	30	217	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 08:06:12+07
218	33	100	35	218	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 08:13:47+07
219	33	101	31	219	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 08:20:46+07
220	\N	\N	29	220	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 08:33:46+07
221	34	102	1	221	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 08:45:44+07
222	\N	\N	26	222	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 08:47:15+07
223	\N	\N	48	223	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 09:24:15+07
224	\N	\N	10	224	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 09:35:15+07
225	\N	\N	11	225	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 09:46:56+07
226	\N	\N	45	226	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 14:15:44+07
227	\N	\N	35	227	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 14:19:04+07
228	\N	\N	33	228	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 14:29:13+07
229	\N	\N	28	229	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 14:31:13+07
230	\N	\N	29	230	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-05 16:29:52+07
231	35	103	9	231	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-06 08:40:33+07
232	35	104	8	232	60.00	60	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-06 08:44:17+07
233	36	105	39	233	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-06 10:15:37+07
234	\N	\N	25	234	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-06 10:19:02+07
235	36	106	44	235	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-06 10:21:40+07
236	\N	\N	5	236	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-06 15:20:18+07
237	\N	\N	41	237	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 08:50:15+07
238	37	107	52	238	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 08:53:11+07
239	37	108	56	239	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 09:00:48+07
240	38	109	15	240	22.00	22	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 09:41:31+07
241	38	110	23	241	22.00	22	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 09:47:31+07
242	38	111	18	242	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 09:56:32+07
243	38	112	25	243	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 10:03:18+07
244	38	113	14	244	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 10:10:57+07
245	38	114	17	245	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 10:18:41+07
246	38	115	20	246	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 10:24:16+07
247	38	116	21	247	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 10:33:39+07
248	38	117	19	248	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 10:40:52+07
249	\N	\N	35	249	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 10:42:28+07
250	\N	\N	16	250	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-07 14:02:28+07
251	39	118	3	251	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 08:04:06+07
253	\N	\N	39	253	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 08:55:55+07
254	\N	\N	5	254	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 09:01:55+07
255	40	120	26	255	70.00	70	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 09:14:08+07
252	39	119	2	252	25.00	23	\N	-2.00	0.0000	resolved_override	Lê Quốc Bảo	Thùng móp rách, đã loại ra khỏi lô nhập — lập biên bản với nhà cung cấp	2026-10-08 09:21:29+07	2026-10-08 08:12:29+07
257	40	122	29	257	20.00	18	\N	-2.00	0.0000	flagged	\N	\N	\N	2026-10-08 09:29:07+07
258	40	122	29	258	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 09:33:07+07
259	40	123	37	259	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 09:38:11+07
256	40	121	28	256	35.00	32	\N	-3.00	0.0000	resolved_override	Trần Thị Mai	Nhà cung cấp giao thiếu so với phiếu, đã xác nhận qua điện thoại	2026-10-08 10:07:21+07	2026-10-08 09:20:21+07
260	\N	\N	26	260	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 11:37:41+07
261	\N	\N	10	261	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 11:44:41+07
262	\N	\N	51	262	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 11:48:41+07
263	\N	\N	27	263	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 14:28:31+07
264	\N	\N	51	264	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 15:27:15+07
265	\N	\N	34	265	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-08 15:37:15+07
266	\N	\N	60	266	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 09:35:43+07
267	\N	\N	24	267	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 09:38:43+07
269	42	125	51	269	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 10:05:11+07
270	42	126	60	270	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 10:11:01+07
271	42	127	61	271	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 10:18:47+07
272	42	128	54	272	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 10:25:43+07
273	\N	\N	26	273	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 10:27:33+07
274	\N	\N	22	274	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 10:37:33+07
275	\N	\N	5	275	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 10:43:58+07
268	41	124	10	268	40.00	38	\N	-2.00	0.0000	resolved_override	Trần Thị Mai	Đếm lại bằng tay đúng số camera, phiếu ghi nhầm	2026-10-09 11:04:08+07	2026-10-09 09:58:08+07
276	\N	\N	60	276	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 11:34:20+07
277	\N	\N	26	277	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 14:48:00+07
278	\N	\N	5	278	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-09 14:53:00+07
279	43	129	45	279	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-10 08:42:21+07
280	\N	\N	5	280	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-10 08:43:19+07
281	43	130	47	281	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-10 08:47:41+07
282	\N	\N	9	282	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-10 08:53:25+07
283	43	131	39	283	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-10 08:55:22+07
284	\N	\N	30	284	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-10 09:50:44+07
285	\N	\N	28	285	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-10 10:17:00+07
286	\N	\N	26	286	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-10 13:46:32+07
287	\N	\N	28	287	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 08:47:56+07
288	\N	\N	10	288	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 08:50:02+07
289	\N	\N	8	289	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 09:00:56+07
290	\N	\N	26	290	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 09:01:02+07
291	\N	\N	52	291	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 09:55:59+07
292	\N	\N	29	292	11.00	11	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 10:00:59+07
293	\N	\N	26	293	13.00	13	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 10:08:52+07
294	44	132	34	294	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 10:17:24+07
295	44	133	27	295	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 10:22:50+07
296	\N	\N	8	296	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 10:54:22+07
297	\N	\N	22	297	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 13:45:24+07
298	\N	\N	6	298	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 13:51:15+07
299	\N	\N	8	299	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 14:40:35+07
300	\N	\N	35	300	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 14:43:43+07
301	\N	\N	41	301	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-12 16:17:34+07
302	45	134	42	302	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 07:54:11+07
303	45	135	41	303	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 07:59:09+07
304	45	136	48	304	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 08:05:55+07
305	\N	\N	48	305	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 09:00:17+07
306	46	137	12	306	35.00	34	\N	-1.00	0.0000	flagged	\N	\N	\N	2026-10-13 09:04:22+07
307	\N	\N	12	307	3.00	3	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 09:08:17+07
308	46	138	5	308	70.00	70	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 09:11:10+07
309	46	137	12	309	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 09:15:22+07
310	46	139	7	310	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 09:18:38+07
311	46	140	13	311	12.00	11	\N	-1.00	0.0000	flagged	\N	\N	\N	2026-10-13 09:25:13+07
312	46	140	13	312	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 09:30:13+07
313	\N	\N	42	313	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 14:28:29+07
314	\N	\N	10	314	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 14:32:29+07
315	\N	\N	8	315	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 14:49:30+07
316	\N	\N	48	316	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-13 16:34:24+07
317	47	141	24	317	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 08:27:48+07
318	47	142	16	318	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 08:32:56+07
319	47	143	22	319	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 08:38:16+07
320	48	144	52	320	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 08:41:52+07
321	48	145	53	321	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 08:48:32+07
322	48	146	55	322	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 08:52:10+07
323	\N	\N	10	323	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 08:59:25+07
324	48	147	57	324	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 08:59:47+07
325	48	148	58	325	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 09:06:51+07
326	\N	\N	7	326	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 10:50:25+07
327	\N	\N	35	327	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 13:34:26+07
328	\N	\N	7	328	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 13:39:26+07
329	\N	\N	45	329	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 14:05:09+07
330	\N	\N	56	330	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 14:24:09+07
331	\N	\N	26	331	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 14:41:00+07
332	\N	\N	36	332	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 15:30:58+07
333	\N	\N	10	333	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-14 15:35:58+07
334	49	149	33	334	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 08:08:43+07
335	49	150	36	335	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 08:16:16+07
336	49	151	28	336	40.00	40	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 08:23:44+07
337	49	152	26	337	70.00	70	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 08:32:03+07
338	49	153	35	338	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 08:36:24+07
339	49	154	31	339	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 08:41:44+07
340	49	155	30	340	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 08:48:25+07
341	49	156	29	341	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 08:57:19+07
342	50	157	4	342	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 09:30:56+07
343	\N	\N	59	343	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 09:33:00+07
344	\N	\N	5	344	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 10:21:16+07
345	\N	\N	14	345	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 11:07:42+07
346	\N	\N	35	346	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 11:21:42+07
347	\N	\N	5	347	4.00	2	\N	-2.00	0.0000	resolved_override	Phạm Thị Hạnh	Đếm lại bằng tay đúng số camera, phiếu ghi nhầm	2026-10-15 15:05:46+07	2026-10-15 14:44:46+07
348	\N	\N	9	348	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-15 15:49:09+07
349	\N	\N	21	349	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 09:13:49+07
350	52	161	9	350	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 09:52:25+07
351	51	158	59	351	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 09:56:14+07
352	52	162	13	352	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 10:01:00+07
353	51	159	51	353	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 10:02:12+07
354	52	163	8	354	60.00	60	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 10:10:34+07
355	51	160	56	355	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 10:10:38+07
356	\N	\N	6	356	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 10:11:55+07
357	\N	\N	61	357	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 10:19:55+07
358	\N	\N	2	358	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 11:12:39+07
359	\N	\N	44	359	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 11:15:27+07
360	\N	\N	6	360	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 13:43:41+07
361	\N	\N	30	361	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-16 13:47:41+07
362	53	164	46	362	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-17 08:46:01+07
363	53	165	43	363	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-17 08:50:55+07
364	53	166	44	364	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-17 08:56:03+07
365	53	167	45	365	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-17 09:02:16+07
366	53	168	38	366	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-17 09:06:56+07
367	53	169	40	367	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-17 09:13:38+07
368	53	170	39	368	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-17 09:20:29+07
369	\N	\N	11	369	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-17 11:11:49+07
370	\N	\N	26	370	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-17 11:41:15+07
371	\N	\N	46	371	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-19 09:01:11+07
372	\N	\N	28	372	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-19 09:05:11+07
373	\N	\N	10	373	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-19 09:09:58+07
374	54	171	2	374	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-19 09:22:06+07
375	54	172	3	375	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-19 09:32:04+07
376	\N	\N	5	376	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-19 10:09:27+07
377	\N	\N	41	377	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-19 10:15:27+07
378	\N	\N	5	378	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-19 10:38:08+07
379	\N	\N	27	379	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-19 10:54:41+07
380	\N	\N	3	380	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-19 11:37:59+07
381	55	173	6	381	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-20 09:12:27+07
382	55	174	10	382	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-20 09:21:21+07
383	56	175	42	383	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-20 09:56:10+07
384	\N	\N	5	384	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-20 10:06:37+07
385	\N	\N	48	385	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-20 10:25:32+07
386	\N	\N	6	386	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-20 10:42:17+07
387	\N	\N	10	387	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-20 10:49:17+07
388	\N	\N	11	388	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-20 10:59:17+07
389	\N	\N	60	389	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-20 15:39:09+07
390	\N	\N	38	390	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-20 16:20:54+07
391	57	176	21	391	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:06:36+07
392	57	177	17	392	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:11:21+07
393	\N	\N	20	393	3.00	3	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:17:47+07
394	57	178	19	394	14.00	15	\N	1.00	0.0000	flagged	\N	\N	\N	2026-10-21 09:17:56+07
395	\N	\N	22	395	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:20:01+07
396	57	178	19	396	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:21:56+07
397	57	179	24	397	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:22:35+07
398	57	180	25	398	22.00	22	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:31:08+07
399	\N	\N	58	399	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:34:48+07
400	57	181	18	400	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:36:02+07
402	58	186	61	402	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:43:22+07
403	57	183	15	403	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:49:25+07
404	58	187	51	404	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:49:53+07
405	\N	\N	5	405	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:50:50+07
406	\N	\N	9	406	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:53:50+07
407	57	184	14	407	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:54:41+07
408	58	188	49	408	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 09:56:36+07
409	57	185	23	409	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 10:00:35+07
410	58	189	50	410	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 10:05:48+07
401	57	182	20	401	12.00	10	\N	-2.00	0.0000	resolved_override	Phạm Thị Hạnh	Đếm lại bằng tay đúng số camera, phiếu ghi nhầm	2026-10-21 10:10:35+07	2026-10-21 09:39:35+07
411	58	190	54	411	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 10:14:01+07
412	58	191	58	412	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 10:21:01+07
413	\N	\N	60	413	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-21 10:50:29+07
414	59	192	1	414	40.00	40	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-22 08:15:58+07
415	60	193	32	415	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-22 10:13:22+07
416	60	194	28	416	40.00	40	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-22 10:19:37+07
417	\N	\N	5	417	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-22 10:19:51+07
418	\N	\N	28	418	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-22 10:59:17+07
419	\N	\N	20	419	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-22 11:45:47+07
420	\N	\N	48	420	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-22 13:29:18+07
421	61	195	5	421	60.00	56	\N	-4.00	0.0000	flagged	\N	\N	\N	2026-10-23 08:59:48+07
422	61	196	7	422	20.00	22	\N	2.00	0.0000	flagged	\N	\N	\N	2026-10-23 09:04:31+07
423	61	195	5	423	60.00	60	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-23 09:06:48+07
424	61	196	7	424	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-23 09:11:31+07
425	\N	\N	30	425	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-23 10:06:45+07
426	62	197	60	426	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-23 10:30:15+07
427	\N	\N	12	427	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-23 10:47:05+07
428	63	198	48	428	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-24 08:04:13+07
430	63	200	47	430	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-24 08:17:32+07
429	63	199	41	429	20.00	18	\N	-2.00	0.0000	resolved_override	Lê Quốc Bảo	Có thùng bị che khuất lúc đếm, đã kiểm tra thực tế khớp số camera	2026-10-24 08:56:45+07	2026-10-24 08:10:45+07
431	\N	\N	26	431	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-24 09:54:08+07
432	\N	\N	30	432	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-24 11:07:30+07
433	64	201	34	433	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-26 08:47:28+07
434	\N	\N	10	434	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-26 08:47:36+07
435	64	202	30	435	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-26 08:56:02+07
436	\N	\N	1	436	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-26 09:58:08+07
437	\N	\N	8	437	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-26 10:53:34+07
438	\N	\N	11	438	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-26 15:22:49+07
439	\N	\N	11	439	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-26 15:40:58+07
440	\N	\N	19	440	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-26 15:45:58+07
441	65	203	11	441	45.00	45	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 09:15:01+07
442	66	205	40	442	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 09:16:37+07
443	65	204	12	443	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 09:22:12+07
444	66	206	46	444	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 09:25:18+07
445	66	207	38	445	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 09:33:05+07
446	\N	\N	10	446	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 10:26:30+07
447	\N	\N	26	447	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 10:45:36+07
448	\N	\N	10	448	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 11:20:35+07
449	\N	\N	5	449	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 11:25:35+07
450	\N	\N	4	450	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 14:46:42+07
451	\N	\N	6	451	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 15:11:38+07
452	\N	\N	22	452	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-27 15:35:18+07
453	67	208	58	453	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 08:58:52+07
454	\N	\N	1	454	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 09:24:56+07
455	\N	\N	31	455	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 09:28:59+07
456	68	209	20	456	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 10:02:41+07
457	68	210	21	457	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 10:12:19+07
458	68	211	22	458	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 10:20:40+07
459	68	212	19	459	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 10:28:31+07
460	68	213	16	460	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 10:37:41+07
461	\N	\N	51	461	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 10:38:40+07
462	\N	\N	8	462	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 14:15:45+07
463	\N	\N	12	463	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-28 16:21:25+07
464	69	214	4	464	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-29 08:11:09+07
465	70	215	37	465	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-29 08:14:52+07
466	70	216	33	466	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-29 08:18:49+07
467	70	217	27	467	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-29 08:22:43+07
468	70	218	26	468	60.00	60	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-29 08:28:18+07
469	\N	\N	13	469	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-29 08:40:56+07
470	\N	\N	6	470	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-29 13:41:37+07
471	\N	\N	26	471	17.00	17	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-29 14:58:39+07
472	\N	\N	9	472	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-29 16:04:49+07
473	71	219	10	473	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 08:46:32+07
474	71	220	9	474	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 08:51:27+07
475	71	221	13	475	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 08:55:51+07
476	\N	\N	11	476	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 09:00:55+07
477	72	222	51	477	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 09:24:06+07
478	72	223	52	478	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 09:29:47+07
479	72	224	56	479	8.00	6	\N	-2.00	0.0000	flagged	\N	\N	\N	2026-10-30 09:34:27+07
480	72	224	56	480	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 09:41:27+07
481	\N	\N	48	481	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 09:53:22+07
482	\N	\N	9	482	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 10:20:30+07
483	\N	\N	4	483	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 11:15:50+07
484	\N	\N	9	484	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 11:23:50+07
485	\N	\N	35	485	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 11:28:34+07
486	\N	\N	25	486	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 16:31:20+07
487	\N	\N	49	487	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-30 16:38:20+07
488	\N	\N	36	488	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-31 09:39:54+07
489	\N	\N	59	489	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-31 09:55:54+07
490	73	225	39	490	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-31 10:14:10+07
491	73	226	43	491	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-31 10:22:49+07
492	\N	\N	11	492	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-31 11:03:39+07
493	\N	\N	13	493	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-31 15:05:37+07
494	\N	\N	5	494	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-31 15:45:17+07
495	\N	\N	9	495	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-10-31 16:06:35+07
496	\N	\N	48	496	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-02 09:11:29+07
497	74	227	31	497	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-02 09:22:31+07
498	\N	\N	35	498	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-02 09:25:56+07
499	74	228	37	499	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-02 09:27:34+07
500	75	231	3	500	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-02 09:28:40+07
501	74	229	35	501	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-02 09:35:22+07
502	74	230	36	502	20.00	22	\N	2.00	0.0000	flagged	\N	\N	\N	2026-11-02 09:41:05+07
503	74	230	36	503	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-02 09:53:05+07
504	\N	\N	23	504	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-02 10:57:26+07
505	\N	\N	8	505	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-02 13:52:50+07
506	\N	\N	1	506	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-02 14:51:19+07
507	76	232	6	507	50.00	46	\N	-4.00	0.0000	flagged	\N	\N	\N	2026-11-03 07:50:07+07
508	76	232	6	508	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-03 07:58:07+07
509	77	233	40	509	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-03 10:39:42+07
510	77	234	44	510	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-03 10:45:00+07
511	\N	\N	26	511	11.00	11	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-03 11:08:47+07
512	\N	\N	39	512	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-03 15:51:07+07
513	78	235	17	513	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 08:30:00+07
514	78	236	23	514	22.00	22	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 08:38:17+07
515	78	237	25	515	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 08:44:54+07
516	79	241	59	516	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 08:46:02+07
517	79	242	49	517	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 08:52:53+07
518	\N	\N	5	518	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 08:53:03+07
519	78	238	16	519	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 08:53:16+07
520	79	243	54	520	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 08:58:58+07
521	78	239	18	521	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 09:03:05+07
522	79	244	57	522	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 09:06:55+07
523	78	240	14	523	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 09:09:35+07
524	\N	\N	6	524	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 10:10:40+07
525	\N	\N	6	525	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 10:12:29+07
526	\N	\N	39	526	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 14:37:50+07
527	\N	\N	11	527	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-04 15:19:15+07
528	\N	\N	18	528	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-05 08:48:11+07
529	\N	\N	22	529	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-05 08:55:11+07
530	\N	\N	2	530	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-05 08:59:16+07
531	80	245	31	531	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-05 10:12:39+07
532	80	246	32	532	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-05 10:19:54+07
533	80	247	29	533	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-05 10:26:42+07
534	80	248	33	534	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-05 10:31:24+07
535	80	249	28	535	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-05 10:39:36+07
536	\N	\N	23	536	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 09:08:37+07
537	81	250	5	537	60.00	60	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 09:21:57+07
538	82	255	50	538	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 09:24:12+07
539	81	251	11	539	40.00	40	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 09:28:54+07
540	82	256	60	540	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 09:31:01+07
541	81	252	9	541	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 09:37:51+07
542	81	253	8	542	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 09:46:33+07
543	81	254	13	543	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 09:52:35+07
544	\N	\N	60	544	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 09:56:34+07
545	\N	\N	25	545	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 09:57:34+07
546	\N	\N	6	546	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 10:19:34+07
547	\N	\N	8	547	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 14:58:27+07
548	\N	\N	29	548	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 15:01:16+07
549	\N	\N	10	549	5.00	4	\N	-1.00	0.0000	resolved_override	Trần Thị Mai	Đếm lại bằng tay đúng số camera, phiếu ghi nhầm	2026-11-06 15:50:25+07	2026-11-06 15:36:25+07
550	\N	\N	26	550	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-06 16:39:16+07
551	83	257	42	551	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-07 07:54:16+07
552	83	258	45	552	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-07 07:59:36+07
553	\N	\N	6	553	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-07 15:06:10+07
554	84	259	2	554	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-09 08:57:21+07
555	84	260	4	555	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-09 09:01:54+07
556	85	261	37	556	8.00	6	\N	-2.00	0.0000	flagged	\N	\N	\N	2026-11-09 09:47:46+07
557	85	261	37	557	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-09 09:51:46+07
558	\N	\N	26	558	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-09 10:41:03+07
559	\N	\N	1	559	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-09 10:44:03+07
560	86	262	7	560	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-10 08:39:58+07
561	86	263	6	561	40.00	40	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-10 08:46:39+07
562	\N	\N	39	562	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-10 09:27:42+07
563	\N	\N	2	563	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-10 09:32:42+07
564	87	264	39	564	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-10 10:13:11+07
565	87	265	41	565	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-10 10:19:29+07
566	\N	\N	5	566	11.00	11	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-10 10:32:15+07
567	\N	\N	35	567	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-10 11:01:00+07
568	\N	\N	41	568	11.00	11	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-10 11:32:58+07
569	\N	\N	8	569	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-10 11:39:58+07
570	\N	\N	7	570	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 08:53:15+07
571	\N	\N	29	571	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 09:36:11+07
572	88	266	17	572	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 09:36:14+07
573	88	267	15	573	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 09:44:20+07
574	88	268	22	574	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 09:52:20+07
575	88	269	23	575	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 09:58:01+07
576	88	270	20	576	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 10:01:45+07
577	89	271	61	577	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 10:29:59+07
578	89	272	58	578	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 10:37:48+07
579	\N	\N	7	579	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 10:56:15+07
580	\N	\N	27	580	3.00	3	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-11 15:13:17+07
582	\N	\N	11	582	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 09:12:07+07
583	\N	\N	48	583	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 09:30:27+07
581	90	273	1	581	30.00	31	\N	1.00	0.0000	resolved_override	Phạm Thị Hạnh	Có thùng bị che khuất lúc đếm, đã kiểm tra thực tế khớp số camera	2026-11-12 09:41:44+07	2026-11-12 08:44:44+07
584	\N	\N	24	584	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 09:44:24+07
585	91	274	27	585	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 10:19:51+07
586	91	275	35	586	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 10:24:33+07
587	91	276	30	587	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 10:28:38+07
588	91	277	26	588	70.00	70	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 10:33:10+07
589	91	278	33	589	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 10:41:08+07
590	\N	\N	12	590	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 10:49:24+07
591	\N	\N	27	591	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 13:34:37+07
592	\N	\N	28	592	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 13:45:37+07
593	\N	\N	8	593	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 13:48:37+07
594	\N	\N	26	594	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 13:56:50+07
595	\N	\N	43	595	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 14:05:43+07
596	\N	\N	8	596	11.00	11	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-12 14:10:43+07
597	92	279	49	597	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 08:12:35+07
598	92	280	50	598	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 08:17:32+07
599	92	281	51	599	8.00	10	\N	2.00	0.0000	flagged	\N	\N	\N	2026-11-13 08:23:31+07
600	92	282	60	600	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 08:30:29+07
601	92	281	51	601	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 08:33:31+07
602	\N	\N	5	602	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 08:36:19+07
603	\N	\N	32	603	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 08:41:19+07
604	\N	\N	6	604	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 08:46:35+07
605	93	283	12	605	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 09:09:05+07
606	93	284	7	606	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 09:16:59+07
607	\N	\N	1	607	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 09:26:11+07
608	\N	\N	13	608	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 10:30:42+07
609	\N	\N	35	609	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 11:10:39+07
610	\N	\N	54	610	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 11:13:39+07
611	\N	\N	26	611	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-13 15:24:57+07
612	\N	\N	20	612	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-14 08:43:41+07
613	\N	\N	36	613	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-14 08:48:41+07
615	94	286	43	615	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-14 08:55:32+07
616	94	287	40	616	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-14 09:04:26+07
617	94	288	38	617	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-14 09:13:18+07
614	94	285	48	614	30.00	27	\N	-3.00	0.0000	resolved_override	Phạm Thị Hạnh	Nhà cung cấp giao thiếu so với phiếu, đã xác nhận qua điện thoại	2026-11-14 09:47:52+07	2026-11-14 08:48:52+07
618	\N	\N	8	618	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-14 10:29:15+07
619	\N	\N	22	619	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-14 13:51:16+07
621	95	290	36	621	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 08:06:31+07
622	95	291	29	622	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 08:11:59+07
623	95	292	31	623	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 08:18:28+07
624	\N	\N	47	624	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 08:51:56+07
625	\N	\N	6	625	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 09:05:56+07
620	95	289	32	620	18.00	19	\N	1.00	0.0000	resolved_override	Phạm Thị Hạnh	Thùng móp rách, đã loại ra khỏi lô nhập — lập biên bản với nhà cung cấp	2026-11-16 09:07:29+07	2026-11-16 08:00:29+07
626	96	293	3	626	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 09:47:44+07
627	\N	\N	47	627	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 09:57:58+07
628	\N	\N	19	628	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 10:04:39+07
629	\N	\N	26	629	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 10:13:39+07
630	\N	\N	6	630	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 11:01:19+07
631	\N	\N	10	631	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 15:04:40+07
632	\N	\N	38	632	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-16 15:13:40+07
633	97	294	13	633	22.00	22	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 08:37:44+07
634	97	295	8	634	60.00	58	\N	-2.00	0.0000	flagged	\N	\N	\N	2026-11-17 08:43:19+07
635	97	296	11	635	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 08:49:15+07
636	97	295	8	636	60.00	60	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 08:54:19+07
637	\N	\N	11	637	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 09:36:52+07
638	\N	\N	26	638	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 10:10:19+07
639	98	297	47	639	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 10:36:27+07
640	98	298	45	640	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 10:41:46+07
641	98	299	42	641	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 10:48:43+07
642	\N	\N	8	642	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 14:53:14+07
643	\N	\N	10	643	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 15:02:14+07
644	\N	\N	8	644	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-17 16:01:31+07
645	99	300	14	645	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 08:10:02+07
646	99	301	25	646	22.00	22	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 08:18:52+07
647	99	302	17	647	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 08:28:21+07
648	100	306	55	648	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 08:33:40+07
649	99	303	19	649	12.00	10	\N	-2.00	0.0000	flagged	\N	\N	\N	2026-11-18 08:35:12+07
650	100	307	53	650	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 08:37:24+07
652	100	308	54	652	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 08:44:08+07
653	99	303	19	653	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 08:46:12+07
654	\N	\N	1	654	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 08:46:21+07
655	100	309	59	655	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 08:49:41+07
656	99	305	24	656	10.00	11	\N	1.00	0.0000	flagged	\N	\N	\N	2026-11-18 08:50:34+07
657	99	305	24	657	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 08:55:34+07
651	99	304	20	651	10.00	7	\N	-3.00	0.0000	resolved_override	Nguyễn Văn Hùng	Có thùng bị che khuất lúc đếm, đã kiểm tra thực tế khớp số camera	2026-11-18 09:27:39+07	2026-11-18 08:41:39+07
658	\N	\N	61	658	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 10:01:39+07
659	\N	\N	48	659	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 11:10:38+07
660	\N	\N	20	660	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-18 16:26:17+07
661	101	310	1	661	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-19 08:01:08+07
662	102	311	28	662	40.00	40	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-19 09:26:57+07
663	102	312	26	663	60.00	60	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-19 09:32:05+07
664	\N	\N	8	664	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-19 09:40:32+07
665	102	313	37	665	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-19 09:41:16+07
666	\N	\N	27	666	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-19 09:49:32+07
667	\N	\N	11	667	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-19 11:16:30+07
668	\N	\N	6	668	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-19 11:21:30+07
669	\N	\N	5	669	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-19 13:49:25+07
670	\N	\N	26	670	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-19 14:58:15+07
671	\N	\N	35	671	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 09:08:53+07
672	\N	\N	26	672	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 09:15:13+07
673	\N	\N	31	673	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 09:16:53+07
674	103	314	61	674	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 09:20:53+07
675	\N	\N	25	675	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 09:27:15+07
676	104	315	10	676	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 10:03:46+07
677	\N	\N	26	677	9.00	9	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 10:06:04+07
678	104	316	6	678	40.00	40	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 10:09:24+07
679	104	317	5	679	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 10:14:08+07
680	\N	\N	28	680	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 10:18:04+07
681	\N	\N	5	681	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 14:11:49+07
682	\N	\N	2	682	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-20 16:20:42+07
683	\N	\N	1	683	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-21 09:05:31+07
684	105	318	41	684	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-21 09:40:31+07
685	105	319	46	685	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-21 09:50:20+07
686	\N	\N	2	686	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-21 10:14:16+07
687	\N	\N	1	687	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-21 11:10:45+07
688	106	320	2	688	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 09:11:38+07
689	\N	\N	26	689	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 09:34:40+07
690	\N	\N	26	690	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 09:50:08+07
691	\N	\N	27	691	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 09:51:38+07
692	107	321	33	692	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 10:06:01+07
693	107	322	31	693	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 10:12:01+07
694	107	323	27	694	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 10:21:06+07
695	107	324	35	695	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 10:26:01+07
696	107	325	34	696	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 10:30:48+07
697	\N	\N	8	697	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 10:40:13+07
698	\N	\N	4	698	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 11:01:46+07
699	\N	\N	23	699	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 11:17:23+07
700	\N	\N	2	700	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 11:22:43+07
701	\N	\N	8	701	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 15:56:37+07
702	\N	\N	10	702	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-23 16:10:08+07
703	108	326	44	703	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-24 08:25:22+07
704	108	327	48	704	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-24 08:33:00+07
705	109	328	9	705	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-24 08:37:21+07
706	109	329	11	706	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-24 08:46:53+07
707	109	330	8	707	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-24 08:50:54+07
708	\N	\N	10	708	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-24 10:36:26+07
709	\N	\N	8	709	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-24 11:27:42+07
710	\N	\N	5	710	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-24 15:00:39+07
711	110	331	23	711	22.00	22	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 07:58:30+07
712	110	332	22	712	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 08:05:25+07
713	110	333	20	713	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 08:10:25+07
714	110	334	16	714	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 08:17:25+07
715	110	335	18	715	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 08:26:22+07
716	110	336	19	716	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 08:35:05+07
717	110	337	15	717	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 08:40:44+07
718	\N	\N	12	718	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 08:55:41+07
719	\N	\N	11	719	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 09:01:41+07
720	\N	\N	60	720	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 09:37:40+07
721	\N	\N	5	721	11.00	11	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 10:17:22+07
722	111	338	50	722	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 10:23:20+07
723	111	339	52	723	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 10:28:32+07
724	111	340	54	724	10.00	8	\N	-2.00	0.0000	flagged	\N	\N	\N	2026-11-25 10:36:24+07
725	111	340	54	725	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 10:41:24+07
726	\N	\N	2	726	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 11:22:37+07
727	\N	\N	59	727	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 11:32:00+07
728	\N	\N	26	728	17.00	17	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 11:37:00+07
729	\N	\N	12	729	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 15:32:25+07
730	\N	\N	27	730	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-25 15:33:45+07
731	\N	\N	40	731	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 08:42:57+07
732	\N	\N	1	732	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 09:05:57+07
733	112	341	36	733	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 09:11:17+07
734	112	342	26	734	70.00	70	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 09:20:08+07
735	112	343	30	735	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 09:26:43+07
736	112	344	27	736	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 09:32:53+07
737	\N	\N	9	737	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 10:03:15+07
738	\N	\N	14	738	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 10:09:52+07
740	\N	\N	30	740	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 10:15:22+07
741	\N	\N	30	741	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 10:18:52+07
742	\N	\N	29	742	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 10:22:09+07
743	\N	\N	8	743	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 10:23:52+07
744	\N	\N	11	744	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 10:25:09+07
745	\N	\N	6	745	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 10:40:31+07
739	113	345	4	739	30.00	27	\N	-3.00	0.0000	resolved_override	Nguyễn Văn Hùng	Đếm lại bằng tay đúng số camera, phiếu ghi nhầm	2026-11-26 10:44:43+07	2026-11-26 10:14:43+07
746	\N	\N	45	746	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 10:49:31+07
747	\N	\N	5	747	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 11:20:10+07
748	\N	\N	6	748	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 14:21:29+07
749	\N	\N	5	749	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-26 14:41:20+07
750	115	349	49	750	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 07:49:47+07
751	114	346	5	751	70.00	70	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 07:52:36+07
752	115	350	58	752	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 07:58:24+07
753	114	347	12	753	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 08:00:20+07
754	114	348	13	754	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 08:09:34+07
755	\N	\N	9	755	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 09:25:32+07
756	\N	\N	26	756	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 09:28:32+07
757	\N	\N	61	757	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 10:24:57+07
758	\N	\N	15	758	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 11:27:39+07
759	\N	\N	6	759	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 14:16:16+07
760	\N	\N	26	760	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 14:27:16+07
761	\N	\N	8	761	11.00	11	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-27 14:40:07+07
762	116	351	40	762	22.00	22	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 09:50:07+07
763	116	352	45	763	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 09:53:45+07
764	\N	\N	60	764	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 10:01:01+07
765	116	353	38	765	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 10:03:12+07
766	116	354	39	766	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 10:08:50+07
767	\N	\N	29	767	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 10:10:41+07
768	116	355	41	768	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 10:15:41+07
769	\N	\N	1	769	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 10:15:48+07
770	116	356	43	770	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 10:24:41+07
771	\N	\N	5	771	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 10:35:16+07
772	\N	\N	8	772	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 11:04:17+07
773	\N	\N	8	773	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 13:37:53+07
774	\N	\N	5	774	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 13:53:53+07
775	\N	\N	6	775	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 14:02:39+07
776	\N	\N	11	776	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 14:18:27+07
777	\N	\N	8	777	11.00	11	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 15:15:07+07
778	\N	\N	35	778	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 15:19:07+07
779	\N	\N	43	779	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-28 15:23:07+07
780	117	357	2	780	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 08:17:59+07
781	117	358	1	781	40.00	40	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 08:24:11+07
782	117	359	4	782	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 08:33:16+07
783	\N	\N	9	783	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 09:08:52+07
784	\N	\N	48	784	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 09:33:39+07
785	\N	\N	6	785	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 09:45:39+07
786	118	360	29	786	30.00	32	\N	2.00	0.0000	flagged	\N	\N	\N	2026-11-30 10:13:52+07
787	\N	\N	21	787	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 10:16:18+07
788	118	361	33	788	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 10:19:22+07
789	118	360	29	789	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 10:22:52+07
790	118	362	28	790	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 10:25:16+07
791	\N	\N	12	791	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 10:29:18+07
793	\N	\N	20	793	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 10:38:25+07
794	\N	\N	22	794	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 11:21:37+07
792	118	363	30	792	15.00	13	\N	-2.00	0.0000	resolved_override	Phạm Thị Hạnh	Thùng móp rách, đã loại ra khỏi lô nhập — lập biên bản với nhà cung cấp	2026-11-30 11:40:11+07	2026-11-30 10:31:11+07
795	\N	\N	18	795	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 14:38:13+07
796	\N	\N	48	796	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 14:57:49+07
797	\N	\N	6	797	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-11-30 16:13:34+07
798	119	364	8	798	90.00	90	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 07:57:30+07
799	120	368	42	799	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 08:04:57+07
800	119	365	10	800	60.00	60	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 08:05:50+07
801	120	369	48	801	25.00	25	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 08:11:48+07
802	119	366	6	802	50.00	50	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 08:15:18+07
803	120	370	43	803	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 08:20:35+07
804	119	367	7	804	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 08:22:51+07
805	\N	\N	12	805	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 09:55:57+07
806	\N	\N	48	806	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 10:29:37+07
807	\N	\N	8	807	13.00	13	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 10:47:28+07
808	\N	\N	10	808	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-01 16:05:55+07
810	122	374	21	810	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 08:09:40+07
811	122	375	15	811	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 08:16:31+07
812	122	376	25	812	18.00	18	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 08:24:51+07
813	122	377	20	813	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 08:31:32+07
814	122	378	17	814	12.00	12	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 08:40:18+07
815	122	379	14	815	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 08:48:39+07
809	122	373	19	809	14.00	11	\N	-3.00	0.0000	resolved_override	Nguyễn Văn Hùng	Nhà cung cấp giao thiếu so với phiếu, đã xác nhận qua điện thoại	2026-12-02 09:01:45+07	2026-12-02 08:02:45+07
816	123	380	59	816	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 09:57:12+07
817	\N	\N	60	817	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 09:59:48+07
818	\N	\N	52	818	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 10:01:48+07
819	123	381	60	819	30.00	30	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 10:02:47+07
820	\N	\N	6	820	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 10:05:39+07
821	123	382	53	821	16.00	16	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 10:12:30+07
822	123	383	55	822	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 10:20:14+07
823	123	384	57	823	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 10:25:01+07
824	123	385	61	824	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 10:33:53+07
825	123	386	51	825	8.00	7	\N	-1.00	0.0000	flagged	\N	\N	\N	2026-12-02 10:40:28+07
826	123	387	58	826	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 10:47:04+07
827	123	388	56	827	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 10:52:09+07
828	123	386	51	828	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 10:52:28+07
829	\N	\N	9	829	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-02 11:10:31+07
830	124	389	34	830	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-03 08:09:35+07
831	124	390	36	831	20.00	20	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-03 08:19:05+07
832	124	391	27	832	15.00	15	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-03 08:23:19+07
833	\N	\N	20	833	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-03 08:34:47+07
834	\N	\N	35	834	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-03 08:56:56+07
835	\N	\N	6	835	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-03 09:02:13+07
836	\N	\N	8	836	8.00	8	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-03 09:43:28+07
837	125	392	3	837	14.00	14	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-03 10:19:36+07
838	\N	\N	5	838	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-03 10:31:39+07
839	\N	\N	26	839	10.00	10	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-03 10:56:08+07
840	\N	\N	35	840	5.00	4	\N	-1.00	0.0000	flagged	\N	\N	\N	2026-12-04 09:13:13+07
841	\N	\N	5	841	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 10:06:21+07
842	\N	\N	8	842	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 10:12:21+07
843	\N	\N	28	843	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 10:44:10+07
844	\N	\N	7	844	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 10:50:10+07
845	\N	\N	30	845	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 10:53:10+07
846	\N	\N	29	846	7.00	7	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 10:53:20+07
847	\N	\N	48	847	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 10:58:20+07
848	\N	\N	27	848	5.00	5	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 11:12:15+07
849	\N	\N	41	849	6.00	6	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 11:39:48+07
850	\N	\N	48	850	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 13:40:56+07
851	\N	\N	38	851	4.00	4	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 14:24:00+07
852	126	393	12	852	35.00	35	\N	0.00	0.0000	matched	\N	\N	\N	2026-12-04 18:09:23.622284+07
853	126	394	9	853	35.00	33	\N	-2.00	0.0000	flagged	\N	\N	\N	2026-12-04 18:16:29.622284+07
\.


--
-- Name: alerts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.alerts_id_seq', 597, true);


--
-- Name: camera_count_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.camera_count_sessions_id_seq', 853, true);


--
-- Name: import_receipts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.import_receipts_id_seq', 127, true);


--
-- Name: inventory_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.inventory_id_seq', 471, true);


--
-- Name: inventory_transactions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.inventory_transactions_id_seq', 3454, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.products_id_seq', 61, true);


--
-- Name: push_subscriptions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.push_subscriptions_id_seq', 1, false);


--
-- Name: receipt_line_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.receipt_line_items_id_seq', 400, true);


--
-- Name: reconciliations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.reconciliations_id_seq', 853, true);


--
-- Name: alerts alerts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alerts
    ADD CONSTRAINT alerts_pkey PRIMARY KEY (id);


--
-- Name: camera_count_sessions camera_count_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.camera_count_sessions
    ADD CONSTRAINT camera_count_sessions_pkey PRIMARY KEY (id);


--
-- Name: camera_count_sessions camera_count_sessions_session_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.camera_count_sessions
    ADD CONSTRAINT camera_count_sessions_session_code_key UNIQUE (session_code);


--
-- Name: import_receipts import_receipts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.import_receipts
    ADD CONSTRAINT import_receipts_pkey PRIMARY KEY (id);


--
-- Name: import_receipts import_receipts_receipt_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.import_receipts
    ADD CONSTRAINT import_receipts_receipt_code_key UNIQUE (receipt_code);


--
-- Name: inventory inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_pkey PRIMARY KEY (id);


--
-- Name: inventory_transactions inventory_transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_transactions
    ADD CONSTRAINT inventory_transactions_pkey PRIMARY KEY (id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: products products_sku_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_sku_key UNIQUE (sku);


--
-- Name: push_subscriptions push_subscriptions_endpoint_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.push_subscriptions
    ADD CONSTRAINT push_subscriptions_endpoint_key UNIQUE (endpoint);


--
-- Name: push_subscriptions push_subscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.push_subscriptions
    ADD CONSTRAINT push_subscriptions_pkey PRIMARY KEY (id);


--
-- Name: receipt_line_items receipt_line_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.receipt_line_items
    ADD CONSTRAINT receipt_line_items_pkey PRIMARY KEY (id);


--
-- Name: reconciliations reconciliations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reconciliations
    ADD CONSTRAINT reconciliations_pkey PRIMARY KEY (id);


--
-- Name: inventory uq_inventory_product_batch; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT uq_inventory_product_batch UNIQUE (product_id, batch_code);


--
-- Name: alerts alerts_inventory_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alerts
    ADD CONSTRAINT alerts_inventory_id_fkey FOREIGN KEY (inventory_id) REFERENCES public.inventory(id);


--
-- Name: alerts alerts_reconciliation_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alerts
    ADD CONSTRAINT alerts_reconciliation_id_fkey FOREIGN KEY (reconciliation_id) REFERENCES public.reconciliations(id);


--
-- Name: camera_count_sessions camera_count_sessions_linked_receipt_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.camera_count_sessions
    ADD CONSTRAINT camera_count_sessions_linked_receipt_id_fkey FOREIGN KEY (linked_receipt_id) REFERENCES public.import_receipts(id);


--
-- Name: camera_count_sessions camera_count_sessions_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.camera_count_sessions
    ADD CONSTRAINT camera_count_sessions_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id);


--
-- Name: camera_count_sessions camera_count_sessions_receipt_line_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.camera_count_sessions
    ADD CONSTRAINT camera_count_sessions_receipt_line_item_id_fkey FOREIGN KEY (receipt_line_item_id) REFERENCES public.receipt_line_items(id);


--
-- Name: inventory inventory_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id);


--
-- Name: inventory_transactions inventory_transactions_inventory_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.inventory_transactions
    ADD CONSTRAINT inventory_transactions_inventory_id_fkey FOREIGN KEY (inventory_id) REFERENCES public.inventory(id);


--
-- Name: receipt_line_items receipt_line_items_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.receipt_line_items
    ADD CONSTRAINT receipt_line_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id);


--
-- Name: receipt_line_items receipt_line_items_receipt_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.receipt_line_items
    ADD CONSTRAINT receipt_line_items_receipt_id_fkey FOREIGN KEY (receipt_id) REFERENCES public.import_receipts(id) ON DELETE CASCADE;


--
-- Name: reconciliations reconciliations_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reconciliations
    ADD CONSTRAINT reconciliations_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id);


--
-- Name: reconciliations reconciliations_receipt_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reconciliations
    ADD CONSTRAINT reconciliations_receipt_id_fkey FOREIGN KEY (receipt_id) REFERENCES public.import_receipts(id);


--
-- Name: reconciliations reconciliations_receipt_line_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reconciliations
    ADD CONSTRAINT reconciliations_receipt_line_item_id_fkey FOREIGN KEY (receipt_line_item_id) REFERENCES public.receipt_line_items(id);


--
-- Name: reconciliations reconciliations_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reconciliations
    ADD CONSTRAINT reconciliations_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.camera_count_sessions(id);


--
-- PostgreSQL database dump complete
--

\unrestrict ebcymft97bAtX442GigdL0Y3mmmk2YyTLzgi7VEqc1sR99DwV6K447xnE9oVCHG

