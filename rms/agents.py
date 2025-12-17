from pydantic import BaseModel, Field
from typing import Sequence, Callable, Any
from langgraph.graph.state import CompiledStateGraph
from langchain.tools import BaseTool
from langchain.chat_models import BaseChatModel
from langchain.messages import SystemMessage
from langchain.agents import create_agent

class AgentConfig(BaseModel):
    model: str | BaseChatModel = Field(...)
    tools: Sequence[BaseTool | Callable | dict[str, Any]] | None = None
    system_prompt: str | SystemMessage | None = None

class AgentFactory:
    def __init__(self, config: AgentConfig):
        self.model = config.model
        self.tools = config.tools
        self.system_prompt = config.system_prompt

    def build_agent(self) -> CompiledStateGraph:
        return create_agent(model=self.model, tools=self.tools, system_prompt=self.system_prompt)

    