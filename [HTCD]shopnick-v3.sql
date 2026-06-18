-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost:3306
-- Thời gian đã tạo: Th10 02, 2024 lúc 10:55 PM
-- Phiên bản máy phục vụ: 10.3.39-MariaDB-cll-lve
-- Phiên bản PHP: 8.3.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `accrecom_afk`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `affiliates`
--

CREATE TABLE `affiliates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `clicks` int(11) NOT NULL DEFAULT 0,
  `signups` int(11) NOT NULL DEFAULT 0,
  `username` varchar(255) NOT NULL,
  `purchases` int(11) NOT NULL DEFAULT 0,
  `commissions` int(11) NOT NULL DEFAULT 0,
  `total_deposit` int(11) NOT NULL DEFAULT 0,
  `total_item_buy` int(11) NOT NULL DEFAULT 0,
  `total_register` int(11) NOT NULL DEFAULT 0,
  `total_boost_buy` int(11) NOT NULL DEFAULT 0,
  `total_account_buy` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `affiliates`
--

INSERT INTO `affiliates` (`id`, `code`, `clicks`, `signups`, `username`, `purchases`, `commissions`, `total_deposit`, `total_item_buy`, `total_register`, `total_boost_buy`, `total_account_buy`, `created_at`, `updated_at`) VALUES
(1, 'Ju1DRTP4yGuE', 0, 0, 'admin123', 0, 0, 0, 0, 0, 0, 0, '2024-02-25 03:45:07', '2024-02-25 03:45:07');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `affiliate_users`
--

CREATE TABLE `affiliate_users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `affiliate_user` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `api_configs`
--

CREATE TABLE `api_configs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `api_configs`
--

INSERT INTO `api_configs` (`id`, `name`, `value`, `created_at`, `updated_at`) VALUES
(1, 'charging_card', '{\"fees\":{\"VIETTEL\":\"20\",\"VINAPHONE\":\"20\",\"MOBIFONE\":\"20\",\"ZING\":\"20\"},\"api_url\":\"https:\\/\\/gachthe1s.com\\/\",\"partner_id\":null,\"partner_key\":null}', '2023-11-17 17:31:35', '2024-03-16 09:06:42'),
(2, 'auth_google', '\"\"', '2023-12-21 20:08:44', '2023-12-21 20:08:44'),
(3, 'smtp_detail', '\"\"', '2023-12-23 13:12:01', '2023-12-23 13:12:01'),
(4, 'paypal', '\"\"', '2024-01-03 13:48:10', '2024-01-03 13:48:10'),
(5, 'web2m_vietcombank', '\"\"', '2024-01-07 21:26:57', '2024-01-07 21:26:57'),
(6, 'web2m_mbbank', '\"\"', '2024-01-08 20:49:58', '2024-01-08 20:49:58'),
(7, 'perfect_money', '\"\"', '2024-01-25 10:11:33', '2024-01-25 10:11:33'),
(8, 'web2m_acb', '{\"api_token\":null,\"account_number\":null,\"account_password\":null}', '2024-02-24 08:19:33', '2024-02-24 08:19:33'),
(9, 'fpayment', '\"\"', '2024-03-05 14:24:42', '2024-03-05 14:24:42');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `bank_accounts`
--

CREATE TABLE `bank_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `owner` varchar(255) NOT NULL,
  `number` varchar(255) NOT NULL,
  `branch` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `card_lists`
--

CREATE TABLE `card_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `serial` varchar(255) NOT NULL,
  `value` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `status` varchar(255) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `sys_note` varchar(255) DEFAULT NULL,
  `content` varchar(255) DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `request_id` varchar(255) DEFAULT NULL,
  `channel_charge` varchar(255) DEFAULT NULL,
  `transaction_code` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `_lft` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `username` varchar(255) NOT NULL,
  `priority` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `_lft`, `status`, `username`, `priority`, `created_at`, `updated_at`) VALUES
(1, 'Game Liên Quân Mobile', 'game-lien-quan-mobile', NULL, '1', 'Administrator', 1, '2024-01-25 10:02:30', '2024-01-25 10:02:30'),
(2, 'GAME FREE FIRE', 'game-free-fire', NULL, '1', 'admin123', 1, '2024-03-06 03:15:55', '2024-03-06 03:20:47'),
(3, 'GAME ROBLOX', 'game-roblox', NULL, '1', 'admin123', 1, '2024-03-06 03:29:09', '2024-03-06 03:29:09');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `category_v2_s`
--

CREATE TABLE `category_v2_s` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `_lft` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `username` varchar(255) NOT NULL,
  `priority` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `configs`
--

CREATE TABLE `configs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `domain` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `configs`
--

INSERT INTO `configs` (`id`, `name`, `value`, `domain`, `created_at`, `updated_at`) VALUES
(1, 'theme_custom', '{\"card_stats\":\"1\",\"product_info_type\":\"1\",\"buy_button_img\":\"_assets\\/images\\/stores\\/view-all.gif\",\"enable_custom_theme\":\"1\",\"show_thongbao\":\"1\",\"show_lsmua\":\"1\",\"show_banner\":\"1\",\"show_all_account_img\":\"1\",\"youtube\":\"wevvtw8kpPY\",\"background_image\":\"https:\\/\\/wallpapercave.com\\/wp\\/wp11165436.png\",\"minigame_pos\":\"bottom\",\"type\":\"theme_custom\",\"banner\":\"\\/uploads\\/24-02-2024\\/dd254c25-1f2d-4ee0-a1f0-dc16ad4ddaa3.jpg\"}', NULL, '2023-11-17 16:27:52', '2024-09-13 03:58:37'),
(2, 'shop_info', '{\"footer_text_1\":null,\"footer_text_2\":null,\"dashboard_text_1\":\"Shop B\\u00e1n Acc Game Gi\\u00e1 R\\u1ebb Uy T\\u00edn Ch\\u1ea5t L\\u01b0\\u1ee3ng\"}', NULL, '2023-11-17 16:27:52', '2024-03-16 09:09:58'),
(3, 'general', '{\"title\":\"Shop B\\u00e1n Acc Game Gi\\u00e1 R\\u1ebb Uy T\\u00edn Ch\\u1ea5t L\\u01b0\\u1ee3ng\",\"keywords\":\"Shop B\\u00e1n Acc Game Gi\\u00e1 R\\u1ebb Uy T\\u00edn Ch\\u1ea5t L\\u01b0\\u1ee3ng\",\"description\":\"Shop B\\u00e1n Acc Game Gi\\u00e1 R\\u1ebb Uy T\\u00edn Ch\\u1ea5t L\\u01b0\\u1ee3ng\",\"primary_color\":\"#3f8da6\",\"email\":null,\"captcha\":\"0\",\"captcha_site_key\":null,\"captcha_secret_key\":null,\"time_wait_free\":\"10\",\"max_ip_reg\":\"5\",\"rate_robux\":\"100\",\"comm_percent\":\"10\",\"logo_dark\":\"\\/uploads\\/16-03-2024\\/8ce6ebef-5d79-4314-a715-076934129635.png\",\"logo_share\":\"\\/uploads\\/16-03-2024\\/a4ce52c7-c62c-4524-b40d-853561c8965f.png\",\"logo_light\":\"\\/uploads\\/16-03-2024\\/e30e3917-132a-4a74-a45e-a52ffc7779dd.png\",\"favicon\":\"\\/uploads\\/16-03-2024\\/6b77b5ef-ab97-4430-bd60-f2d5e2eb7491.png\"}', NULL, '2023-11-17 16:27:52', '2024-09-13 04:01:33'),
(4, 'contact_info', '{\"email\":null,\"twitter\":null,\"discord\":null,\"facebook\":null,\"telegram\":null,\"phone_no\":null,\"instagram\":null}', NULL, '2023-11-17 16:27:52', '2024-03-16 09:05:40'),
(5, 'version_code', '5002', NULL, '2023-11-17 16:28:40', '2024-03-16 09:03:21'),
(6, 'mng_withdraw', '{\"unit\":\"Robux\",\"youtube_id\":null,\"min_withdraw\":80,\"max_withdraw\":10000}', NULL, '2023-11-17 17:18:59', '2024-03-05 12:33:40'),
(7, 'deposit_info', '{\"prefix\":\"NAPTIEN_T\\u00ean t\\u00e0i Kho\\u1ea3n\",\"discount\":0}', NULL, '2023-11-17 17:18:59', '2023-12-31 23:15:38'),
(8, 'deposit_port', '{\"card\":\"1\",\"bank\":\"1\",\"crypto\":\"1\",\"paypal\":\"1\",\"perfect_money\":\"1\"}', NULL, '2023-12-20 20:31:54', '2024-01-25 09:58:27'),
(9, 'affiliate_config', '{\"_token\":\"qmHdam4TcnmwtQ5XaqCDJ1NpbHv5zX8DyrcHzSQ8\",\"min_withdraw\":null,\"max_withdraw\":null,\"withdraw_status\":\"1\",\"type\":\"affiliate_config\"}', NULL, '2024-02-25 03:45:07', '2024-09-29 08:25:26'),
(10, 'telegram_config', NULL, NULL, '2024-03-16 09:03:25', '2024-03-16 09:03:25');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `groups`
--

CREATE TABLE `groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'account',
  `slug` varchar(255) NOT NULL,
  `descr` longtext DEFAULT NULL,
  `meta_seo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `descr_seo` longtext DEFAULT NULL,
  `sold` int(11) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `game_type` varchar(255) NOT NULL DEFAULT 'game-khac',
  `priority` int(11) NOT NULL DEFAULT 0,
  `username` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `groups`
--

INSERT INTO `groups` (`id`, `name`, `image`, `type`, `slug`, `descr`, `meta_seo`, `descr_seo`, `sold`, `status`, `game_type`, `priority`, `username`, `category_id`, `category_name`, `created_at`, `updated_at`) VALUES
(1, 'Liên Quân', '/uploads/06-03-2024/87f867d5-8feb-42d8-a7a6-59b7bfacbada.gif', 'account', 'lien-quan', '', '{\"title\":\"T\\u00e0i Kho\\u1ea3n - MUA NICK LI\\u00caN QU\\u00c2N GI\\u00c1 R\\u1eba\",\"keywords\":\"T\\u00e0i Kho\\u1ea3n - MUA NICK LI\\u00caN QU\\u00c2N GI\\u00c1 R\\u1eba\"}', '', 0, '1', 'game-khac', 1, 'Administrator', 1, 'Game Liên Quân Mobile', '2024-01-25 10:03:24', '2024-03-06 03:15:21'),
(2, 'ACC FREE FIRE', '/uploads/06-03-2024/978e5f99-297a-4487-b455-e65fe34c1e5c.gif', 'account', 'acc-free-fire', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 2, 'Game Free Fire', '2024-03-06 03:16:52', '2024-03-06 03:16:52'),
(3, 'ACC SEVER INDO', '/uploads/06-03-2024/0c125e61-9f0d-4681-91d2-f41ec53697ac.gif', 'account', 'e', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 2, 'GAME FREE FIRE', '2024-03-06 03:25:48', '2024-03-06 03:26:42'),
(4, 'ACC ROBLOX', '/uploads/06-03-2024/8e20494f-5cd5-4f69-926d-56f846a1cae0.gif', 'account', 'acc-roblox', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 3, 'GAME ROBLOX', '2024-03-06 03:29:37', '2024-03-06 03:29:37'),
(5, 'ACC FREE FIRE VIP', '/uploads/06-03-2024/cd929c8c-b8a8-403d-8170-e0cf5a540d52.gif', 'account', 'acc-free', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 2, 'GAME FREE FIRE', '2024-03-06 03:31:25', '2024-03-06 03:35:21'),
(6, 'THỬ VẬN MAY FREE FIRE', '/uploads/06-03-2024/4d72f9b5-0427-453a-80f3-360aab70519c.gif', 'account', 'thu-van-may-free-fire', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 2, 'GAME FREE FIRE', '2024-03-06 03:33:51', '2024-03-06 03:33:51'),
(7, 'ACC REG', '/uploads/06-03-2024/fe5ff03f-3e41-4941-ab21-9eb2264a9fe0.gif', 'account', 'acc-reg', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 1, 'Game Liên Quân Mobile', '2024-03-06 03:39:26', '2024-03-06 03:39:26'),
(8, 'THỬ VẬN MAY SƠ CẤP', '/uploads/06-03-2024/688ad813-8a9f-4be0-b2ae-9d215e918978.gif', 'account', 'thu-van-may-so-cap', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 1, 'Game Liên Quân Mobile', '2024-03-06 03:42:02', '2024-03-06 03:42:02'),
(9, 'THỬ VẬN MAY VIP 1', '/uploads/06-03-2024/90179afc-877f-46fb-8a81-4111dbbdf868.gif', 'account', 'thu-van-may-vip-1', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 1, 'Game Liên Quân Mobile', '2024-03-06 03:43:37', '2024-03-06 03:43:37'),
(10, 'ACC CÓ GOD - CDK - SOUL GUITAR', '/uploads/06-03-2024/bf69174d-c00b-42ba-ac63-74ab07e9ff21.gif', 'account', 'acc-co-god-cdk-soul-guitar', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 3, 'GAME ROBLOX', '2024-03-06 03:45:47', '2024-03-06 03:45:47'),
(11, 'ACC TỘC V4 RANDOM GEAR', '/uploads/06-03-2024/b1054cd1-a984-4d3a-9fc5-1945fa677439.gif', 'account', 'acc-toc-v4-random-gear', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 3, 'GAME ROBLOX', '2024-03-06 03:46:39', '2024-03-06 03:46:39'),
(12, 'RANDOM TRÁI ÁC QUỶ XỊN', '/uploads/06-03-2024/1ef3210f-c1e3-4ef5-983f-f47e0c90409e.gif', 'account', 'random-trai-ac-quy-xin', '', '{\"title\":null,\"keywords\":null}', '', 0, '1', 'game-khac', 0, 'admin123', 3, 'GAME ROBLOX', '2024-03-06 03:48:12', '2024-03-06 03:48:12');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `group_v2_s`
--

CREATE TABLE `group_v2_s` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'account',
  `slug` varchar(255) NOT NULL,
  `descr` longtext DEFAULT NULL,
  `meta_seo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `descr_seo` longtext DEFAULT NULL,
  `sold` int(11) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `game_type` varchar(255) NOT NULL DEFAULT 'game-khac',
  `priority` int(11) NOT NULL DEFAULT 0,
  `username` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `g_b_categories`
--

CREATE TABLE `g_b_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `_lft` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `username` varchar(255) NOT NULL,
  `priority` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `g_b_categories`
--

INSERT INTO `g_b_categories` (`id`, `name`, `slug`, `_lft`, `status`, `username`, `priority`, `created_at`, `updated_at`) VALUES
(8, 'CÀY THUÊ GAME', 'cay-thue-game', NULL, '1', 'Administrator', 0, '2024-01-25 10:01:12', '2024-03-06 03:58:57');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `g_b_groups`
--

CREATE TABLE `g_b_groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'account',
  `slug` varchar(255) NOT NULL,
  `descr` text DEFAULT NULL,
  `sold` int(11) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `priority` int(11) NOT NULL DEFAULT 0,
  `username` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `g_b_groups`
--

INSERT INTO `g_b_groups` (`id`, `name`, `image`, `type`, `slug`, `descr`, `sold`, `status`, `priority`, `username`, `category_id`, `category_name`, `created_at`, `updated_at`) VALUES
(13, 'cÀY THUÊ LIÊN QUÂN', '/uploads/06-03-2024/2945e170-e311-476a-80f2-efb7861e580e.gif', 'account', 'cay-thue-lien-quan-8378', NULL, 0, '1', 0, 'admin123', 8, 'CÀY THUÊ GAME', '2024-03-06 03:59:22', '2024-03-06 04:00:52'),
(14, 'CÀY THUÊ FREE FIRE', '/uploads/06-03-2024/5057f5fd-6e40-4b49-8067-10045d1884b5.gif', 'account', 'cay-thue-free-fire', NULL, 0, '1', 0, 'admin123', 8, 'CÀY THUÊ GAME', '2024-03-06 04:00:31', '2024-03-06 04:00:31'),
(15, 'CÀY THUÊ ROBLOX', '/uploads/06-03-2024/3d316c66-63ed-455b-b622-34fe55faa72e.gif', 'account', 'cay-thue-roblox', NULL, 0, '1', 0, 'admin123', 8, 'CÀY THUÊ GAME', '2024-03-06 04:01:18', '2024-03-06 04:01:18'),
(16, 'Cày thuê FiFA Online 4 (FO4)', '/uploads/06-03-2024/5397f54c-7760-4a2b-b661-bcd616434431.gif', 'account', 'cay-thue-fifa-online-4-fo4', NULL, 0, '1', 0, 'admin123', 8, 'CÀY THUÊ GAME', '2024-03-06 04:01:47', '2024-03-06 04:01:47');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `g_b_orders`
--

CREATE TABLE `g_b_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `input_user` varchar(255) NOT NULL,
  `input_pass` varchar(255) NOT NULL,
  `input_extra` varchar(500) NOT NULL,
  `payment` double NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Pending',
  `package_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `order_note` varchar(255) DEFAULT NULL,
  `admin_note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `g_b_packages`
--

CREATE TABLE `g_b_packages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `input` varchar(255) NOT NULL DEFAULT 'note',
  `price` double NOT NULL,
  `descr` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `priority` int(11) NOT NULL DEFAULT 0,
  `group_id` int(11) NOT NULL,
  `sold_count` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `g_b_packages`
--

INSERT INTO `g_b_packages` (`id`, `code`, `name`, `image`, `input`, `price`, `descr`, `status`, `priority`, `group_id`, `sold_count`, `created_at`, `updated_at`) VALUES
(139, '48341138', 'Minecraft TNT ( Loại PC )', NULL, 'note', 400000, 'có video hướng dẫn cách setup game\r\nhoặc mua trên shop rồi liên hệ admin setup game\r\ngiá đã được sale', 1, 0, 17, 0, '2024-03-06 04:49:53', '2024-03-06 04:49:53'),
(140, '33355834', 'Minecraft TNT ( Loại PC )', NULL, 'note', 400000, 'có video hướng dẫn cách setup game\r\nhoặc mua trên shop rồi liên hệ admin setup game\r\ngiá đã được sale', 1, 0, 17, 0, '2024-03-06 04:49:53', '2024-03-06 04:49:53');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `histories`
--

CREATE TABLE `histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(255) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `content` varchar(255) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `domain` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `histories`
--

INSERT INTO `histories` (`id`, `role`, `user_id`, `username`, `content`, `data`, `ip_address`, `domain`, `created_at`, `updated_at`) VALUES
(498, 'admin', 26, 'Administrator', 'Tạo vòng quay mới (Vòng Quay Nhập Học)', '[]', '42.116.185.194', NULL, '2024-01-25 10:00:19', '2024-01-25 10:00:19'),
(499, 'admin', 26, 'Administrator', 'Thêm danh mục cày thuê Cày thuê liên quân', '[]', '42.116.185.194', NULL, '2024-01-25 10:01:12', '2024-01-25 10:01:12'),
(500, 'admin', 26, 'Administrator', 'Thêm danh mục Game Liên Quân Mobile', '[]', '42.116.185.194', NULL, '2024-01-25 10:02:30', '2024-01-25 10:02:30'),
(501, 'admin', 26, 'Administrator', 'Thêm nhóm Liên Quân cho danh mục Game Liên Quân Mobile', '[]', '42.116.185.194', NULL, '2024-01-25 10:03:24', '2024-01-25 10:03:24'),
(502, 'admin', 26, 'Administrator', 'Thêm 1 sản phẩm cho nhóm Liên Quân', '[]', '42.116.185.194', NULL, '2024-01-25 10:05:04', '2024-01-25 10:05:04'),
(503, 'admin', 26, 'Administrator', 'Xóa tài khoản ngân hàng 9704150122240388 #1', '[]', '42.116.185.194', NULL, '2024-01-25 10:11:45', '2024-01-25 10:11:45'),
(504, 'user', 26, 'Administrator', 'Đăng nhập thành công qua WEB, số dư 0 ₫', '[]', '42.116.185.194', 'tools.dichvuvn.net', '2024-01-25 10:12:07', '2024-01-25 10:12:07'),
(505, 'admin', 27, 'admin123', 'Cập nhật vòng quay (Vòng Quay May Mắn)', '[]', '2405:4802:6ecd:3bb0:7da0:5dc4:13f6:db18', NULL, '2024-02-24 08:20:42', '2024-02-24 08:20:42'),
(506, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 0 ₫', '[]', '2405:4802:6ecd:3bb0:8952:503c:b3f3:f201', 'live.hethongcode.com', '2024-02-24 16:24:53', '2024-02-24 16:24:53'),
(507, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 0 ₫', '[]', '2405:4802:6ecd:3bb0:5595:46e3:e298:f1b0', 'live.hethongcode.com', '2024-02-25 03:36:46', '2024-02-25 03:36:46'),
(508, 'admin', 27, 'admin123', 'Tạo vòng quay mới (Vòng Quay Bạch Kim)', '[]', '2405:4802:6ecd:3bb0:5595:46e3:e298:f1b0', NULL, '2024-02-25 03:39:31', '2024-02-25 03:39:31'),
(509, 'admin', 27, 'admin123', 'Tạo vòng quay mới (Vòng Quay Bạch Kim)', '[]', '2405:4802:6ecd:3bb0:5595:46e3:e298:f1b0', NULL, '2024-02-25 03:39:32', '2024-02-25 03:39:32'),
(510, 'admin', 27, 'admin123', 'Cộng tiền thành công cho admin123 [plus-money]', '{\"amount\":\"100000\",\"reason\":null}', '2405:4802:6ecd:3bb0:5595:46e3:e298:f1b0', NULL, '2024-02-25 03:40:28', '2024-02-25 03:40:28'),
(511, 'admin', 27, 'admin123', 'Cập nhật giải thưởng vòng quay (Vòng Quay Bạch Kim)', '[]', '2405:4802:6ecd:3bb0:5595:46e3:e298:f1b0', NULL, '2024-02-25 03:41:26', '2024-02-25 03:41:26'),
(512, 'admin', 27, 'admin123', 'Cập nhật vòng quay (Vòng Quay Bạch Kim)', '[]', '2405:4802:6ecd:3bb0:5595:46e3:e298:f1b0', NULL, '2024-02-25 03:41:49', '2024-02-25 03:41:49'),
(513, 'admin', 27, 'admin123', 'Cập nhật giải thưởng vòng quay (Vòng Quay May Mắn)', '[]', '2405:4802:6ecd:3bb0:5595:46e3:e298:f1b0', NULL, '2024-02-25 03:43:56', '2024-02-25 03:43:56'),
(514, 'admin', 27, 'admin123', 'Cập nhật giải thưởng vòng quay (Vòng Quay May Mắn)', '[]', '2405:4802:6ecd:3bb0:5595:46e3:e298:f1b0', NULL, '2024-02-25 03:44:39', '2024-02-25 03:44:39'),
(515, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 10.000 ₫', '[]', '103.197.185.75', 'shopsllacc.click', '2024-03-05 11:43:21', '2024-03-05 11:43:21'),
(516, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 10.000 ₫', '[]', '59.153.228.139', 'shopsllacc.click', '2024-03-05 12:28:08', '2024-03-05 12:28:08'),
(517, 'admin', 27, 'admin123', 'Cộng tiền thành công cho admin123 [plus-money]', '{\"amount\":\"9000000000\",\"reason\":null}', '59.153.228.139', NULL, '2024-03-05 12:54:33', '2024-03-05 12:54:33'),
(518, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.999.970.000 ₫', '[]', '59.153.228.139', 'shopsllacc.click', '2024-03-05 14:06:52', '2024-03-05 14:06:52'),
(519, 'admin', 27, 'admin123', 'Thêm tài khoản 0942608336, ngân hàng momo', '[]', '59.153.228.139', NULL, '2024-03-05 14:22:28', '2024-03-05 14:22:28'),
(520, 'admin', 27, 'admin123', 'Thêm tài khoản đang update, ngân hàng PAYPAL', '[]', '59.153.228.139', NULL, '2024-03-05 14:26:20', '2024-03-05 14:26:20'),
(521, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.999.970.000 ₫', '[]', '59.153.240.172', 'shopsllacc.click', '2024-03-05 15:04:42', '2024-03-05 15:04:42'),
(522, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.999.970.000 ₫', '[]', '1.55.120.69', 'shopsllacc.click', '2024-03-05 15:31:14', '2024-03-05 15:31:14'),
(523, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.999.970.000 ₫', '[]', '1.55.120.69', 'shopsllacc.click', '2024-03-06 03:12:09', '2024-03-06 03:12:09'),
(524, 'admin', 27, 'admin123', 'Cập nhật nhóm Liên Quân', '[]', '1.55.120.69', NULL, '2024-03-06 03:12:54', '2024-03-06 03:12:54'),
(525, 'admin', 27, 'admin123', 'Cập nhật nhóm Liên Quân', '[]', '1.55.120.69', NULL, '2024-03-06 03:12:55', '2024-03-06 03:12:55'),
(526, 'admin', 27, 'admin123', 'Cập nhật nhóm Liên Quân', '[]', '1.55.120.69', NULL, '2024-03-06 03:15:21', '2024-03-06 03:15:21'),
(527, 'admin', 27, 'admin123', 'Thêm danh mục Game Free Fire', '[]', '1.55.120.69', NULL, '2024-03-06 03:15:55', '2024-03-06 03:15:55'),
(528, 'admin', 27, 'admin123', 'Cập nhật danh mục Game Free Fire', '[]', '1.55.120.69', NULL, '2024-03-06 03:16:11', '2024-03-06 03:16:11'),
(529, 'admin', 27, 'admin123', 'Thêm nhóm ACC FREE FIRE cho danh mục Game Free Fire', '[]', '1.55.120.69', NULL, '2024-03-06 03:16:52', '2024-03-06 03:16:52'),
(530, 'admin', 27, 'admin123', 'Cập nhật danh mục Game Liên Quân Mobile', '[]', '1.55.120.69', NULL, '2024-03-06 03:19:45', '2024-03-06 03:19:45'),
(531, 'admin', 27, 'admin123', 'Cập nhật danh mục Game Liên Quân Mobile', '[]', '1.55.120.69', NULL, '2024-03-06 03:20:04', '2024-03-06 03:20:04'),
(532, 'admin', 27, 'admin123', 'Cập nhật danh mục Game Liên Quân Mobile', '[]', '1.55.120.69', NULL, '2024-03-06 03:20:05', '2024-03-06 03:20:05'),
(533, 'admin', 27, 'admin123', 'Cập nhật danh mục ACC FREE FIRE', '[]', '1.55.120.69', NULL, '2024-03-06 03:20:31', '2024-03-06 03:20:31'),
(534, 'admin', 27, 'admin123', 'Cập nhật danh mục GAME FREE FIRE', '[]', '1.55.120.69', NULL, '2024-03-06 03:20:47', '2024-03-06 03:20:47'),
(535, 'admin', 27, 'admin123', '[V2] Thêm danh mục D', '[]', '1.55.120.69', NULL, '2024-03-06 03:21:24', '2024-03-06 03:21:24'),
(536, 'admin', 27, 'admin123', '[V2] Thêm danh mục D', '[]', '1.55.120.69', NULL, '2024-03-06 03:21:25', '2024-03-06 03:21:25'),
(537, 'admin', 27, 'admin123', '[V2] Xóa danh mục D', '[]', '1.55.120.69', NULL, '2024-03-06 03:21:56', '2024-03-06 03:21:56'),
(538, 'admin', 27, 'admin123', '[V2] Xóa danh mục D', '[]', '1.55.120.69', NULL, '2024-03-06 03:22:00', '2024-03-06 03:22:00'),
(539, 'admin', 27, 'admin123', 'Thêm nhóm Ê cho danh mục GAME FREE FIRE', '[]', '1.55.120.69', NULL, '2024-03-06 03:25:48', '2024-03-06 03:25:48'),
(540, 'admin', 27, 'admin123', 'Cập nhật nhóm ACC SEVER INDO', '[]', '1.55.120.69', NULL, '2024-03-06 03:26:42', '2024-03-06 03:26:42'),
(541, 'admin', 27, 'admin123', 'Thêm danh mục GAME ROBLOX', '[]', '1.55.120.69', NULL, '2024-03-06 03:29:09', '2024-03-06 03:29:09'),
(542, 'admin', 27, 'admin123', 'Thêm nhóm ACC ROBLOX cho danh mục GAME ROBLOX', '[]', '1.55.120.69', NULL, '2024-03-06 03:29:37', '2024-03-06 03:29:37'),
(543, 'admin', 27, 'admin123', 'Thêm nhóm ACC FREE cho danh mục GAME FREE FIRE', '[]', '1.55.120.69', NULL, '2024-03-06 03:31:25', '2024-03-06 03:31:25'),
(544, 'admin', 27, 'admin123', 'Cập nhật nhóm ACC FREE FIRE GIÁ RẺ', '[]', '1.55.120.69', NULL, '2024-03-06 03:31:42', '2024-03-06 03:31:42'),
(545, 'admin', 27, 'admin123', 'Thêm nhóm THỬ VẬN MAY FREE FIRE cho danh mục GAME FREE FIRE', '[]', '1.55.120.69', NULL, '2024-03-06 03:33:51', '2024-03-06 03:33:51'),
(546, 'admin', 27, 'admin123', 'Cập nhật nhóm ACC FREE FIRE VIP', '[]', '1.55.120.69', NULL, '2024-03-06 03:35:21', '2024-03-06 03:35:21'),
(547, 'admin', 27, 'admin123', 'Thêm nhóm ACC REG cho danh mục Game Liên Quân Mobile', '[]', '1.55.120.69', NULL, '2024-03-06 03:39:26', '2024-03-06 03:39:26'),
(548, 'admin', 27, 'admin123', 'Thêm nhóm THỬ VẬN MAY SƠ CẤP cho danh mục Game Liên Quân Mobile', '[]', '1.55.120.69', NULL, '2024-03-06 03:42:02', '2024-03-06 03:42:02'),
(549, 'admin', 27, 'admin123', 'Thêm nhóm THỬ VẬN MAY VIP 1 cho danh mục Game Liên Quân Mobile', '[]', '1.55.120.69', NULL, '2024-03-06 03:43:37', '2024-03-06 03:43:37'),
(550, 'admin', 27, 'admin123', 'Thêm nhóm ACC CÓ GOD - CDK - SOUL GUITAR cho danh mục GAME ROBLOX', '[]', '1.55.120.69', NULL, '2024-03-06 03:45:47', '2024-03-06 03:45:47'),
(551, 'admin', 27, 'admin123', 'Thêm nhóm ACC TỘC V4 RANDOM GEAR cho danh mục GAME ROBLOX', '[]', '1.55.120.69', NULL, '2024-03-06 03:46:39', '2024-03-06 03:46:39'),
(552, 'admin', 27, 'admin123', 'Thêm nhóm RANDOM TRÁI ÁC QUỶ XỊN cho danh mục GAME ROBLOX', '[]', '1.55.120.69', NULL, '2024-03-06 03:48:12', '2024-03-06 03:48:12'),
(553, 'admin', 27, 'admin123', 'Cập nhật giải thưởng vòng quay (Vòng Quay Bạch Kim)', '[]', '1.55.120.69', NULL, '2024-03-06 03:50:37', '2024-03-06 03:50:37'),
(554, 'admin', 27, 'admin123', 'Cập nhật vòng quay (Vòng Quay Bạch Kim)', '[]', '1.55.120.69', NULL, '2024-03-06 03:51:00', '2024-03-06 03:51:00'),
(555, 'admin', 27, 'admin123', 'Cập nhật vòng quay (Vòng Quay NICK VIP)', '[]', '1.55.120.69', NULL, '2024-03-06 03:52:20', '2024-03-06 03:52:20'),
(556, 'admin', 27, 'admin123', 'Cập nhật vòng quay (Vòng Quay kim Cương)', '[]', '1.55.120.69', NULL, '2024-03-06 03:55:25', '2024-03-06 03:55:25'),
(557, 'admin', 27, 'admin123', 'Cập nhật vòng quay (Vòng Quay kim Cương)', '[]', '1.55.120.69', NULL, '2024-03-06 03:56:04', '2024-03-06 03:56:04'),
(558, 'admin', 27, 'admin123', 'Cập nhật vòng quay (Vòng Quay kim Cương)', '[]', '1.55.120.69', NULL, '2024-03-06 03:56:19', '2024-03-06 03:56:19'),
(559, 'admin', 27, 'admin123', 'Cập nhật danh mục cày thuê CÀY THUÊ GAME', '[]', '1.55.120.69', NULL, '2024-03-06 03:58:57', '2024-03-06 03:58:57'),
(560, 'admin', 27, 'admin123', 'Thêm nhóm vật phẩm cÀY THUÊ LIÊN QUÂN cho danh mục CÀY THUÊ GAME', '[]', '1.55.120.69', NULL, '2024-03-06 03:59:22', '2024-03-06 03:59:22'),
(561, 'admin', 27, 'admin123', 'Thêm nhóm vật phẩm CÀY THUÊ FREE FIRE cho danh mục CÀY THUÊ GAME', '[]', '1.55.120.69', NULL, '2024-03-06 04:00:31', '2024-03-06 04:00:31'),
(562, 'admin', 27, 'admin123', 'Cập nhật nhóm vật phẩm cÀY THUÊ LIÊN QUÂN', '[]', '1.55.120.69', NULL, '2024-03-06 04:00:52', '2024-03-06 04:00:52'),
(563, 'admin', 27, 'admin123', 'Thêm nhóm vật phẩm CÀY THUÊ ROBLOX cho danh mục CÀY THUÊ GAME', '[]', '1.55.120.69', NULL, '2024-03-06 04:01:18', '2024-03-06 04:01:18'),
(564, 'admin', 27, 'admin123', 'Thêm nhóm vật phẩm Cày thuê FiFA Online 4 (FO4) cho danh mục CÀY THUÊ GAME', '[]', '1.55.120.69', NULL, '2024-03-06 04:01:47', '2024-03-06 04:01:47'),
(565, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.999.860.000 ₫', '[]', '59.153.226.149', 'shopsllacc.click', '2024-03-06 04:39:42', '2024-03-06 04:39:42'),
(566, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.999.860.000 ₫', '[]', '1.55.120.69', 'shopsllacc.click', '2024-03-06 04:41:04', '2024-03-06 04:41:04'),
(567, 'admin', 27, 'admin123', 'Thêm danh mục cày thuê Bán Game Live Minecraft Tiktok', '[]', '59.153.226.149', NULL, '2024-03-06 04:42:44', '2024-03-06 04:42:44'),
(568, 'admin', 27, 'admin123', 'Thêm nhóm vật phẩm Minecraft Tnt Pc cho danh mục Bán Game Live Minecraft Tiktok', '[]', '59.153.226.149', NULL, '2024-03-06 04:45:45', '2024-03-06 04:45:45'),
(569, 'admin', 27, 'admin123', 'Thêm gói dịch vụ cày thuê Minecraft TNT ( Loại PC )', '[]', '59.153.226.149', NULL, '2024-03-06 04:49:53', '2024-03-06 04:49:53'),
(570, 'admin', 27, 'admin123', 'Thêm gói dịch vụ cày thuê Minecraft TNT ( Loại PC )', '[]', '59.153.226.149', NULL, '2024-03-06 04:49:53', '2024-03-06 04:49:53'),
(571, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.999.860.000 ₫', '[]', '59.153.226.149', 'shopsllacc.click', '2024-03-06 04:51:05', '2024-03-06 04:51:05'),
(572, 'admin', 27, 'admin123', '[V2] Thêm danh mục Bán Game Live Minecraft(PC)', '[]', '59.153.226.149', NULL, '2024-03-06 04:52:25', '2024-03-06 04:52:25'),
(573, 'admin', 27, 'admin123', '[V2] Thêm nhóm Minecraft TNT (PC) cho danh mục Bán Game Live Minecraft(PC)', '[]', '59.153.226.149', NULL, '2024-03-06 04:53:57', '2024-03-06 04:53:57'),
(574, 'admin', 27, 'admin123', 'Xóa nhóm vật phẩm Minecraft Tnt Pc', '[]', '59.153.226.149', NULL, '2024-03-06 05:00:54', '2024-03-06 05:00:54'),
(575, 'admin', 27, 'admin123', 'Xóa danh mục cày thuê Bán Game Live Minecraft Tiktok', '[]', '59.153.226.149', NULL, '2024-03-06 05:01:00', '2024-03-06 05:01:00'),
(576, 'admin', 27, 'admin123', 'Thêm danh mục Live Minecraft', '[]', '59.153.226.149', NULL, '2024-03-06 05:52:49', '2024-03-06 05:52:49'),
(577, 'admin', 27, 'admin123', 'Cập nhật danh mục Live Minecraft', '[]', '59.153.226.149', NULL, '2024-03-06 05:53:36', '2024-03-06 05:53:36'),
(578, 'admin', 27, 'admin123', 'Thêm nhóm Minecraft Live cho danh mục Live Minecraft', '[]', '59.153.226.149', NULL, '2024-03-06 05:57:14', '2024-03-06 05:57:14'),
(579, 'admin', 27, 'admin123', 'Cập nhật nhóm Minecraft Live', '[]', '59.153.226.149', NULL, '2024-03-06 06:00:37', '2024-03-06 06:00:37'),
(580, 'admin', 27, 'admin123', 'Thêm 2 sản phẩm cho nhóm Minecraft Live', '[]', '59.153.226.149', NULL, '2024-03-06 06:08:42', '2024-03-06 06:08:42'),
(581, 'admin', 27, 'admin123', 'Xóa sản phẩm #32683884', '[]', '59.153.226.149', NULL, '2024-03-06 06:08:59', '2024-03-06 06:08:59'),
(582, 'admin', 27, 'admin123', 'Cập nhật sản phẩm #43003827', '[]', '59.153.226.149', NULL, '2024-03-06 06:09:36', '2024-03-06 06:09:36'),
(583, 'admin', 27, 'admin123', '[V2] Xóa nhóm Minecraft TNT (PC)', '[]', '59.153.226.149', NULL, '2024-03-06 06:10:47', '2024-03-06 06:10:47'),
(584, 'admin', 27, 'admin123', '[V2] Xóa danh mục Bán Game Live Minecraft(PC)', '[]', '59.153.226.149', NULL, '2024-03-06 06:10:54', '2024-03-06 06:10:54'),
(585, 'admin', 27, 'admin123', 'Cập nhật sản phẩm #43003827', '[]', '59.153.226.149', NULL, '2024-03-06 06:11:14', '2024-03-06 06:11:14'),
(586, 'admin', 27, 'admin123', 'Thêm 1 sản phẩm cho nhóm Minecraft Live', '[]', '59.153.226.149', NULL, '2024-03-06 06:30:35', '2024-03-06 06:30:35'),
(587, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.999.850.000 ₫', '[]', '27.68.137.82', 'shopsllacc.click', '2024-03-06 11:24:09', '2024-03-06 11:24:09'),
(588, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.999.850.000 ₫', '[]', '59.153.240.44', 'shopsllacc.click', '2024-03-07 12:58:12', '2024-03-07 12:58:12'),
(589, 'admin', 27, 'admin123', 'Cập nhật danh mục Live Minecraft', '[]', '59.153.251.226', NULL, '2024-03-08 05:04:45', '2024-03-08 05:04:45'),
(590, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.995.350.000 ₫', '[]', '1.55.120.87', 'shopsllacc.click', '2024-03-14 08:17:07', '2024-03-14 08:17:07'),
(591, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.995.350.000 ₫', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', 'live.hethongcode.com', '2024-03-16 09:03:04', '2024-03-16 09:03:04'),
(592, 'admin', 27, 'admin123', 'Xóa tài khoản ngân hàng đang update #3', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', NULL, '2024-03-16 09:07:06', '2024-03-16 09:07:06'),
(593, 'admin', 27, 'admin123', 'Xóa tài khoản ngân hàng 0942608336 #2', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', NULL, '2024-03-16 09:07:10', '2024-03-16 09:07:10'),
(594, 'admin', 27, 'admin123', 'Xóa sản phẩm #1', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', NULL, '2024-03-16 09:08:00', '2024-03-16 09:08:00'),
(595, 'admin', 27, 'admin123', 'Xóa sản phẩm #2', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', NULL, '2024-03-16 09:08:27', '2024-03-16 09:08:27'),
(596, 'admin', 27, 'admin123', 'Xóa sản phẩm #43003827', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', NULL, '2024-03-16 09:08:33', '2024-03-16 09:08:33'),
(597, 'admin', 27, 'admin123', 'Xóa nhóm Minecraft Live', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', NULL, '2024-03-16 09:08:41', '2024-03-16 09:08:41'),
(598, 'admin', 27, 'admin123', 'Xóa danh mục Live Minecraft', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', NULL, '2024-03-16 09:08:46', '2024-03-16 09:08:46'),
(599, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.995.350.000 ₫', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', 'live.hethongcode.com', '2024-03-16 09:26:19', '2024-03-16 09:26:19'),
(600, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.995.320.000 ₫', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', 'live.hethongcode.com', '2024-03-16 09:28:47', '2024-03-16 09:28:47'),
(601, 'admin', 27, 'admin123', 'Cộng tiền thành công cho admin123 [plus-money]', '{\"amount\":\"1000000\",\"reason\":null}', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', NULL, '2024-03-16 09:30:38', '2024-03-16 09:30:38'),
(602, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.996.290.000 ₫', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', 'live.hethongcode.com', '2024-03-16 09:37:23', '2024-03-16 09:37:23'),
(603, 'admin', 27, 'admin123', 'Cộng tiền thành công cho admin123 [plus-money]', '{\"amount\":\"1000000\",\"reason\":\"gg\"}', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', NULL, '2024-03-16 09:39:18', '2024-03-16 09:39:18'),
(604, 'admin', 27, 'admin123', 'Cập nhật giải thưởng vòng quay (Vòng Quay NICK VIP)', '[]', '2405:4802:95d0:dd64:4c95:cc93:73fa:e2ce', NULL, '2024-03-16 09:39:39', '2024-03-16 09:39:39'),
(605, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '2401:d800:960f:62d4:4d0:d9ea:1da4:8e55', 'afk.hethongcode.com', '2024-09-13 03:55:05', '2024-09-13 03:55:05'),
(606, 'admin', 27, 'admin123', 'Cập nhật thông tin của admin123 [update-info]', '{\"role\":\"admin\",\"email\":\"admin@gmail.com\",\"status\":\"active\",\"password\":\"$2y$10$A2qLqXdrndiz5hZeh52OMuxREJabj\\/uXqMkFysZ1WpQJOx4NIpZUa\",\"balance_1\":\"10\"}', '2401:d800:960f:62d4:4d0:d9ea:1da4:8e55', NULL, '2024-09-13 04:00:20', '2024-09-13 04:00:20'),
(607, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '171.244.219.196', 'afk.hethongcode.com', '2024-09-28 01:41:49', '2024-09-28 01:41:49'),
(608, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"0\"}', '171.244.219.196', NULL, '2024-09-28 01:42:24', '2024-09-28 01:42:24'),
(609, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"54\"}', '171.244.219.196', NULL, '2024-09-28 01:42:30', '2024-09-28 01:42:30'),
(610, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '171.225.185.3', 'afk.hethongcode.com', '2024-09-29 08:21:49', '2024-09-29 08:21:49'),
(611, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"accounting\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"54\"}', '171.225.185.3', NULL, '2024-09-29 08:22:10', '2024-09-29 08:22:10'),
(612, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"accounting\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"54\"}', '171.225.185.3', NULL, '2024-09-29 08:22:11', '2024-09-29 08:22:11'),
(613, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"54\"}', '171.225.185.3', NULL, '2024-09-29 08:22:23', '2024-09-29 08:22:23'),
(614, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"54\"}', '171.225.185.3', NULL, '2024-09-29 08:22:25', '2024-09-29 08:22:25'),
(615, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"54\"}', '171.225.185.3', NULL, '2024-09-29 08:22:25', '2024-09-29 08:22:25'),
(616, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"54\"}', '171.225.185.3', NULL, '2024-09-29 08:22:25', '2024-09-29 08:22:25'),
(617, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"54\"}', '171.225.185.3', NULL, '2024-09-29 08:22:26', '2024-09-29 08:22:26'),
(618, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"54\"}', '171.225.185.3', NULL, '2024-09-29 08:22:26', '2024-09-29 08:22:26'),
(619, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"5\"}', '171.225.185.3', NULL, '2024-09-29 08:23:11', '2024-09-29 08:23:11'),
(620, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"5\"}', '171.225.185.3', NULL, '2024-09-29 08:23:11', '2024-09-29 08:23:11'),
(621, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"5\"}', '171.225.185.3', NULL, '2024-09-29 08:23:12', '2024-09-29 08:23:12'),
(622, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"5\"}', '171.225.185.3', NULL, '2024-09-29 08:23:13', '2024-09-29 08:23:13'),
(623, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"5\"}', '171.225.185.3', NULL, '2024-09-29 08:23:13', '2024-09-29 08:23:13'),
(624, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"5\"}', '171.225.185.3', NULL, '2024-09-29 08:23:13', '2024-09-29 08:23:13'),
(625, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"partner\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"5\"}', '171.225.185.3', NULL, '2024-09-29 08:23:15', '2024-09-29 08:23:15'),
(626, 'admin', 27, 'admin123', 'Cộng tiền thành công cho test122 [plus-money]', '{\"amount\":\"10000\",\"reason\":null}', '171.225.185.3', NULL, '2024-09-29 08:23:40', '2024-09-29 08:23:40'),
(627, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '171.225.185.3', 'afk.hethongcode.com', '2024-09-29 08:23:53', '2024-09-29 08:23:53'),
(628, 'admin', 27, 'admin123', 'Cập nhật thông tin của test122 [update-info]', '{\"role\":\"accounting\",\"email\":\"demo1232@gmail.com\",\"status\":\"active\",\"balance_1\":\"5\"}', '171.225.185.3', NULL, '2024-09-29 08:24:15', '2024-09-29 08:24:15'),
(629, 'user', 29, 'test122', 'Đăng nhập thành công qua WEB, số dư 10.000 ₫', '[]', '171.225.185.3', 'afk.hethongcode.com', '2024-09-29 08:24:38', '2024-09-29 08:24:38'),
(630, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '171.225.185.3', 'afk.hethongcode.com', '2024-09-29 08:25:02', '2024-09-29 08:25:02'),
(631, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '171.225.185.3', 'afk.hethongcode.com', '2024-09-29 15:41:57', '2024-09-29 15:41:57'),
(632, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '116.98.63.197', 'afk.hethongcode.com', '2024-09-30 19:35:12', '2024-09-30 19:35:12'),
(633, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '117.2.240.182', 'afk.hethongcode.com', '2024-10-02 07:26:32', '2024-10-02 07:26:32'),
(634, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '171.225.184.73', 'afk.hethongcode.com', '2024-10-22 16:05:24', '2024-10-22 16:05:24'),
(635, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '203.205.50.198', 'afk.hethongcode.com', '2024-10-25 09:19:50', '2024-10-25 09:19:50'),
(636, 'user', 27, 'admin123', 'Đăng nhập thành công qua WEB, số dư 8.997.280.000 ₫', '[]', '171.225.185.51', 'afk.hethongcode.com', '2024-11-02 13:31:56', '2024-11-02 13:31:56'),
(637, 'admin', 27, 'admin123', 'Thêm danh mục vật phẩm W', '[]', '171.225.185.51', NULL, '2024-11-02 14:23:33', '2024-11-02 14:23:33'),
(638, 'admin', 27, 'admin123', 'Thêm nhóm vật phẩm Hi cho danh mục W', '[]', '171.225.185.51', NULL, '2024-11-02 14:24:08', '2024-11-02 14:24:08'),
(639, 'admin', 27, 'admin123', '[ITEMS] Thêm sản phẩm v vào nhóm Hi', '[]', '171.225.185.51', NULL, '2024-11-02 15:51:45', '2024-11-02 15:51:45');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ingames`
--

CREATE TABLE `ingames` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `invoices`
--

CREATE TABLE `invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `amount` bigint(20) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `trans_id` varchar(255) DEFAULT NULL,
  `currency` varchar(255) NOT NULL DEFAULT 'VND',
  `request_id` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `payment_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `expired_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `item_categories`
--

CREATE TABLE `item_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `_lft` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `username` varchar(255) NOT NULL,
  `priority` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `item_categories`
--

INSERT INTO `item_categories` (`id`, `name`, `slug`, `_lft`, `status`, `username`, `priority`, `created_at`, `updated_at`) VALUES
(5, 'W', 'w', NULL, '1', 'admin123', 0, '2024-11-02 14:23:33', '2024-11-02 14:23:33');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `item_data`
--

CREATE TABLE `item_data` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'item',
  `code` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `price` double NOT NULL DEFAULT 0,
  `robux` int(11) NOT NULL DEFAULT 0,
  `discount` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `sold_count` int(11) NOT NULL DEFAULT 0,
  `highlights` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `currency` varchar(255) NOT NULL DEFAULT 'VND',
  `description` longtext DEFAULT NULL,
  `extra_data` varchar(255) DEFAULT NULL,
  `priority` int(11) NOT NULL DEFAULT 0,
  `group_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `ingame_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `item_groups`
--

CREATE TABLE `item_groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'account',
  `slug` varchar(255) NOT NULL,
  `descr` text DEFAULT NULL,
  `sold` int(11) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `priority` int(11) NOT NULL DEFAULT 0,
  `username` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `category_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `item_orders`
--

CREATE TABLE `item_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'item',
  `code` varchar(255) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `robux` int(11) NOT NULL DEFAULT 0,
  `rate_robux` int(11) NOT NULL DEFAULT 0,
  `payment` int(11) NOT NULL DEFAULT 0,
  `discount` int(11) NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'Pending',
  `input_user` varchar(255) DEFAULT NULL,
  `input_pass` varchar(255) DEFAULT NULL,
  `input_auth` varchar(255) DEFAULT NULL,
  `input_ingame` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `admin_note` varchar(255) DEFAULT NULL,
  `order_note` varchar(255) DEFAULT NULL,
  `extra_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `user_id` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `list_items`
--

CREATE TABLE `list_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'account',
  `code` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `cost` double NOT NULL DEFAULT 0,
  `price` double NOT NULL DEFAULT 0,
  `domain` varchar(255) DEFAULT NULL,
  `discount` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `list_image` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `currency` varchar(255) NOT NULL DEFAULT 'VND',
  `description` longtext DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `extra_data` varchar(255) DEFAULT NULL,
  `highlights` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `priority` int(11) NOT NULL DEFAULT 0,
  `list_skin` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `raw_skins` text DEFAULT NULL,
  `list_champ` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `raw_champions` text DEFAULT NULL,
  `cf_the_loai` varchar(255) DEFAULT NULL,
  `cf_vip_ingame` int(11) DEFAULT NULL,
  `cf_vip_amount` int(11) NOT NULL DEFAULT 0,
  `group_id` int(11) NOT NULL,
  `buyer_name` varchar(255) DEFAULT NULL,
  `buyer_code` varchar(255) DEFAULT NULL,
  `buyer_paym` double NOT NULL DEFAULT 0,
  `buyer_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `list_item_archives`
--

CREATE TABLE `list_item_archives` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `extra_data` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `list_item_v2_s`
--

CREATE TABLE `list_item_v2_s` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'account',
  `code` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `cost` double NOT NULL DEFAULT 0,
  `price` double NOT NULL DEFAULT 0,
  `discount` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `list_image` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `description` longtext DEFAULT NULL,
  `extra_data` varchar(255) DEFAULT NULL,
  `highlights` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `priority` int(11) NOT NULL DEFAULT 0,
  `group_id` int(11) NOT NULL,
  `resource_code` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2014_10_12_100000_create_password_resets_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2023_07_25_182626_create_configs_table', 1),
(7, '2023_07_25_182939_create_api_configs_table', 1),
(8, '2023_07_25_205042_create_notifications_table', 1),
(9, '2023_07_27_141621_create_histories_table', 1),
(10, '2023_07_27_165146_create_transactions_table', 1),
(11, '2023_07_28_201434_create_bank_accounts_table', 1),
(12, '2023_07_30_090744_create_invoices_table', 1),
(13, '2023_07_30_172801_create_posts_table', 1),
(14, '2023_07_30_204908_create_categories_table', 1),
(15, '2023_07_30_212509_create_groups_table', 1),
(16, '2023_07_30_231608_create_list_items_table', 1),
(17, '2023_07_31_003930_create_card_lists_table', 1),
(18, '2023_08_25_203135_create_item_categories_table', 1),
(19, '2023_08_25_203225_create_item_groups_table', 1),
(20, '2023_08_25_203317_create_item_data_table', 1),
(21, '2023_08_25_203409_create_item_orders_table', 1),
(22, '2023_08_26_145954_create_g_b_categories_table', 1),
(23, '2023_08_26_145958_create_g_b_groups_table', 1),
(24, '2023_08_26_150004_create_g_b_packages_table', 1),
(25, '2023_08_26_150008_create_g_b_orders_table', 1),
(26, '2023_10_17_182536_create_list_item_archives_table', 1),
(27, '2023_10_21_192813_create_group_v2_s_table', 1),
(28, '2023_10_21_192839_create_category_v2_s_table', 1),
(29, '2023_10_21_192850_create_list_item_v2_s_table', 1),
(30, '2023_10_21_193944_create_resource_v2_s_table', 1),
(31, '2023_11_02_174007_create_spin_quests_table', 1),
(32, '2023_11_02_174138_create_spin_quest_logs_table', 1),
(33, '2023_11_05_174916_create_withdraw_logs_table', 1),
(34, '2023_10_30_173059_create_wallet_logs_table', 2),
(35, '2024_01_24_232116_create_affiliates_table', 2),
(36, '2024_01_25_153939_create_affiliate_users_table', 2),
(37, '2024_03_13_231822_create_ingames_table', 3);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `value` longtext DEFAULT NULL,
  `domain` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `notifications`
--

INSERT INTO `notifications` (`id`, `name`, `type`, `value`, `domain`, `created_at`, `updated_at`) VALUES
(1, 'home_dashboard', NULL, '<h2 style=\"text-align:center;\">Chào Mừng Mọi Người Đã Đến Với Shop Của Chúng Tôi</h2>\n\n<p> </p>\n\n<p>                                                                                 </p>', NULL, '2023-11-17 16:27:52', '2024-09-13 04:10:42'),
(2, 'modal_dashboard', NULL, '<p> </p>\n\n<h2>                                                  Shop Bán Acc Game Giá Rẻ Uy Tín Chất Lượng</h2>', NULL, '2023-11-17 16:27:52', '2024-03-16 09:11:32'),
(3, 'header_script', NULL, NULL, NULL, '2023-11-17 16:27:52', '2024-03-05 12:43:11'),
(4, 'footer_script', NULL, NULL, NULL, '2023-11-17 16:27:52', '2024-03-05 12:42:02'),
(5, 'page_deposit', NULL, '', NULL, '2023-11-17 17:31:45', '2024-03-16 09:45:35'),
(6, 'page_affiliate', NULL, '', NULL, '2024-02-25 03:45:07', '2024-02-25 03:45:07'),
(7, 'page_account_info', NULL, '', NULL, '2024-03-08 02:44:42', '2024-03-08 02:44:42');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(2, 'App\\Models\\User', 2, 'access_token', '630c140c5022da9c95fea1506eeb7e4fdd74ab2096e55d7643d45322252fbfd8', '[\"*\"]', NULL, NULL, '2023-12-20 20:38:31', '2023-12-20 20:38:31'),
(3, 'App\\Models\\User', 3, 'access_token', 'f18a195241d61a0c9b6c42c118ffcab6354a89bb029077eb2003e19643b18a0f', '[\"*\"]', '2024-01-09 11:19:24', NULL, '2023-12-23 16:20:53', '2024-01-09 11:19:24'),
(4, 'App\\Models\\User', 4, 'access_token', '37fea5df44f36092ff42362f39e81d464ffabe47d0b0b0463eb6217309db1137', '[\"*\"]', '2024-01-19 10:59:54', NULL, '2023-12-25 14:15:18', '2024-01-19 10:59:54'),
(5, 'App\\Models\\User', 5, 'access_token', '75aed6192098dab3e78aebbd143ed499a170aa1915d445f4cc4902a79e6a63be', '[\"*\"]', NULL, NULL, '2023-12-30 16:16:43', '2023-12-30 16:16:43'),
(6, 'App\\Models\\User', 6, 'access_token', 'bb5ea57eb7dc605d95b43797759db8d8353f9e2d4a42a4b6bac427af4f24a8e0', '[\"*\"]', NULL, NULL, '2023-12-31 23:24:41', '2023-12-31 23:24:41'),
(7, 'App\\Models\\User', 7, 'access_token', '93b081354d5af50e3c857faadd8e8bbe113ce32d54f33fdac0ebe423d88d1912', '[\"*\"]', NULL, NULL, '2024-01-03 17:26:02', '2024-01-03 17:26:02'),
(8, 'App\\Models\\User', 8, 'access_token', 'b257c4e5f65e339433059367a3d078a58ddf5722e019a56513e3b2bc98f00da5', '[\"*\"]', '2024-01-19 11:22:45', NULL, '2024-01-03 23:33:01', '2024-01-19 11:22:45'),
(9, 'App\\Models\\User', 9, 'access_token', '87d92cfc530e96ab5f790b6895a406c1058fab7fdb2200cd1477e500c306d999', '[\"*\"]', '2024-01-04 19:06:02', NULL, '2024-01-04 19:00:41', '2024-01-04 19:06:02'),
(10, 'App\\Models\\User', 10, 'access_token', 'e80e831914cc7ebe49e3fdb5a4f9e90ecb4113c3f180826d805af773ea52fe75', '[\"*\"]', '2024-01-07 14:02:38', NULL, '2024-01-04 19:08:52', '2024-01-07 14:02:38'),
(11, 'App\\Models\\User', 11, 'access_token', 'e8e497b3636093c3e9cbeba160b0f68e5fa347389db4e3c50bb3b1a95d9274ab', '[\"*\"]', '2024-01-08 20:25:37', NULL, '2024-01-05 19:31:03', '2024-01-08 20:25:37'),
(12, 'App\\Models\\User', 12, 'access_token', '92f07a700dddb4f7fbd63e4f2849be564baa171f68cbbc08aeb089ba4e621e2f', '[\"*\"]', '2024-01-07 21:24:46', NULL, '2024-01-06 17:04:24', '2024-01-07 21:24:46'),
(13, 'App\\Models\\User', 13, 'access_token', '41ce4852e1e5af6b5768738c7d892208f4094268d2624471ec81f26319ad0601', '[\"*\"]', '2024-01-09 19:43:01', NULL, '2024-01-07 14:00:40', '2024-01-09 19:43:01'),
(14, 'App\\Models\\User', 14, 'access_token', '0c5dcf5e89c818cfae948984034aa0cb1c054f3707f3c513a51d7cca7958dde7', '[\"*\"]', '2024-01-07 21:06:06', NULL, '2024-01-07 21:01:39', '2024-01-07 21:06:06'),
(15, 'App\\Models\\User', 15, 'access_token', '489df4188b5534169f2f95f9e9bda9f2dee26c954f3e13f5d1ee426c1cd2e8ce', '[\"*\"]', NULL, NULL, '2024-01-07 23:14:32', '2024-01-07 23:14:32'),
(16, 'App\\Models\\User', 16, 'access_token', '71e82066f24c42df080eb7aae4c4c863a2c33a788601da3737851ccf11c4e8c6', '[\"*\"]', '2024-01-08 18:31:45', NULL, '2024-01-08 18:15:26', '2024-01-08 18:31:45'),
(17, 'App\\Models\\User', 17, 'access_token', '37881d0730ac9b1b5ee2c09bc85f46d7d15c95446eb380a856ea72608e743e8b', '[\"*\"]', '2024-01-17 19:26:02', NULL, '2024-01-08 18:25:28', '2024-01-17 19:26:02'),
(18, 'App\\Models\\User', 18, 'access_token', 'bd8651b9c28792c2a819c403d6fd8e0cedb050b028a85a9351bdbefe3529097f', '[\"*\"]', NULL, NULL, '2024-01-09 13:42:57', '2024-01-09 13:42:57'),
(19, 'App\\Models\\User', 19, 'access_token', '2707a650e51d94984870a0d502e7c00d860f1d73d17137809878f4c5d8b0a273', '[\"*\"]', NULL, NULL, '2024-01-10 19:18:00', '2024-01-10 19:18:00'),
(20, 'App\\Models\\User', 20, 'access_token', '2a9af0c3a20c9a3895fde155769dfab873df6d40c92567effef47ab0d31665a8', '[\"*\"]', '2024-01-14 16:55:51', NULL, '2024-01-14 14:40:26', '2024-01-14 16:55:51'),
(21, 'App\\Models\\User', 21, 'access_token', '10276f33383fa4455cd4aa3d539126114c83f4040e1300703c54ef9d0101e2f1', '[\"*\"]', '2024-01-19 10:31:06', NULL, '2024-01-16 16:23:10', '2024-01-19 10:31:06'),
(22, 'App\\Models\\User', 22, 'access_token', 'f29638466667a6a1a4ce32f73c37610df1d98c78ca6d71b3eba2f2f2588eaae2', '[\"*\"]', NULL, NULL, '2024-01-16 18:06:25', '2024-01-16 18:06:25'),
(23, 'App\\Models\\User', 23, 'access_token', 'fddbc563268fa9187afe9001bacf1cd8369fbde0686d5b6763eea6335aaf1d4d', '[\"*\"]', NULL, NULL, '2024-01-17 06:29:52', '2024-01-17 06:29:52'),
(24, 'App\\Models\\User', 24, 'access_token', '346bfb10c674d55ec9fe67d213a3ace4be0332eaf19da6e0e9b03ebce3675937', '[\"*\"]', NULL, NULL, '2024-01-19 12:14:54', '2024-01-19 12:14:54'),
(25, 'App\\Models\\User', 25, 'access_token', 'f6953dbc5ca34248c27e9c3ab37ee705d7731f5c1675395b4a262818f9d3d874', '[\"*\"]', '2024-01-19 05:50:45', NULL, '2024-01-19 05:47:25', '2024-01-19 05:50:45'),
(26, 'App\\Models\\User', 26, 'access_token', '32bd3a101470273e9f795746653990527b116d8c6081ef824d92185ae65624d0', '[\"*\"]', '2024-01-25 10:14:59', NULL, '2024-01-25 09:51:09', '2024-01-25 10:14:59'),
(27, 'App\\Models\\User', 27, 'access_token', '9986b645e993dfd88615e39481b0763e98f2e3d30a8d637a2e47d3654afff343', '[\"*\"]', '2024-11-02 15:53:10', NULL, '2024-02-24 08:03:53', '2024-11-02 15:53:10'),
(28, 'App\\Models\\User', 28, 'access_token', '513dd6cfcc0ce88b07f7ca592b1641a7beb265c1c49aed11cccc7997daa0421a', '[\"*\"]', '2024-03-05 14:29:03', NULL, '2024-03-05 14:28:29', '2024-03-05 14:29:03'),
(29, 'App\\Models\\User', 29, 'access_token', '7e5d0b627973e358f22f7397e0150dac23efcaefa5c6e8d613b764bb99742ee0', '[\"*\"]', NULL, NULL, '2024-09-13 04:18:42', '2024-09-13 04:18:42');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `meta_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'draft',
  `type` varchar(255) NOT NULL DEFAULT 'post',
  `priority` int(11) NOT NULL DEFAULT 0,
  `thumbnail` varchar(255) DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `description` text DEFAULT NULL,
  `author_id` varchar(255) NOT NULL,
  `author_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `resource_v2_s`
--

CREATE TABLE `resource_v2_s` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'account',
  `domain` varchar(255) DEFAULT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `extra_data` varchar(255) DEFAULT NULL,
  `buyer_name` varchar(255) DEFAULT NULL,
  `buyer_code` varchar(255) DEFAULT NULL,
  `buyer_paym` varchar(255) DEFAULT NULL,
  `buyer_date` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `spin_quests`
--

CREATE TABLE `spin_quests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'custom',
  `prizes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `image` varchar(255) NOT NULL,
  `cover` varchar(255) NOT NULL,
  `descr` longtext DEFAULT NULL,
  `price` int(11) NOT NULL,
  `store_id` int(11) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `priority` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `spin_quests`
--

INSERT INTO `spin_quests` (`id`, `name`, `type`, `prizes`, `image`, `cover`, `descr`, `price`, `store_id`, `status`, `priority`, `created_at`, `updated_at`) VALUES
(1, 'Vòng Quay May Mắn', 'custom', '{\"1\":{\"percent\":\"80\",\"value\":\"10\"},\"2\":{\"percent\":\"10\",\"value\":\"20\"},\"3\":{\"percent\":\"10\",\"value\":\"30\"},\"4\":{\"percent\":\"10\",\"value\":\"40\"},\"5\":{\"percent\":\"10\",\"value\":\"50\"},\"6\":{\"percent\":\"10\",\"value\":\"60\"},\"7\":{\"percent\":\"10\",\"value\":\"70\"},\"8\":{\"percent\":\"10\",\"value\":\"80\"}}', 'https://i.imgur.com/fdQh9xv.png', 'https://i.imgur.com/khCnyhK.png', '', 10000, NULL, 1, 0, '2024-01-25 10:00:19', '2024-02-25 03:44:39'),
(2, 'Vòng Quay kim Cương', 'custom', '[]', '/uploads/06-03-2024/1dec3e78-9d9f-4405-a8ca-be4770dead7d.png', '/uploads/06-03-2024/d16f55bc-de1a-48da-979b-aa5c012dc977.gif', '', 20000, NULL, 0, 0, '2024-02-25 03:39:31', '2024-03-06 03:56:19'),
(3, 'Vòng Quay NICK VIP', 'custom', '{\"1\":{\"percent\":\"10\",\"value\":\"0\"},\"2\":{\"percent\":\"10\",\"value\":\"0\"},\"3\":{\"percent\":\"10\",\"value\":\"0\"},\"4\":{\"percent\":\"10\",\"value\":\"0\"},\"5\":{\"percent\":\"10\",\"value\":\"0\"},\"6\":{\"percent\":\"10\",\"value\":\"0\"},\"7\":{\"percent\":\"10\",\"value\":\"0\"},\"8\":{\"percent\":\"10\",\"value\":\"0\"}}', '/uploads/06-03-2024/bfcc1dca-5d73-4b12-b487-58833787b056.png', '/uploads/06-03-2024/42bd8c49-b07f-4f02-98e5-86b7f1664c6e.gif', '', 20000, NULL, 1, 0, '2024-02-25 03:39:32', '2024-03-06 03:52:20');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `spin_quest_logs`
--

CREATE TABLE `spin_quest_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `unit` varchar(255) NOT NULL,
  `prize` varchar(255) NOT NULL,
  `price` int(11) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `content` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `spin_quest_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `spin_quest_logs`
--

INSERT INTO `spin_quest_logs` (`id`, `unit`, `prize`, `price`, `status`, `content`, `user_id`, `username`, `spin_quest_id`, `created_at`, `updated_at`) VALUES
(1, 'Robux', '70', 10000, 'Completed', 'Bạn đã nhận được 70 Robux từ trò chơi này!', 27, 'admin123', 1, '2024-03-05 12:54:53', '2024-03-05 12:54:53'),
(2, 'Robux', '40', 10000, 'Completed', 'Bạn đã nhận được 40 Robux từ trò chơi này!', 27, 'admin123', 1, '2024-03-05 12:55:01', '2024-03-05 12:55:01'),
(3, 'Robux', '10', 10000, 'Completed', 'Bạn đã nhận được 10 Robux từ trò chơi này!', 27, 'admin123', 1, '2024-03-05 12:55:25', '2024-03-05 12:55:25'),
(4, 'Robux', '10', 10000, 'Completed', 'Bạn đã nhận được 10 Robux từ trò chơi này!', 27, 'admin123', 1, '2024-03-05 12:55:25', '2024-03-05 12:55:25'),
(5, 'Robux', '10', 10000, 'Completed', 'Bạn đã nhận được 10 Robux từ trò chơi này!', 27, 'admin123', 1, '2024-03-06 03:52:39', '2024-03-06 03:52:39'),
(6, 'Robux', '0', 20000, 'Completed', 'Bạn đã nhận được 0 Robux từ trò chơi này!', 27, 'admin123', 3, '2024-03-06 03:53:00', '2024-03-06 03:53:00'),
(7, 'Robux', '0', 20000, 'Completed', 'Bạn đã nhận được 0 Robux từ trò chơi này!', 27, 'admin123', 3, '2024-03-06 03:53:00', '2024-03-06 03:53:00'),
(8, 'Robux', '0', 20000, 'Completed', 'Bạn đã nhận được 0 Robux từ trò chơi này!', 27, 'admin123', 3, '2024-03-06 03:55:43', '2024-03-06 03:55:43'),
(9, 'Robux', '0', 20000, 'Completed', 'Bạn đã nhận được 0 Robux từ trò chơi này!', 27, 'admin123', 3, '2024-03-06 03:56:29', '2024-03-06 03:56:29'),
(10, 'Robux', '0', 20000, 'Completed', 'Bạn đã nhận được 0 Robux từ trò chơi này!', 27, 'admin123', 3, '2024-03-06 03:56:29', '2024-03-06 03:56:29'),
(11, 'Robux', '80', 10000, 'Completed', 'Bạn đã nhận được 80 Robux từ trò chơi này!', 27, 'admin123', 1, '2024-03-06 06:10:56', '2024-03-06 06:10:56'),
(12, 'Robux', '80', 10000, 'Completed', 'Bạn đã nhận được 80 Robux từ trò chơi này!', 27, 'admin123', 1, '2024-03-16 09:26:34', '2024-03-16 09:26:34'),
(13, 'Robux', '0', 20000, 'Completed', 'Bạn đã nhận được 0 Robux từ trò chơi này!', 27, 'admin123', 3, '2024-03-16 09:26:48', '2024-03-16 09:26:48'),
(14, 'Robux', '0', 20000, 'Completed', 'Bạn đã nhận được 0 Robux từ trò chơi này!', 27, 'admin123', 3, '2024-03-16 09:29:04', '2024-03-16 09:29:04'),
(15, 'Robux', '80', 10000, 'Completed', 'Bạn đã nhận được 80 Robux từ trò chơi này!', 27, 'admin123', 1, '2024-03-16 09:29:13', '2024-03-16 09:29:13'),
(16, 'Robux', '80', 10000, 'Completed', 'Bạn đã nhận được 80 Robux từ trò chơi này!', 27, 'admin123', 1, '2024-03-16 09:37:45', '2024-03-16 09:37:45');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `amount` bigint(20) NOT NULL,
  `cost_amount` bigint(20) NOT NULL DEFAULT 0,
  `balance_after` bigint(20) NOT NULL,
  `balance_before` bigint(20) NOT NULL,
  `type` varchar(255) NOT NULL,
  `extras` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `sys_note` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL,
  `content` varchar(255) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `domain` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `transactions`
--

INSERT INTO `transactions` (`id`, `code`, `amount`, `cost_amount`, `balance_after`, `balance_before`, `type`, `extras`, `order_id`, `sys_note`, `status`, `content`, `user_id`, `username`, `domain`, `created_at`, `updated_at`) VALUES
(18, 'SP3-UB3QY2U', 30000, 0, 30000, 0, 'deposit', '{\"reason\":\"\",\"change\":\"admin-change\"}', NULL, NULL, 'paid', '#3: ', 3, 'friendshipz', 'haiduongbbs.vn', '2024-01-08 23:51:24', '2024-01-08 23:51:24'),
(19, 'GB-LATH3RYR', 30000, 0, 0, 30000, 'boosting-buy', '{\"group_id\":10,\"package_id\":125}', NULL, NULL, 'paid', 'Thuê gói cày Soul; Nhóm Haze Piece', 3, 'friendshipz', 'haiduongbbs.vn', '2024-01-08 23:52:07', '2024-01-08 23:52:07'),
(20, 'CARD-2F0WN1', 16000, 0, 16000, 0, 'deposit', '{\"card_id\":5}', NULL, NULL, 'paid', 'Nạp thẻ thành công #10010248033860; phí 20%', 20, 'nguyen', 'haiduongbbs.vn', '2024-01-14 16:35:24', '2024-01-14 16:35:24'),
(21, 'CARD-R9UTJA', 16000, 0, 32000, 16000, 'deposit', '{\"card_id\":6}', NULL, NULL, 'paid', 'Nạp thẻ thành công #10010248033855; phí 20%', 20, 'nguyen', 'haiduongbbs.vn', '2024-01-14 16:37:12', '2024-01-14 16:37:12'),
(22, 'OG-KAJJKQFX', 24000, 0, 8000, 32000, 'item-buy', '{\"group_id\":\"5\",\"account_id\":10029}', NULL, NULL, 'paid', 'Mua dịch vụ 1000000 Gem (1M gem); Nhóm Gem và Item Pet99', 20, 'nguyen', 'haiduongbbs.vn', '2024-01-14 16:37:47', '2024-01-14 16:37:47'),
(23, 'SP3-MCLHM38', 48000, 0, 48000, 0, 'deposit', '{\"reason\":\"\",\"change\":\"admin-change\"}', NULL, NULL, 'paid', '#4: ', 3, 'friendshipz', 'haiduongbbs.vn', '2024-01-15 13:52:34', '2024-01-15 13:52:34'),
(24, 'SP3-SFUMLFELUS', 48000, 0, 0, 48000, 'admin-change', '{\"reason\":\"\"}', NULL, NULL, 'paid', '#4: ', 3, 'friendshipz', 'haiduongbbs.vn', '2024-01-15 13:53:12', '2024-01-15 13:53:12'),
(25, 'SP3-JP3LPPQ', 80000, 0, 80000, 0, 'deposit', '{\"reason\":\"\",\"change\":\"admin-change\"}', NULL, NULL, 'paid', '#4: ', 3, 'friendshipz', NULL, '2024-01-16 13:48:18', '2024-01-16 13:48:18'),
(26, 'SP3-DFYARNPCVL', 80000, 0, 0, 80000, 'admin-change', '{\"reason\":\"\"}', NULL, NULL, 'paid', '#4: ', 3, 'friendshipz', NULL, '2024-01-17 08:36:49', '2024-01-17 08:36:49'),
(27, 'CARD-N0GYL4', 80000, 0, 80000, 0, 'deposit', '{\"card_id\":7}', NULL, NULL, 'paid', 'Nạp thẻ thành công #10010539707356; phí 20%', 21, 'longla22', NULL, '2024-01-19 10:01:25', '2024-01-19 10:01:25'),
(28, 'CARD-ZPXKFD', 80000, 0, 160000, 80000, 'deposit', '{\"card_id\":8}', NULL, NULL, 'paid', 'Nạp thẻ thành công #10010539707351; phí 20%', 21, 'longla22', NULL, '2024-01-19 10:04:20', '2024-01-19 10:04:20'),
(29, 'OG-MTANFB3B', 150000, 0, 10000, 160000, 'item-buy', '{\"group_id\":\"3\",\"account_id\":100}', NULL, NULL, 'paid', 'Mua dịch vụ Upgraded Titan Cinemaman; Nhóm Tollet Tower Defense', 21, 'longla22', NULL, '2024-01-19 10:06:25', '2024-01-19 10:06:25'),
(30, 'SP3-DWUCLKW', 100000, 0, 100000, 0, 'deposit', '{\"reason\":\"\",\"change\":\"admin-change\"}', NULL, NULL, 'paid', '#27: ', 27, 'admin123', NULL, '2024-02-25 03:40:28', '2024-02-25 03:40:28'),
(31, 'MNG-HQWJOVZ', 10000, 0, 90000, 100000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 10 ', 27, 'admin123', NULL, '2024-02-25 03:44:04', '2024-02-25 03:44:04'),
(32, 'MNG-D53BUYD', 10000, 0, 80000, 90000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 70 ', 27, 'admin123', NULL, '2024-02-25 03:44:05', '2024-02-25 03:44:05'),
(33, 'MNG-FUNQKYS', 10000, 0, 70000, 80000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 60 ', 27, 'admin123', NULL, '2024-02-25 03:44:07', '2024-02-25 03:44:07'),
(34, 'MNG-EMIOFJL', 10000, 0, 60000, 70000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 50 ', 27, 'admin123', NULL, '2024-02-25 03:44:11', '2024-02-25 03:44:11'),
(35, 'MNG-YYG1KFC', 10000, 0, 50000, 60000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 70 ', 27, 'admin123', NULL, '2024-02-25 03:44:12', '2024-02-25 03:44:12'),
(36, 'MNG-UPLWJV5', 10000, 0, 40000, 50000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 50 ', 27, 'admin123', NULL, '2024-02-25 03:44:51', '2024-02-25 03:44:51'),
(37, 'MNG-0BMBNTF', 10000, 0, 30000, 40000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 70 ', 27, 'admin123', NULL, '2024-02-25 03:44:52', '2024-02-25 03:44:52'),
(38, 'MNG-2OD6ZZT', 10000, 0, 20000, 30000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 50 ', 27, 'admin123', NULL, '2024-02-25 03:44:57', '2024-02-25 03:44:57'),
(39, 'MNG-86ACKY2', 10000, 0, 10000, 20000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 10 ', 27, 'admin123', NULL, '2024-02-25 03:44:57', '2024-02-25 03:44:57'),
(40, 'SP3-HMNKAHT', 9000000000, 0, 9000010000, 10000, 'deposit', '{\"reason\":\"\",\"change\":\"admin-change\"}', NULL, NULL, 'paid', '#27: ', 27, 'admin123', NULL, '2024-03-05 12:54:33', '2024-03-05 12:54:33'),
(41, 'MNG-IV7PJ0H', 10000, 0, 9000000000, 9000010000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 70 Robux', 27, 'admin123', NULL, '2024-03-05 12:54:53', '2024-03-05 12:54:53'),
(42, 'MNG-BTTWIAJ', 10000, 0, 8999990000, 9000000000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 40 Robux', 27, 'admin123', NULL, '2024-03-05 12:55:01', '2024-03-05 12:55:01'),
(43, 'MNG-P3X6MF8', 10000, 0, 8999980000, 8999990000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 10 Robux', 27, 'admin123', NULL, '2024-03-05 12:55:25', '2024-03-05 12:55:25'),
(44, 'MNG-AW5DLKW', 10000, 0, 8999980000, 8999990000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 10 Robux', 27, 'admin123', NULL, '2024-03-05 12:55:25', '2024-03-05 12:55:25'),
(45, 'MNG-JDEVWZK', 10000, 0, 8999960000, 8999970000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 10 Robux', 27, 'admin123', NULL, '2024-03-06 03:52:39', '2024-03-06 03:52:39'),
(46, 'MNG-4IZEXU9', 20000, 0, 8999940000, 8999960000, 'play-game', '{\"id\":3,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay NICK VIP, rev: 0 Robux', 27, 'admin123', NULL, '2024-03-06 03:53:00', '2024-03-06 03:53:00'),
(47, 'MNG-9HUTNUO', 20000, 0, 8999920000, 8999940000, 'play-game', '{\"id\":3,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay NICK VIP, rev: 0 Robux', 27, 'admin123', NULL, '2024-03-06 03:53:00', '2024-03-06 03:53:00'),
(48, 'MNG-WRRYY4H', 20000, 0, 8999900000, 8999920000, 'play-game', '{\"id\":3,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay NICK VIP, rev: 0 Robux', 27, 'admin123', NULL, '2024-03-06 03:55:43', '2024-03-06 03:55:43'),
(49, 'MNG-UQQ1Y8W', 20000, 0, 8999880000, 8999900000, 'play-game', '{\"id\":3,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay NICK VIP, rev: 0 Robux', 27, 'admin123', NULL, '2024-03-06 03:56:29', '2024-03-06 03:56:29'),
(50, 'MNG-8NJ27TF', 20000, 0, 8999860000, 8999880000, 'play-game', '{\"id\":3,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay NICK VIP, rev: 0 Robux', 27, 'admin123', NULL, '2024-03-06 03:56:29', '2024-03-06 03:56:29'),
(51, 'MNG-WPTMAJB', 10000, 0, 8999850000, 8999860000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 80 Robux', 27, 'admin123', NULL, '2024-03-06 06:10:56', '2024-03-06 06:10:56'),
(52, 'Y1-31SA0ZKD', 4500000, 400000, 8995350000, 8999850000, 'account-buy', '{\"code\":\"1\",\"group_id\":1,\"account_id\":1}', NULL, NULL, 'paid', 'Mua tài khoản #1; Nhóm Liên Quân', 27, 'admin123', NULL, '2024-03-08 02:44:40', '2024-03-08 02:44:40'),
(53, 'MNG-TN1GKK0', 10000, 0, 8995340000, 8995350000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 80 Robux', 27, 'admin123', NULL, '2024-03-16 09:26:34', '2024-03-16 09:26:34'),
(54, 'MNG-JOSVGQR', 20000, 0, 8995320000, 8995340000, 'play-game', '{\"id\":3,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay NICK VIP, rev: 0 Robux', 27, 'admin123', NULL, '2024-03-16 09:26:48', '2024-03-16 09:26:48'),
(55, 'MNG-UWAXLT0', 20000, 0, 8995300000, 8995320000, 'play-game', '{\"id\":3,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay NICK VIP, rev: 0 Robux', 27, 'admin123', NULL, '2024-03-16 09:29:04', '2024-03-16 09:29:04'),
(56, 'MNG-YQKTUYQ', 10000, 0, 8995290000, 8995300000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 80 Robux', 27, 'admin123', NULL, '2024-03-16 09:29:13', '2024-03-16 09:29:13'),
(57, 'SP3-U4QV95D', 1000000, 0, 8996290000, 8995290000, 'deposit', '{\"reason\":\"\",\"change\":\"admin-change\"}', NULL, NULL, 'paid', '#27: ', 27, 'admin123', NULL, '2024-03-16 09:30:38', '2024-03-16 09:30:38'),
(58, 'MNG-ESHUWHX', 10000, 0, 8996280000, 8996290000, 'play-game', '{\"id\":1,\"type\":\"spin-quest\"}', NULL, NULL, 'paid', 'Chơi trò chơi Vòng Quay May Mắn, rev: 80 Robux', 27, 'admin123', NULL, '2024-03-16 09:37:45', '2024-03-16 09:37:45'),
(59, 'SP3-FKPBQIX', 1000000, 0, 8997280000, 8996280000, 'deposit', '{\"reason\":\"gg\",\"change\":\"admin-change\"}', NULL, NULL, 'paid', '#27: gg', 27, 'admin123', NULL, '2024-03-16 09:39:18', '2024-03-16 09:39:18'),
(60, 'SP3-NE1HZNA', 10000, 0, 10000, 0, 'deposit', '{\"reason\":\"\",\"change\":\"admin-change\"}', NULL, NULL, 'paid', '#27: ', 29, 'test122', NULL, '2024-09-29 08:23:40', '2024-09-29 08:23:40');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `fullname` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `balance` double NOT NULL DEFAULT 0,
  `balance_1` double NOT NULL DEFAULT 0,
  `balance_2` int(11) NOT NULL DEFAULT 0,
  `total_deposit` double NOT NULL DEFAULT 0,
  `total_withdraw` double NOT NULL DEFAULT 0,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `referral_by` varchar(255) DEFAULT NULL,
  `referral_code` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `access_token` varchar(255) DEFAULT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `register_by` varchar(255) DEFAULT NULL,
  `register_ip` varchar(255) DEFAULT NULL,
  `last_action` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `fullname`, `email`, `phone`, `avatar`, `balance`, `balance_1`, `balance_2`, `total_deposit`, `total_withdraw`, `status`, `role`, `referral_by`, `referral_code`, `email_verified_at`, `access_token`, `ip_address`, `register_by`, `register_ip`, `last_action`, `remember_token`, `created_at`, `updated_at`) VALUES
(27, 'admin123', '$2y$10$A2qLqXdrndiz5hZeh52OMuxREJabj/uXqMkFysZ1WpQJOx4NIpZUa', NULL, 'admin@gmail.com', NULL, NULL, 8997280000, 10, 740, 9002100000, 0, 'active', 'admin', NULL, 'Ju1DRTP4yGuE', NULL, 'hIOnHGBXKOFwnkC47iHLi3c66B3GbGp5aJ72odUt4652ee4e', NULL, 'WEB', '2405:4802:6ecd:3bb0:7da0:5dc4:13f6:db18', NULL, 'OMDf3J7NbcmBuW59fRbT7JcCPoivi6TdAvRPPZdePJR3JZKLLTde3dQ0QbN2', '2024-02-24 08:03:53', '2024-09-13 04:00:20');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `wallet_logs`
--

CREATE TABLE `wallet_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'default',
  `amount` int(11) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Pending',
  `user_id` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `sys_note` varchar(255) DEFAULT NULL,
  `user_note` varchar(255) DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `request_id` varchar(255) DEFAULT NULL,
  `user_action` varchar(255) NOT NULL,
  `withdraw_detail` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `channel_charge` varchar(255) DEFAULT NULL,
  `balance_before` int(11) NOT NULL DEFAULT 0,
  `balance_after` int(11) NOT NULL DEFAULT 0,
  `ip_address` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `withdraw_logs`
--

CREATE TABLE `withdraw_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `unit` varchar(255) NOT NULL,
  `value` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Pending',
  `user_note` varchar(255) DEFAULT NULL,
  `admin_note` varchar(255) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `current_balance` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `affiliates`
--
ALTER TABLE `affiliates`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `affiliate_users`
--
ALTER TABLE `affiliate_users`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `api_configs`
--
ALTER TABLE `api_configs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `api_configs_name_unique` (`name`);

--
-- Chỉ mục cho bảng `bank_accounts`
--
ALTER TABLE `bank_accounts`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `card_lists`
--
ALTER TABLE `card_lists`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `category_v2_s`
--
ALTER TABLE `category_v2_s`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category_v2_s_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `configs`
--
ALTER TABLE `configs`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Chỉ mục cho bảng `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `groups_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `group_v2_s`
--
ALTER TABLE `group_v2_s`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `group_v2_s_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `g_b_categories`
--
ALTER TABLE `g_b_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `g_b_categories_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `g_b_groups`
--
ALTER TABLE `g_b_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `g_b_groups_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `g_b_orders`
--
ALTER TABLE `g_b_orders`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `g_b_packages`
--
ALTER TABLE `g_b_packages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `g_b_packages_code_unique` (`code`);

--
-- Chỉ mục cho bảng `histories`
--
ALTER TABLE `histories`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `ingames`
--
ALTER TABLE `ingames`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoices_code_unique` (`code`);

--
-- Chỉ mục cho bảng `item_categories`
--
ALTER TABLE `item_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `item_categories_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `item_data`
--
ALTER TABLE `item_data`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `item_data_code_unique` (`code`);

--
-- Chỉ mục cho bảng `item_groups`
--
ALTER TABLE `item_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `item_groups_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `item_orders`
--
ALTER TABLE `item_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `item_orders_code_unique` (`code`);

--
-- Chỉ mục cho bảng `list_items`
--
ALTER TABLE `list_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `list_items_code_unique` (`code`);

--
-- Chỉ mục cho bảng `list_item_archives`
--
ALTER TABLE `list_item_archives`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `list_item_v2_s`
--
ALTER TABLE `list_item_v2_s`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `list_item_v2_s_code_unique` (`code`);

--
-- Chỉ mục cho bảng `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Chỉ mục cho bảng `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Chỉ mục cho bảng `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Chỉ mục cho bảng `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `posts_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `resource_v2_s`
--
ALTER TABLE `resource_v2_s`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `spin_quests`
--
ALTER TABLE `spin_quests`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `spin_quest_logs`
--
ALTER TABLE `spin_quest_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `spin_quest_logs_user_id_foreign` (`user_id`),
  ADD KEY `spin_quest_logs_spin_quest_id_foreign` (`spin_quest_id`);

--
-- Chỉ mục cho bảng `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Chỉ mục cho bảng `wallet_logs`
--
ALTER TABLE `wallet_logs`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `withdraw_logs`
--
ALTER TABLE `withdraw_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `withdraw_logs_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `affiliates`
--
ALTER TABLE `affiliates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `affiliate_users`
--
ALTER TABLE `affiliate_users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `api_configs`
--
ALTER TABLE `api_configs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `bank_accounts`
--
ALTER TABLE `bank_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `card_lists`
--
ALTER TABLE `card_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `category_v2_s`
--
ALTER TABLE `category_v2_s`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `configs`
--
ALTER TABLE `configs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `groups`
--
ALTER TABLE `groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT cho bảng `group_v2_s`
--
ALTER TABLE `group_v2_s`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `g_b_categories`
--
ALTER TABLE `g_b_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `g_b_groups`
--
ALTER TABLE `g_b_groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT cho bảng `g_b_orders`
--
ALTER TABLE `g_b_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `g_b_packages`
--
ALTER TABLE `g_b_packages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=141;

--
-- AUTO_INCREMENT cho bảng `histories`
--
ALTER TABLE `histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=640;

--
-- AUTO_INCREMENT cho bảng `ingames`
--
ALTER TABLE `ingames`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `item_categories`
--
ALTER TABLE `item_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `item_data`
--
ALTER TABLE `item_data`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10092;

--
-- AUTO_INCREMENT cho bảng `item_groups`
--
ALTER TABLE `item_groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `item_orders`
--
ALTER TABLE `item_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `list_items`
--
ALTER TABLE `list_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `list_item_archives`
--
ALTER TABLE `list_item_archives`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `list_item_v2_s`
--
ALTER TABLE `list_item_v2_s`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT cho bảng `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT cho bảng `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `resource_v2_s`
--
ALTER TABLE `resource_v2_s`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `spin_quests`
--
ALTER TABLE `spin_quests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `spin_quest_logs`
--
ALTER TABLE `spin_quest_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT cho bảng `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT cho bảng `wallet_logs`
--
ALTER TABLE `wallet_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `withdraw_logs`
--
ALTER TABLE `withdraw_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `spin_quest_logs`
--
ALTER TABLE `spin_quest_logs`
  ADD CONSTRAINT `spin_quest_logs_spin_quest_id_foreign` FOREIGN KEY (`spin_quest_id`) REFERENCES `spin_quests` (`id`),
  ADD CONSTRAINT `spin_quest_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Các ràng buộc cho bảng `withdraw_logs`
--
ALTER TABLE `withdraw_logs`
  ADD CONSTRAINT `withdraw_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
