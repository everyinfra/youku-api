"""优酷 API 示例（Youku API in Python）。

  python main.py search 庆余年 --out search.csv           # 搜节目 / search
  python main.py video "<节目或视频 ID>" --out video.json # 视频详情 / video detail
  python main.py creator "<创作者 UID>"                   # 创作者资料 / creator profile
"""
import argparse

from everyinfra import fetch, report


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("search", help="按关键词搜节目和视频 / search shows and videos")
    s.add_argument("keyword")
    v = sub.add_parser("video", help="视频详情 / one video")
    v.add_argument("id")
    c = sub.add_parser("creator", help="创作者资料 / creator profile")
    c.add_argument("user_id")
    for x in (s, v, c):
        x.add_argument("--out", help="存成 .csv 或 .json / write .csv or .json")
    a = p.parse_args()

    if a.cmd == "search":
        rows, charged = fetch("search", {"keyword": a.keyword})
    elif a.cmd == "video":
        rows, charged = fetch("video", {"id": a.id})
    else:
        rows, charged = fetch("profile", {"user_id": a.user_id})
    report(rows, charged, a.out)


if __name__ == "__main__":
    main()
