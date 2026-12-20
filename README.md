# k-ecosystem-semcheck

K1989 · 版本增量建议 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SemVer 2.0.0 版本增量自动建议器，按破坏性变更 -> 主版本归零升级、新增符号 -> 次版本归零升级、其余 -> 补丁位递增。

## 架构与安装

根门面 [`ecosystem_semcheck.k`](ecosystem_semcheck.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ecosystem_semcheck;`：

```sh
k add kense-labs/k-ecosystem-semcheck --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ecosystem_semcheck.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：当前版本、破坏性变更与新增符号组合共 16 组 SemVer 建议验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
