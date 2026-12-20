# k-opt-sat

K1668 · 布尔满足求解 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

3-变量 2-CNF/3-CNF 精确布尔可满足性（SAT）求解器，搜索满足所有子句的真值指派并准确识别 UNSAT。

## 架构与安装

根门面 [`opt_sat.k`](opt_sat.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import opt_sat;`：

```sh
k add kense-labs/k-opt-sat --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](opt_sat.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：子句组合（含矛盾单位子句与可满足公式）共 24 组状态，验证返回指派满足每条子句。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
