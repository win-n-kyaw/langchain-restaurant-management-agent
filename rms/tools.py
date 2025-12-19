from toolbox_langchain import ToolboxClient

class ToolBoxService:
    def __init__(self, client_url):
        self.client = ToolboxClient(client_url)

    def get_all_tools(self):
        return self.client.load_toolset()

    def get_customer_tools(self):
        return self.client.load_toolset("customer-toolset")
        
