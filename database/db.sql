-- phpMyAdmin SQL Dump
-- version 4.8.3
-- https://www.phpmyadmin.net/
--
-- 主机： 9.34.80.3:12707
-- 生成日期： 2020-04-14 18:37:27
-- 服务器版本： 5.6.28-cdb2016-log
-- PHP 版本： 5.6.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 数据库： `bizzan2`
--

-- --------------------------------------------------------

--
-- 表的结构 `activity`
--

CREATE TABLE `activity` (
  `id` bigint(20) NOT NULL,
  `activity_link` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `detail` varchar(255) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `notice_link` varchar(255) DEFAULT NULL,
  `progress` int(11) NOT NULL,
  `settings` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `step` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `type` int(11) NOT NULL,
  `accept_unit` varchar(255) NOT NULL,
  `amount_scale` int(11) NOT NULL,
  `banner_image_url` varchar(255) DEFAULT NULL,
  `content` text,
  `contenten` text,
  `detailen` varchar(255) DEFAULT NULL,
  `end_time` varchar(30) NOT NULL DEFAULT '2000-01-01 01:00:00' COMMENT '结束时间',
  `limit_times` int(11) NOT NULL,
  `max_limit_amout` decimal(24,8) DEFAULT NULL,
  `min_limit_amout` decimal(24,8) DEFAULT NULL,
  `price` decimal(18,8) DEFAULT NULL,
  `price_scale` int(11) NOT NULL,
  `small_image_url` varchar(255) DEFAULT NULL,
  `start_time` varchar(30) NOT NULL DEFAULT '2000-01-01 01:00:00' COMMENT '开始时间',
  `titleen` varchar(255) DEFAULT NULL,
  `total_supply` decimal(24,8) NOT NULL,
  `traded_amount` decimal(24,8) DEFAULT NULL,
  `unit` varchar(255) NOT NULL,
  `freeze_amount` decimal(26,8) DEFAULT '0.00000000',
  `levelone_count` int(11) NOT NULL,
  `mining_days` int(11) NOT NULL,
  `mining_daysprofit` decimal(24,8) DEFAULT '0.00000000',
  `mining_invite` decimal(24,8) DEFAULT '0.00000000',
  `mining_invitelimit` decimal(24,8) DEFAULT '0.00000000',
  `mining_unit` varchar(255) NOT NULL,
  `mining_period` int(11) NOT NULL,
  `hold_limit` decimal(24,8) DEFAULT '0.00000000',
  `hold_unit` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


-- --------------------------------------------------------

--
-- 表的结构 `activity_order`
--

CREATE TABLE `activity_order` (
  `id` bigint(20) NOT NULL,
  `activity_id` bigint(20) DEFAULT NULL,
  `amount` decimal(24,8) DEFAULT '0.00000000',
  `base_symbol` varchar(255) DEFAULT NULL,
  `coin_symbol` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `freeze_amount` decimal(24,8) DEFAULT '0.00000000',
  `member_id` bigint(20) DEFAULT NULL,
  `price` decimal(24,8) DEFAULT '0.00000000',
  `state` int(11) NOT NULL,
  `turnover` decimal(26,16) DEFAULT '0.0000000000000000',
  `type` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `admin`
--

CREATE TABLE `admin` (
  `id` bigint(20) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `enable` int(11) DEFAULT NULL,
  `last_login_ip` varchar(255) DEFAULT NULL,
  `last_login_time` datetime DEFAULT NULL,
  `mobile_phone` varchar(255) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `qq` varchar(255) DEFAULT NULL,
  `real_name` varchar(255) NOT NULL,
  `role_id` bigint(20) NOT NULL,
  `status` int(11) DEFAULT NULL,
  `username` varchar(255) NOT NULL,
  `department_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `admin`
--

INSERT INTO `admin` (`id`, `avatar`, `email`, `enable`, `last_login_ip`, `last_login_time`, `mobile_phone`, `password`, `qq`, `real_name`, `role_id`, `status`, `username`, `department_id`) VALUES
(1, 'kjglkasdjg/sdfasdf/asdf', 'root', 0, '114.222.191.30', '2020-04-14 18:31:30', '18602588888', '985eb5b028065701341a478a9215e7b2', '000000', 'Admin', 1, 0, 'root', 1);

-- --------------------------------------------------------

--
-- 表的结构 `admin_access_log`
--

CREATE TABLE `admin_access_log` (
  `id` bigint(20) NOT NULL,
  `access_ip` varchar(255) DEFAULT NULL,
  `access_method` varchar(255) DEFAULT NULL,
  `access_time` datetime DEFAULT NULL,
  `admin_id` bigint(20) DEFAULT NULL,
  `module` int(11) DEFAULT NULL,
  `operation` varchar(255) DEFAULT NULL,
  `uri` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `admin_access_log`
--

-- --------------------------------------------------------

--
-- 表的结构 `admin_permission`
--

CREATE TABLE `admin_permission` (
  `id` bigint(20) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  `sort` int(11) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `admin_role`
--

CREATE TABLE `admin_role` (
  `id` bigint(20) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `role` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


-- --------------------------------------------------------

--
-- 表的结构 `admin_role_permission`
--

CREATE TABLE `admin_role_permission` (
  `role_id` bigint(20) NOT NULL,
  `rule_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `advertise`
--

CREATE TABLE `advertise` (
  `id` bigint(20) NOT NULL,
  `advertise_type` int(11) NOT NULL,
  `auto` int(11) DEFAULT NULL,
  `autoword` varchar(255) DEFAULT NULL,
  `coin_unit` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `deal_amount` decimal(18,8) DEFAULT NULL COMMENT '交易中数量',
  `level` int(11) DEFAULT NULL,
  `limit_money` varchar(255) DEFAULT NULL,
  `max_limit` decimal(18,2) DEFAULT NULL COMMENT '最高单笔交易额',
  `min_limit` decimal(18,2) DEFAULT NULL COMMENT '最低单笔交易额',
  `number` decimal(18,8) DEFAULT NULL COMMENT '计划数量',
  `pay_mode` varchar(255) DEFAULT NULL,
  `premise_rate` decimal(18,6) DEFAULT NULL COMMENT '溢价百分比',
  `price` decimal(18,2) DEFAULT NULL COMMENT '交易价格',
  `price_type` int(11) NOT NULL,
  `remain_amount` decimal(18,8) DEFAULT NULL COMMENT '计划剩余数量',
  `remark` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `time_limit` int(11) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `username` varchar(255) DEFAULT NULL,
  `version` bigint(20) DEFAULT NULL,
  `coin_id` bigint(20) NOT NULL,
  `country` varchar(255) NOT NULL,
  `member_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `announcement`
--

CREATE TABLE `announcement` (
  `id` bigint(20) NOT NULL,
  `content` text,
  `create_time` datetime DEFAULT NULL,
  `img_url` varchar(255) DEFAULT NULL,
  `is_show` bit(1) DEFAULT NULL,
  `is_top` varchar(255) DEFAULT NULL,
  `sort` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `lang` varchar(255) DEFAULT NULL,
  `announcement_classification` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `announcement`
--

-- --------------------------------------------------------

--
-- 表的结构 `appeal`
--

CREATE TABLE `appeal` (
  `id` bigint(20) NOT NULL,
  `associate_id` bigint(20) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `deal_with_time` datetime DEFAULT NULL,
  `initiator_id` bigint(20) DEFAULT NULL,
  `is_success` int(11) DEFAULT NULL,
  `remark` varchar(500) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `admin_id` bigint(20) DEFAULT NULL,
  `order_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `app_revision`
--

CREATE TABLE `app_revision` (
  `id` bigint(20) NOT NULL,
  `download_url` varchar(255) DEFAULT NULL,
  `platform` int(11) DEFAULT NULL,
  `publish_time` datetime DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `version` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `app_revision`
--

INSERT INTO `app_revision` (`id`, `download_url`, `platform`, `publish_time`, `remark`, `version`) VALUES
(1, 'https://bizzan.oss-cn-hangzhou.aliyuncs.com/appdownload/BIZZAN-release.apk', 0, '2019-11-03 12:20:03', '安卓APP', '1.0.6'),
(2, 'https://www.bizzan.com/app', 1, '2019-08-29 00:00:00', '苹果APP', '1.0.4');

-- --------------------------------------------------------

--
-- 表的结构 `business_auth_apply`
--

CREATE TABLE `business_auth_apply` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(19,2) DEFAULT NULL,
  `auditing_time` datetime DEFAULT NULL,
  `auth_info` text,
  `certified_business_status` int(11) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `deposit_record_id` varchar(255) DEFAULT NULL,
  `detail` varchar(255) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `business_auth_deposit_id` bigint(20) DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `business_auth_deposit`
--

CREATE TABLE `business_auth_deposit` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(18,8) DEFAULT NULL COMMENT '保证金数额',
  `create_time` datetime DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `admin_id` bigint(20) DEFAULT NULL,
  `coin_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `bussiness_cancel_apply`
--

CREATE TABLE `bussiness_cancel_apply` (
  `id` bigint(20) NOT NULL,
  `cancel_apply_time` datetime DEFAULT NULL,
  `deposit_record_id` varchar(255) DEFAULT NULL,
  `detail` varchar(255) DEFAULT NULL,
  `handle_time` datetime DEFAULT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `coin`
--

CREATE TABLE `coin` (
  `name` varchar(255) NOT NULL,
  `can_auto_withdraw` int(11) DEFAULT NULL,
  `can_recharge` int(11) DEFAULT NULL,
  `can_transfer` int(11) DEFAULT NULL,
  `can_withdraw` int(11) DEFAULT NULL,
  `cny_rate` double NOT NULL,
  `enable_rpc` int(11) DEFAULT NULL,
  `is_platform_coin` int(11) DEFAULT NULL,
  `max_tx_fee` double NOT NULL,
  `max_withdraw_amount` decimal(18,8) DEFAULT NULL COMMENT '最大提币数量',
  `min_tx_fee` double NOT NULL,
  `min_withdraw_amount` decimal(18,8) DEFAULT NULL COMMENT '最小提币数量',
  `name_cn` varchar(255) NOT NULL,
  `sort` int(11) NOT NULL,
  `status` int(11) DEFAULT NULL,
  `unit` varchar(255) NOT NULL,
  `usd_rate` double NOT NULL,
  `withdraw_threshold` decimal(18,8) DEFAULT NULL COMMENT '提现阈值',
  `has_legal` bit(1) NOT NULL DEFAULT b'0',
  `cold_wallet_address` varchar(255) DEFAULT NULL,
  `miner_fee` decimal(18,8) DEFAULT '0.00000000' COMMENT '矿工费',
  `withdraw_scale` int(11) DEFAULT '4' COMMENT '提币精度',
  `information` varchar(255) DEFAULT NULL,
  `infolink` varchar(255) DEFAULT NULL,
  `account_type` int(11) DEFAULT '0' COMMENT '币种账户类型',
  `deposit_address` varchar(255) DEFAULT NULL,
  `min_recharge_amount` decimal(18,8) DEFAULT NULL COMMENT '最小充值数量'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `coin`
--

INSERT INTO `coin` (`name`, `can_auto_withdraw`, `can_recharge`, `can_transfer`, `can_withdraw`, `cny_rate`, `enable_rpc`, `is_platform_coin`, `max_tx_fee`, `max_withdraw_amount`, `min_tx_fee`, `min_withdraw_amount`, `name_cn`, `sort`, `status`, `unit`, `usd_rate`, `withdraw_threshold`, `has_legal`, `cold_wallet_address`, `miner_fee`, `withdraw_scale`, `information`, `infolink`, `account_type`, `deposit_address`, `min_recharge_amount`) VALUES
('Bitcoin', 0, 1, 1, 1, 0, 1, 0, 0.01, '5.00000000', 0.001, '0.00200000', '比特币', 2, 0, 'BTC', 0, '0.10000000', b'0', '14QZK9h8udeB6riNfrNRYhK5ptHzJTmjM5', '0.00002000', 4, '比特币（BitCoin）的概念最初由中本聪在2008年提出，根据中本聪的思路设计发布的开源软件以及建构其上的P2P网络。比特币是一种P2P形式的数字货币。点对点的传输意味着一个去中心化的支付系统。', 'https://www.bizzan.com/helpdetail?cate=3&id=10&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, '', '0.10000000'),
('EOS', 0, 1, 1, 1, 0, 0, 0, 1, '10000.00000000', 0.1, '20.00000000', 'Enterprise Operation System', 6, 0, 'EOS', 0, '0.00100000', b'0', '', NULL, 0, 'EOS是区块链奇才BM（Daniel Larimer）领导开发的类似操作系统的区块链架构平台，旨在实现分布式应用的性能扩展。EOS 提供帐户，身份验证，数据库，异步通信以及在数以百计的CPU或群集上的程序调度。', 'https://www.bizzan.com/helpdetail?cate=3&id=15&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 1, 'z5z5z5z5z5z5', '0.10000000'),
('Ethereum', 0, 1, 1, 1, 0, 1, 0, 0.2, '1000.00000000', 0.01, '0.10000000', '以太坊', 5, 0, 'ETH', 0, '0.01000000', b'0', '0x2a1d24ffacd556e94ceedc7a0a0ffecf08fdc0fa', NULL, 0, 'Ethereum（以太坊）是一个平台和一种编程语言，使开发人员能够建立和发布下一代分布式应用。 Ethereum可以用来编程，分散，担保和交易任何事物：投票，域名，金融交易所，众筹，公司管理， 合同和大部分的协议，知识产权，还有得益于硬件集成的智能资产。', 'https://www.bizzan.com/helpdetail?cate=3&id=11&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, '', '0.01000000'),
('EUSDT', 0, 0, 1, 1, 0, 1, 0, 5, '100000.00000000', 1, '10.00000000', 'EUSDT', 6, 0, 'EUSDT', 0, '0.00100000', b'0', '0x2a1d24ffacd556e94ceedc7a0a0ffecf08fdc0fa', NULL, 0, 'EUSDT是基于ETH网络发行的USDT，使用的是ERC20协议，EUSDT支持的交易所较多，满足不同用户需求，便于转账并且手续费低。', 'https://www.bizzan.com/helpdetail?cate=3&id=41&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, '', '1.00000000'),
('USDT', 0, 1, 1, 1, 0, 1, 0, 10, '10000.00000000', 4, '10.00000000', '泰达币', 100, 0, 'USDT', 0, '1.00000000', b'0', '14QZK9h8udeB6riNfrNRYhK5ptHzJTmjM5', NULL, 0, '', '', 0, '', '1.00000000');

-- --------------------------------------------------------

--
-- 表的结构 `country`
--
CREATE TABLE `country` (
  `zh_name` varchar(255) NOT NULL,
  `area_code` varchar(255) DEFAULT NULL,
  `en_name` varchar(255) DEFAULT NULL,
  `language` varchar(255) DEFAULT NULL,
  `local_currency` varchar(255) DEFAULT NULL,
  `sort` int(11) NOT NULL,
  `is_support_reg` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 表的结构 `ctc_acceptor`
--

CREATE TABLE `ctc_acceptor` (
  `id` bigint(20) NOT NULL,
  `status` int(11) NOT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `cny_in` decimal(18,2) DEFAULT '0.00' COMMENT '买入CNY',
  `cny_out` decimal(18,2) DEFAULT '0.00' COMMENT '售出CNY',
  `usdt_in` decimal(18,2) DEFAULT '0.00' COMMENT '买入USDT',
  `usdt_out` decimal(18,2) DEFAULT '0.00' COMMENT '售出USDT'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `ctc_order`
--

CREATE TABLE `ctc_order` (
  `id` bigint(20) NOT NULL,
  `ali_no` varchar(255) DEFAULT NULL,
  `qr_code_url` varchar(255) DEFAULT NULL,
  `amount` decimal(19,2) DEFAULT NULL,
  `bank` varchar(255) DEFAULT NULL,
  `branch` varchar(255) DEFAULT NULL,
  `card_no` varchar(255) DEFAULT NULL,
  `cancel_reason` varchar(255) DEFAULT NULL,
  `cancel_time` datetime DEFAULT NULL,
  `complete_time` datetime DEFAULT NULL,
  `confirm_time` datetime DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `direction` int(11) NOT NULL,
  `money` decimal(18,2) DEFAULT NULL COMMENT '交易金额',
  `order_sn` varchar(255) NOT NULL,
  `pay_mode` varchar(255) NOT NULL,
  `pay_time` datetime DEFAULT NULL,
  `price` decimal(18,2) DEFAULT NULL COMMENT '价格',
  `remark` varchar(255) DEFAULT NULL,
  `status` int(11) NOT NULL,
  `unit` varchar(255) NOT NULL,
  `qr_we_code_url` varchar(255) DEFAULT NULL,
  `wechat` varchar(255) DEFAULT NULL,
  `acceptor_id` bigint(20) DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `real_name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `data_dictionary`
--

CREATE TABLE `data_dictionary` (
  `id` bigint(20) NOT NULL,
  `bond` varchar(255) DEFAULT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `creation_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `value` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `data_dictionary`
--

INSERT INTO `data_dictionary` (`id`, `bond`, `comment`, `creation_time`, `update_time`, `value`) VALUES
(1, 'register_allow', '新用户注册', '2019-09-19 15:06:48', '2019-09-19 15:06:48', '1');

-- --------------------------------------------------------

--
-- 表的结构 `department`
--

CREATE TABLE `department` (
  `id` bigint(20) NOT NULL,
  `create_time` datetime DEFAULT NULL,
  `leader_id` bigint(20) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `department`
--

INSERT INTO `department` (`id`, `create_time`, `leader_id`, `name`, `remark`, `update_time`) VALUES
(1, '2019-08-27 13:33:20', 1, '客服部', '', '2019-08-27 13:33:20');

-- --------------------------------------------------------

--
-- 表的结构 `deposit_record`
--

CREATE TABLE `deposit_record` (
  `id` varchar(255) NOT NULL,
  `amount` decimal(19,2) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `coin_id` varchar(255) DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `dividend_start_record`
--

CREATE TABLE `dividend_start_record` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(18,6) DEFAULT NULL COMMENT '数量',
  `date` datetime DEFAULT NULL,
  `end` bigint(20) DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `rate` decimal(18,2) DEFAULT NULL COMMENT '比例',
  `start` bigint(20) DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `unit` varchar(255) DEFAULT NULL,
  `admin_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `exchange_coin`
--

CREATE TABLE `exchange_coin` (
  `symbol` varchar(255) NOT NULL,
  `base_coin_scale` int(11) NOT NULL,
  `base_symbol` varchar(255) DEFAULT NULL,
  `coin_scale` int(11) NOT NULL,
  `coin_symbol` varchar(255) DEFAULT NULL,
  `enable` int(11) NOT NULL,
  `fee` decimal(8,4) DEFAULT NULL COMMENT '交易手续费',
  `sort` int(11) NOT NULL,
  `enable_market_buy` int(11) DEFAULT '1' COMMENT '是否启用市价买',
  `enable_market_sell` int(11) DEFAULT '1' COMMENT '是否启用市价卖',
  `min_sell_price` decimal(18,8) DEFAULT '0.00000000' COMMENT '最低挂单卖价',
  `flag` int(11) DEFAULT '0' COMMENT '默认为0，1表示推荐',
  `max_trading_order` int(11) DEFAULT '0' COMMENT '最大允许同时交易的订单数，0表示不限制',
  `max_trading_time` int(11) DEFAULT '0' COMMENT '委托超时自动下架时间，单位为秒，0表示不过期',
  `instrument` varchar(20) DEFAULT NULL COMMENT '交易类型，B2C2特有',
  `min_turnover` decimal(18,8) DEFAULT '0.00000000' COMMENT '最小挂单成交额',
  `max_volume` decimal(18,8) DEFAULT '0.00000000' COMMENT '最大下单量',
  `min_volume` decimal(18,8) DEFAULT '0.00000000' COMMENT '最小下单量',
  `zone` int(11) DEFAULT '0',
  `clear_time` varchar(30) DEFAULT '1' COMMENT '清盘时间',
  `end_time` varchar(30) DEFAULT '1' COMMENT '结束时间',
  `publish_price` decimal(18,8) DEFAULT '0.00000000' COMMENT ' 分摊发行价格',
  `publish_type` int(11) DEFAULT '1' COMMENT '发行活动类型 1:无活动,2:抢购发行,3:分摊发行',
  `start_time` varchar(30) DEFAULT '1' COMMENT '开始时间',
  `exchangeable` int(11) DEFAULT '1' COMMENT ' 是否可交易',
  `publish_amount` decimal(18,8) DEFAULT '0.00000000' COMMENT ' 活动发行数量',
  `visible` int(11) DEFAULT '1' COMMENT ' 前台可见状态',
  `max_buy_price` decimal(18,8) DEFAULT '0.00000000' COMMENT '最高买单价',
  `robot_type` int(11) DEFAULT '0' COMMENT '机器人类型'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `exchange_coin`
--

INSERT INTO `exchange_coin` (`symbol`, `base_coin_scale`, `base_symbol`, `coin_scale`, `coin_symbol`, `enable`, `fee`, `sort`, `enable_market_buy`, `enable_market_sell`, `min_sell_price`, `flag`, `max_trading_order`, `max_trading_time`, `instrument`, `min_turnover`, `max_volume`, `min_volume`, `zone`, `clear_time`, `end_time`, `publish_price`, `publish_type`, `start_time`, `exchangeable`, `publish_amount`, `visible`, `max_buy_price`, `robot_type`) VALUES
('BTC/USDT', 6, 'USDT', 8, 'BTC', 1, '0.0010', 1, 1, 1, '0.00100000', 1, 0, 0, NULL, '0.00100000', '0.00000000', '0.00100000', 0, '2019-09-08 11:22:19', '2019-09-08 11:22:19', NULL, 1, '2019-09-08 11:22:19', 1, '0.00000000', 1, '0.00000000', 0),
('EOS/USDT', 6, 'USDT', 4, 'EOS', 1, '0.0010', 5, 1, 1, '0.00010000', 0, 0, 0, NULL, '0.00100000', '0.00000000', '0.00100000', 0, '2019-09-18 15:14:25', '2019-09-18 15:14:25', NULL, 1, '2019-09-18 15:14:25', 1, '0.00000000', 1, '0.00000000', 0),
('ETH/USDT', 6, 'USDT', 4, 'ETH', 1, '0.0010', 2, 1, 1, '0.00100000', 1, 0, 0, NULL, '0.00100000', '0.00000000', '0.00100000', 0, '2019-09-11 13:45:01', '2019-09-11 13:45:01', NULL, 1, '2019-09-11 13:45:01', 1, '0.00000000', 1, '0.00000000', 0),
('EUSDT/USDT', 6, 'USDT', 6, 'EUSDT', 1, '0.0001', 666, 1, 1, '0.00000010', 0, 0, 0, NULL, '0.00001000', '1000000.00000000', '0.10000000', 0, '2019-09-15 17:15:40', '2019-09-15 17:15:40', NULL, 1, '2019-09-15 17:15:40', 1, '0.00000000', 1, '0.00000000', 1);

-- --------------------------------------------------------

--
-- 表的结构 `exchange_favor_symbol`
--

CREATE TABLE `exchange_favor_symbol` (
  `id` bigint(20) NOT NULL,
  `add_time` varchar(255) DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `symbol` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `exchange_order`
--

CREATE TABLE `exchange_order` (
  `order_id` varchar(255) NOT NULL,
  `amount` decimal(18,8) DEFAULT '0.00000000',
  `base_symbol` varchar(255) DEFAULT NULL,
  `canceled_time` bigint(20) DEFAULT NULL,
  `coin_symbol` varchar(255) DEFAULT NULL,
  `completed_time` bigint(20) DEFAULT NULL,
  `direction` int(11) DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `price` decimal(18,8) DEFAULT '0.00000000',
  `status` int(11) DEFAULT NULL,
  `symbol` varchar(255) DEFAULT NULL,
  `time` bigint(20) DEFAULT NULL,
  `traded_amount` decimal(26,16) DEFAULT '0.0000000000000000',
  `turnover` decimal(26,16) DEFAULT '0.0000000000000000',
  `type` int(11) DEFAULT NULL,
  `use_discount` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `feedback`
--

CREATE TABLE `feedback` (
  `id` bigint(20) NOT NULL,
  `create_time` datetime DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `member_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `financial_item`
--

CREATE TABLE `financial_item` (
  `id` bigint(20) NOT NULL,
  `coin_minnum` decimal(19,2) DEFAULT NULL,
  `coin_name` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `deadline` int(11) NOT NULL,
  `item_desc` varchar(255) DEFAULT NULL,
  `item_id` varchar(255) DEFAULT NULL,
  `item_name` varchar(255) DEFAULT NULL,
  `item_state` int(11) NOT NULL,
  `update_time` datetime DEFAULT NULL,
  `yield` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `financial_order`
--

CREATE TABLE `financial_order` (
  `id` bigint(20) NOT NULL,
  `coin_name` varchar(255) DEFAULT NULL,
  `coin_num` decimal(19,2) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `frozen_days` int(11) NOT NULL,
  `item_id` varchar(255) DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `order_no` bigint(20) DEFAULT NULL,
  `order_state` int(11) NOT NULL,
  `order_usdt_rate` double DEFAULT NULL,
  `plan_revenue_time` datetime DEFAULT NULL,
  `real_income` decimal(19,2) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `hot_transfer_record`
--

CREATE TABLE `hot_transfer_record` (
  `id` bigint(20) NOT NULL,
  `admin_id` bigint(20) DEFAULT NULL,
  `amount` decimal(18,8) DEFAULT '0.00000000' COMMENT '转账金额',
  `balance` decimal(18,8) DEFAULT '0.00000000' COMMENT '热钱包余额',
  `cold_address` varchar(255) DEFAULT NULL,
  `miner_fee` decimal(18,8) DEFAULT '0.00000000' COMMENT '矿工费',
  `transaction_number` varchar(255) DEFAULT NULL,
  `transfer_time` datetime DEFAULT NULL,
  `unit` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `init_plate`
--

CREATE TABLE `init_plate` (
  `id` bigint(20) NOT NULL,
  `final_price` varchar(255) DEFAULT NULL,
  `init_price` varchar(255) DEFAULT NULL,
  `interference_factor` varchar(255) DEFAULT NULL,
  `relative_time` varchar(255) DEFAULT NULL,
  `symbol` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `legal_wallet_recharge`
--

CREATE TABLE `legal_wallet_recharge` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(18,2) NOT NULL COMMENT '充值金额',
  `creation_time` datetime DEFAULT NULL,
  `deal_time` datetime DEFAULT NULL,
  `pay_mode` int(11) NOT NULL,
  `payment_instrument` varchar(255) NOT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `state` int(11) NOT NULL,
  `update_time` datetime DEFAULT NULL,
  `admin_id` bigint(20) DEFAULT NULL,
  `coin_name` varchar(255) NOT NULL,
  `member_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `legal_wallet_withdraw`
--

CREATE TABLE `legal_wallet_withdraw` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(18,8) DEFAULT NULL COMMENT '申请总数量',
  `create_time` datetime DEFAULT NULL,
  `deal_time` datetime DEFAULT NULL,
  `pay_mode` int(11) NOT NULL,
  `payment_instrument` varchar(255) DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `remit_time` datetime DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `admin_id` bigint(20) DEFAULT NULL,
  `coin_name` varchar(255) NOT NULL,
  `member_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member`
--

CREATE TABLE `member` (
  `id` bigint(20) NOT NULL,
  `ali_no` varchar(255) DEFAULT NULL,
  `qr_code_url` varchar(255) DEFAULT NULL,
  `appeal_success_times` int(11) NOT NULL,
  `appeal_times` int(11) NOT NULL,
  `application_time` datetime DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `bank` varchar(255) DEFAULT NULL,
  `branch` varchar(255) DEFAULT NULL,
  `card_no` varchar(255) DEFAULT NULL,
  `certified_business_apply_time` datetime DEFAULT NULL,
  `certified_business_check_time` datetime DEFAULT NULL,
  `certified_business_status` int(11) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `first_level` int(11) NOT NULL,
  `google_date` datetime DEFAULT NULL,
  `google_key` varchar(255) DEFAULT NULL,
  `google_state` int(11) DEFAULT NULL,
  `id_number` varchar(255) DEFAULT NULL,
  `inviter_id` bigint(20) DEFAULT NULL,
  `jy_password` varchar(255) DEFAULT NULL,
  `last_login_time` datetime DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `province` varchar(255) DEFAULT NULL,
  `login_count` int(11) NOT NULL,
  `margin` varchar(255) DEFAULT NULL,
  `member_level` int(11) DEFAULT NULL,
  `mobile_phone` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `promotion_code` varchar(255) DEFAULT NULL,
  `publish_advertise` int(11) DEFAULT NULL,
  `real_name` varchar(255) DEFAULT NULL,
  `real_name_status` int(11) DEFAULT NULL,
  `registration_time` datetime DEFAULT NULL,
  `salt` varchar(255) DEFAULT NULL,
  `second_level` int(11) NOT NULL,
  `sign_in_ability` bit(1) NOT NULL DEFAULT b'1',
  `status` int(11) DEFAULT NULL,
  `super_partner` varchar(255) DEFAULT NULL,
  `third_level` int(11) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `token_expire_time` datetime DEFAULT NULL,
  `transaction_status` int(11) DEFAULT NULL,
  `transactions` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `qr_we_code_url` varchar(255) DEFAULT NULL,
  `wechat` varchar(255) DEFAULT NULL,
  `local` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_address`
--

CREATE TABLE `member_address` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `delete_time` datetime DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `coin_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_application`
--

CREATE TABLE `member_application` (
  `id` bigint(20) NOT NULL,
  `audit_status` int(11) NOT NULL,
  `create_time` datetime DEFAULT NULL,
  `id_card` varchar(255) DEFAULT NULL,
  `identity_card_img_front` varchar(255) NOT NULL,
  `identity_card_img_in_hand` varchar(255) NOT NULL,
  `identity_card_img_reverse` varchar(255) NOT NULL,
  `real_name` varchar(255) DEFAULT NULL,
  `reject_reason` varchar(255) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `member_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_application_config`
--

CREATE TABLE `member_application_config` (
  `id` bigint(20) NOT NULL,
  `promotion_on` int(11) DEFAULT NULL,
  `recharge_coin_on` int(11) DEFAULT NULL,
  `transaction_on` int(11) DEFAULT NULL,
  `withdraw_coin_on` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_bonus`
--

CREATE TABLE `member_bonus` (
  `id` bigint(20) NOT NULL,
  `arrive_time` varchar(255) DEFAULT NULL,
  `coin_id` varchar(255) DEFAULT NULL,
  `have_time` varchar(255) DEFAULT NULL,
  `mem_bouns` decimal(18,8) DEFAULT NULL COMMENT '分红数量',
  `member_id` bigint(20) DEFAULT NULL,
  `total` decimal(18,8) DEFAULT NULL COMMENT '当天总手续费'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_deposit`
--

CREATE TABLE `member_deposit` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `amount` decimal(18,8) DEFAULT '0.00000000',
  `create_time` datetime DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `txid` varchar(255) DEFAULT NULL,
  `unit` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_invite_stastic`
--

CREATE TABLE `member_invite_stastic` (
  `id` bigint(20) NOT NULL,
  `btc_reward` decimal(24,8) DEFAULT '0.00000000',
  `estimated_reward` decimal(24,8) DEFAULT '0.00000000',
  `eth_reward` decimal(24,8) DEFAULT '0.00000000',
  `extra_reward` decimal(24,8) DEFAULT '0.00000000',
  `is_robot` int(11) NOT NULL,
  `level_one` int(11) NOT NULL,
  `level_two` int(11) NOT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `other_reward` varchar(255) DEFAULT NULL,
  `stastic_date` varchar(30) NOT NULL DEFAULT '2000-01-01 01:00:00' COMMENT '统计日期',
  `usdt_reward` decimal(24,8) DEFAULT '0.00000000',
  `user_identify` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_invite_stastic_rank`
--

CREATE TABLE `member_invite_stastic_rank` (
  `id` bigint(20) NOT NULL,
  `is_robot` int(11) NOT NULL,
  `level_one` int(11) NOT NULL,
  `level_two` int(11) NOT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `stastic_date` datetime DEFAULT NULL,
  `type` int(11) NOT NULL,
  `user_identify` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_level`
--

CREATE TABLE `member_level` (
  `id` bigint(20) NOT NULL,
  `is_default` bit(1) NOT NULL,
  `name` varchar(255) NOT NULL,
  `remark` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_promotion`
--

CREATE TABLE `member_promotion` (
  `id` bigint(20) NOT NULL,
  `invitees_id` bigint(20) DEFAULT NULL,
  `inviter_id` bigint(20) DEFAULT NULL,
  `level` int(11) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_sign_record`
--

CREATE TABLE `member_sign_record` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(19,2) DEFAULT NULL,
  `creation_time` datetime DEFAULT NULL,
  `coin_name` varchar(255) DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `sign_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_transaction`
--

CREATE TABLE `member_transaction` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `amount` decimal(26,16) DEFAULT NULL COMMENT '充币金额',
  `create_time` datetime DEFAULT NULL,
  `discount_fee` varchar(255) DEFAULT NULL,
  `fee` decimal(26,16) DEFAULT NULL,
  `flag` int(11) NOT NULL DEFAULT '0',
  `member_id` bigint(20) DEFAULT NULL,
  `real_fee` varchar(255) DEFAULT NULL,
  `symbol` varchar(255) DEFAULT NULL,
  `type` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `member_wallet`
--

CREATE TABLE `member_wallet` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `balance` decimal(26,16) DEFAULT NULL COMMENT '可用余额',
  `frozen_balance` decimal(26,16) DEFAULT NULL COMMENT '冻结余额',
  `is_lock` int(11) DEFAULT '0' COMMENT '钱包不是锁定',
  `member_id` bigint(20) DEFAULT NULL,
  `to_released` decimal(18,8) DEFAULT NULL COMMENT '待释放总量',
  `version` int(11) NOT NULL,
  `coin_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 触发器 `member_wallet`
--
DELIMITER $$
CREATE TRIGGER `trigger_update_wallet` AFTER UPDATE ON `member_wallet` FOR EACH ROW INSERT INTO member_wallet_history(member_id,coin_id,before_balance,after_balance,before_frozen_balance,after_frozen_balance,op_time) VALUES (new.member_id,new.coin_id,old.balance,new.balance,old.frozen_balance,new.frozen_balance,now())
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- 表的结构 `member_wallet_history`
--

CREATE TABLE `member_wallet_history` (
  `id` bigint(20) NOT NULL,
  `member_id` int(11) NOT NULL,
  `coin_id` varchar(255) NOT NULL,
  `before_balance` decimal(18,8) NOT NULL,
  `after_balance` decimal(18,8) DEFAULT NULL,
  `before_frozen_balance` decimal(18,8) DEFAULT '0.00000000',
  `after_frozen_balance` decimal(18,8) DEFAULT '0.00000000',
  `op_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `mining_order`
--

CREATE TABLE `mining_order` (
  `id` bigint(20) NOT NULL,
  `activity_id` bigint(20) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `current_daysprofit` decimal(18,8) DEFAULT NULL COMMENT '矿机当前日产出',
  `end_time` varchar(30) NOT NULL DEFAULT '2000-01-01 01:00:00' COMMENT '结束时间',
  `member_id` bigint(20) NOT NULL,
  `mining_days` int(11) NOT NULL,
  `mining_daysprofit` decimal(18,8) DEFAULT NULL COMMENT '矿机原始日产出',
  `mining_unit` varchar(255) DEFAULT NULL,
  `mininged_days` int(11) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `mining_status` int(11) NOT NULL,
  `period` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `mining_invite` decimal(24,8) DEFAULT '0.00000000',
  `mining_invitelimit` decimal(24,8) DEFAULT '0.00000000',
  `total_profit` decimal(18,8) DEFAULT NULL COMMENT '矿机总产出',
  `type` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `mining_order_detail`
--

CREATE TABLE `mining_order_detail` (
  `id` bigint(20) NOT NULL,
  `create_time` datetime DEFAULT NULL,
  `member_id` bigint(20) NOT NULL,
  `mining_order_id` bigint(20) DEFAULT NULL,
  `mining_unit` varchar(255) DEFAULT NULL,
  `output` decimal(18,8) DEFAULT NULL COMMENT '矿机当期产出'
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `otc_coin`
--

CREATE TABLE `otc_coin` (
  `id` bigint(20) NOT NULL,
  `buy_min_amount` decimal(18,8) DEFAULT NULL COMMENT '买入广告最低发布数量',
  `is_platform_coin` int(11) DEFAULT NULL,
  `jy_rate` decimal(18,6) DEFAULT NULL COMMENT '交易手续费率',
  `name` varchar(255) NOT NULL,
  `name_cn` varchar(255) NOT NULL,
  `sell_min_amount` decimal(18,8) DEFAULT NULL COMMENT '卖出广告最低发布数量',
  `sort` int(11) NOT NULL,
  `status` int(11) DEFAULT NULL,
  `unit` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `otc_coin`
--

INSERT INTO `otc_coin` (`id`, `buy_min_amount`, `is_platform_coin`, `jy_rate`, `name`, `name_cn`, `sell_min_amount`, `sort`, `status`, `unit`) VALUES
(1, '0.01000000', 0, '1.000000', 'Bitcoin', '比特币', '0.10000000', 1, 0, 'BTC'),
(2, '0.01000000', 0, '1.000000', 'USDT', '泰达币', '0.10000000', 3, 0, 'USDT'),
(3, '0.01000000', 0, '1.000000', 'Ethereum', '以太坊', '0.10000000', 2, 0, 'ETH');

-- --------------------------------------------------------

--
-- 表的结构 `otc_order`
--

CREATE TABLE `otc_order` (
  `id` bigint(20) NOT NULL,
  `advertise_id` bigint(20) NOT NULL,
  `advertise_type` int(11) NOT NULL,
  `ali_no` varchar(255) DEFAULT NULL,
  `qr_code_url` varchar(255) DEFAULT NULL,
  `bank` varchar(255) DEFAULT NULL,
  `branch` varchar(255) DEFAULT NULL,
  `card_no` varchar(255) DEFAULT NULL,
  `cancel_time` datetime DEFAULT NULL,
  `commission` decimal(18,8) DEFAULT NULL COMMENT '手续费',
  `country` varchar(255) NOT NULL,
  `create_time` datetime DEFAULT NULL,
  `customer_id` bigint(20) NOT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `customer_real_name` varchar(255) DEFAULT NULL,
  `max_limit` decimal(18,2) DEFAULT NULL COMMENT '最高交易额',
  `member_id` bigint(20) NOT NULL,
  `member_name` varchar(255) DEFAULT NULL,
  `member_real_name` varchar(255) DEFAULT NULL,
  `min_limit` decimal(18,2) DEFAULT NULL COMMENT '最低交易额',
  `money` decimal(18,2) DEFAULT NULL COMMENT '交易金额',
  `number` decimal(18,8) DEFAULT NULL COMMENT '交易数量',
  `order_sn` varchar(255) NOT NULL,
  `pay_mode` varchar(255) NOT NULL,
  `pay_time` datetime DEFAULT NULL,
  `price` decimal(18,2) DEFAULT NULL COMMENT '价格',
  `release_time` datetime DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `time_limit` int(11) DEFAULT NULL,
  `version` bigint(20) DEFAULT NULL,
  `qr_we_code_url` varchar(255) DEFAULT NULL,
  `wechat` varchar(255) DEFAULT NULL,
  `coin_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `promotion_card`
--

CREATE TABLE `promotion_card` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(18,8) DEFAULT NULL COMMENT '单个卡券金额',
  `card_desc` varchar(255) DEFAULT NULL,
  `card_name` varchar(255) NOT NULL,
  `card_no` varchar(255) NOT NULL,
  `count` int(11) NOT NULL,
  `create_time` datetime DEFAULT NULL,
  `exchange_count` int(11) NOT NULL,
  `is_enabled` int(11) NOT NULL,
  `is_free` int(11) NOT NULL,
  `is_lock` int(11) NOT NULL,
  `lock_days` int(11) NOT NULL,
  `member_id` bigint(20) NOT NULL,
  `total_amount` decimal(18,8) DEFAULT NULL COMMENT '所有卡券总金额',
  `coin_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `promotion_card_order`
--

CREATE TABLE `promotion_card_order` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(18,8) DEFAULT NULL COMMENT '兑换金额',
  `create_time` datetime DEFAULT NULL,
  `is_free` int(11) NOT NULL,
  `is_lock` int(11) NOT NULL,
  `lock_days` int(11) NOT NULL,
  `member_id` bigint(20) NOT NULL,
  `state` int(11) NOT NULL,
  `card_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `red_envelope`
--

CREATE TABLE `red_envelope` (
  `id` bigint(20) NOT NULL,
  `bg_image` varchar(255) DEFAULT NULL,
  `count` int(11) NOT NULL,
  `create_time` datetime DEFAULT NULL,
  `detail` text,
  `envelope_no` varchar(255) NOT NULL,
  `expired_hours` int(11) NOT NULL,
  `invite` int(11) NOT NULL,
  `logo_image` varchar(255) DEFAULT NULL,
  `max_rand` decimal(18,8) DEFAULT NULL COMMENT '最大随机领取额',
  `member_id` bigint(20) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `plateform` int(11) NOT NULL,
  `receive_amount` decimal(18,8) DEFAULT NULL COMMENT '领取总额',
  `receive_count` int(11) NOT NULL,
  `state` int(11) NOT NULL,
  `total_amount` decimal(18,8) DEFAULT NULL COMMENT '红包总额',
  `type` int(11) NOT NULL,
  `unit` varchar(255) DEFAULT NULL,
  `invite_user` varchar(255) DEFAULT NULL,
  `invite_user_avatar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `red_envelope_detail`
--

CREATE TABLE `red_envelope_detail` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(18,8) DEFAULT NULL COMMENT '领取数额',
  `cate` int(11) NOT NULL,
  `create_time` datetime DEFAULT NULL,
  `envelope_id` bigint(20) DEFAULT NULL,
  `member_id` bigint(20) NOT NULL,
  `user_identify` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `reward_activity_setting`
--

CREATE TABLE `reward_activity_setting` (
  `id` bigint(20) NOT NULL,
  `info` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `admin_id` bigint(20) DEFAULT NULL,
  `coin_id` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `reward_promotion_setting`
--

CREATE TABLE `reward_promotion_setting` (
  `id` bigint(20) NOT NULL,
  `effective_time` int(11) NOT NULL,
  `info` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `admin_id` bigint(20) DEFAULT NULL,
  `coin_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `reward_promotion_setting`
--

INSERT INTO `reward_promotion_setting` (`id`, `effective_time`, `info`, `status`, `type`, `update_time`, `admin_id`, `coin_id`) VALUES
(1, 180, '{\"one\":20,\"two\":5}', 1, 2, '2019-07-19 00:00:00', 1, NULL);

-- --------------------------------------------------------

--
-- 表的结构 `reward_record`
--

CREATE TABLE `reward_record` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(18,8) DEFAULT NULL COMMENT '数目',
  `create_time` datetime DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `type` int(11) DEFAULT NULL,
  `coin_id` varchar(255) NOT NULL,
  `member_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `sign`
--

CREATE TABLE `sign` (
  `id` bigint(20) NOT NULL,
  `amount` decimal(19,2) DEFAULT NULL,
  `creation_time` datetime DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `coin_name` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `sys_advertise`
--

CREATE TABLE `sys_advertise` (
  `serial_number` varchar(255) NOT NULL,
  `author` varchar(255) DEFAULT NULL,
  `content` text,
  `create_time` datetime DEFAULT NULL,
  `end_time` varchar(255) NOT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `sort` int(11) NOT NULL,
  `start_time` varchar(255) NOT NULL,
  `status` int(11) NOT NULL,
  `sys_advertise_location` int(11) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `lang` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `sys_advertise`
--

INSERT INTO `sys_advertise` (`serial_number`, `author`, `content`, `create_time`, `end_time`, `link_url`, `name`, `remark`, `sort`, `start_time`, `status`, `sys_advertise_location`, `url`, `lang`) VALUES
('03188EC528C54B129BB04B1C9472C0D9', NULL, NULL, NULL, '2019-07-06 00:00:00', '', '为你严选', '', 11, '2019-06-29 00:00:00', 0, 1, 'https://bizzan.oss-cn-hangzhou.aliyuncs.com/2019/07/03/502855f1-e242-4625-bfe6-f4528adda85b.jpg', 'CN'),
('17226A7C634D420081FE40E38659A4F1', NULL, NULL, NULL, '2019-07-03 00:00:00', '', '做市商招募计划', '', 6, '2019-06-30 00:00:00', 0, 1, 'https://bizzan.oss-cn-hangzhou.aliyuncs.com/2019/10/15/9fa9e307-04c2-4e2c-b807-60213fdd8bc8.jpg', 'CN'),
('1A0618E4A71B472A876803D9EF65E1A7', NULL, NULL, NULL, '2019-07-31 00:00:00', '', '2', '', 26, '2019-07-11 00:00:00', 0, 1, 'https://bizzan.oss-cn-hangzhou.aliyuncs.com/2019/09/09/206fd701-9320-497d-a975-1dc330971edf.jpg', 'EN'),
('29F375FE060A4696B1E256685D638C6A', NULL, NULL, NULL, '2021-08-31 00:00:00', '', 'app', '', 32, '2019-08-01 00:00:00', 0, 1, 'https://bizzan.oss-cn-hangzhou.aliyuncs.com/2019/09/09/f4555403-6949-46b6-ac01-27890a9a6271.jpg', 'EN'),
('7EFE26EC06C44B8CB017DAB991F73B5A', NULL, NULL, NULL, '2021-08-31 00:00:00', 'https://www.bizzan.com/announcement/118930', '平台币首发', '', 1, '2019-08-01 00:00:00', 0, 1, 'https://bizzan.oss-cn-hangzhou.aliyuncs.com/2019/10/22/deca564f-8231-4aaf-a956-30fb1001be15.jpg', 'CN'),
('A35B7F4FE9E447AFA63271E65C2580F2', NULL, NULL, NULL, '2020-08-25 00:00:00', '', '公测结束(EN)', '', 30, '2019-08-01 00:00:00', 0, 1, 'https://bizzan.oss-cn-hangzhou.aliyuncs.com/2019/09/09/843a8ab1-a566-44f7-a780-f6d2ad199fba.jpg', 'EN'),
('B432AB3F4C0D4ED4BD58E68AFD08DE99', NULL, NULL, NULL, '2020-09-25 00:00:00', '', 'app上线', '', 12, '2019-08-01 00:00:00', 0, 1, 'https://bizzan.oss-cn-hangzhou.aliyuncs.com/2019/09/09/cfc70e20-3f4b-45ed-8d7e-130dd144a426.jpg', 'CN'),
('FD1BF7B6EFF943BCA559BA6756136BB0', NULL, NULL, NULL, '2019-07-26 00:00:00', '', '1', '', 29, '2019-07-11 00:00:00', 0, 1, 'https://bizzan.oss-cn-hangzhou.aliyuncs.com/2019/07/11/86a43a67-d533-4f03-9b80-4bc1ffa6fc68.jpg', 'EN');

-- --------------------------------------------------------

--
-- 表的结构 `sys_help`
--

CREATE TABLE `sys_help` (
  `id` bigint(20) NOT NULL,
  `author` varchar(255) DEFAULT NULL,
  `content` text,
  `create_time` datetime DEFAULT NULL,
  `img_url` varchar(255) DEFAULT NULL,
  `is_top` varchar(255) DEFAULT NULL,
  `sort` int(11) NOT NULL,
  `status` int(11) NOT NULL,
  `sys_help_classification` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `lang` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `sys_help`
--
-- --------------------------------------------------------

--
-- 表的结构 `tb_sms`
--

CREATE TABLE `tb_sms` (
  `id` bigint(20) NOT NULL,
  `key_id` varchar(255) DEFAULT NULL,
  `key_secret` varchar(255) DEFAULT NULL,
  `sign_id` varchar(255) DEFAULT NULL,
  `sms_name` varchar(255) DEFAULT NULL,
  `sms_status` varchar(255) DEFAULT NULL,
  `template_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- 转存表中的数据 `tb_sms`
--

INSERT INTO `tb_sms` (`id`, `key_id`, `key_secret`, `sign_id`, `sms_name`, `sms_status`, `template_id`) VALUES
(1, '18994118516', '4901B0E56BD8CB679D8CA39822F8', '币严BIZZAN', 'diyi', '0', 'verifymessage');

-- --------------------------------------------------------

--
-- 表的结构 `transfer_address`
--

CREATE TABLE `transfer_address` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `min_amount` decimal(18,2) DEFAULT NULL COMMENT '最低转账数目',
  `status` int(11) DEFAULT NULL,
  `transfer_fee` decimal(18,6) DEFAULT NULL COMMENT '转账手续费率',
  `coin_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `transfer_record`
--

CREATE TABLE `transfer_record` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `amount` decimal(19,2) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `fee` decimal(18,8) DEFAULT NULL COMMENT '手续费',
  `member_id` bigint(20) DEFAULT NULL,
  `order_sn` varchar(255) DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `coin_id` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `website_information`
--

CREATE TABLE `website_information` (
  `id` bigint(20) NOT NULL,
  `address_icon` varchar(255) DEFAULT NULL,
  `contact` varchar(255) DEFAULT NULL,
  `copyright` varchar(255) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `keywords` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `other_information` text,
  `postcode` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- 表的结构 `withdraw_record`
--

CREATE TABLE `withdraw_record` (
  `id` bigint(20) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `arrived_amount` decimal(18,8) DEFAULT NULL COMMENT '预计到账数量',
  `can_auto_withdraw` int(11) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `deal_time` datetime DEFAULT NULL,
  `fee` decimal(18,8) DEFAULT NULL COMMENT '手续费',
  `is_auto` int(11) DEFAULT NULL,
  `member_id` bigint(20) DEFAULT NULL,
  `remark` varchar(255) DEFAULT NULL,
  `status` int(11) DEFAULT NULL,
  `total_amount` decimal(18,8) DEFAULT NULL COMMENT '申请总数量',
  `transaction_number` varchar(255) DEFAULT NULL,
  `admin_id` bigint(20) DEFAULT NULL,
  `coin_id` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `contract_coin` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `base_coin_scale` int(11) NOT NULL,
  `base_symbol` varchar(255) DEFAULT NULL,
  `close_fee` decimal(18,8) DEFAULT '0.00010000' COMMENT '平仓手续费',
  `coin_scale` int(11) NOT NULL,
  `coin_symbol` varchar(255) DEFAULT NULL,
  `enable` int(2) DEFAULT '1' COMMENT '状态',
  `enable_market_buy` int(2) DEFAULT '1' COMMENT '是否启用市价开仓做多',
  `enable_market_sell` int(2) DEFAULT '1' COMMENT '是否启用市价开仓做空',
  `enable_open_buy` int(2) DEFAULT '1' COMMENT '是否允许开仓做多',
  `enable_open_sell` int(2) DEFAULT '1' COMMENT '是否允许开仓做空',
  `enable_trigger_entrust` int(2) DEFAULT '1' COMMENT '是否启用开仓计划委托',
  `exchangeable` int(2) DEFAULT '1' COMMENT '是否可交易',
  `fee_percent` decimal(18,8) DEFAULT '0.00100000' COMMENT '隔夜费率',
  `interval_hour` int(11) DEFAULT '1' COMMENT '点差类型',
  `leverage` varchar(255) DEFAULT NULL,
  `leverage_type` int(2) DEFAULT '1' COMMENT '点差类型',
  `maintenance_margin_rate` decimal(18,8) DEFAULT '0.00500000' COMMENT '维持保证金率',
  `maker_fee` decimal(18,8) DEFAULT '0.00010000' COMMENT '平多手续费',
  `max_share` decimal(18,8) DEFAULT '1000.00000000' COMMENT '最大手数',
  `min_share` decimal(18,8) DEFAULT '1.00000000' COMMENT '最小手数',
  `name` varchar(255) DEFAULT NULL,
  `open_fee` decimal(18,8) DEFAULT '0.00010000' COMMENT '开仓手续费',
  `share_number` decimal(18,8) DEFAULT '0.00000000' COMMENT '单位手数',
  `sort` int(11) NOT NULL,
  `spread` decimal(18,8) DEFAULT '0.00000000' COMMENT '点差',
  `spread_type` int(2) DEFAULT '1' COMMENT '点差类型',
  `symbol` varchar(255) DEFAULT NULL,
  `taker_fee` decimal(18,8) DEFAULT '0.00010000' COMMENT '平空手续费',
  `total_close_fee` decimal(26,8) DEFAULT '0.00000000' COMMENT '合约总平仓手续费',
  `total_loss` decimal(26,8) DEFAULT '0.00000000' COMMENT '合约平台亏损',
  `total_open_fee` decimal(26,8) DEFAULT '0.00000000' COMMENT '合约总开仓手续费',
  `total_profit` decimal(26,8) DEFAULT '0.00000000' COMMENT '合约平台盈利',
  `type` int(11) DEFAULT '0' COMMENT '合约类型',
  `visible` int(2) DEFAULT '1' COMMENT '前台可见状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

CREATE TABLE `contract_option_coin` (
  `symbol` varchar(255) NOT NULL,
  `amount` varchar(255) DEFAULT NULL,
  `base_coin_scale` int(11) DEFAULT '4' COMMENT '基币小数精度',
  `base_symbol` varchar(255) DEFAULT NULL,
  `close_time_gap` int(11) DEFAULT '300' COMMENT '开盘到收盘时间间隔',
  `coin_scale` int(11) DEFAULT '4' COMMENT '交易币小数精度',
  `coin_symbol` varchar(255) DEFAULT NULL,
  `create_time` datetime DEFAULT NULL,
  `enable` int(2) DEFAULT '1' COMMENT '状态',
  `enable_buy` int(2) DEFAULT '1' COMMENT '是否允许看涨',
  `enable_sell` int(2) DEFAULT '1' COMMENT '是否允许看跌',
  `fee_percent` decimal(8,4) DEFAULT '0.0000' COMMENT '开仓手续费',
  `init_buy_reward` decimal(8,4) DEFAULT '0.0000' COMMENT '初始买涨奖池金额',
  `init_sell_reward` decimal(8,4) DEFAULT '0.0000' COMMENT '初始买跌奖池金额',
  `max_option_no` int(11) DEFAULT '0' COMMENT '最新期号',
  `name` varchar(255) DEFAULT NULL,
  `ngnore_percent` decimal(8,4) DEFAULT '0.0001' COMMENT '忽视涨跌幅度',
  `open_time_gap` int(11) DEFAULT '300' COMMENT '开始到开盘时间间隔',
  `sort` int(11) DEFAULT '0' COMMENT '排序',
  `tied_type` int(2) DEFAULT '1' COMMENT '平局处理方式',
  `total_profit` decimal(8,4) DEFAULT '0.0000' COMMENT '预测合约总盈利',
  `visible` int(2) DEFAULT '1' COMMENT '前台可见状态',
  `win_fee_percent` decimal(8,4) DEFAULT '0.0010' COMMENT '赢家手续费',
  PRIMARY KEY (`symbol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
--
-- 转储表的索引
--

--
-- 表的索引 `activity`
--
ALTER TABLE `activity`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `activity_order`
--
ALTER TABLE `activity_order`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_gfn44sntic2k93auag97juyij` (`username`) USING BTREE,
  ADD KEY `FKibjnyhe6m46qfkc6vgbir1ucq` (`department_id`) USING BTREE;

--
-- 表的索引 `admin_access_log`
--
ALTER TABLE `admin_access_log`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `admin_permission`
--
ALTER TABLE `admin_permission`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `admin_role`
--
ALTER TABLE `admin_role`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `admin_role_permission`
--
ALTER TABLE `admin_role_permission`
  ADD UNIQUE KEY `UKplesprlvm1sob8nl9yc5rgh3m` (`role_id`,`rule_id`),
  ADD KEY `FK52rddd3qje4p49iubt08gplb5` (`role_id`) USING BTREE,
  ADD KEY `FKqf3fhgl5mjqqb0jeupx7yafh0` (`rule_id`) USING BTREE;

--
-- 表的索引 `advertise`
--
ALTER TABLE `advertise`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK75rse9iecdnimf8ugtf20c43l` (`coin_id`),
  ADD KEY `FK9lueh92242ckyajg17xr9tcie` (`country`),
  ADD KEY `FKspoip5yq9ednwwondsga9c9k6` (`member_id`);

--
-- 表的索引 `announcement`
--
ALTER TABLE `announcement`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `appeal`
--
ALTER TABLE `appeal`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_todwxorutclquf69bwow70kml` (`order_id`),
  ADD KEY `FKanmcnj859x2tv3y0pv7u05cqa` (`admin_id`);

--
-- 表的索引 `app_revision`
--
ALTER TABLE `app_revision`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `business_auth_apply`
--
ALTER TABLE `business_auth_apply`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKds72omottejlk5isd34ha5i10` (`business_auth_deposit_id`),
  ADD KEY `FKdghp8ri44t77ntuw06gicphuu` (`member_id`);

--
-- 表的索引 `business_auth_deposit`
--
ALTER TABLE `business_auth_deposit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKfj3hxtr3ae1yma9bxeuqc29pj` (`admin_id`),
  ADD KEY `FKjx7799a3pwdtnu43fkpn27kj6` (`coin_id`);

--
-- 表的索引 `bussiness_cancel_apply`
--
ALTER TABLE `bussiness_cancel_apply`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKbwtwtm0jd1eqa8dh7e8ychcx1` (`member_id`);

--
-- 表的索引 `coin`
--
ALTER TABLE `coin`
  ADD PRIMARY KEY (`name`);

--
-- 表的索引 `country`
--
ALTER TABLE `country`
  ADD PRIMARY KEY (`zh_name`);

--
-- 表的索引 `ctc_acceptor`
--
ALTER TABLE `ctc_acceptor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKk3nfn54patdd6rwa0skk70tq6` (`member_id`);

--
-- 表的索引 `ctc_order`
--
ALTER TABLE `ctc_order`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_t212u5lpa982v4yc0ue7c3eab` (`order_sn`),
  ADD KEY `FKgk8nq4d3ouoj9eyo1kfqtw0wq` (`acceptor_id`),
  ADD KEY `FK419ewpncecgofa3j1338d6ma6` (`member_id`);

--
-- 表的索引 `data_dictionary`
--
ALTER TABLE `data_dictionary`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_1t68827l97cwyxo9r1u6t4p7d` (`name`);

--
-- 表的索引 `deposit_record`
--
ALTER TABLE `deposit_record`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK7x5q0lmqqtty5i0w5mq09o8r7` (`coin_id`),
  ADD KEY `FKji8p5uoc1ad45npyf72rgf2lx` (`member_id`);

--
-- 表的索引 `dividend_start_record`
--
ALTER TABLE `dividend_start_record`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK226c1iy2t1dt9tjjo20pum39d` (`admin_id`);

--
-- 表的索引 `exchange_coin`
--
ALTER TABLE `exchange_coin`
  ADD PRIMARY KEY (`symbol`);

--
-- 表的索引 `exchange_favor_symbol`
--
ALTER TABLE `exchange_favor_symbol`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `exchange_order`
--
ALTER TABLE `exchange_order`
  ADD PRIMARY KEY (`order_id`);

--
-- 表的索引 `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKmonjtjt92g6gruqyfumtmg8m8` (`member_id`);

--
-- 表的索引 `financial_item`
--
ALTER TABLE `financial_item`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `financial_order`
--
ALTER TABLE `financial_order`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `hot_transfer_record`
--
ALTER TABLE `hot_transfer_record`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `init_plate`
--
ALTER TABLE `init_plate`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `legal_wallet_recharge`
--
ALTER TABLE `legal_wallet_recharge`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKtfjvrkn1oe0yu2tfjh6qcms73` (`admin_id`),
  ADD KEY `FKsdtoqyvbjpd0bmw4n41ijc0kk` (`coin_name`),
  ADD KEY `FK170xpb7hoxqoj5ovdrcibs9gn` (`member_id`);

--
-- 表的索引 `legal_wallet_withdraw`
--
ALTER TABLE `legal_wallet_withdraw`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKe95o0059kwsgmsxxv3amdb0d2` (`admin_id`),
  ADD KEY `FKbilsav1ug8vjtn4ffghrlogqx` (`coin_name`),
  ADD KEY `FKcpw5k7o3tchlifu1wqmjhku9t` (`member_id`);

--
-- 表的索引 `member`
--
ALTER TABLE `member`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_gc3jmn7c2abyo3wf6syln5t2i` (`username`),
  ADD UNIQUE KEY `UK_mbmcqelty0fbrvxp1q58dn57t` (`email`),
  ADD UNIQUE KEY `UK_10ixebfiyeqolglpuye0qb49u` (`mobile_phone`),
  ADD KEY `FKbt72vgf5myy3uhygc90xna65j` (`local`);

--
-- 表的索引 `member_address`
--
ALTER TABLE `member_address`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKhcqqqntcf8hqmoa6dpo95okyh` (`coin_id`);

--
-- 表的索引 `member_application`
--
ALTER TABLE `member_application`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK2djx7q0j54th0cgj7153qfbl1` (`member_id`);

--
-- 表的索引 `member_application_config`
--
ALTER TABLE `member_application_config`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `member_bonus`
--
ALTER TABLE `member_bonus`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `member_deposit`
--
ALTER TABLE `member_deposit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKl2ibi99fuxplt8qt3rrpb0q4w` (`txid`,`address`);

--
-- 表的索引 `member_invite_stastic`
--
ALTER TABLE `member_invite_stastic`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `member_id` (`member_id`),
  ADD UNIQUE KEY `UK4o6jykp20ax1pybxgxcwsxq01` (`member_id`);

--
-- 表的索引 `member_invite_stastic_rank`
--
ALTER TABLE `member_invite_stastic_rank`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `member_level`
--
ALTER TABLE `member_level`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `member_promotion`
--
ALTER TABLE `member_promotion`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `member_sign_record`
--
ALTER TABLE `member_sign_record`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK7qa42qkaoqxlyvwhxwdstclic` (`coin_name`),
  ADD KEY `FK2r4i90tejcbf85vhk0d8besle` (`member_id`),
  ADD KEY `FKq1926wgosqk7ka4kvw8rtxew` (`sign_id`);

--
-- 表的索引 `member_transaction`
--
ALTER TABLE `member_transaction`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `member_wallet`
--
ALTER TABLE `member_wallet`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKm68bscpof0bpnxocxl4qdnvbe` (`member_id`,`coin_id`),
  ADD KEY `FKf9tgbp9y9py8t9c5xj0lllcib` (`coin_id`);

--
-- 表的索引 `member_wallet_history`
--
ALTER TABLE `member_wallet_history`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `mining_order`
--
ALTER TABLE `mining_order`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `mining_order_detail`
--
ALTER TABLE `mining_order_detail`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `otc_coin`
--
ALTER TABLE `otc_coin`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `otc_order`
--
ALTER TABLE `otc_order`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_qmfpakgu6mowmslv4m5iy43t9` (`order_sn`),
  ADD KEY `FKjh47nnmiehmu15wqjfwnh8a6u` (`coin_id`);

--
-- 表的索引 `promotion_card`
--
ALTER TABLE `promotion_card`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_3781uubel3iuh86ht6yv0n0r7` (`card_no`),
  ADD KEY `FKem2r42s1av7tfni612176gt9f` (`coin_id`);

--
-- 表的索引 `promotion_card_order`
--
ALTER TABLE `promotion_card_order`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK1e6ykywfbw68oodq33no4ao8u` (`card_id`);

--
-- 表的索引 `red_envelope`
--
ALTER TABLE `red_envelope`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK_kpc525u446ufbpp8a8wxq6b93` (`envelope_no`);

--
-- 表的索引 `red_envelope_detail`
--
ALTER TABLE `red_envelope_detail`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `reward_activity_setting`
--
ALTER TABLE `reward_activity_setting`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKra9w7qwgbxti55cmkb6kycau7` (`admin_id`),
  ADD KEY `FKmxq57nrqt4lb9lqpxwc095h1h` (`coin_id`);

--
-- 表的索引 `reward_promotion_setting`
--
ALTER TABLE `reward_promotion_setting`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK7fl96plmj12crmepem7t876u3` (`admin_id`),
  ADD KEY `FKfhtlsn9g8lj5qecbo596ymhey` (`coin_id`);

--
-- 表的索引 `reward_record`
--
ALTER TABLE `reward_record`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKtm2ha75hh60am8n7lco838nmo` (`coin_id`),
  ADD KEY `FK9m2bd6gjgad67vb6of4waxtov` (`member_id`);

--
-- 表的索引 `sign`
--
ALTER TABLE `sign`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK58kn2gi7nvswa8hb76h87wtdl` (`coin_name`);

--
-- 表的索引 `sys_advertise`
--
ALTER TABLE `sys_advertise`
  ADD PRIMARY KEY (`serial_number`);

--
-- 表的索引 `sys_help`
--
ALTER TABLE `sys_help`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `tb_sms`
--
ALTER TABLE `tb_sms`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `transfer_address`
--
ALTER TABLE `transfer_address`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK7iv0cmmj36ncaw1nx92x15vtu` (`coin_id`);

--
-- 表的索引 `transfer_record`
--
ALTER TABLE `transfer_record`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKkrlf3bglmf2c51sorq9fpue0g` (`coin_id`);

--
-- 表的索引 `website_information`
--
ALTER TABLE `website_information`
  ADD PRIMARY KEY (`id`);

--
-- 表的索引 `withdraw_record`
--
ALTER TABLE `withdraw_record`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK2lmq6bcbk4nl3hmqcxbnx2kuc` (`admin_id`),
  ADD KEY `FK6drad9oqabujy0jsre3minxi` (`coin_id`);

--
-- 在导出的表使用AUTO_INCREMENT
--

--
-- 使用表AUTO_INCREMENT `activity`
--
ALTER TABLE `activity`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14538;

--
-- 使用表AUTO_INCREMENT `activity_order`
--
ALTER TABLE `activity_order`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `admin`
--
ALTER TABLE `admin`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- 使用表AUTO_INCREMENT `admin_access_log`
--
ALTER TABLE `admin_access_log`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- 使用表AUTO_INCREMENT `admin_permission`
--
ALTER TABLE `admin_permission`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=228;

--
-- 使用表AUTO_INCREMENT `admin_role`
--
ALTER TABLE `admin_role`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- 使用表AUTO_INCREMENT `advertise`
--
ALTER TABLE `advertise`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `announcement`
--
ALTER TABLE `announcement`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118949;

--
-- 使用表AUTO_INCREMENT `appeal`
--
ALTER TABLE `appeal`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `app_revision`
--
ALTER TABLE `app_revision`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- 使用表AUTO_INCREMENT `business_auth_apply`
--
ALTER TABLE `business_auth_apply`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `business_auth_deposit`
--
ALTER TABLE `business_auth_deposit`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `bussiness_cancel_apply`
--
ALTER TABLE `bussiness_cancel_apply`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `ctc_acceptor`
--
ALTER TABLE `ctc_acceptor`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- 使用表AUTO_INCREMENT `ctc_order`
--
ALTER TABLE `ctc_order`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `data_dictionary`
--
ALTER TABLE `data_dictionary`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- 使用表AUTO_INCREMENT `department`
--
ALTER TABLE `department`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- 使用表AUTO_INCREMENT `dividend_start_record`
--
ALTER TABLE `dividend_start_record`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `exchange_favor_symbol`
--
ALTER TABLE `exchange_favor_symbol`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- 使用表AUTO_INCREMENT `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- 使用表AUTO_INCREMENT `financial_item`
--
ALTER TABLE `financial_item`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `financial_order`
--
ALTER TABLE `financial_order`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `hot_transfer_record`
--
ALTER TABLE `hot_transfer_record`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `init_plate`
--
ALTER TABLE `init_plate`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `legal_wallet_recharge`
--
ALTER TABLE `legal_wallet_recharge`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `legal_wallet_withdraw`
--
ALTER TABLE `legal_wallet_withdraw`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member`
--
ALTER TABLE `member`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_address`
--
ALTER TABLE `member_address`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_application`
--
ALTER TABLE `member_application`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_application_config`
--
ALTER TABLE `member_application_config`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_bonus`
--
ALTER TABLE `member_bonus`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_deposit`
--
ALTER TABLE `member_deposit`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_invite_stastic`
--
ALTER TABLE `member_invite_stastic`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_invite_stastic_rank`
--
ALTER TABLE `member_invite_stastic_rank`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_level`
--
ALTER TABLE `member_level`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_promotion`
--
ALTER TABLE `member_promotion`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_sign_record`
--
ALTER TABLE `member_sign_record`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_transaction`
--
ALTER TABLE `member_transaction`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_wallet`
--
ALTER TABLE `member_wallet`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `member_wallet_history`
--
ALTER TABLE `member_wallet_history`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1338;

--
-- 使用表AUTO_INCREMENT `mining_order`
--
ALTER TABLE `mining_order`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `mining_order_detail`
--
ALTER TABLE `mining_order_detail`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `otc_coin`
--
ALTER TABLE `otc_coin`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- 使用表AUTO_INCREMENT `otc_order`
--
ALTER TABLE `otc_order`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `promotion_card`
--
ALTER TABLE `promotion_card`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `promotion_card_order`
--
ALTER TABLE `promotion_card_order`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `red_envelope`
--
ALTER TABLE `red_envelope`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `red_envelope_detail`
--
ALTER TABLE `red_envelope_detail`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `reward_activity_setting`
--
ALTER TABLE `reward_activity_setting`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `reward_promotion_setting`
--
ALTER TABLE `reward_promotion_setting`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- 使用表AUTO_INCREMENT `reward_record`
--
ALTER TABLE `reward_record`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `sign`
--
ALTER TABLE `sign`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `sys_help`
--
ALTER TABLE `sys_help`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=323255;

--
-- 使用表AUTO_INCREMENT `tb_sms`
--
ALTER TABLE `tb_sms`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- 使用表AUTO_INCREMENT `transfer_address`
--
ALTER TABLE `transfer_address`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `transfer_record`
--
ALTER TABLE `transfer_record`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- 使用表AUTO_INCREMENT `withdraw_record`
--
ALTER TABLE `withdraw_record`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;