from langchain.agents import create_agent
from langgraph.checkpoint.postgres import PostgresSaver
from psycopg_pool import ConnectionPool
from state import AgentState
from llm import model


class BaseAgent:
    def __init__(self,tools,prompt):
        DB_URI = "postgresql://postgres:555555@localhost:5432/binmedical?sslmode=disable"
        connection_kwargs = {
            "autocommit": True,
            "prepare_threshold": 0,
        }
        self.pool = ConnectionPool(
            conninfo=DB_URI,
            max_size=20,
            kwargs=connection_kwargs,
            open=True,  # ✅ 立即打开连接池
        )
        checkpointer = PostgresSaver(self.pool)
        checkpointer.setup()  # ✅ pool 还活着，正常执行

        self.agent = create_agent(
            model=model,
            tools=tools,
            checkpointer=checkpointer,
            system_prompt=prompt,
            state_schema=AgentState,# type: ignore
        )
    def invoke(self,inputs:AgentState):
        config = {
            "configurable": {
                "thread_id": 10  # ← 每个用户有唯一 ID，对话才能持久化
            }
        }
        return self.agent.invoke(input=inputs,config=config)

    def __del__(self):
        """对象销毁时关闭连接池"""
        if hasattr(self, 'pool'):
            self.pool.close()  # 修正了关闭连接池的语法

