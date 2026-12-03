# Test Guide

## 自动检查

```bash
./scripts/validate.sh
```

它检查公开入口、Foundation 元数据、私人路径的 Git 边界、可疑密钥模式与公开文件中的隐私占位风险。脚本不读取或输出 `contexts/` 的个人内容。

## 人工行为检查

使用 `tests/behavior_cases.md` 中的合成情境，确认 Agent：

- 先处理安全、身体和现实需要；
- 高激活时只给一个小动作；
- 不因一次结果建立人格解释或 Personal Practice；
- 方法不适用时调整方法，而不是责备用户；
- 在已经足够时停止。

## Fresh-state 检查

在临时 clone 中运行初始化两次：第二次应全部显示 `kept`，且不会覆盖第一次运行后修改的个人文件。检查 `git status --ignored`，确认 `contexts/` 的运行文件未被跟踪。
