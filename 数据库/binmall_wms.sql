/*
 Navicat Premium Data Transfer

 Source Server         : SuperBin
 Source Server Type    : MySQL
 Source Server Version : 80200
 Source Host           : localhost:3306
 Source Schema         : binmall_wms

 Target Server Type    : MySQL
 Target Server Version : 80200
 File Encoding         : 65001

 Date: 19/03/2026 22:33:50
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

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

-- ----------------------------
-- Table structure for wms_purchase
-- ----------------------------
DROP TABLE IF EXISTS `wms_purchase`;
CREATE TABLE `wms_purchase`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `assignee_id` bigint NULL DEFAULT NULL,
  `assignee_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `phone` char(13) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `priority` int NULL DEFAULT NULL,
  `status` int NULL DEFAULT NULL,
  `ware_id` bigint NULL DEFAULT NULL,
  `amount` decimal(18, 4) NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL,
  `update_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '采购信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wms_purchase
-- ----------------------------

-- ----------------------------
-- Table structure for wms_purchase_detail
-- ----------------------------
DROP TABLE IF EXISTS `wms_purchase_detail`;
CREATE TABLE `wms_purchase_detail`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `purchase_id` bigint NULL DEFAULT NULL COMMENT '采购单id',
  `sku_id` bigint NULL DEFAULT NULL COMMENT '采购商品id',
  `sku_num` int NULL DEFAULT NULL COMMENT '采购数量',
  `sku_price` decimal(18, 4) NULL DEFAULT NULL COMMENT '采购金额',
  `ware_id` bigint NULL DEFAULT NULL COMMENT '仓库id',
  `status` int NULL DEFAULT NULL COMMENT '状态[0新建，1已分配，2正在采购，3已完成，4采购失败]',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wms_purchase_detail
-- ----------------------------

-- ----------------------------
-- Table structure for wms_ware_info
-- ----------------------------
DROP TABLE IF EXISTS `wms_ware_info`;
CREATE TABLE `wms_ware_info`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '仓库名',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '仓库地址',
  `areacode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '区域编码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '仓库信息' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wms_ware_info
-- ----------------------------

-- ----------------------------
-- Table structure for wms_ware_order_task
-- ----------------------------
DROP TABLE IF EXISTS `wms_ware_order_task`;
CREATE TABLE `wms_ware_order_task`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `order_id` bigint NULL DEFAULT NULL COMMENT 'order_id',
  `order_sn` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'order_sn',
  `consignee` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人',
  `consignee_tel` char(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收货人电话',
  `delivery_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '配送地址',
  `order_comment` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单备注',
  `payment_way` tinyint(1) NULL DEFAULT NULL COMMENT '付款方式【 1:在线付款 2:货到付款】',
  `task_status` tinyint NULL DEFAULT NULL COMMENT '任务状态',
  `order_body` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单描述',
  `tracking_no` char(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '物流单号',
  `create_time` datetime NULL DEFAULT NULL COMMENT 'create_time',
  `ware_id` bigint NULL DEFAULT NULL COMMENT '仓库id',
  `task_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工作单备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 94 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '库存工作单' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wms_ware_order_task
-- ----------------------------

-- ----------------------------
-- Table structure for wms_ware_order_task_detail
-- ----------------------------
DROP TABLE IF EXISTS `wms_ware_order_task_detail`;
CREATE TABLE `wms_ware_order_task_detail`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `sku_id` bigint NULL DEFAULT NULL COMMENT 'sku_id',
  `sku_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'sku_name',
  `sku_num` int NULL DEFAULT NULL COMMENT '购买个数',
  `task_id` bigint NULL DEFAULT NULL COMMENT '工作单id',
  `ware_id` bigint NULL DEFAULT NULL COMMENT '仓库id',
  `lock_status` int NULL DEFAULT NULL COMMENT '1-已锁定  2-已解锁  3-扣减',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 236 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '库存工作单' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wms_ware_order_task_detail
-- ----------------------------

-- ----------------------------
-- Table structure for wms_ware_sku
-- ----------------------------
DROP TABLE IF EXISTS `wms_ware_sku`;
CREATE TABLE `wms_ware_sku`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `sku_id` bigint NULL DEFAULT NULL COMMENT 'sku_id',
  `ware_id` bigint NULL DEFAULT NULL COMMENT '仓库id',
  `stock` int NULL DEFAULT NULL COMMENT '库存数',
  `sku_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'sku_name',
  `stock_locked` int NULL DEFAULT 0 COMMENT '锁定库存',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `sku_id`(`sku_id` ASC) USING BTREE,
  INDEX `ware_id`(`ware_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 60 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商品库存' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of wms_ware_sku
-- ----------------------------
INSERT INTO `wms_ware_sku` VALUES (1, 4, NULL, 998, '华为手机 Mate30 白色 8G', 3);
INSERT INTO `wms_ware_sku` VALUES (2, 5, NULL, 982, '华为手机 Mate30 白色 16G', 10);
INSERT INTO `wms_ware_sku` VALUES (3, 6, NULL, 964, '华为手机 Mate30 黑色 8G', 110);
INSERT INTO `wms_ware_sku` VALUES (4, 7, NULL, 1000, '华为手机 Mate30 黑色 16G', 3);
INSERT INTO `wms_ware_sku` VALUES (5, 11, NULL, 994, 'Apple 13 pro 白色 8G内存', 4);
INSERT INTO `wms_ware_sku` VALUES (6, 12, NULL, 984, 'Apple 13 pro 黑色 8G内存', 2);
INSERT INTO `wms_ware_sku` VALUES (7, 13, NULL, 994, 'Apple 13 pro 白色 16G内存', 1);
INSERT INTO `wms_ware_sku` VALUES (8, 14, NULL, 983, 'Apple 13 pro 黑色 16G内存', 2);
INSERT INTO `wms_ware_sku` VALUES (9, 16, NULL, 1000, 'Apple iPone 15 蓝色 256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (10, 17, NULL, 1000, 'Apple iPone 15 蓝色 128GB', 0);
INSERT INTO `wms_ware_sku` VALUES (11, 18, NULL, 1000, 'Apple iPone 15 粉色 256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (12, 19, NULL, 1000, 'Apple iPone 15 粉色 128GB', 0);
INSERT INTO `wms_ware_sku` VALUES (13, 20, NULL, 1000, 'Apple iPone 15 黄色 256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (14, 21, NULL, 1000, 'Apple iPone 15 黄色 128GB', 0);
INSERT INTO `wms_ware_sku` VALUES (15, 22, NULL, 1000, 'Apple iPone 15 绿色 256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (16, 23, NULL, 1000, 'Apple iPone 15 绿色 128GB', 0);
INSERT INTO `wms_ware_sku` VALUES (17, 15, NULL, 980, 'HUAWEI/华为nova 11 前置6000万超广角人像学生补贴昆仑玻璃超薄直面屏智能手机新品华为官方旗舰店老人机', 0);
INSERT INTO `wms_ware_sku` VALUES (18, 25, NULL, 1000, 'Vivo X70 Pro 独白 8GB+128GB', 0);
INSERT INTO `wms_ware_sku` VALUES (19, 26, NULL, 1000, 'Vivo X70 Pro 独白 12GB+256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (20, 27, NULL, 1000, 'Vivo X70 Pro 至黑 8GB+128GB', 0);
INSERT INTO `wms_ware_sku` VALUES (21, 28, NULL, 1000, 'Vivo X70 Pro 至黑 12GB+256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (22, 29, NULL, 1000, 'Vivo X70 Pro 星云 8GB+128GB', 0);
INSERT INTO `wms_ware_sku` VALUES (23, 30, NULL, 1000, 'Vivo X70 Pro 星云 12GB+256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (24, 60, NULL, 1000, '华为畅享 70 Pro 1亿像素超清影像40W超级快充5000mAh大电池长续航 翡翠冷 256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (25, 61, NULL, 1000, '华为畅享 70 Pro 1亿像素超清影像40W超级快充5000mAh大电池长续航 翡翠冷 128GB', 0);
INSERT INTO `wms_ware_sku` VALUES (26, 62, NULL, 1000, '华为畅享 70 Pro 1亿像素超清影像40W超级快充5000mAh大电池长续航 耀金黑 256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (27, 63, NULL, 1000, '华为畅享 70 Pro 1亿像素超清影像40W超级快充5000mAh大电池长续航 耀金黑 128GB', 0);
INSERT INTO `wms_ware_sku` VALUES (28, 31, NULL, 1000, '南极人【两面穿】棉服男棉衣秋冬季潮流加厚外套男士衣服秋冬装男装 蓝色 M（建议100-130）', 0);
INSERT INTO `wms_ware_sku` VALUES (29, 32, NULL, 1000, '南极人【两面穿】棉服男棉衣秋冬季潮流加厚外套男士衣服秋冬装男装 蓝色 M（建议100-130）', 0);
INSERT INTO `wms_ware_sku` VALUES (30, 33, NULL, 1000, '南极人【两面穿】棉服男棉衣秋冬季潮流加厚外套男士衣服秋冬装男装 蓝色 XL（建议150-170）', 0);
INSERT INTO `wms_ware_sku` VALUES (31, 34, NULL, 1000, '南极人【两面穿】棉服男棉衣秋冬季潮流加厚外套男士衣服秋冬装男装 蓝色 L(建议130-150)', 0);
INSERT INTO `wms_ware_sku` VALUES (32, 35, NULL, 1000, '南极人【两面穿】棉服男棉衣秋冬季潮流加厚外套男士衣服秋冬装男装 粉色 M（建议100-130）', 0);
INSERT INTO `wms_ware_sku` VALUES (33, 36, NULL, 1000, '南极人【两面穿】棉服男棉衣秋冬季潮流加厚外套男士衣服秋冬装男装 粉色 XL（建议150-170）', 0);
INSERT INTO `wms_ware_sku` VALUES (34, 37, NULL, 1000, '南极人【两面穿】棉服男棉衣秋冬季潮流加厚外套男士衣服秋冬装男装 粉色 L(建议130-150)', 0);
INSERT INTO `wms_ware_sku` VALUES (35, 38, NULL, 1000, '南极人【两面穿】棉服男棉衣秋冬季潮流加厚外套男士衣服秋冬装男装 黑色 M（建议100-130）', 0);
INSERT INTO `wms_ware_sku` VALUES (36, 39, NULL, 1000, '南极人【两面穿】棉服男棉衣秋冬季潮流加厚外套男士衣服秋冬装男装 黑色 XL（建议150-170）', 0);
INSERT INTO `wms_ware_sku` VALUES (37, 40, NULL, 1000, '南极人【两面穿】棉服男棉衣秋冬季潮流加厚外套男士衣服秋冬装男装 黑色 L(建议130-150)', 0);
INSERT INTO `wms_ware_sku` VALUES (38, 41, NULL, 1000, '耐克（NIKE）AIR JORDAN 1 MID AJ1  41', 0);
INSERT INTO `wms_ware_sku` VALUES (39, 42, NULL, 1000, '耐克（NIKE）AIR JORDAN 1 MID AJ1  42', 0);
INSERT INTO `wms_ware_sku` VALUES (40, 43, NULL, 1000, '耐克（NIKE）AIR JORDAN 1 MID AJ1  43', 0);
INSERT INTO `wms_ware_sku` VALUES (41, 44, NULL, 1000, '欧莱雅复颜视黄醇水乳套装补水抗皱紧致保湿护肤品化妆品新年礼物送女生 复颜水乳', 0);
INSERT INTO `wms_ware_sku` VALUES (42, 45, NULL, 1000, '欧莱雅复颜视黄醇水乳套装补水抗皱紧致保湿护肤品化妆品新年礼物送女生 玻色因水乳', 0);
INSERT INTO `wms_ware_sku` VALUES (43, 46, NULL, 1000, '欧莱雅复颜视黄醇水乳套装补水抗皱紧致保湿护肤品化妆品新年礼物送女生 葡萄籽水乳', 0);
INSERT INTO `wms_ware_sku` VALUES (44, 47, NULL, 1000, '欧莱雅复颜视黄醇水乳套装补水抗皱紧致保湿护肤品化妆品新年礼物送女生 注光水乳', 0);
INSERT INTO `wms_ware_sku` VALUES (45, 48, NULL, 1000, '李宁（LI-NING）弹力绳弹力带拉力器健身阻力带拉伸带男女引体向上单杠辅助带瑜伽伸展拉力带力量训练器材紫 朱红', 0);
INSERT INTO `wms_ware_sku` VALUES (46, 49, NULL, 1000, '李宁（LI-NING）弹力绳弹力带拉力器健身阻力带拉伸带男女引体向上单杠辅助带瑜伽伸展拉力带力量训练器材紫 魅紫', 0);
INSERT INTO `wms_ware_sku` VALUES (47, 50, NULL, 1000, '李宁（LI-NING）弹力绳弹力带拉力器健身阻力带拉伸带男女引体向上单杠辅助带瑜伽伸展拉力带力量训练器材紫 海蓝', 0);
INSERT INTO `wms_ware_sku` VALUES (48, 51, NULL, 1000, '华为（HUAWEI）旗舰手机 Mate 60 Pro  雅丹黑 12GB+256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (49, 52, NULL, 1000, '华为（HUAWEI）旗舰手机 Mate 60 Pro  雅丹黑 12GB+512GB', 0);
INSERT INTO `wms_ware_sku` VALUES (50, 53, NULL, 1000, '华为（HUAWEI）旗舰手机 Mate 60 Pro  雅丹黑 12GB+1T', 0);
INSERT INTO `wms_ware_sku` VALUES (51, 54, NULL, 1000, '华为（HUAWEI）旗舰手机 Mate 60 Pro  南糯紫 12GB+256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (52, 55, NULL, 1000, '华为（HUAWEI）旗舰手机 Mate 60 Pro  南糯紫 12GB+512GB', 0);
INSERT INTO `wms_ware_sku` VALUES (53, 56, NULL, 1000, '华为（HUAWEI）旗舰手机 Mate 60 Pro  南糯紫 12GB+1T', 0);
INSERT INTO `wms_ware_sku` VALUES (54, 57, NULL, 1000, '华为（HUAWEI）旗舰手机 Mate 60 Pro  雅川青 12GB+256GB', 0);
INSERT INTO `wms_ware_sku` VALUES (55, 58, NULL, 1000, '华为（HUAWEI）旗舰手机 Mate 60 Pro  雅川青 12GB+512GB', 0);
INSERT INTO `wms_ware_sku` VALUES (56, 59, NULL, 1000, '华为（HUAWEI）旗舰手机 Mate 60 Pro  雅川青 12GB+1T', 0);

SET FOREIGN_KEY_CHECKS = 1;
