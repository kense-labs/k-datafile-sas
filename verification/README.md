# 有限域契约验证

- 实现提交 `dad0d8885aaa0ef4176e4edf3a00b735ac6bf99f`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为SAS7BDAT 统计数据集元信息解析与缺失值统计，校验页大小、行列计数并隔离 SAS 缺失哨兵值 (-999999)。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 4 个，为假的有 12 个。
- 输入边界为非缺失与缺失值混合数据集及非法页/列参数共 16 组 SAS 解析验证。
- 契约文件 SHA-256 为 `6073c162bc085d201a968a70d3ae12fa95867775a0703a3c2a287b31e140204e`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if cells[i] == -999999 { missing += 1; }` 改为 `        if cells[i] == 0 { missing += 1; }` 后，第 12 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
