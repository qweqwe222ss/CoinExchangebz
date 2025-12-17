# Java微服务运行

由于使用了Java的SpringCloud微服务架构，所以你会在项目里看到N多的Java项目，很多没有接触过的人，大部分是懵逼的。

如果你开始阅读这篇文档，我相信你已经把前面服务器的准备工作做好了。下面我们大概看一下这么多jar包如何规划在服务器上运行：

---

## 服务器规划

### 第一台：WEB服务等

- **内网**：172.22.0.13
- **运行内容**：前端 (`www.xxxx.com` / `api.xxxx.com`) / Nginx(SSL证书解析)
- **Nginx路径**：`/usr/local/nginx/html`

### 第二台：交易引擎等微服务

- **内网**：172.22.0.3
- **运行内容1**：`cloud.jar` / `exchange.jar` / `market.jar` / `ucenter.jar` / `exchange-api.jar` / `wallet.jar`
- **运行内容2**：nginx微服务转发(`/usr/share/nginx/html`)

> ⚠️ **注意**：`exchange.jar` 和 `market.jar` 只能有一个实例存在，不可做分布式/负载均衡。

### 第三台：Kafka/DB/Redis数据库服务等

- **内网**：172.22.0.12
- **运行内容1**：zookeeper / kafka / mongodb / redis
- **运行内容2**：`admin.jar` / admin前端资源（`/usr/share/nginx/html`）
- **运行内容3**：`er_robot_market.jar` / `er_robot_normal.jar`

### 第四台：BTC/ETH钱包节点服务等

- **内网**：172.22.0.14
- **运行内容**：USDT节点 / ETH节点 / `wallet_rpc` 下jar

### 第五台：MySQL云服务器

- **运行内容**：业务数据库

---

## Jar微服务启动顺序

| 顺序 | 服务 | 说明 |
|------|------|------|
| 1 | `cloud.jar` | 微服务注册中心 |
| 2 | `exchange.jar` | 撮合引擎（需等待cloud完全启动） |
| 3 | `market.jar` | 行情引擎（需等待exchange完全启动） |
| 4 | 其他jar包 | 需等待market完全启动 |

### 其他jar包说明

| 服务 | 说明 |
|------|------|
| `exchange-api.jar` | 币币委托接口服务 |
| `ucenter-api.jar` | 用户中心接口服务 |
| `chat.jar` | OTC聊天接口服务 |
| `otc-api.jar` | OTC委托接口服务 |
| `wallet.jar` | 钱包服务 |
| `agent-api.jar` | 代理商接口服务 |
| `contract-swap-api.jar` | 永续合约服务 |
| `contract-option-api.jar` | 期权合约服务 |
