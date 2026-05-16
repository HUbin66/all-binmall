/*
 Navicat Premium Data Transfer

 Source Server         : SuperBin
 Source Server Type    : MySQL
 Source Server Version : 80200
 Source Host           : localhost:3306
 Source Schema         : binmall_oms

 Target Server Type    : MySQL
 Target Server Version : 80200
 File Encoding         : 65001

 Date: 19/03/2026 22:33:20
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for mq_message
-- ----------------------------
DROP TABLE IF EXISTS `mq_message`;
CREATE TABLE `mq_message`  (
  `message_id` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL,
  `to_exchane` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `routing_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `class_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `message_status` int NULL DEFAULT 0 COMMENT '0-新建 1-已发送 2-错误抵达 3-已抵达',
  `create_time` datetime NULL DEFAULT NULL,
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`message_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of mq_message
-- ----------------------------

-- ----------------------------
-- Table structure for oms_order
-- ----------------------------
DROP TABLE IF EXISTS `oms_order`;
CREATE TABLE `oms_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `member_id` bigint NULL DEFAULT NULL COMMENT 'member_id',
  `order_sn` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单号',
  `coupon_id` bigint NULL DEFAULT NULL COMMENT '使用的优惠券',
  `create_time` datetime NULL DEFAULT NULL COMMENT 'create_time',
  `member_username` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `total_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '订单总额',
  `pay_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '应付总额',
  `freight_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '运费金额',
  `promotion_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '促销优化金额（促销价、满减、阶梯价）',
  `integration_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '积分抵扣金额',
  `coupon_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '优惠券抵扣金额',
  `discount_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '后台调整订单使用的折扣金额',
  `pay_type` tinyint NULL DEFAULT NULL COMMENT '支付方式【1->支付宝；2->微信；3->银联； 4->货到付款；】',
  `source_type` tinyint NULL DEFAULT NULL COMMENT '订单来源[0->PC订单；1->app订单]',
  `status` tinyint NULL DEFAULT NULL COMMENT '订单状态【0->待付款；1->待发货；2->已发货；3->已完成；4->已关闭；5->无效订单】',
  `delivery_company` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '物流公司(配送方式)',
  `delivery_sn` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '物流单号',
  `auto_confirm_day` int NULL DEFAULT NULL COMMENT '自动确认时间（天）',
  `integration` int NULL DEFAULT NULL COMMENT '可以获得的积分',
  `growth` int NULL DEFAULT NULL COMMENT '可以获得的成长值',
  `bill_type` tinyint NULL DEFAULT NULL COMMENT '发票类型[0->不开发票；1->电子发票；2->纸质发票]',
  `bill_header` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发票抬头',
  `bill_content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '发票内容',
  `bill_receiver_phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收票人电话',
  `bill_receiver_email` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收票人邮箱',
  `receiver_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人姓名',
  `receiver_phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人电话',
  `receiver_post_code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人邮编',
  `receiver_province` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '省份/直辖市',
  `receiver_city` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '城市',
  `receiver_region` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '区',
  `receiver_detail_address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '详细地址',
  `note` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单备注',
  `confirm_status` tinyint NULL DEFAULT NULL COMMENT '确认收货状态[0->未确认；1->已确认]',
  `delete_status` tinyint NULL DEFAULT NULL COMMENT '删除状态【0->未删除；1->已删除】',
  `use_integration` int NULL DEFAULT NULL COMMENT '下单时使用的积分',
  `payment_time` datetime NULL DEFAULT NULL COMMENT '支付时间',
  `delivery_time` datetime NULL DEFAULT NULL COMMENT '发货时间',
  `receive_time` datetime NULL DEFAULT NULL COMMENT '确认收货时间',
  `comment_time` datetime NULL DEFAULT NULL COMMENT '评价时间',
  `modify_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_sn`(`order_sn` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 151 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '订单' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oms_order
-- ----------------------------
INSERT INTO `oms_order` VALUES (1, 1, 'd063b1c0dc23445489704baeb503600a', NULL, NULL, NULL, 739983.0000, 1480005.6000, 39.6000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (2, 1, '3e3f2f2c12ec406d9fb507e03241f61f', NULL, NULL, NULL, 6666.0000, 13345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (6, 1, '32d4295f567547f5b5d653f4f75896e7', NULL, NULL, NULL, 14443.0000, 28912.4000, 26.4000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (9, 1, 'fcc1d98c3dd94fa29512fd41a221ec53', NULL, NULL, NULL, 83329.0000, 166697.6000, 39.6000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (21, 1, '0ab890f7f0ea4dbfa54945a2b1e4d1e7', NULL, NULL, NULL, 46662.0000, 93337.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (23, 1, '67e85d22edb74061814f439df83fe9cf', NULL, NULL, NULL, 62216.0000, 124445.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (24, 1, '7ce99380fa7845639c7e694754a212b8', NULL, NULL, NULL, 55554.0000, 111121.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (25, 1, '49f4888198c4402aab2d7b9c0f8dc03f', NULL, NULL, NULL, 77777.0000, 155567.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (57, 1, '54fc7a8450544e18a1fa81829592e5d7', NULL, NULL, NULL, 6666.0000, 13345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (90, 1, '29988790107d43e6860a230851cc2f09', NULL, NULL, NULL, 666.0000, 1345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (91, 1, 'ea4ee8af19694bfa974bde9c2655c72a', NULL, NULL, NULL, 666.0000, 1345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (101, 1, '95b794f588894fed99e5f43fb0855924', NULL, NULL, NULL, 745543.0000, 1491152.0000, 66.0000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (123, 1, '940e40f5b9474918b8283eda74ea9a39', NULL, NULL, NULL, 666.0000, 1345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (124, 1, '493b8a54e2ed4ad6b3d4b65a6791f952', NULL, NULL, NULL, 666.0000, 1345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (125, 1, '1f233bc954a74cec8f374e1d7fc2e79b', NULL, NULL, NULL, 15554.0000, 31134.4000, 26.4000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (127, 1, '59149d4efc064aada70240f988c0a802', NULL, NULL, NULL, 666.0000, 1345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (128, 1, '9606e1db2820420b81272a2e27d81774', NULL, NULL, NULL, 15554.0000, 31134.4000, 26.4000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (132, 1, '0df2d874fdcf45c69de0964db1dbdd32', NULL, NULL, NULL, 233331.0000, 466675.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (133, 1, '14901cce8c4a4203b1709f23af663c28', NULL, NULL, NULL, 1998.0000, 4009.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (134, 1, '82ed668387dd4cbf96c65c11085e043a', NULL, NULL, NULL, 76219.0000, 152490.8000, 52.8000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (135, 1, 'ccfb786745fd4b1fba6b4ba0ed9913d3', NULL, NULL, NULL, 2664.0000, 5341.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (136, 1, '3eaba2c36a1249468f941f2740773445', NULL, NULL, NULL, 159992.0000, 320036.8000, 52.8000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (137, 1, 'c50fc13056fb478f9049a2d76e369f12', NULL, NULL, NULL, 7332.0000, 14690.4000, 26.4000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '恩施州', '恩施市', '湖北民族大学33号', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (138, 1, 'a101a64be96c4e558a2aab74be326a02', NULL, NULL, NULL, 1332.0000, 2677.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (139, 1, 'f56b44e94ed5444494cb3eef2eda0e36', NULL, NULL, NULL, 666.0000, 1345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北省', '孝感市', '汉川市', '文化世纪城', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (147, 10, 'c903facbd05146e0bdb56e57602ce7d2', NULL, NULL, NULL, 666.0000, 1345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北', '恩施', '舞阳坝', '39', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (148, 10, 'bd77ce5b10b649b1b333ee2f36db7392', NULL, NULL, NULL, 155554.0000, 311121.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北', '恩施', '舞阳坝', '39', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (149, 10, '7ece0946ea9e4920802684c84138cada', NULL, NULL, NULL, 1332.0000, 2677.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北', '恩施', '舞阳坝', '39', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (150, 11, 'c01fb02cc54b43dfba80e76d4298a20a', NULL, NULL, NULL, 666.0000, 1345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', '', '', '', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order` VALUES (151, 12, 'aed43b1800d84d4c81769dc69fa415bb', NULL, NULL, NULL, 666.0000, 1345.2000, 13.2000, NULL, NULL, NULL, NULL, 1, NULL, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '胡滨', '15971181330', NULL, '湖北', '恩施', '舞阳坝', '39', NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for oms_order_item
-- ----------------------------
DROP TABLE IF EXISTS `oms_order_item`;
CREATE TABLE `oms_order_item`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `order_id` bigint NULL DEFAULT NULL COMMENT 'order_id',
  `order_sn` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'order_sn',
  `spu_id` bigint NULL DEFAULT NULL COMMENT 'spu_id',
  `spu_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'spu_name',
  `spu_pic` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'spu_pic',
  `spu_brand` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '品牌',
  `category_id` bigint NULL DEFAULT NULL COMMENT '商品分类id',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '商品sku编号',
  `sku_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品sku名字',
  `sku_pic` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品sku图片',
  `sku_price` decimal(18, 4) NULL DEFAULT NULL COMMENT '商品sku价格',
  `sku_quantity` int NULL DEFAULT NULL COMMENT '商品购买的数量',
  `sku_attrs_vals` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品销售属性组合（JSON）',
  `promotion_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '商品促销分解金额',
  `coupon_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '优惠券优惠分解金额',
  `integration_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '积分优惠分解金额',
  `real_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '该商品经过优惠后的分解金额',
  `gift_integration` int NULL DEFAULT NULL COMMENT '赠送积分',
  `gift_growth` int NULL DEFAULT NULL COMMENT '赠送成长值',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 334 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '订单项信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oms_order_item
-- ----------------------------
INSERT INTO `oms_order_item` VALUES (1, 1, 'd063b1c0dc23445489704baeb503600a', 6, '华为手机', NULL, '9', 225, 5, '华为手机 Mate30 白色 16G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN01a2BP4G1HojcEqW3y9_!!6000000000805-0-remus.jpg_Q75.jpg_.webp', 77777.0000, 3, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (2, 1, 'd063b1c0dc23445489704baeb503600a', 10, 'Apple  13 pro手机', NULL, '12', 225, 12, 'Apple 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (3, 1, 'd063b1c0dc23445489704baeb503600a', 6, '华为手机', NULL, '9', 225, 6, '华为手机 Mate30 黑色 8G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN015HxwY31cLyg7TvoJA_!!6000000003585-0-remus.jpg_Q75.jpg_.webp', 55554.0000, 9, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (4, 2, '3e3f2f2c12ec406d9fb507e03241f61f', 10, 'Apple  13 pro手机', NULL, '12', 225, 12, 'Apple 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (12, 6, '32d4295f567547f5b5d653f4f75896e7', 10, 'Apple  13 pro手机', NULL, '12', 225, 12, 'Apple手机 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (13, 6, '32d4295f567547f5b5d653f4f75896e7', 10, 'Apple  13 pro手机', NULL, '12', 225, 13, 'Apple手机 13 pro 白色 16G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN01F9iMpR1vDFpoBedOc_!!2124156138.jpg_Q75.jpg_.webp', 7777.0000, 1, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (19, 9, 'fcc1d98c3dd94fa29512fd41a221ec53', 10, 'Apple  13 pro手机', NULL, '12', 225, 12, 'Apple手机 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 3, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (20, 9, 'fcc1d98c3dd94fa29512fd41a221ec53', 6, '华为手机', NULL, '9', 225, 6, '华为手机 Mate30 黑色 8G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN015HxwY31cLyg7TvoJA_!!6000000003585-0-remus.jpg_Q75.jpg_.webp', 55554.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (21, 9, 'fcc1d98c3dd94fa29512fd41a221ec53', 10, 'Apple  13 pro手机', NULL, '12', 225, 13, 'Apple手机 13 pro 白色 16G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN01F9iMpR1vDFpoBedOc_!!2124156138.jpg_Q75.jpg_.webp', 7777.0000, 1, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (40, 21, '0ab890f7f0ea4dbfa54945a2b1e4d1e7', 10, 'Apple  13 pro手机', NULL, '12', 225, 14, 'Apple手机 13 pro 黑色 16G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 7777.0000, 6, '\"[黑色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (42, 23, '67e85d22edb74061814f439df83fe9cf', 10, 'Apple  13 pro手机', NULL, '12', 225, 14, 'Apple手机 13 pro 黑色 16G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 7777.0000, 8, '\"[黑色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (43, 24, '7ce99380fa7845639c7e694754a212b8', 6, '华为手机', NULL, '9', 225, 6, '华为手机 Mate30 黑色 8G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN015HxwY31cLyg7TvoJA_!!6000000003585-0-remus.jpg_Q75.jpg_.webp', 55554.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (44, 25, '49f4888198c4402aab2d7b9c0f8dc03f', 6, '华为手机', NULL, '9', 225, 5, '华为手机 Mate30 白色 16G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN01a2BP4G1HojcEqW3y9_!!6000000000805-0-remus.jpg_Q75.jpg_.webp', 77777.0000, 1, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (98, 57, '54fc7a8450544e18a1fa81829592e5d7', 10, 'Apple  13 pro手机', NULL, '12', 225, 11, 'Apple手机 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN01F9iMpR1vDFpoBedOc_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 1, '\"[白色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (216, 90, '29988790107d43e6860a230851cc2f09', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (217, 91, 'ea4ee8af19694bfa974bde9c2655c72a', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (256, 101, '95b794f588894fed99e5f43fb0855924', 6, '华为手机', NULL, '9', 225, 5, '华为手机 Mate30 白色 16G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN01a2BP4G1HojcEqW3y9_!!6000000000805-0-remus.jpg_Q75.jpg_.webp', 77777.0000, 7, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (257, 101, '95b794f588894fed99e5f43fb0855924', 6, '华为手机', NULL, '9', 225, 6, '华为手机 Mate30 黑色 8G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN015HxwY31cLyg7TvoJA_!!6000000003585-0-remus.jpg_Q75.jpg_.webp', 55554.0000, 2, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (258, 101, '95b794f588894fed99e5f43fb0855924', 6, '华为手机', NULL, '9', 225, 4, '华为手机 Mate30 白色 8G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN01a2BP4G1HojcEqW3y9_!!6000000000805-0-remus.jpg_Q75.jpg_.webp', 55555.0000, 1, '\"[白色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (259, 101, '95b794f588894fed99e5f43fb0855924', 10, 'Apple  13 pro手机', NULL, '12', 225, 12, 'Apple手机 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 4, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (260, 101, '95b794f588894fed99e5f43fb0855924', 10, 'Apple  13 pro手机', NULL, '12', 225, 14, 'Apple手机 13 pro 黑色 16G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 7777.0000, 1, '\"[黑色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (265, 105, 'ea704bef74b14bc0984739572eb017e4', 6, '华为手机', NULL, '9', 225, 5, '华为手机 Mate30 白色 16G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN01a2BP4G1HojcEqW3y9_!!6000000000805-0-remus.jpg_Q75.jpg_.webp', 77777.0000, 1, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (266, 105, 'ea704bef74b14bc0984739572eb017e4', 6, '华为手机', NULL, '9', 225, 6, '华为手机 Mate30 黑色 8G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN015HxwY31cLyg7TvoJA_!!6000000003585-0-remus.jpg_Q75.jpg_.webp', 55554.0000, 2, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (276, 112, '235301dc21b541d5bc3e01365bc62e73', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 4, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (277, 113, '79dfaa82d27c467789fcf463e18bc904', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (278, 114, '09caed5710074721a31417d1b3ea6b6b', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 2, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (279, 115, '9e5e8ab240c7480a939224d6f7302215', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 3, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (280, 116, '97144ca945c845ca87d809cdd83dab14', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (287, 123, '940e40f5b9474918b8283eda74ea9a39', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (288, 124, '493b8a54e2ed4ad6b3d4b65a6791f952', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (289, 125, '1f233bc954a74cec8f374e1d7fc2e79b', 10, 'Apple  13 pro手机', NULL, '12', 225, 13, 'Apple手机 13 pro 白色 16G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN01F9iMpR1vDFpoBedOc_!!2124156138.jpg_Q75.jpg_.webp', 7777.0000, 1, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (290, 125, '1f233bc954a74cec8f374e1d7fc2e79b', 10, 'Apple  13 pro手机', NULL, '12', 225, 14, 'Apple手机 13 pro 黑色 16G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 7777.0000, 1, '\"[黑色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (292, 127, '59149d4efc064aada70240f988c0a802', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (293, 128, '9606e1db2820420b81272a2e27d81774', 10, 'Apple  13 pro手机', NULL, '12', 225, 13, 'Apple手机 13 pro 白色 16G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN01F9iMpR1vDFpoBedOc_!!2124156138.jpg_Q75.jpg_.webp', 7777.0000, 1, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (294, 128, '9606e1db2820420b81272a2e27d81774', 10, 'Apple  13 pro手机', NULL, '12', 225, 14, 'Apple手机 13 pro 黑色 16G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 7777.0000, 1, '\"[黑色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (299, 132, '0df2d874fdcf45c69de0964db1dbdd32', 6, '华为手机', NULL, '9', 225, 5, '华为手机 Mate30 白色 16G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN01a2BP4G1HojcEqW3y9_!!6000000000805-0-remus.jpg_Q75.jpg_.webp', 77777.0000, 3, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (300, 133, '14901cce8c4a4203b1709f23af663c28', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 3, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (301, 134, '82ed668387dd4cbf96c65c11085e043a', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (302, 134, '82ed668387dd4cbf96c65c11085e043a', 10, 'Apple  13 pro手机', NULL, '12', 225, 12, 'Apple手机 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (303, 134, '82ed668387dd4cbf96c65c11085e043a', 10, 'Apple  13 pro手机', NULL, '12', 225, 11, 'Apple手机 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN01F9iMpR1vDFpoBedOc_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 2, '\"[白色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (304, 134, '82ed668387dd4cbf96c65c11085e043a', 6, '华为手机', NULL, '9', 225, 4, '华为手机 Mate30 白色 8G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN01a2BP4G1HojcEqW3y9_!!6000000000805-0-remus.jpg_Q75.jpg_.webp', 55555.0000, 1, '\"[白色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (305, 135, 'ccfb786745fd4b1fba6b4ba0ed9913d3', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 4, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (306, 136, '3eaba2c36a1249468f941f2740773445', 10, 'Apple  13 pro手机', NULL, '12', 225, 11, 'Apple手机 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN01F9iMpR1vDFpoBedOc_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 3, '\"[白色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (307, 136, '3eaba2c36a1249468f941f2740773445', 6, '华为手机', NULL, '9', 225, 6, '华为手机 Mate30 黑色 8G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN015HxwY31cLyg7TvoJA_!!6000000003585-0-remus.jpg_Q75.jpg_.webp', 55554.0000, 2, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (308, 136, '3eaba2c36a1249468f941f2740773445', 10, 'Apple  13 pro手机', NULL, '12', 225, 12, 'Apple手机 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 2, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (309, 136, '3eaba2c36a1249468f941f2740773445', 10, 'Apple  13 pro手机', NULL, '12', 225, 13, 'Apple手机 13 pro 白色 16G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN01F9iMpR1vDFpoBedOc_!!2124156138.jpg_Q75.jpg_.webp', 7777.0000, 2, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (310, 137, 'c50fc13056fb478f9049a2d76e369f12', 10, 'Apple  13 pro手机', NULL, '12', 225, 12, 'Apple手机 13 pro 白色 8G内存', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-06/O1CN010EJl0t1vDFpeyaci5_!!2124156138.jpg_Q75.jpg_.webp', 6666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (311, 137, 'c50fc13056fb478f9049a2d76e369f12', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (312, 138, 'a101a64be96c4e558a2aab74be326a02', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 2, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (313, 139, 'f56b44e94ed5444494cb3eef2eda0e36', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (330, 147, 'c903facbd05146e0bdb56e57602ce7d2', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (331, 148, 'bd77ce5b10b649b1b333ee2f36db7392', 6, '华为手机', NULL, '9', 225, 5, '华为手机 Mate30 白色 16G', 'https://binmall.oss-cn-hangzhou.aliyuncs.com/2022-11-05/O1CN01a2BP4G1HojcEqW3y9_!!6000000000805-0-remus.jpg_Q75.jpg_.webp', 77777.0000, 2, '\"[白色, 16G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (332, 149, '7ece0946ea9e4920802684c84138cada', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 2, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (333, 150, 'c01fb02cc54b43dfba80e76d4298a20a', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `oms_order_item` VALUES (334, 151, 'aed43b1800d84d4c81769dc69fa415bb', 11, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', NULL, '9', 225, 15, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 'https://img11.360buyimg.com/n7/jfs/t1/193710/19/45539/41675/6551ea81F2465f288/c2d06e7bb1523ab6.jpg', 666.0000, 1, '\"[黑色, 8G]\"', NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for oms_order_operate_history
-- ----------------------------
DROP TABLE IF EXISTS `oms_order_operate_history`;
CREATE TABLE `oms_order_operate_history`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单id',
  `operate_man` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '操作人[用户；系统；后台管理员]',
  `create_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `order_status` tinyint NULL DEFAULT NULL COMMENT '订单状态【0->待付款；1->待发货；2->已发货；3->已完成；4->已关闭；5->无效订单】',
  `note` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '订单操作历史记录' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oms_order_operate_history
-- ----------------------------

-- ----------------------------
-- Table structure for oms_order_return_apply
-- ----------------------------
DROP TABLE IF EXISTS `oms_order_return_apply`;
CREATE TABLE `oms_order_return_apply`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `order_id` bigint NULL DEFAULT NULL COMMENT 'order_id',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '退货商品id',
  `order_sn` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单编号',
  `create_time` datetime NULL DEFAULT NULL COMMENT '申请时间',
  `member_username` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '会员用户名',
  `return_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '退款金额',
  `return_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '退货人姓名',
  `return_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '退货人电话',
  `status` tinyint(1) NULL DEFAULT NULL COMMENT '申请状态[0->待处理；1->退货中；2->已完成；3->已拒绝]',
  `handle_time` datetime NULL DEFAULT NULL COMMENT '处理时间',
  `sku_img` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品图片',
  `sku_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品名称',
  `sku_brand` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品品牌',
  `sku_attrs_vals` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品销售属性(JSON)',
  `sku_count` int NULL DEFAULT NULL COMMENT '退货数量',
  `sku_price` decimal(18, 4) NULL DEFAULT NULL COMMENT '商品单价',
  `sku_real_price` decimal(18, 4) NULL DEFAULT NULL COMMENT '商品实际支付单价',
  `reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '原因',
  `description述` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
  `desc_pics` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '凭证图片，以逗号隔开',
  `handle_note` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处理备注',
  `handle_man` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处理人员',
  `receive_man` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人',
  `receive_time` datetime NULL DEFAULT NULL COMMENT '收货时间',
  `receive_note` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货备注',
  `receive_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货电话',
  `company_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '公司收货地址',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '订单退货申请' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oms_order_return_apply
-- ----------------------------

-- ----------------------------
-- Table structure for oms_order_return_reason
-- ----------------------------
DROP TABLE IF EXISTS `oms_order_return_reason`;
CREATE TABLE `oms_order_return_reason`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '退货原因名',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `status` tinyint(1) NULL DEFAULT NULL COMMENT '启用状态',
  `create_time` datetime NULL DEFAULT NULL COMMENT 'create_time',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '退货原因' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oms_order_return_reason
-- ----------------------------

-- ----------------------------
-- Table structure for oms_order_setting
-- ----------------------------
DROP TABLE IF EXISTS `oms_order_setting`;
CREATE TABLE `oms_order_setting`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `flash_order_overtime` int NULL DEFAULT NULL COMMENT '秒杀订单超时关闭时间(分)',
  `normal_order_overtime` int NULL DEFAULT NULL COMMENT '正常订单超时时间(分)',
  `confirm_overtime` int NULL DEFAULT NULL COMMENT '发货后自动确认收货时间（天）',
  `finish_overtime` int NULL DEFAULT NULL COMMENT '自动完成交易时间，不能申请退货（天）',
  `comment_overtime` int NULL DEFAULT NULL COMMENT '订单完成后自动好评时间（天）',
  `member_level` tinyint NULL DEFAULT NULL COMMENT '会员等级【0-不限会员等级，全部通用；其他-对应的其他会员等级】',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '订单配置信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oms_order_setting
-- ----------------------------

-- ----------------------------
-- Table structure for oms_payment_info
-- ----------------------------
DROP TABLE IF EXISTS `oms_payment_info`;
CREATE TABLE `oms_payment_info`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `order_sn` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单号（对外业务号）',
  `order_id` bigint NULL DEFAULT NULL COMMENT '订单id',
  `alipay_trade_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付宝交易流水号',
  `total_amount` decimal(18, 4) NULL DEFAULT NULL COMMENT '支付总金额',
  `subject` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '交易内容',
  `payment_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付状态',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `confirm_time` datetime NULL DEFAULT NULL COMMENT '确认时间',
  `callback_content` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回调内容',
  `callback_time` datetime NULL DEFAULT NULL COMMENT '回调时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_sn`(`order_sn` ASC) USING BTREE,
  UNIQUE INDEX `alipay_trade_no`(`alipay_trade_no` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '支付信息表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oms_payment_info
-- ----------------------------

-- ----------------------------
-- Table structure for oms_refund_info
-- ----------------------------
DROP TABLE IF EXISTS `oms_refund_info`;
CREATE TABLE `oms_refund_info`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `order_return_id` bigint NULL DEFAULT NULL COMMENT '退款的订单',
  `refund` decimal(18, 4) NULL DEFAULT NULL COMMENT '退款金额',
  `refund_sn` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '退款交易流水号',
  `refund_status` tinyint(1) NULL DEFAULT NULL COMMENT '退款状态',
  `refund_channel` tinyint NULL DEFAULT NULL COMMENT '退款渠道[1-支付宝，2-微信，3-银联，4-汇款]',
  `refund_content` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '退款信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of oms_refund_info
-- ----------------------------

-- ----------------------------
-- Table structure for undo_log
-- ----------------------------
DROP TABLE IF EXISTS `undo_log`;
CREATE TABLE `undo_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `branch_id` bigint NOT NULL,
  `xid` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `context` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `rollback_info` longblob NOT NULL,
  `log_status` int NOT NULL,
  `log_created` datetime NOT NULL,
  `log_modified` datetime NOT NULL,
  `ext` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `ux_undo_log`(`xid` ASC, `branch_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of undo_log
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
