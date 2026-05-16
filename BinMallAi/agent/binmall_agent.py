from agent.base_agent import BaseAgent
from agent.prompt import BINMALL_AGENT_PROMPT
from agent.tools import search_goods_tool, add_to_cart_tool
tools=[search_goods_tool,add_to_cart_tool]
class BinMall_Agent(BaseAgent):
   def __init__(self) -> None:
       super().__init__(tools,BINMALL_AGENT_PROMPT)

binmall_agent = BinMall_Agent()
