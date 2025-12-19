import os
from pydantic import SecretStr
from dotenv import load_dotenv
from llm import LLMFactory, LLMConfig
from agents import AgentFactory, AgentConfig
from prompts import host_system_prompt
from tools import ToolBoxService

load_dotenv()
OPENAI_API_KEY = SecretStr(os.getenv('OPENAI_API_KEY',''))
TOOLBOX_CLIENT_URL = os.getenv('TOOLBOX_CLIENT', '')

gpt4o_config = LLMConfig(api_key=OPENAI_API_KEY)
gpt4o = LLMFactory.create_llm(gpt4o_config)

toolbox = ToolBoxService(client_url=TOOLBOX_CLIENT_URL)
customer_tools = toolbox.get_customer_tools()

agent_alpha_config = AgentConfig(model=gpt4o, system_prompt=host_system_prompt, tools=customer_tools)
agent_alpha = AgentFactory(agent_alpha_config).build_agent()

# response = agent_alpha.invoke(
#     {"messages": [{"role": "user", "content": "Hello World"}]}
# )
# messages: [{ type: "human", content: value }]