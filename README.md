# k-pixels-convolve

K1426 · 通用卷积 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 通用 3x3 二维图像卷积算子，支持夹紧/补零边界策略与除数非零保护，校验恒等核与常量图响应。

## 架构与安装

根门面 [`pixels_convolve.k`](pixels_convolve.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import pixels_convolve;`：

```sh
k add kense-labs/k-pixels-convolve --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](pixels_convolve.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：核除数(0/1/9)、尺寸与边界策略共 24 组卷积验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
