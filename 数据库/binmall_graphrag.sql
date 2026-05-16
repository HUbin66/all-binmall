/*
 Navicat Premium Data Transfer

 Source Server         : SuperBin
 Source Server Type    : MySQL
 Source Server Version : 80200
 Source Host           : localhost:3306
 Source Schema         : binmall_graphrag

 Target Server Type    : MySQL
 Target Server Version : 80200
 File Encoding         : 65001

 Date: 20/03/2026 15:20:53
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for agent_product_knowledge
-- ----------------------------
DROP TABLE IF EXISTS `agent_product_knowledge`;
CREATE TABLE `agent_product_knowledge`  (
  `sku_id` bigint NOT NULL COMMENT '唯一锚点，必须与pms_sku_info对应',
  `spu_id` bigint NULL DEFAULT NULL,
  `brand_id` bigint NULL DEFAULT NULL,
  `catalog_id` bigint NULL DEFAULT NULL,
  `sku_title` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品名，包含核心卖点',
  `sku_price` int NULL DEFAULT NULL COMMENT '整数价格，方便大模型做区间比对（如预算8000以内）',
  `brand_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '品牌名，图谱节点',
  `catalog_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分类名，图谱节点',
  `target_audience` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '适用人群，图谱推理核心',
  `core_pain_point` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '解决痛点/场景，图谱推理核心',
  `sku_img` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `sale_count` bigint NULL DEFAULT 0,
  `has_stock` tinyint(1) NULL DEFAULT 1 COMMENT 'AI 只推荐有货的',
  `other_attrs_json` json NULL,
  PRIMARY KEY (`sku_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'AI智能体专属_商品知识宽表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of agent_product_knowledge
-- ----------------------------
INSERT INTO `agent_product_knowledge` VALUES (10001, 101, 1, 501, 'SKG 颈椎按摩仪 K5 尊享版 节日送礼', 499, 'SKG', '健康电器', '中老年,长辈,上班族', '颈椎酸痛,久坐疲劳,睡眠不好', 'https://img14.360buyimg.com/n0/jfs/t1/170942/26/28965/90412/624bc8baE58e80735/7e74dccecd9d7e5b.jpg', 5200, 1, '{\"color\": \"星空灰\", \"weight\": \"150g\"}');
INSERT INTO `agent_product_knowledge` VALUES (10002, 102, 2, 502, '华为 HUAWEI WATCH D 腕部心电血压记录仪 智能手表', 2488, '华为', '智能穿戴', '中老年,长辈,高血压人群', '血压监测,健康预警,心脏健康', 'https://img14.360buyimg.com/n0/jfs/t1/200635/19/18029/107758/61b151baEfc0ea63a/4d60233ea18251e6.jpg', 3100, 1, '{\"color\": \"曜石黑\", \"battery\": \"7天\"}');
INSERT INTO `agent_product_knowledge` VALUES (10003, 103, 3, 503, '同仁堂 破壁灵芝孢子粉胶囊 增强免疫力', 698, '同仁堂', '传统滋补', '中老年,体质虚弱者,长辈', '免疫力低下,术后恢复,易疲劳', 'https://img14.360buyimg.com/n0/jfs/t1/220261/12/12733/159473/61d2d5fbE1be20023/12b6f17e3be9922e.jpg', 8900, 1, '{\"spec\": \"0.3g*90粒\"}');
INSERT INTO `agent_product_knowledge` VALUES (10004, 104, 4, 504, '网易严选 泰国天然乳胶枕 护颈助眠', 199, '网易严选', '家纺床品', '中老年,失眠人群,上班族', '落枕,睡眠质量差,颈椎酸痛', 'https://img14.360buyimg.com/n0/jfs/t1/141042/15/30676/123984/636b13cfE160913de/92ec2ff12b2edc77.jpg', 12000, 1, '{\"material\": \"93%天然乳胶\"}');
INSERT INTO `agent_product_knowledge` VALUES (10005, 201, 5, 601, '联想拯救者 Y9000P 16英寸电竞游戏本 (i9 4080)', 14999, '联想', '游戏本', '电竞玩家,极客,大学生', '性能瓶颈,游戏卡顿,高刷需求', 'https://img14.360buyimg.com/n0/jfs/t1/139361/15/34757/78087/63ed7e5cFe722a440/1c8f1e626e2a22be.jpg', 1500, 1, '{\"cpu\": \"i9-13900HX\", \"gpu\": \"RTX4080\"}');
INSERT INTO `agent_product_knowledge` VALUES (10006, 202, 6, 602, '罗技（G）PRO X SUPERLIGHT 狗屁王2代 无线鼠标', 899, '罗技', '外设鼠标', '电竞玩家,FPS爱好者,FPS玩家', '鼠标太重,定位不准,手腕疲劳', 'https://img14.360buyimg.com/n0/jfs/t1/169123/21/28073/52024/62283e3cEfc90629a/e7dbd077dd0ed608.jpg', 4500, 1, '{\"dpi\": \"25600\", \"weight\": \"63g\"}');
INSERT INTO `agent_product_knowledge` VALUES (10007, 203, 7, 603, '保时捷设计 联名款人体工学电竞椅', 2999, '保时捷设计', '电脑椅', '电竞玩家,久坐办公,土豪玩家', '腰椎劳损,久坐疲劳,背部闷热', 'https://img14.360buyimg.com/n0/jfs/t1/151062/22/27271/81216/62cbb407E44cc96c7/eb9bfb0e1e695f2d.jpg', 300, 1, '{\"material\": \"全网布\"}');
INSERT INTO `agent_product_knowledge` VALUES (10008, 204, 6, 602, '罗技（G）M590 多设备静音无线鼠标', 199, '罗技', '外设鼠标', '上班族,学生党,轻度游戏', '点击噪音大,多设备切换麻烦', 'https://img14.360buyimg.com/n0/jfs/t1/118837/4/19223/64756/5f7d3d71E8b4e7b16/092e071cd3f2d26d.jpg', 8500, 1, '{\"feature\": \"90%降噪\"}');
INSERT INTO `agent_product_knowledge` VALUES (10009, 301, 8, 701, '索尼（SONY）WH-1000XM5 头戴式无线降噪耳机', 2499, '索尼', '影音耳机', '上班族,差旅人士,考研党', '环境嘈杂,注意力不集中,通勤吵闹', 'https://img14.360buyimg.com/n0/jfs/t1/158564/20/31415/78608/63bcdeccFf49eb2db/eb9fb34fbf1eb11b.jpg', 3200, 1, '{\"color\": \"铂金银\", \"feature\": \"双芯降噪\"}');
INSERT INTO `agent_product_knowledge` VALUES (10010, 302, 9, 702, '雀巢 Nespresso 胶囊咖啡机 Essenza Mini', 899, '雀巢', '厨房小家电', '上班族,咖啡爱好者,单身贵族', '早起犯困,工作效率低,萃取麻烦', 'https://img14.360buyimg.com/n0/jfs/t1/116934/17/23382/100064/6231a4ccE3faef470/c3c2b185b1cc8c8d.jpg', 6700, 1, '{\"pressure\": \"19Bar\"}');
INSERT INTO `agent_product_knowledge` VALUES (10011, 303, 1, 501, 'SKG 眼部按摩仪 蒸汽热敷 E3', 399, 'SKG', '健康电器', '上班族,熬夜党,学生党', '眼部干涩,视力疲劳,黑眼圈', 'https://img14.360buyimg.com/n0/jfs/t1/170942/26/28965/90412/624bc8baE58e80735/7e74dccecd9d7e5b.jpg', 4100, 1, '{\"mode\": \"恒温热敷\"}');
INSERT INTO `agent_product_knowledge` VALUES (10012, 304, 10, 703, '黑白调 人体工学办公椅 护腰撑背', 599, '黑白调', '电脑椅', '上班族,程序员,居家办公', '腰椎劳损,久坐疲劳,颈椎酸痛', 'https://img14.360buyimg.com/n0/jfs/t1/151062/22/27271/81216/62cbb407E44cc96c7/eb9bfb0e1e695f2d.jpg', 15000, 1, '{\"feature\": \"自适应护腰\"}');
INSERT INTO `agent_product_knowledge` VALUES (10013, 105, 11, 505, '欧姆龙 (OMRON) 电子血压计 语音播报', 299, '欧姆龙', '医疗器械', '中老年,长辈,高血压人群', '视力不好,操作繁琐,血压波动', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=OMRON', 25000, 1, '{\"feature\": \"大屏全中文\"}');
INSERT INTO `agent_product_knowledge` VALUES (10014, 106, 12, 501, '飞利浦 (PHILIPS) 智能恒温泡脚桶 折叠足浴盆', 359, '飞利浦', '健康电器', '中老年,长辈,上班族,女性群体', '手脚冰凉,睡眠质量差,风湿关节痛', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Philips+Foot', 12000, 1, '{\"feature\": \"水电分离\"}');
INSERT INTO `agent_product_knowledge` VALUES (10015, 107, 13, 503, '钙尔奇 (Caltrate) 碳酸钙 D3 补钙片 中老年专用', 128, '钙尔奇', '传统滋补', '中老年,长辈,孕妇', '骨质疏松,关节酸痛,腿抽筋', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Caltrate', 48000, 1, '{\"spec\": \"100片\"}');
INSERT INTO `agent_product_knowledge` VALUES (10016, 108, 14, 505, '鱼跃 (yuwell) 医用级 3L 制氧机 带雾化', 1299, '鱼跃', '医疗器械', '中老年,长辈,呼吸系统疾病者', '胸闷气短,呼吸不畅,心脑血管养护', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Yuwell', 8900, 1, '{\"flow\": \"3L/min\"}');
INSERT INTO `agent_product_knowledge` VALUES (10017, 109, 15, 801, '斯凯奇 (Skechers) 健步鞋 软底防滑 散步鞋', 399, '斯凯奇', '休闲鞋', '中老年,长辈,孕妇,上班族', '足底筋膜炎,走路累,容易滑倒', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Skechers', 35000, 1, '{\"material\": \"记忆棉鞋垫\"}');
INSERT INTO `agent_product_knowledge` VALUES (10018, 110, 16, 503, 'Swisse 斯维诗 奶蓟草 护肝片 熬夜常备', 158, 'Swisse', '传统滋补', '上班族,熬夜党,应酬饮酒者', '经常熬夜,酒后不适,肝脏负担重', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Swisse', 56000, 1, '{\"spec\": \"120粒\"}');
INSERT INTO `agent_product_knowledge` VALUES (10019, 111, 17, 505, '罗氏 (Roche) 智航 血糖仪 免调码 高精度', 219, '罗氏', '医疗器械', '中老年,糖尿病患者,孕妇', '测糖疼,操作复杂,结果不准', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Roche', 19000, 1, '{\"feature\": \"无痛采血\"}');
INSERT INTO `agent_product_knowledge` VALUES (10020, 112, 18, 505, '小米 (MI) 智能提醒药盒 微信小程序防忘', 59, '小米', '智能穿戴', '中老年,长辈,慢性病患者,上班族', '忘记吃药,吃错药,频繁出差', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=MI+Pill', 4500, 1, '{\"color\": \"纯白\"}');
INSERT INTO `agent_product_knowledge` VALUES (10021, 113, 19, 501, '松下 (Panasonic) 超声波 假牙/正畸保持器 清洗机', 299, '松下', '健康电器', '中老年,长辈,正畸人群', '牙套难刷,异味细菌,假牙清洁', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Panasonic', 6700, 1, '{\"feature\": \"42kHz超声波\"}');
INSERT INTO `agent_product_knowledge` VALUES (10022, 114, 20, 503, '雅培 (Abbott) 安素 肠内营养粉 术后恢复全营养', 238, '雅培', '传统滋补', '中老年,术后恢复者,营养不良者', '食欲不振,消化不良,术后体弱', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Abbott', 11000, 1, '{\"spec\": \"900g\"}');
INSERT INTO `agent_product_knowledge` VALUES (10023, 205, 21, 604, '华硕 (ASUS) ROG RTX 4090 猛禽 旗舰显卡', 15999, '华硕', '电脑配件', '电竞玩家,极客,3D渲染工作者', '帧率低,渲染慢,画质卡顿', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=ROG+4090', 800, 1, '{\"vram\": \"24G\"}');
INSERT INTO `agent_product_knowledge` VALUES (10024, 206, 22, 605, 'AOC 27英寸 2K 165Hz 1ms 快速液晶 电竞显示器', 1299, 'AOC', '显示器', '电竞玩家,FPS爱好者,学生党', '画面撕裂,拖影,屏幕太小', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=AOC', 22000, 1, '{\"panel\": \"Fast-IPS\"}');
INSERT INTO `agent_product_knowledge` VALUES (10025, 207, 23, 606, '雷蛇 (Razer) 黑寡妇蜘蛛 V3 绿轴 机械键盘', 699, '雷蛇', '外设键盘', '电竞玩家,码农,极客', '按键失灵,无段落感,无背光', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Razer', 13000, 1, '{\"switch\": \"绿轴\"}');
INSERT INTO `agent_product_knowledge` VALUES (10026, 208, 8, 607, '索尼 (SONY) PlayStation 5 (PS5) 光驱版 游戏机', 3599, '索尼', '游戏机', '电竞玩家,主机玩家,学生党', '游戏荒,画质不佳,周末无聊', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=PS5', 45000, 1, '{\"feature\": \"支持4K120Hz\"}');
INSERT INTO `agent_product_knowledge` VALUES (10027, 209, 24, 607, '微软 (Microsoft) Xbox Series X 原装无线手柄', 429, '微软', '外设手柄', '电竞玩家,PC玩家,主机玩家', '键盘操作累,手感差,按键漂移', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Xbox', 32000, 1, '{\"color\": \"磨砂黑\"}');
INSERT INTO `agent_product_knowledge` VALUES (10028, 210, 25, 608, 'PICO 4 VR一体机 8+256G 智能眼镜', 2499, 'PICO', 'VR设备', '极客,电竞玩家,数码爱好者', '沉浸感差,缺乏运动,观影屏幕小', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=PICO', 9800, 1, '{\"resolution\": \"4K+\"}');
INSERT INTO `agent_product_knowledge` VALUES (10029, 211, 21, 609, '华硕 (ASUS) RT-AX88U Pro 双频电竞路由器', 1799, '华硕', '网络设备', '电竞玩家,多设备家庭,极客', '网络延迟高,频繁掉线,穿墙弱', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=ASUS+Router', 5400, 1, '{\"wifi\": \"WiFi-6\"}');
INSERT INTO `agent_product_knowledge` VALUES (10030, 212, 26, 604, '美商海盗船 (Corsair) 32GB DDR5 6000 内存条', 899, '美商海盗船', '电脑配件', '电竞玩家,极客,装机爱好者', '多开卡顿,内存不足,无光污染', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Corsair', 11000, 1, '{\"rgb\": \"支持\"}');
INSERT INTO `agent_product_knowledge` VALUES (10031, 213, 27, 603, '赛睿 (SteelSeries) 寒冰 Arctis Nova Pro 电竞耳机', 2699, '赛睿', '影音耳机', '电竞玩家,FPS爱好者,发烧友', '听声辨位不准,夹耳朵,佩戴闷热', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=SteelSeries', 3100, 1, '{\"feature\": \"主动降噪\"}');
INSERT INTO `agent_product_knowledge` VALUES (10032, 214, 28, 703, '傲风 (AutoFull) C3 电竞椅 游戏办公电脑椅', 1099, '傲风', '电脑椅', '电竞玩家,上班族,居家办公', '腰椎劳损,久坐疲劳,颈椎酸痛', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=AutoFull', 18000, 1, '{\"material\": \"PU皮\"}');
INSERT INTO `agent_product_knowledge` VALUES (10033, 305, 29, 703, '赫曼米勒 (Herman Miller) Aeron 人体工学椅', 11999, '赫曼米勒', '电脑椅', '程序员,高管,久坐办公', '腰间盘突出,背部闷热,久坐疲劳', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Aeron', 1200, 1, '{\"feature\": \"全功能调节\"}');
INSERT INTO `agent_product_knowledge` VALUES (10034, 306, 30, 606, 'Keychron K3 矮轴 蓝牙双模机械键盘 苹果Mac适用', 458, 'Keychron', '外设键盘', '程序员,上班族,Mac用户', '手腕疲劳,打字手酸,桌面线材乱', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Keychron', 21000, 1, '{\"switch\": \"矮茶轴\"}');
INSERT INTO `agent_product_knowledge` VALUES (10035, 307, 31, 701, 'Apple AirPods Pro (第二代) 无线降噪耳机', 1899, '苹果', '影音耳机', '上班族,考研党,苹果生态用户', '通勤吵闹,环境嘈杂,注意力不集中', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=AirPods', 89000, 1, '{\"feature\": \"自适应通透\"}');
INSERT INTO `agent_product_knowledge` VALUES (10036, 308, 9, 704, '雀巢 (Nespresso) 意式浓缩 胶囊咖啡 50粒装', 215, '雀巢', '食品饮料', '上班族,咖啡爱好者,熬夜党', '早起犯困,工作效率低,冲泡麻烦', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Nespresso+Capsule', 45000, 1, '{\"flavor\": \"混合口味\"}');
INSERT INTO `agent_product_knowledge` VALUES (10037, 309, 32, 705, '明基 (BenQ) ScreenBar Halo 显示器挂灯 护眼台灯', 1099, '明基', '生活电器', '程序员,考研党,经常熬夜', '眼睛干涩,屏幕反光,桌面空间小', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=BenQ', 16000, 1, '{\"feature\": \"非对称光源\"}');
INSERT INTO `agent_product_knowledge` VALUES (10038, 310, 33, 706, '乐歌 (Loctek) E3 电动升降桌 站坐交替办公', 1599, '乐歌', '办公家具', '程序员,上班族,居家办公', '腰椎劳损,久坐疲劳,缺乏活动', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Loctek', 23000, 1, '{\"size\": \"1.4米\"}');
INSERT INTO `agent_product_knowledge` VALUES (10039, 311, 31, 707, 'Apple iPad Pro 11英寸 M2芯片 平板电脑', 6799, '苹果', '平板电脑', '上班族,学生党,设计师', '纸质笔记不便,电脑太重,无纸化办公', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=iPad', 56000, 1, '{\"storage\": \"256G\"}');
INSERT INTO `agent_product_knowledge` VALUES (10040, 312, 6, 602, '罗技 (Logitech) MX Master 3S 无线蓝牙 办公鼠标', 699, '罗技', '外设鼠标', '程序员,设计师,视频剪辑师', '鼠标手,横向滚动难,效率低下', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Master+3S', 34000, 1, '{\"feature\": \"电磁滚轮\"}');
INSERT INTO `agent_product_knowledge` VALUES (10041, 313, 34, 708, 'Bose SoundLink Mini II 蓝牙音箱 桌面音响', 1199, 'Bose', '生活电器', '上班族,音乐爱好者,居家办公', '音质平庸,缺乏低音,释放压力', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Bose', 19000, 1, '{\"color\": \"黑金\"}');
INSERT INTO `agent_product_knowledge` VALUES (10042, 314, 35, 705, '无印良品 (MUJI) 超声波大容量香薰机 加湿器', 380, '无印良品', '生活电器', '女性群体,上班族,失眠人群', '空气干燥,精神紧绷,睡眠质量差', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=MUJI', 27000, 1, '{\"feature\": \"带暖光小夜灯\"}');
INSERT INTO `agent_product_knowledge` VALUES (10043, 401, 31, 502, 'Apple Watch Series 9 智能手表 心率血氧检测', 2999, '苹果', '智能穿戴', '运动爱好者,上班族,中老年', '缺乏运动,测算卡路里,预防心脏突发', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Apple+Watch', 62000, 1, '{\"color\": \"星光色\"}');
INSERT INTO `agent_product_knowledge` VALUES (10044, 402, 36, 802, 'Keep 瑜伽垫 健身垫 防滑加厚隔音 居家运动', 99, 'Keep', '运动器材', '女性群体,居家办公,健身爱好者', '关节疼痛,地板硬,楼下投诉噪音', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Keep+Mat', 89000, 1, '{\"thickness\": \"8mm\"}');
INSERT INTO `agent_product_knowledge` VALUES (10045, 403, 37, 803, 'Lululemon Align 裸感高腰紧身 瑜伽裤', 850, 'Lululemon', '运动服饰', '女性群体,瑜伽爱好者,健身爱好者', '运动紧绷,面料不透气,出汗黏腻', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Lululemon', 41000, 1, '{\"feature\": \"Nulu面料\"}');
INSERT INTO `agent_product_knowledge` VALUES (10046, 404, 38, 501, '海博艾斯 (Hypervolt) Go2 筋膜枪 肌肉放松', 1099, '海博艾斯', '健康电器', '健身爱好者,上班族,久坐疲劳', '肌肉酸痛,乳酸堆积,颈椎酸痛', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Hypervolt', 15000, 1, '{\"weight\": \"680g\"}');
INSERT INTO `agent_product_knowledge` VALUES (10047, 405, 39, 701, '韶音 (SHOKZ) OpenRun Pro 骨传导 蓝牙运动耳机', 1298, '韶音', '影音耳机', '运动爱好者,户外骑行,中耳炎患者', '入耳戴久胀痛,户外听不到车声危险,出汗掉落', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=SHOKZ', 28000, 1, '{\"feature\": \"不入耳\"}');
INSERT INTO `agent_product_knowledge` VALUES (10048, 406, 40, 502, '佳明 (Garmin) Fenix 7 户外GPS 专业运动手表', 6480, '佳明', '智能穿戴', '户外探险,马拉松跑者,极客', '迷路,GPS不准,续航时间短', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Garmin', 7200, 1, '{\"feature\": \"太阳能充电\"}');
INSERT INTO `agent_product_knowledge` VALUES (10049, 407, 41, 804, '骆驼 (CAMEL) 全自动液压 露营防雨 帐篷 3-4人', 359, '骆驼', '户外装备', '家庭用户,户外探险,情侣', '周末无聊,搭建费时,蚊虫多', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Camel+Tent', 33000, 1, '{\"feature\": \"秒开免搭\"}');
INSERT INTO `agent_product_knowledge` VALUES (10050, 408, 42, 804, '史丹利 (STANLEY) 探险系列 304不锈钢 大容量保温杯', 258, '史丹利', '户外装备', '户外探险,上班族,长辈', '野外没热水,杯子易摔坏,水冷的快', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=STANLEY', 21000, 1, '{\"capacity\": \"1L\"}');
INSERT INTO `agent_product_knowledge` VALUES (10051, 409, 43, 802, '搏飞 (Bowflex) 552i 环保极速 可调节哑铃 单只', 1499, '搏飞', '运动器材', '健身爱好者,居家办公,上班族', '占地方,重量固定,去健身房麻烦', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Bowflex', 4500, 1, '{\"weight\": \"2-24KG可调\"}');
INSERT INTO `agent_product_knowledge` VALUES (10052, 410, 44, 607, '任天堂 (Nintendo) 健身环大冒险 游戏卡带+配件', 499, '任天堂', '游戏机', '上班族,女性群体,游戏玩家', '缺乏运动,健身太枯燥,在家长胖', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Ring+Fit', 76000, 1, '{\"feature\": \"边玩边瘦\"}');
INSERT INTO `agent_product_knowledge` VALUES (10053, 501, 45, 901, '石头 (roborock) 扫拖机器人 S8 Pro Ultra 全自动上下水', 4599, '石头', '生活电器', '上班族,养宠人群,长辈', '没时间做家务,扫地腰疼,满地猫毛', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Roborock', 18000, 1, '{\"feature\": \"免洗拖布\"}');
INSERT INTO `agent_product_knowledge` VALUES (10054, 502, 46, 901, '戴森 (Dyson) V12 Detect Slim 手持无线吸尘器', 3999, '戴森', '生活电器', '女性群体,家庭用户,养宠人群', '床铺除螨,高处够不到,灰尘看不清', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Dyson', 25000, 1, '{\"feature\": \"激光探测\"}');
INSERT INTO `agent_product_knowledge` VALUES (10055, 503, 18, 902, '小米 (MI) 智能宠物喂食器 自动投食机', 379, '小米', '宠物用品', '养宠人群,经常出差,上班族', '频繁出差,猫咪挨饿,半夜叫醒喂食', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=MI+Feeder', 14000, 1, '{\"capacity\": \"3.6L\"}');
INSERT INTO `agent_product_knowledge` VALUES (10056, 504, 12, 501, '飞利浦 (PHILIPS) 钻石亮白 智能声波电动牙刷', 999, '飞利浦', '健康电器', '上班族,学生党,女性群体', '牙渍多,手动刷不干净,牙龈出血', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Philips+Brush', 42000, 1, '{\"mode\": \"5大模式\"}');
INSERT INTO `agent_product_knowledge` VALUES (10057, 505, 19, 501, '松下 (Panasonic) 纳诺怡 护发高速吹风机', 599, '松下', '健康电器', '女性群体,长发人群,早起上班族', '头发毛躁,吹干太慢,伤发质', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Panasonic+Dryer', 36000, 1, '{\"feature\": \"水离子护发\"}');
INSERT INTO `agent_product_knowledge` VALUES (10058, 506, 18, 901, '米家 (MIJIA) 小米空气净化器 4 Pro 去除甲醛过敏原', 1099, '小米', '生活电器', '孕妇,养宠人群,新房装修', '空气异味,宠物掉毛,花粉过敏', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=MIJIA+Air', 51000, 1, '{\"area\": \"60平米\"}');
INSERT INTO `agent_product_knowledge` VALUES (10059, 507, 18, 903, '小米 (MI) 智能门锁 1S 指纹锁密码锁 防盗门', 999, '小米', '五金家装', '家庭用户,长辈,租房党', '经常忘带钥匙,钥匙丢了,关门不确定', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=MI+Lock', 88000, 1, '{\"unlock\": \"6种开锁方式\"}');
INSERT INTO `agent_product_knowledge` VALUES (10060, 508, 47, 901, '紫米 (ZMI) 随身驱蚊器 户外防蚊 室内母婴可用', 59, '紫米', '生活电器', '母婴,户外探险,招蚊体质', '被蚊子咬,传统蚊香呛人,野外没电源', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=ZMI', 12000, 1, '{\"battery\": \"100天续航\"}');
INSERT INTO `agent_product_knowledge` VALUES (10061, 509, 48, 901, '小熊 (Bear) 桌面迷你加湿器 婴儿孕妇可用', 89, '小熊', '生活电器', '上班族,孕妇,皮肤干燥者', '空调房太干,皮肤起皮,鼻炎难受', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Bear', 29000, 1, '{\"feature\": \"静音加湿\"}');
INSERT INTO `agent_product_knowledge` VALUES (10062, 510, 49, 904, '小天鹅 (Little Swan) 10KG 洗烘一体 滚筒洗衣机', 2399, '小天鹅', '大家电', '家庭用户,上班族,南方梅雨季', '衣服不干有异味,阳台没地方晾,没时间洗', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Little+Swan', 15000, 1, '{\"feature\": \"除菌除螨\"}');
INSERT INTO `agent_product_knowledge` VALUES (10063, 601, 30, 606, '樱桃 (CHERRY) MX8.0 机械键盘 茶轴 办公打字', 999, '樱桃', '外设键盘', '程序员,上班族,文字工作者', '打字手酸,想要静音,桌面没背光', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Cherry', 21000, 1, '{\"switch\": \"茶轴\"}');
INSERT INTO `agent_product_knowledge` VALUES (10064, 602, 50, 708, '苹果 (Apple) HomePod mini 智能音箱 苹果生态', 749, '苹果', '生活电器', '上班族,苹果用户,年轻人', '手机外放音质差,没有智能管家', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=HomePod', 50000, 1, '{\"color\": \"白色\"}');
INSERT INTO `agent_product_knowledge` VALUES (10065, 603, 51, 503, '汤臣倍健 液体钙 软胶囊 孕妇乳母钙片', 139, '汤臣倍健', '传统滋补', '孕妇,产妇,哺乳期女性', '孕期抽筋,胎儿缺钙,腰酸背痛', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Calcium', 62000, 1, '{\"spec\": \"200粒\"}');
INSERT INTO `agent_product_knowledge` VALUES (10066, 604, 52, 905, '飞鹤 星飞帆 婴儿配方奶粉 1段 0-6个月', 298, '飞鹤', '母婴用品', '新生儿,婴儿,新手爸妈', '母乳不足,宝宝不长肉,上火便秘', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Feihe', 150000, 1, '{\"age\": \"0-6个月\"}');
INSERT INTO `agent_product_knowledge` VALUES (10067, 605, 53, 501, '倍轻松 (breo) 儿童护眼仪 预防近视 学习专用', 499, '倍轻松', '健康电器', '小学生,初中生,儿童', '看书离太近,写作业累,预防近视', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Breo', 18000, 1, '{\"feature\": \"语音讲故事\"}');
INSERT INTO `agent_product_knowledge` VALUES (10068, 606, 54, 701, '骨传导 蓝牙运动耳机 开放双耳 不入耳', 199, '山水', '影音耳机', '运动爱好者,夜跑人群,中耳炎患者', '入耳疼,出汗不舒服,听不到车鸣笛', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Bone+Earphone', 9000, 1, '{\"feature\": \"不漏音\"}');
INSERT INTO `agent_product_knowledge` VALUES (10069, 607, 55, 602, '电竞重装鼠标 宏定义配重块 150克超重手感', 129, '雷神', '外设鼠标', '力量型玩家,FPS狙击手', '鼠标太轻飘,压枪不稳', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Heavy+Mouse', 3000, 1, '{\"weight\": \"150g\"}');
INSERT INTO `agent_product_knowledge` VALUES (10070, 608, 56, 704, '魔爪 (Monster) 能量饮料 330ml*6罐 提神抗疲劳', 39, '魔爪', '食品饮料', '熬夜党,电竞玩家,长途司机', '犯困,没精神,反应变慢', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Monster', 80000, 1, '{\"feature\": \"含牛磺酸\"}');
INSERT INTO `agent_product_knowledge` VALUES (10071, 701, 57, 906, '得力 (deli) 强力双面胶 高粘度办公胶带', 9, '得力', '办公用品', '上班族,学生,家庭主妇', '粘不牢,撕下留胶,易断裂', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Deli', 200000, 1, '{\"size\": \"18mm\"}');
INSERT INTO `agent_product_knowledge` VALUES (10072, 702, 58, 907, '维达 (Vinda) 抽纸 蓝色经典 3层130抽 24包', 49, '维达', '日用百货', '家庭用户,所有人', '纸屑多,易破,遇水即化', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Vinda', 900000, 1, '{\"feature\": \"原生木浆\"}');
INSERT INTO `agent_product_knowledge` VALUES (10073, 703, 59, 908, '绿联 (UGREEN) 螺丝刀套装 24合1 精密维修工具', 39, '绿联', '五金工具', '极客,维修工,家庭用户', '缺螺丝批头,生锈,手柄打滑', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Ugreen', 45000, 1, '{\"material\": \"S2钢\"}');
INSERT INTO `agent_product_knowledge` VALUES (10074, 704, 60, 909, '京鲜生 泰国进口 金枕榴莲 3-4斤 鲜活生鲜', 128, '京鲜生', '生鲜水果', '吃货,家庭用户,重口味人群', '水果不新鲜,味道不浓郁,皮厚肉少', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Durian', 33000, 1, '{\"origin\": \"泰国\"}');
INSERT INTO `agent_product_knowledge` VALUES (10075, 705, 61, 910, '南极人 纯棉男士内裤 4条装 抗菌透气', 39, '南极人', '服饰内衣', '男性群体,学生党,上班族', '出汗闷热,勒肚子,材质扎人', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Underwear', 300000, 1, '{\"material\": \"100%棉\"}');
INSERT INTO `agent_product_knowledge` VALUES (10076, 706, 62, 911, '公牛 (BULL) 插座 魔方排插 3孔位带USB充电', 45, '公牛', '五金电器', '家庭用户,上班族,出差党', '插孔不够用,桌面太乱,没带充电头', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Bull', 180000, 1, '{\"feature\": \"立体阻燃\"}');
INSERT INTO `agent_product_knowledge` VALUES (10077, 707, 63, 912, '老干妈 风味豆豉 油制辣椒 280g 拌饭酱', 12, '老干妈', '食品饮料', '吃货,单身贵族,学生党', '饭菜没味道,吃不下饭,懒得做饭', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=LaoGanMa', 500000, 1, '{\"flavor\": \"微辣\"}');
INSERT INTO `agent_product_knowledge` VALUES (10078, 708, 64, 913, '蓝月亮 亮白增艳 洗衣液 3kg 大容量', 49, '蓝月亮', '日用百货', '家庭用户,所有人', '衣服洗不白,有汗臭味,伤手', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=BlueMoon', 400000, 1, '{\"feature\": \"薰衣草香\"}');
INSERT INTO `agent_product_knowledge` VALUES (10079, 709, 65, 914, '天堂伞 黑胶防晒 晴雨两用 遮阳伞', 35, '天堂', '日用百货', '女性群体,学生党,上班族', '晒黑,漏雨,风大吹翻', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Umbrella', 150000, 1, '{\"feature\": \"UPF50+\"}');
INSERT INTO `agent_product_knowledge` VALUES (10080, 710, 66, 915, '张小泉 厨房剪刀 多功能剪骨刀 强力', 29, '张小泉', '厨房用具', '家庭主妇,厨师,长辈', '剪鸡骨头费力,生锈,易钝', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Scissors', 65000, 1, '{\"material\": \"不锈钢\"}');
INSERT INTO `agent_product_knowledge` VALUES (10081, 711, 67, 916, '固特异 (Goodyear) 汽车轮胎 205/55R16 适配静音', 399, '固特异', '汽车用品', '车主,老司机,男性群体', '胎噪大,容易打滑,不耐磨', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Tire', 12000, 1, '{\"feature\": \"静音舒适\"}');
INSERT INTO `agent_product_knowledge` VALUES (10082, 712, 68, 917, '农夫山泉 饮用天然水 550ml*24瓶 整箱装', 36, '农夫山泉', '食品饮料', '所有人,家庭用户,公司采购', '口渴,出门没带水,水质不好', 'https://dummyimage.com/400x400/eeeeee/333333.jpg&text=Water', 1000000, 1, '{\"pH\": \"弱碱性\"}');

SET FOREIGN_KEY_CHECKS = 1;
