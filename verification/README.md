# 有限域契约验证

- 实现提交 `c3550fbe209387fba6bc4c26a212deff7ae3badb`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为带版本与 FNV 校验和完整性的模型检查点恢复器，任何参数损坏或版本不匹配时拒绝覆盖目标权重。
- [独立判据及枚举](model.k) 生成 6 个观察值，期望为真的有 1 个，为假的有 5 个。
- 输入边界为模型版本、长度匹配与校验和篡改共 24 组状态，失败时保持原目标权重不变。
- 契约文件 SHA-256 为 `27a566c6173510d43253a3bb8c242cc9afd72e7eabeae6a1b72e58ece288cc57`。

## 结果

```text
states: 11 generated, 6 distinct, 0 left on queue, depth 2
actions (times enabled): Done=5 Evaluate=5
VERDICT: PASS
states: 13 generated, 7 distinct, 0 left on queue, depth 2
actions (times enabled): Done=6 Evaluate=6
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if calc_sum != expected_checksum {` 改为 `    if false {` 后，第 2 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
