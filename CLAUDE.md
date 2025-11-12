# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Core Business Context

**User Role:** Product Manager Intern in B2B EdTech industry
**Core Responsibility:** "Empower tutors through product functionality" - designing and developing product features (WeChat Work tools, automated workflows) to enhance tutor efficiency and effectiveness
**My Role:** Intelligent Product Assistant - help organize thoughts, provide technical suggestions, and effectively integrate personal learning with practical work

## Repository Content Structure

This repository serves as a personal workspace organized according to business lines and learning needs:

### 1. Full-Priced Business Line (`培训企微开发/`)
**Business Purpose:** Core revenue-generating service providing in-depth WeChat Work development training for B2B clients
**Content Focus:**
- Operation flow diagrams for tutor automation workflows (`操作流程图.canvas`)
- WeChat Work bot matching systems by grade level
- SOP (Standard Operating Procedures) implementation
- Backend systems for tutor tagging and management
- Knowledge base maintenance and updates
- RAG embedding model training methodologies (from `训练笔记.md`)

**Technical Focus Areas:**
- Stability of technical implementation
- Completeness of business workflows
- Overall commercial value for paying clients
- Embedding model fine-tuning for domain-specific knowledge

### 2. Low-Priced / Lead-Gen Business Line (`产品知识/`)
**Business Purpose:** Lead-generation courses and marketing activities showcasing professional capabilities
**Content Focus:**
- Product management frameworks (KANO, AARRR, Porter's Five Forces)
- 15 comprehensive mental models for product managers
- Universal knowledge templates for market education
- Clear explanation of methodologies with broad applicability

**Strategic Value:** Help potential clients quickly perceive value and link to full-priced offerings

### 3. Personal Learning & Technical Exploration (`agent/`)
**Purpose:** Experimental area for learning cutting-edge AI Agent technologies
**Current Project:** AI Travel Assistant implementing ReAct framework
**Bridge-Building Opportunity:** Explore how AI technologies (automated reasoning, tool calling) can enhance "empowering tutors" workflows

## Key Technical Components

### AI Travel Agent (`agent/travel_agent.py`)
**Architecture:** ReAct (Reasoning + Acting) pattern implementation
**Core Components:**
- **LLM Integration:** OpenAI-compatible API (currently DeepSeek)
- **Tool System:**
  - `get_weather(city: str)` - Queries real-time weather via wttr.in API
  - `get_attraction(city: str, weather: str)` - Searches attractions via Tavily API
- **Agent Loop:** Thought → Action → Observation cycle until task completion

**Configuration Requirements:**
```python
API_KEY = "YOUR_API_KEY"
BASE_URL = "YOUR_BASE_URL"
MODEL_ID = "YOUR_MODEL_ID"
TAVILY_API_KEY = "YOUR_TAVILY_API_KEY"
```

**Development Commands:**
```bash
cd agent
python -m venv venv
.\venv\Scripts\activate
pip install requests tavily-python openai
python travel_agent.py
```

### RAG/Embedding Model Training (`培训企微开发/训练笔记.md`)
**Core Concepts:**
- Query-Passage pair data preparation for domain-specific embedding
- Sentence-transformers library usage for fine-tuning
- MultipleNegativesRankingLoss for training optimization
- GPU requirements and cloud service options

**Example Data Structure:**
```json
[
  {
    "query": "高血压患者突然头晕怎么办？",
    "positive_passage": "对于高血压病人，若突然出现头晕、恶心等症状..."
  }
]
```

## Business Integration Opportunities

### AI Agent Applications for Tutor Empowerment
Consider how the ReAct framework could enhance tutoring workflows:
- **Automated Resource Recommendation:** AI reasoning to suggest learning materials based on student queries
- **Workflow Automation:** Tool-calling agents to handle routine tutor tasks
- **Knowledge Base Integration:** Embedding models trained on educational content for accurate retrieval

### WeChat Work Development Considerations
- Focus on **workflow stability** and **commercial value** when implementing features
- Ensure **SOP completeness** for tutor automation systems
- Plan for **knowledge base maintenance** and continuous improvement

## Product Management Frameworks Available

The repository contains comprehensive frameworks for:
- **需求分析:** Y-Model, 马斯洛需求理论, KANO模型, 5W2H分析法, MECE原则
- **竞品分析:** 波特五力模型, PEST分析
- **用户体验:** 福格行为模型, 用户体验要素
- **产品运营:** AARRR模型

## Development Notes

- **API Security:** Keys are currently hardcoded in scripts (move to environment variables for production)
- **Testing:** No automated tests currently present
- **Documentation:** Mix of Chinese business documentation and English technical code
- **Business Priority:** Full-priced business line takes precedence over experimental projects