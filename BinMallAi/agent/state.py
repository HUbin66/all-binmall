import datetime
from typing import Annotated, Optional, TypedDict
from langgraph.graph import add_messages
from pydantic import BaseModel


# 1. 必须定义一个继承自 BaseModel 的数据结构
class ChatRequest(BaseModel):
    query: str
    session_id: str = "default_user_001"  # 给个默认值防止报错

class AgentState(TypedDict):
    messages: Annotated[list, add_messages]

# 分配一个唯一会话ID，这个ID下的状态(如doctor_id)会被长久保存
user_config = {"configurable": {"thread_id": "user_session_001"}}