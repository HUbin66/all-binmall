import logging

from v2.nacos import ClientConfig

QWEN3_Api_Key="sk-904c78b6ac8e4c51b107017a12525d67"

# ================= 6. Nacos 微服务注册 (异构架构核心) =================
# 你的 Nacos Server 地址 (由于和 Python 跑在同一台服务器或同一个内网，填内网 IP 最稳)
NACOS_SERVER_ADDRESS = "localhost:8848" # 如果 Nacos 在别处，填真实 IP
# 这个名字极其重要！Gateway 路由就靠它了！
SERVICE_NAME = "binmall-agent"
# Python 服务自身的 IP (如果在云服务器上，推荐填内网 IP)
AGENT_IP = "localhost"
AGENT_PORT = 8000

nacos_config = ClientConfig(
    server_addresses="127.0.0.1:8848", # 你的 Nacos 地址
    namespace_id="",                   # 填入你在 Nacos 控制台新建的命名空间 ID。如果是默认的 public，就留空 ""
    username="nacos",                  # 你的 Nacos 账号 (如果有开启鉴权)
    password="nacos",                  # 你的 Nacos 密码 (如果有开启鉴权)
    log_level=logging.WARNING          # 调高日志级别，防止控制台一直刷屏
)