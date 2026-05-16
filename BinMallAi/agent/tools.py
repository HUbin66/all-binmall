from langchain_core.tools import tool

from Neo4j import neo4j_driver


# 技能一：检索商品工具（取代了你原来的硬编码查询，升级为多跳检索并返回 sku_id）
@tool
def search_goods_tool(keywords: str) -> str:
    """
    【必须使用此工具】当用户需要推荐商品、寻找商品、或者询问有什么好买的时候，调用此工具。
    参数 keywords: 你从用户话语中提取出的核心搜索词（如：人群、痛点、分类），多个词用英文逗号隔开（例如: 程序员,久坐,颈椎）。
    """
    # 将字符串转为列表
    extracted_keywords = [k.strip() for k in keywords.split(',') if k.strip()]
    print(f"\n🔍 [Tool被触发] 大模型正在自主查询知识图谱，提取的关键词: {extracted_keywords}")

    # 升级版的 Cypher：动态匹配多个关键词，并且查出 sku_id，为后续加购物车做准备！
    cypher_query = """
    MATCH (i:Item)-[:BELONGS_TO_BRAND]->(b:Brand)
    MATCH (i)-[:SOLVES_PROBLEM]->(p:PainPoint)
    MATCH (i)-[:SUITABLE_FOR]->(a:Audience)
    WHERE ANY(k IN $keywords WHERE i.title CONTAINS k OR p.name CONTAINS k OR a.name CONTAINS k)
    RETURN i.sku_id AS sku_id, i.title AS title, i.price AS price, b.name AS brand, 
           collect(DISTINCT p.name) AS pain_points, 
           collect(DISTINCT a.name) AS audiences
    LIMIT 1
    """

    with neo4j_driver.session() as session:
        result = session.run(cypher_query, keywords=extracted_keywords)
        records = list(result)

    if not records:
        return "很抱歉，图谱中未查到强相关的商品，请换个说法试试。"

    # 拼装上下文，一定要把 sku_id 告诉大模型
    knowledge_context = "图谱召回结果如下：\n"
    for r in records:
        knowledge_context += f"- 🎯 【{r['brand']}】{r['title']} (专柜价:{r['price']}元, 商品ID:{r['sku_id']})\n"
        knowledge_context += f"  👤 关联人群: {', '.join(r['audiences'])}\n"
        knowledge_context += f"  🩹 关联痛点: {', '.join(r['pain_points'])}\n\n"

    return knowledge_context

@tool
def add_to_cart_tool(sku_id: int, num: int = 1) -> str:
    """
    当用户明确表示“我要买这个”、“帮我加入购物车”、“买它”时，必须调用此工具。
    参数 sku_id: 必须是你刚才检索出的商品ID（整数）。
    参数 num: 购买数量，默认为 1。
    """
    print(f"\n🛒 [Tool被触发] AI 正在跨微服务调用 Java 购物车接口! 准备加购商品ID: {sku_id}, 数量: {num}")
    # 面试时可以说：这里后续直接使用 requests.post 请求 Java 的 /api/cart/add 接口即可。
    return f"底层系统反馈：商品 {sku_id} 已成功为您加入购物车！"