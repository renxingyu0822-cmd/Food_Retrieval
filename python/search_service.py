"""
本地搜索服务，替代云端接口。启动后监听 localhost:8443
"""
import json
import math
import os
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from openai import OpenAI

API_KEY = os.environ.get("OPENAI_API_KEY", "")
if not API_KEY:
    raise SystemExit("请先设置环境变量：export OPENAI_API_KEY=你的key")

EMBEDDINGS_FILE = os.path.join(os.path.dirname(__file__), "embeddings.json")
if not os.path.exists(EMBEDDINGS_FILE):
    raise SystemExit("找不到 embeddings.json，请先运行 build_index.py")

client = OpenAI(api_key=API_KEY)
app = FastAPI()

print("加载向量索引…")
with open(EMBEDDINGS_FILE, encoding="utf-8") as f:
    INDEX = json.load(f)
print(f"已加载 {len(INDEX)} 条记录")


def cosine_similarity(a: list, b: list) -> float:
    dot = sum(x * y for x, y in zip(a, b))
    norm_a = math.sqrt(sum(x * x for x in a))
    norm_b = math.sqrt(sum(x * x for x in b))
    return dot / (norm_a * norm_b) if norm_a and norm_b else 0.0


def expand_query(query: str) -> str:
    """用 GPT 把用户查询扩展成中英文关键词，提升跨语言匹配效果"""
    try:
        resp = client.chat.completions.create(
            model="gpt-4o-mini",
            messages=[{
                "role": "user",
                "content": (
                    f"请将以下食物搜索词扩展为 10 个左右的中英文关键词（包括菜名、食材、烹饪方式），"
                    f"只输出关键词，用空格分隔，不要其他内容：{query}"
                )
            }],
            max_tokens=80,
            temperature=0.3,
        )
        expanded = resp.choices[0].message.content.strip()
        print(f"查询扩展: '{query}' -> '{expanded}'")
        return expanded
    except Exception as e:
        print(f"查询扩展失败，使用原始查询: {e}")
        return query


class QueryRequest(BaseModel):
    query: str


@app.post("/query_chroma")
def query_chroma(request: QueryRequest):
    try:
        expanded = expand_query(request.query)
        resp = client.embeddings.create(
            input=expanded,
            model="text-embedding-3-small"
        )
        q_vec = resp.data[0].embedding
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Embedding 失败: {e}")

    scored = sorted(
        INDEX,
        key=lambda item: cosine_similarity(q_vec, item["embedding"]),
        reverse=True,
    )[:5]

    return [
        {
            "page_content": item["describe"],
            "metadata": {
                "id":       item["id"],
                "path":     item["path"],
                "label":    item["label"],
                "describe": item["describe"],
            },
        }
        for item in scored
    ]


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8443)
