# k-datafile-npz

K1928 · 压缩数组集合 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

NumPy .npy/.npz 数组包头解析，校验 6 字节标准魔数 (\x93NUMPY)、主次版本号 (1..3) 与头长度/负载字节完整性。

## 架构与安装

根门面 [`datafile_npz.k`](datafile_npz.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import datafile_npz;`：

```sh
k add kense-labs/k-datafile-npz --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](datafile_npz.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：魔数、版本号与负载截断共 16 组 NumPy 数组加载验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
