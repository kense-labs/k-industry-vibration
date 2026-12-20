# k-industry-vibration

K1856 · 振动频带统计 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

旋转机械振动频带能量统计，计算频段 [lo_bin, hi_bin] 内幅值平方和与峰值频点，按阈值标记告警等级并拒绝越界频段。

## 架构与安装

根门面 [`industry_vibration.k`](industry_vibration.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import industry_vibration;`：

```sh
k add kense-labs/k-industry-vibration --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](industry_vibration.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法与越界频段索引组合共 16 组振动频带统计验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
