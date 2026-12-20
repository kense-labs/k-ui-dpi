# k-ui-dpi

K1206 · 高分屏换算 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

高分屏逻辑点与物理像素双向换算引擎，采用定点数缩放因子（百分制）对齐像素网格并拒绝非法缩放比。

## 架构与安装

根门面 [`ui_dpi.k`](ui_dpi.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ui_dpi;`：

```sh
k add kense-labs/k-ui-dpi --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](ui_dpi.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：缩放因子、逻辑尺寸与对齐模式共 48 组 HiDPI 换算验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
