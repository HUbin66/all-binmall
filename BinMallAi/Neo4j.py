# 替换为你自己的 API Key (这里以智谱 GLM 为例，兼容 OpenAI 格式)
import os

from neo4j import GraphDatabase

# 替换为你本地 Neo4j 的密码
NEO4J_URI = "bolt://localhost:7687"
NEO4J_USER = "neo4j"
NEO4J_PASSWORD = "55555hbqq,"

neo4j_driver = GraphDatabase.driver(NEO4J_URI, auth=(NEO4J_USER, NEO4J_PASSWORD))