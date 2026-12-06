#!/usr/bin/env bash
# 优酷 API 的 curl 示例：所有能力都发到同一个地址，只换 action 和 params。
# curl examples for the Youku API: every capability uses the same URL; only action and params change.
#
#   export EVERYINFRA_API_KEY=<your API key>
#   bash examples/curl.sh search 庆余年
#   bash examples/curl.sh video "<show or video id>" # search 结果里的 id / the id from a search result
#   bash examples/curl.sh profile "<creator uid>"    # video 结果里的 author_id / the author_id from a video
set -euo pipefail
: "${EVERYINFRA_API_KEY:?Set EVERYINFRA_API_KEY first: https://everyinfra.com/docs#quickstart}"
action=${1:?"usage: bash examples/curl.sh <search|video|profile> <value>"}
value=${2:?"value: a keyword, a show or video id, or a creator uid"}

case "$action" in
  search)  params="{\"keyword\":\"$value\"}" ;;
  video)   params="{\"id\":\"$value\"}" ;;
  profile) params="{\"user_id\":\"$value\"}" ;;
  *) echo "unknown action: $action (use search, video or profile)" >&2; exit 2 ;;
esac

curl -sS -X POST https://api.everyinfra.com/api/v1/social \
  -H "Authorization: Bearer $EVERYINFRA_API_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"platform\":\"youku\",\"action\":\"$action\",\"params\":$params}"
echo
