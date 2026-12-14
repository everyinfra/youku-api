# Youku API（优酷 API）

[English](#english) · [中文](#中文)

## English

This repo reads public Youku data with Python or curl. You can search shows and videos by keyword and read a video's details and a creator's profile. You need one EveryInfra API key. You do not need a Youku account or cookie. The same API also works as an MCP tool in Claude and Cursor. Billing is per call: these 3 capabilities cost $1.39 per 1,000 calls (about $0.0014 per call). Failed calls and empty results are not charged. The EveryInfra Youku API has 4 capabilities, all listed on the platform page: <https://everyinfra.com/en/youku-api?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_intro>

### Quick start

```bash
git clone https://github.com/everyinfra/youku-api.git
cd youku-api
pip install -r requirements.txt
export EVERYINFRA_API_KEY=<your API key>
python main.py search 庆余年 --out search.csv
python main.py video "<show or video id>" --out video.json
python main.py creator "<creator uid>"
```

- For `video`, pass the `id` from a `search` result (a show id or a video id); you can also take it from a watch page id_….html.
- For `creator`, pass the encoded creator uid, the `author_id` from a `video` result; not a username or a full profile link.
- Without `--out`, the command prints the first 3 rows as JSON. With `--out`, it saves a .csv or .json file. The CSV has a BOM, so Excel opens it without garbled text.
- Register at everyinfra.com, then create the API key in the console. Steps: <https://everyinfra.com/en/docs?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_quickstart#quickstart>

### curl

```bash
curl -X POST https://api.everyinfra.com/api/v1/social \
  -H "Authorization: Bearer $EVERYINFRA_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"platform":"youku","action":"search","params":{"keyword":"庆余年"}}'
```

All capabilities use the same URL. Change `action` and `params` to call another one. Examples for `video` and `profile` are in [examples/curl.sh](examples/curl.sh).

### Claude and Cursor (MCP)

The remote MCP URL is <https://api.everyinfra.com/mcp>. Add the `Authorization: Bearer` header with your API key. EveryInfra runs the server, so you install no local program.

Claude Code:

```bash
claude mcp add --transport http everyinfra https://api.everyinfra.com/mcp --header "Authorization: Bearer <API Key>"
```

Cursor and other clients that read `mcp.json` ([examples/mcp.json](examples/mcp.json)):

```json
{
  "mcpServers": {
    "everyinfra": {
      "url": "https://api.everyinfra.com/mcp",
      "headers": {
        "Authorization": "Bearer <API Key>"
      }
    }
  }
}
```

Custom connectors in Claude on the web and desktop, and ChatGPT, accept only a URL. Enter <https://api.everyinfra.com/mcp/all>, sign in to EveryInfra when asked, and allow access. You do not need to enter a key. Full steps: <https://everyinfra.com/en/mcp-server?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_mcp>

### Price

| `action` | Per 1,000 calls |
|---|---|
| `search` | $1.39 |
| `video` | $1.39 |
| `profile` | $1.39 |

- Billing is per call, about $0.0014 each. Failed calls, empty results, parameter errors, and authentication failures are not charged.
- `search` is billed by the rows you ask for: every 30 rows count as one call, and blocks that come back with no rows are not charged.
- A new account gets a $1 trial allowance, valid for 24 hours. No credit card is needed. How to claim it: <https://everyinfra.com/en/pricing?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_pricing>
- Prices for the 1 other Youku capability are on the platform page: <https://everyinfra.com/en/youku-api?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_pricing>

### Fields

These are the fields that the 3 capabilities returned in our test. Each meaning is the first sentence of the field's entry in the API documentation. The link under each table has the full text.

#### `search` (keyword search)

| Field | Meaning |
|---|---|
| `id` | The record's unique ID on the platform. |
| `url` | Link to the record on the platform. |
| `title` | Title. null when the platform has no titles (for example text-only posts). |
| `subtitle` | Subtitle. |
| `category` | Category name in the platform's own taxonomy, not normalized across platforms. |
| `source_name` | Source name. |
| `release_date` | Release date. |
| `is_completed` | Whether the series has finished. |
| `thumbnail_url` | Thumbnail link, lower resolution than image_url. |
| `platform` | Source platform identifier, the same as platform in the request (for example xiaohongshu, tiktok). |
| `corner_tag` | Corner badge text (for example "VIP" or "exclusive"). |

All parameters and fields: <https://everyinfra.com/en/youku-api/search?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_fields_search>

#### `video` (video details)

| Field | Meaning |
|---|---|
| `id` | The record's unique ID on the platform. |
| `show_id` | Show ID. |
| `url` | Link to the record on the platform. |
| `title` | Title. null when the platform has no titles (for example text-only posts). |
| `show_name` | Show name. |
| `subtitle` | Subtitle. |
| `category` | Category name in the platform's own taxonomy, not normalized across platforms. |
| `video_type` | Video type. |
| `duration_seconds` | Duration in seconds. null for content that is not video or audio. |
| `episode_total` | Total number of episodes. |
| `episode_last` | Latest episode number released. |
| `is_completed` | Whether the series has finished. |
| `comment_count` | Comments. null means not disclosed, not 0. |
| `like_count` | Likes. null means the platform or this capability does not disclose it; it is not 0. |
| `is_vip` | Whether a membership is required to watch. |
| `allow_comment` | Whether comments are open. |
| `posted_at` | Publish time in ISO 8601, UTC (for example 2026-08-07T12:34:56+00:00). |
| `show_release_time` | Time the show went online. |
| `thumbnail_url` | Thumbnail link, lower resolution than image_url. |
| `author_id` | Author's unique ID on the platform. |
| `author_url` | Link to the author's profile on the platform. |
| `platform` | Source platform identifier, the same as platform in the request (for example xiaohongshu, tiktok). |
| `duration_sec` | Video length in seconds, the same value as duration_seconds (both names are returned). |

All parameters and fields: <https://everyinfra.com/en/youku-api/video?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_fields_video>

#### `profile` (profile or object details)

| Field | Meaning |
|---|---|
| `user_id` | User's unique ID on the platform. |
| `numeric_id` | Numeric ID. |
| `name` | Name of the object itself, for account, product and business capabilities. |
| `url` | Link to the record on the platform. |
| `bio` | Profile bio written by the account; may contain line breaks and emoji. |
| `avatar_url` | Avatar image link. |
| `gender` | Gender. |
| `like_count` | Likes. null means the platform or this capability does not disclose it; it is not 0. |
| `follower_count` | Followers. null means not disclosed, not 0. |
| `is_verified` | Whether the platform verified the account. null means it cannot be determined. |
| `location` | Location description passed through as is; the format varies by platform. |
| `platform` | Source platform identifier, the same as platform in the request (for example xiaohongshu, tiktok). |

All parameters and fields: <https://everyinfra.com/en/youku-api/profile?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_fields_profile>

### FAQ

**Do I need a Youku account or cookie to call the API?**

No. Send the `Authorization: Bearer` header with your API key. The request body holds `platform`, `action`, and the capability parameters. You do not scan a QR code, keep a login session, or open a browser.

**How much does it cost? Are failed calls charged? Is there a free allowance?**

Billing is per call, from $1.39 per 1,000 calls. Failed calls, empty results, parameter errors, and authentication failures are not charged. A new account gets a $1 trial allowance, valid for 24 hours. No credit card is needed. How to claim it: <https://everyinfra.com/en/pricing?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_faq>

**Can I connect the Youku API to Claude or Cursor?**

Yes. The remote MCP URL is <https://api.everyinfra.com/mcp>. Add the `Authorization: Bearer` header with your API key. You install no local program. Setup for Claude, Cursor, ChatGPT, and Claude Code: <https://everyinfra.com/en/mcp-server?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_faq>.

**What legal points apply when I use Youku data?**

The EveryInfra Terms of Service require you to make sure your use of the data follows applicable law and the terms of the relevant platform. Do not use the data for anything illegal or anything that violates privacy or intellectual property rights. Do not use bulk scraping for harassment, fraud, or other abuse. When you use personal information such as nicknames and avatars, keep only the fields your business needs.

**Which Youku data can I get?**

The EveryInfra Youku API has 4 capabilities:

- keyword search
- video details
- profile or object details
- transcript

Parameters and return fields for each capability are on the platform page: <https://everyinfra.com/en/youku-api?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=en_faq>

### Tested

Before release, we ran the 3 commands in Quick start against the live API with this repo's code.

| Command | Time (Singapore, UTC+8) | Rows | Charged |
|---|---|---|---|
| `python main.py search 庆余年 --out search.csv` | 2026-12-06 09:33 | 17 | $0.001389 |
| `python main.py video "<show or video id>" --out video.json` | 2026-12-06 09:33 | 1 | $0.001389 |
| `python main.py creator "<creator uid>"` | 2026-12-06 09:33 | 1 | $0.001389 |

## 中文

本仓库用 Python 或 curl 读优酷公开数据：按关键词搜节目和视频，读视频详情和创作者资料。只需一把 EveryInfra API Key，不用优酷账号和 Cookie，也能作为 MCP 工具接进 Claude、Cursor。按调用次数计费，这 3 个能力每千次 $1.39（每次约 $0.0014），失败和空结果不收费。优酷共 4 个能力：<https://everyinfra.com/youku-api?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_intro>

### 快速开始

```bash
git clone https://github.com/everyinfra/youku-api.git
cd youku-api
pip install -r requirements.txt
export EVERYINFRA_API_KEY=<你的 API Key>
python main.py search 庆余年 --out search.csv
python main.py video "<节目或视频 ID>" --out video.json
python main.py creator "<创作者 UID>"
```

- `video` 传 `search` 结果里的 `id`（节目 showId 或视频 vid），也可以从观看页 id_….html 里取。
- `creator` 传编码过的创作者 UID，用 `video` 结果里的 `author_id`；不是用户名，也不是完整主页链接。
- 不加 `--out` 时打印前 3 条 JSON；加 `--out` 存成 .csv 或 .json。CSV 带 BOM，Excel 直接打开不乱码。
- API Key 在 everyinfra.com 注册后到控制台创建，步骤见 <https://everyinfra.com/docs?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_quickstart#quickstart>

### 用 curl 调

```bash
curl -X POST https://api.everyinfra.com/api/v1/social \
  -H "Authorization: Bearer $EVERYINFRA_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"platform":"youku","action":"search","params":{"keyword":"庆余年"}}'
```

所有能力都发到同一个地址，换 `action` 和 `params` 就行；`video`、`profile` 的写法见 [examples/curl.sh](examples/curl.sh)。

### 接进 Claude、Cursor（MCP）

远程 MCP 地址是 <https://api.everyinfra.com/mcp>，请求头加 `Authorization: Bearer` 和 API Key；服务器由 EveryInfra 运行，不用装本地程序。

Claude Code：

```bash
claude mcp add --transport http everyinfra https://api.everyinfra.com/mcp --header "Authorization: Bearer <API Key>"
```

Cursor 等读 `mcp.json` 的客户端（[examples/mcp.json](examples/mcp.json)）：

```json
{
  "mcpServers": {
    "everyinfra": {
      "url": "https://api.everyinfra.com/mcp",
      "headers": {
        "Authorization": "Bearer <API Key>"
      }
    }
  }
}
```

Claude 网页版和桌面版的自定义连接器、ChatGPT 只能填网址：填 <https://api.everyinfra.com/mcp/all>，连接时登录 EveryInfra 并允许，不用填 Key。完整步骤见 <https://everyinfra.com/mcp-server?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_mcp>

### 价格

| 能力 | `action` | 每千次 |
|---|---|---|
| 关键词搜索 | `search` | $1.39 |
| 视频详情 | `video` | $1.39 |
| 主页或对象详情 | `profile` | $1.39 |

- 按调用次数计费，每次约 $0.0014；失败、空结果、参数错误和鉴权失败都不收费。
- `search` 按要的条数计费，每 30 条算一次调用，没返回数据的部分不收费。
- 新账号有 $1 试用额度，24 小时内有效，不用信用卡，领取方式见 <https://everyinfra.com/pricing?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_pricing>
- 优酷其他 1 个能力的单价见平台页 <https://everyinfra.com/youku-api?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_pricing>

### 返回字段

下面是这 3 个能力实测返回的字段，含义取自接口文档每条说明的第一句，完整说明在每张表下面的链接里。

#### `search`（关键词搜索）

| 字段 | 含义 |
|---|---|
| `id` | 该记录在原平台上的唯一标识。 |
| `url` | 该记录在原平台上的可访问链接。 |
| `title` | 标题。 |
| `subtitle` | 副标题。 |
| `category` | 分类名称，取值为原平台的分类体系，未做跨平台归一。 |
| `source_name` | 来源名称。 |
| `release_date` | 发布日期。 |
| `is_completed` | 是否完结。 |
| `thumbnail_url` | 缩略图链接，分辨率低于 image_url。 |
| `platform` | 数据来源平台标识，与请求里的 platform 一致（如 xiaohongshu、tiktok）。 |
| `corner_tag` | 角标文字（如「VIP」「独播」）。 |

完整参数和字段：<https://everyinfra.com/youku-api/search?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_fields_search>

#### `video`（视频详情）

| 字段 | 含义 |
|---|---|
| `id` | 该记录在原平台上的唯一标识。 |
| `show_id` | 节目 ID。 |
| `url` | 该记录在原平台上的可访问链接。 |
| `title` | 标题。 |
| `show_name` | 节目名称。 |
| `subtitle` | 副标题。 |
| `category` | 分类名称，取值为原平台的分类体系，未做跨平台归一。 |
| `video_type` | 视频类型。 |
| `duration_seconds` | 时长，单位秒。 |
| `episode_total` | 总集数。 |
| `episode_last` | 最新更新到第几集。 |
| `is_completed` | 是否完结。 |
| `comment_count` | 评论数。 |
| `like_count` | 点赞数。 |
| `is_vip` | 是否需要会员观看。 |
| `allow_comment` | 是否开放评论。 |
| `posted_at` | 发布时间，ISO 8601 格式、UTC 时区（如 2026-08-07T12:34:56+00:00）。 |
| `show_release_time` | 节目上线时间。 |
| `thumbnail_url` | 缩略图链接，分辨率低于 image_url。 |
| `author_id` | 作者在原平台的唯一 ID。 |
| `author_url` | 作者在原平台的主页链接。 |
| `platform` | 数据来源平台标识，与请求里的 platform 一致（如 xiaohongshu、tiktok）。 |
| `duration_sec` | 视频时长，单位秒，与 duration_seconds 同值（两个名字都返回）。 |

完整参数和字段：<https://everyinfra.com/youku-api/video?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_fields_video>

#### `profile`（主页或对象详情）

| 字段 | 含义 |
|---|---|
| `user_id` | 用户在原平台的唯一 ID。 |
| `numeric_id` | 数字 ID。 |
| `name` | 名称。 |
| `url` | 该记录在原平台上的可访问链接。 |
| `bio` | 个人简介，账号自己填写的文本。 |
| `avatar_url` | 头像图片链接。 |
| `gender` | 性别。 |
| `like_count` | 点赞数。 |
| `follower_count` | 粉丝数。 |
| `is_verified` | 是否为平台认证账号（蓝V等）。 |
| `location` | 地理位置描述，原文透传，格式随平台而异。 |
| `platform` | 数据来源平台标识，与请求里的 platform 一致（如 xiaohongshu、tiktok）。 |

完整参数和字段：<https://everyinfra.com/youku-api/profile?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_fields_profile>

### 常见问题

**调用时要不要提供优酷账号或 Cookie？**

不用，请求头带 `Authorization: Bearer` 和 API Key 就能调，请求体写 `platform`、`action` 和能力参数。不用扫码、维护登录状态，也不用开浏览器。

**怎么收费？失败了收不收钱？有免费额度吗？**

按调用次数计费，每千次 $1.39 起。失败、空结果、参数错误和鉴权失败都不收费。新账号有 $1 试用额度，24 小时内有效，不用信用卡，领取方式见定价页 <https://everyinfra.com/pricing?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_faq>

**能把优酷接口接进 Claude、Cursor 吗？**

能，远程 MCP 地址是 <https://api.everyinfra.com/mcp>，请求头加 `Authorization: Bearer` 和 API Key，不用装本地程序。Claude、Cursor、ChatGPT、Claude Code 配置见 <https://everyinfra.com/mcp-server?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_faq>。

**用优酷数据要注意哪些合规问题？**

EveryInfra 服务条款要求你自行确保数据用法符合适用法律和相关平台条款，禁止用于违法、侵犯隐私或知识产权，或批量抓取用于骚扰、欺诈等恶意用途。用到昵称、头像等个人信息时，只留业务用得上的字段。

**可以拿到优酷的哪些数据？**

优酷有 4 个能力：关键词搜索、视频详情、主页或对象详情、视频文稿。每个能力的参数和返回字段见平台页 <https://everyinfra.com/youku-api?utm_source=github&utm_medium=example_repo&utm_campaign=youku-api&utm_content=zh_faq>

### 实测记录

发布前用本仓的代码对线上接口跑过一遍，命令就是「快速开始」里的 3 条。

| 命令 | 时间（新加坡时间） | 返回条数 | 扣费 |
|---|---|---|---|
| `python main.py search 庆余年 --out search.csv` | 2026-12-06 09:33 | 17 | $0.001389 |
| `python main.py video "<节目或视频 ID>" --out video.json` | 2026-12-06 09:33 | 1 | $0.001389 |
| `python main.py creator "<创作者 UID>"` | 2026-12-06 09:33 | 1 | $0.001389 |

`video` 返回的一条（正文截到 60 字，作者字段没放进来）：

```json
{
  "id": "XNjU1Nzk5MTc0OA==",
  "title": "范闲醒来后就变成了婴儿视角，还开局就遭遇追杀",
  "category": "娱乐",
  "duration_seconds": 239,
  "comment_count": 0,
  "like_count": 4,
  "posted_at": "2026-08-15T07:29:51+00:00",
  "duration_sec": 239
}
```

<!-- company-info -->
## Company

EveryInfra LLC · 30 N Gould St, Ste N, Sheridan, WY 82801, USA · +1 (307) 418-3419 · [everyinfra.com](https://everyinfra.com)
<!-- /company-info -->

## License

MIT
