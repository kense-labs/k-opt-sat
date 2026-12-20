# 有限域契约验证

- 实现提交 `d125dbb02632d922f32556e13eaef0b756b4cd88`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为3-变量 2-CNF/3-CNF 精确布尔可满足性（SAT）求解器，搜索满足所有子句的真值指派并准确识别 UNSAT。
- [独立判据及枚举](model.k) 生成 25 个观察值，期望为真的有 21 个，为假的有 4 个。
- 输入边界为子句组合（含矛盾单位子句与可满足公式）共 24 组状态，验证返回指派满足每条子句。
- 契约文件 SHA-256 为 `d6ed6d3d9e4d4cfafa1dfe01818e085987180b76bf20586540d256b421dafc3c`。

## 结果

```text
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
states: 51 generated, 26 distinct, 0 left on queue, depth 2
actions (times enabled): Done=25 Evaluate=25
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if lit == 0 { return false; }` 改为 `    if lit == 0 { return true; }` 后，第 0 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
