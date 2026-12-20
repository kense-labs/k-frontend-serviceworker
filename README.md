# k-frontend-serviceworker

K1347 · 离线资源服务 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

Service Worker 离线缓存策略器，按在线态与缓存命中标志决定 cache-first 响应来源并淘汰超额条目。

## 架构与安装

根门面 [`frontend_serviceworker.k`](frontend_serviceworker.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import frontend_serviceworker;`：

```sh
k add kense-labs/k-frontend-serviceworker --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](frontend_serviceworker.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：资源大小、缓存容量与离线命中策略共 48 组离线资源缓存验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
