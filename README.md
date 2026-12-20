# k-geo-gpx

K1816 · 轨迹交换 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

GPX GPS 轨迹交换 XML 解析，提取 <trkpt lat="..." lon="..."> 轨迹点序列、校验 WGS84 范围并汇总海拔与点数。

## 架构与安装

根门面 [`geo_gpx.k`](geo_gpx.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geo_gpx;`：

```sh
k add kense-labs/k-geo-gpx --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](geo_gpx.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法轨迹、多点累计高程爬升与越界经纬度共 20 组 GPX 轨迹验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
