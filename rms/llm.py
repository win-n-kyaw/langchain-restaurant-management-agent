from langchain_openai import ChatOpenAI
from pydantic import BaseModel, Field, SecretStr

class LLMConfig(BaseModel):
    model: str = Field(default="gpt-4o")
    temperature: float = Field(default=0.7, ge=0, le=2)
    max_tokens: int = Field(default=1000, gt=0)
    api_key: SecretStr = Field(...)

class LLMFactory:
    @staticmethod
    def create_llm(config: LLMConfig) -> ChatOpenAI:
        return ChatOpenAI(
            model=config.model,
            temperature=config.temperature,
            max_completion_tokens=config.max_tokens,
            api_key=config.api_key
        )