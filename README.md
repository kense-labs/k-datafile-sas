# k-datafile-sas

K1930 · 统计数据文件 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SAS7BDAT 统计数据集元信息解析与缺失值统计，校验页大小、行列计数并隔离 SAS 缺失哨兵值 (-999999)。

## 架构与安装

根门面 [`datafile_sas.k`](datafile_sas.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import datafile_sas;`：

```sh
k add kense-labs/k-datafile-sas --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](datafile_sas.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：非缺失与缺失值混合数据集及非法页/列参数共 16 组 SAS 解析验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
