"""
运行一次，把 output.csv 里所有图片描述用 OpenAI 向量化，存到 embeddings.json
"""
import csv
import json
import os
import re
import time
from openai import OpenAI

API_KEY = os.environ.get("OPENAI_API_KEY", "")
if not API_KEY:
    raise SystemExit("请先设置环境变量：export OPENAI_API_KEY=你的key")

client = OpenAI(api_key=API_KEY)

CSV_FILE = os.path.join(os.path.dirname(__file__), "output.csv")
OUT_FILE = os.path.join(os.path.dirname(__file__), "embeddings.json")


def extract_dish_name(path: str) -> str:
    """从文件名里提取菜名，去掉末尾的序号，例如 'Braised pork 02.jpg' -> 'Braised pork'"""
    filename = re.split(r"[/\\]", path)[-1]          # 取文件名部分
    name = os.path.splitext(filename)[0]              # 去掉 .jpg
    name = re.sub(r'\s*\d+$', '', name).strip()       # 去掉末尾序号
    return name


def embed(text: str) -> list[float]:
    resp = client.embeddings.create(input=text, model="text-embedding-3-small")
    return resp.data[0].embedding


rows = []
with open(CSV_FILE, encoding="utf-8") as f:
    for row in csv.DictReader(f):
        rows.append(row)

print(f"共 {len(rows)} 条记录，开始向量化…")
result = []
for i, row in enumerate(rows):
    dish_name = extract_dish_name(row["path"])
    # 把菜名（英文）、分类标签、图片描述拼在一起，信息更全面
    text = f"{dish_name} {row['label']} {row['describe']}"
    vec = embed(text)
    result.append({
        "id":        row["id"],
        "path":      row["path"],
        "label":     row["label"],
        "dish_name": dish_name,
        "describe":  row["describe"],
        "embedding": vec,
    })
    if (i + 1) % 50 == 0:
        print(f"  {i + 1}/{len(rows)}")
    time.sleep(0.05)

with open(OUT_FILE, "w", encoding="utf-8") as f:
    json.dump(result, f, ensure_ascii=False)

print(f"完成！已保存到 {OUT_FILE}")
