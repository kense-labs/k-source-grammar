# 有限域契约验证

- 实现提交 `9d74e6b2ca42d72592c06fac59f0e4c7fe7065ca`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为LL(1) 上下文无关文法预检与构建器，检测直接左递归（A -> A ...）与未定义非终结符引用，生成产生式计数。
- [独立判据及枚举](model.k) 生成 64 个观察值，期望为真的有 27 个，为假的有 37 个。
- 输入边界为3 非终结符文法产生式首符号矩阵共 27 组 LL(1) 左递归校验。
- 契约文件 SHA-256 为 `67cbddfb8770149d3322ac60a99dbb7f1290a38e369d24a6dec304b1a875b66c`。

## 结果

```text
states: 127 generated, 64 distinct, 0 left on queue, depth 2
actions (times enabled): Done=63 Evaluate=63
VERDICT: PASS
states: 129 generated, 65 distinct, 0 left on queue, depth 2
actions (times enabled): Done=64 Evaluate=64
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if first_sym[i] == i {` 改为 `        if first_sym[i] == -99 {` 后，第 3 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
