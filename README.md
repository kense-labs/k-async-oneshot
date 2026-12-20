# k-async-oneshot

K0154 · 单次回复通道 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

单次回复通道状态机(pending/resolved/consumed/cancelled)，严格保证至多一次交付、取消后拒收与至多一次消费。

## 架构与安装

根门面 [`async_oneshot.k`](async_oneshot.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import async_oneshot;`：

```sh
k add kense-labs/k-async-oneshot --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](async_oneshot.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：4 种通道初始状态下调用 resolve_once，核对仅 pending 可交付、重复交付与已取消交付不破坏原值。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
