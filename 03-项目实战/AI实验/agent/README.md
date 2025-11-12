# 智能旅行助手 (Travel Agent)

这是一个基于大语言模型的智能旅行助手，能够查询天气并根据天气推荐旅游景点。

## 环境要求

- Python 3.7+
- 已创建虚拟环境 `venv`

## 安装依赖

在虚拟环境中运行：

```bash
pip install requests tavily-python openai
```

## 配置API密钥

### 1. Tavily API (必需)
访问 [Tavily官网](https://www.tavily.com/) 注册并获取API密钥。

### 2. OpenAI兼容的LLM服务
需要配置以下三个参数：

- `API_KEY`: 你的API密钥
- `BASE_URL`: LLM服务的基础URL
- `MODEL_ID`: 要使用的模型名称

## 配置方法

编辑 `travel_agent.py` 文件中的以下配置：

```python
# 请根据您使用的服务，将这里替换成对应的凭证和地址
API_KEY = "YOUR_API_KEY"
BASE_URL = "YOUR_BASE_URL"
MODEL_ID = "YOUR_MODEL_ID"
TAVILY_API_KEY = "YOUR_Tavily_KEY"
os.environ['TAVILY_API_KEY'] = "YOUR_TAVILY_API_KEY"
```

### 示例配置

**使用OpenAI官方服务：**
```python
API_KEY = "sk-xxx"
BASE_URL = "https://api.openai.com/v1"
MODEL_ID = "gpt-3.5-turbo"
```

**使用本地模型服务（如Ollama）：**
```python
API_KEY = "not-needed"
BASE_URL = "http://localhost:11434/v1"
MODEL_ID = "llama2"
```

## 运行

```bash
python travel_agent.py
```

## 使用示例

程序会处理这个请求：
```
你好，请帮我查询一下今天北京的天气，然后根据天气推荐一个合适的旅游景点。
```

## 工作原理

1. **思考 (Thought)**: 智能体分析用户请求并制定计划
2. **行动 (Action)**: 调用工具（天气查询、景点推荐）
3. **观察 (Observation)**: 获取工具返回的结果
4. **重复**: 直到收集足够信息并给出最终答案

## 注意事项

- 确保网络连接正常
- Tavily API需要有效的密钥
- 某些天气查询可能失败，这是正常的
- 建议使用支持中文的LLM模型以获得更好效果


```mermaid
graph TD
    subgraph "问题诊断阶段"
        A(识别RAG性能问题 <br/> 例如：答非所问) --> B{根源是否为Embedding质量问题？};
    end

    subgraph "决策与规划阶段"
        B -- 是 --> C{决策：微调 vs. 使用预训练模型？ <br/>评估领域术语和语义漂移程度};
    end

    subgraph "Finetune微调路径"
        C -- 需要微调 --> D[产品经理核心任务：数据准备 <br/>构建高质量Query-Passage数据对];
        D --> E[与工程团队协作 <br/>沟通工具选型与资源评估 GPU与时间];
        E --> F[监控微调过程];
        F --> G((获得定制化微调模型));
    end

    subgraph "预训练模型路径"
        C -- 使用预训练模型 --> H[调研与筛选模型 <br/>参考MTEB榜单, 关注检索任务];
        H --> I[产品经理核心任务：离线评估 <br/>构建业务评估集, 测试候选模型];
        I --> J((选定最佳预训练模型));
    end

    subgraph "集成与迭代"
        G --> K[将模型集成到产品中];
        J --> K;
        K --> L(监控线上表现并迭代);
    end

    %% 样式
    style A fill:#f9f,stroke:#333,stroke-width:2px
    style C fill:#ffc,stroke:#333,stroke-width:2px
    style D fill:#bbf,stroke:#333,stroke-width:2px
    style I fill:#bbf,stroke:#333,stroke-width:2px
```
