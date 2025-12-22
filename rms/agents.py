from pydantic import BaseModel, Field
from typing import Sequence, Callable, Any
from langgraph.graph.state import CompiledStateGraph
from langchain.tools import BaseTool
from langchain.chat_models import BaseChatModel
from langchain.messages import SystemMessage
from langchain.agents import create_agent
from langchain.agents.middleware import AgentMiddleware

class AgentConfig(BaseModel):
    model: str | BaseChatModel = Field(...)
    tools: Sequence[BaseTool | Callable | dict[str, Any]] | None = None
    system_prompt: str | SystemMessage | None = None
    middlewares: list[Any] = []

class AgentFactory:
    def __init__(self, config: AgentConfig):
        self.model = config.model
        self.tools = config.tools
        self.system_prompt = config.system_prompt
        self.middlewares = config.middlewares

    def build_agent(self) -> CompiledStateGraph:
        return create_agent(
            model=self.model, 
            tools=self.tools, 
            system_prompt=self.system_prompt, 
            middleware=self.middlewares)