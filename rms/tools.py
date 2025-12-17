from toolbox_langchain import ToolboxClient

class ToolBoxService:
    def __init__(self, client_url):
        self.client = ToolboxClient(client_url)
        self.tools = None

    def get_tools(self):
        self.tools = self.client.load_toolset("rms-toolset")
        return self.tools
