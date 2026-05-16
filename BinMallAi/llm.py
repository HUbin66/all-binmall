# LLM 初始化（支持 OpenAI、本地模型等）
import os
from langchain.chat_models import init_chat_model
from langchain_ollama import ChatOllama
from langchain_openai import ChatOpenAI
from openai import OpenAI
from config import QWEN3_Api_Key



model = ChatOpenAI(
    model="qwen3.5-plus",
    base_url="https://dashscope.aliyuncs.com/compatible-mode/v1",
    api_key=QWEN3_Api_Key,
    temperature=0.5,
    extra_body={"enable_thinking": False},
    stream_usage=False
)

