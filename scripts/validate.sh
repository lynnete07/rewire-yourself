#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
failure_count=0

fail() {
  printf 'ERROR %s\n' "$1" >&2
  failure_count=$((failure_count + 1))
}

required_files=(
  "README.md"
  "AGENTS.md"
  "rules/SOUL.md"
  "rules/SYSTEM.md"
  "rules/COMMUNICATION.md"
  "rules/WORKSPACE.md"
  "foundation/INDEX.md"
  "foundation/ROUTING.md"
  ".agents/skills/rewire-yourself/SKILL.md"
  "templates/USER.md"
  "templates/RESULT.md"
  "templates/PERSONAL_PRACTICES.md"
)

for relative_file in "${required_files[@]}"; do
  [[ -f "$repo_dir/$relative_file" ]] || fail "缺少 $relative_file；请从公开仓库恢复该文件。"
done

practice_count="$(find "$repo_dir/foundation" -mindepth 2 -type f -name '*.md' | wc -l | tr -d ' ')"
[[ "$practice_count" == "10" ]] || fail "Foundation 应有 10 个 Practice，当前为 $practice_count。"

while IFS= read -r practice_file; do
  grep -q '^status: foundation$' "$practice_file" || fail "$(basename "$practice_file") 缺少 foundation 状态。"
  grep -q '^version: 1$' "$practice_file" || fail "$(basename "$practice_file") 缺少版本。"
done < <(find "$repo_dir/foundation" -mindepth 2 -type f -name '*.md' | sort)

if [[ -d "$repo_dir/.git" ]]; then
  tracked_private="$(git -C "$repo_dir" ls-files 'contexts/*' | grep -v '^contexts/README.md$' || true)"
  [[ -z "$tracked_private" ]] || fail "发现被 Git 跟踪的私人 contexts 文件；请先从索引移除，再发布。"
fi

public_files=()
while IFS= read -r file_path; do
  public_files+=("$file_path")
done < <(find "$repo_dir" \
  -path "$repo_dir/.git" -prune -o \
  -path "$repo_dir/contexts" -prune -o \
  -path "$repo_dir/scripts/validate.sh" -prune -o \
  -type f -print)

if grep -Eni '(sk-[A-Za-z0-9_-]{20,}|api[_-]?key[[:space:]]*[:=][[:space:]]*[^[:space:]<]+|BEGIN (RSA|OPENSSH|EC) PRIVATE KEY)' "${public_files[@]}" >/dev/null 2>&1; then
  fail "公开文件中出现疑似密钥；请人工检查并替换为假值。"
fi

if grep -En '/Users/[^/]+/|/home/[^/]+/' "${public_files[@]}" >/dev/null 2>&1; then
  fail "公开文件中出现本地绝对用户路径；请移除。"
fi

if grep -Eni '\b(Chimp|Gremlin|Troop)\b|jungle_j[0-9]+|来源单元|Unit [0-9]+' "${public_files[@]}" >/dev/null 2>&1; then
  fail "公开文件中出现排除的第三方模型术语或来源映射；请移除。"
fi

if (( failure_count > 0 )); then
  printf 'FAILED 修复以上问题后重新运行 ./scripts/validate.sh。\n' >&2
  exit 1
fi

printf 'OK 公开规则与唯一 Skill 入口完整\n'
printf 'OK 10 个 Foundation Practice 结构完整\n'
printf 'OK 私人路径未被 Git 跟踪，公开扫描未发现高风险模式\n'
printf 'OK 可以运行 ./scripts/init.sh 并开始第一次对话\n'
