import pymysql
import pandas as pd
from neo4j import GraphDatabase

print("🚀 启动电商知识图谱构建引擎...")

# ================= 1. 连接配置 =================
try:
    mysql_conn = pymysql.connect(
        host='117.72.77.147',
        user='binamll_graphrag',
        password='ZrTkKBmwdLPGpnw8',
        database='binamll_graphrag',
        charset='utf8mb4'
    )
    print("✅ 成功连接云端 MySQL 数据库！")
except Exception as e:
    print(f"❌ 连接 MySQL 失败，请检查密码或服务器防火墙 3306 端口是否放行: {e}")
    exit()

# 连接你本地刚刚启动的 Neo4j 社区版
neo4j_uri = "bolt://localhost:7687"
neo4j_user = "neo4j"
neo4j_password = "55555hbqq,"  # 如果你刚才在本地启动时改了密码，请同步修改这里

try:
    driver = GraphDatabase.driver(neo4j_uri, auth=(neo4j_user, neo4j_password))
    # 测试一下 Neo4j 连通性
    driver.verify_connectivity()
    print("✅ 成功连接本地 Neo4j 图数据库！")
except Exception as e:
    print(f"❌ 连接本地 Neo4j 失败，请检查是否已启动，或者账号密码是否正确: {e}")
    exit()

# ================= 2. 从 MySQL 读取数据 =================
print("⏳ 正在从 MySQL 拉取全量知识宽表数据...")
sql = "SELECT sku_id, sku_title, sku_price, brand_name, catalog_name, target_audience, core_pain_point FROM agent_product_knowledge"
df = pd.read_sql(sql, mysql_conn)
print(f"📦 成功读取 {len(df)} 条商品数据！开始执行图谱转换...")


# ================= 3. 定义 Cypher 插入逻辑 =================
def create_graph_data(tx, row):
    # 3.1 创建核心【商品】节点 (Item)
    query_item = """
    MERGE (i:Item {sku_id: $sku_id})
    SET i.title = $title, i.price = $price
    """
    tx.run(query_item, sku_id=row['sku_id'], title=row['sku_title'], price=row['sku_price'])

    # 3.2 抽取并连接【品牌】节点 (Brand)
    if pd.notna(row['brand_name']) and row['brand_name'].strip() != '':
        query_brand = """
        MATCH (i:Item {sku_id: $sku_id})
        MERGE (b:Brand {name: $brand_name})
        MERGE (i)-[:BELONGS_TO_BRAND]->(b)
        """
        tx.run(query_brand, sku_id=row['sku_id'], brand_name=row['brand_name'].strip())

    # 3.3 抽取并连接【分类】节点 (Category)
    if pd.notna(row['catalog_name']) and row['catalog_name'].strip() != '':
        query_catalog = """
        MATCH (i:Item {sku_id: $sku_id})
        MERGE (c:Category {name: $catalog_name})
        MERGE (i)-[:BELONGS_TO_CATEGORY]->(c)
        """
        tx.run(query_catalog, sku_id=row['sku_id'], catalog_name=row['catalog_name'].strip())

    # 3.4 拆解并连接【适用人群】节点 (Audience) —— GraphRAG 多跳推理的核心！
    if pd.notna(row['target_audience']) and row['target_audience'].strip() != '':
        # 按逗号拆分多个适用人群 (例如: "中老年,长辈,上班族")
        audiences = [a.strip() for a in row['target_audience'].split(',') if a.strip() != '']
        for aud in audiences:
            query_aud = """
            MATCH (i:Item {sku_id: $sku_id})
            MERGE (a:Audience {name: $aud})
            MERGE (i)-[:SUITABLE_FOR]->(a)
            """
            tx.run(query_aud, sku_id=row['sku_id'], aud=aud)

    # 3.5 拆解并连接【核心痛点】节点 (PainPoint) —— GraphRAG 多跳推理的核心！
    if pd.notna(row['core_pain_point']) and row['core_pain_point'].strip() != '':
        pain_points = [p.strip() for p in row['core_pain_point'].split(',') if p.strip() != '']
        for pain in pain_points:
            query_pain = """
            MATCH (i:Item {sku_id: $sku_id})
            MERGE (p:PainPoint {name: $pain})
            MERGE (i)-[:SOLVES_PROBLEM]->(p)
            """
            tx.run(query_pain, sku_id=row['sku_id'], pain=pain)


# ================= 4. 执行写入事务 =================
print("🔄 正在清空旧图谱（防止重复数据）并重新构建...")
with driver.session() as session:
    # 每次跑之前，先清空图数据库
    session.run("MATCH (n) DETACH DELETE n")

    # 循环处理每一行数据，执行图谱转换
    for index, row in df.iterrows():
        session.execute_write(create_graph_data, row)
        if (index + 1) % 10 == 0:
            print(f"   已处理 {index + 1} 个商品...")

print("🎉 大功告成！完美电商知识图谱已构建完毕！")

# ================= 5. 清理连接 =================
driver.close()
mysql_conn.close()
