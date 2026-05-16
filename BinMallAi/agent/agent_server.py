import os
import time
import json
import threading
import requests
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from langchain_core.tools import tool
from pydantic import BaseModel

from agent.binmall_agent import binmall_agent
from agent.state import ChatRequest
from config import NACOS_SERVER_ADDRESS, SERVICE_NAME, AGENT_IP, AGENT_PORT


# ================= 1. Nacos OpenAPI 纯净版注册 (彻底抛弃 Buggy 的 SDK) =================

def register_to_nacos_http():
    """使用原生 HTTP 协议对接 Nacos，降维打击 SDK 的各类初始化 Bug"""

    # 等待 FastAPI 启动完毕
    time.sleep(3)

    # 拼接 Nacos OpenAPI 的标准地址
    login_url = f"http://{NACOS_SERVER_ADDRESS}/nacos/v1/auth/login"
    register_url = f"http://{NACOS_SERVER_ADDRESS}/nacos/v1/ns/instance"
    beat_url = f"http://{NACOS_SERVER_ADDRESS}/nacos/v1/ns/instance/beat"

    access_token = ""

    # 1. 动态获取鉴权 Token (应对 Nacos 开启了密码的情况)
    try:
        login_res = requests.post(login_url, data={"username": "nacos", "password": "nacos"}, timeout=3)
        if login_res.status_code == 200:
            access_token = login_res.json().get("accessToken", "")
    except Exception:
        pass  # 若没开鉴权，直接忽略

    # 2. 组装注册参数
    params = {
        "serviceName": SERVICE_NAME,
        "ip": AGENT_IP,
        "port": str(AGENT_PORT),
        "ephemeral": "true",  # 临时实例，宕机自动剔除
        "weight": "1.0"
    }
    if access_token:
        params["accessToken"] = access_token

    # 心跳包数据结构
    beat_data = {
        "cluster": "DEFAULT",
        "ip": AGENT_IP,
        "port": AGENT_PORT,
        "serviceName": SERVICE_NAME,
        "weight": 1.0
    }

    print("🚀 开始向 Nacos 发送底层网络心跳...")

    while True:
        try:
            # 3. 发送服务注册请求 (幂等操作，极度安全)
            requests.post(register_url, params=params, timeout=3)

            # 4. 发送维持心跳请求 (让 Nacos 知道你还活着)
            beat_params = params.copy()
            beat_params["beat"] = json.dumps(beat_data)
            requests.put(beat_url, params=beat_params, timeout=3)

            # Nacos 官方标准的健康心跳间隔是 5 秒
            time.sleep(5)
        except Exception as e:
            print(f"⚠️ Nacos 网络心跳重试中 (不影响主服务) ... : {e}")
            time.sleep(5)


# 启动独立的后台守护线程，它和 FastAPI 互不干扰！
threading.Thread(target=register_to_nacos_http, daemon=True).start()

# ================= 2. 初始化 FastAPI =================
# 恢复极其干净的 FastAPI 初始化
app = FastAPI(title="BinMall AI Copilot API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


# ================= 3. 核心接口 =================
@app.post("/agent/chat")
async def chat_with_agent(request: ChatRequest):
    user_query = request.query
    print(f"\n======================================")
    print(f"💬 收到用户提问: {user_query}")

    res = binmall_agent.invoke({"messages": [("user", user_query)]})
    ai_reply = res['messages'][-1].content

    print(f"🤖 AI 回复: {ai_reply}")
    print(f"======================================\n")
    return {"answer": ai_reply}


# ================= 4. 启动服务 =================
if __name__ == "__main__":
    import uvicorn

    print(f"🚀 正在准备启动 {SERVICE_NAME} (端口 {AGENT_PORT})...")
    uvicorn.run(app, host="0.0.0.0", port=AGENT_PORT)
