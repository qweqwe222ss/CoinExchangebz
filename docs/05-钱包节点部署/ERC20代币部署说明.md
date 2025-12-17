# ERC20代币部署说明

## 什么是ERC20代币？

ERC-20 提供了一个同质化代币的标准，换句话说，每个代币与另一个代币（在类型和价值上）完全相同。例如，一个 ERC-20 代币就像 ETH 一样，意味着一个代币会并永远会与其他代币一样。

ERC-20 以太坊代币标准是创建与更广泛以太坊网络兼容的可替代代币的蓝图。以太坊（ETH）是一种加密货币，它允许创建各种应用，包括代币，与大多数传统应用不同，这些应用不需要中介服务就可以运行。

更多内容学习可参考：https://ethereum.org/zh/developers/docs/standards/tokens/erc-20/

---

## 有哪些主流的ERC20代币

| 代币 | 代币 | 代币 | 代币 |
|------|------|------|------|
| USDT | USDC | UNI | SUSHI |
| LUNA | SHIB | SAND | MKR |
| AAVE | MATIC | BTT | FTM |
| YFI | GALA | CHZ | LRC |
| LEO | COMP | AMP | BAT |
| ZRX | 1INCH | MIR | ... |

更多ERC20代币查看：https://etherscan.io/tokens

---

## ERC20代币对接步骤

对于交易所而言，如果需要对接一个新的ERC20代币，主要有以下几步：

1. **在ETH上发行ERC20代币**（这不是交易所做的事，需要你自己在ETH上发行）
   - 具体可参考：https://gitee.com/ethergo/ether-erc20-token
2. **复制代码中的erc-template项目**，修改项目名称以及配置文件中的配置项
3. **打包出jar包**，运行服务
4. **在交易系统中新建该币种**

---

## ERC20项目配置文件解读

```properties
# 服务端口，每个项目都不同，需要修改为未被使用的端口
server.port=7004

# 服务名称，注意rpc-后面跟着的需要跟交易系统中新建的币种缩写一致
spring.application.name=service-rpc-eusdt

# Kafka配置
spring.kafka.bootstrap-servers=10.7.77.66:9092
spring.kafka.producer.batch-size=10

# Mongodb配置
spring.data.mongodb.uri=mongodb://hashcome:mongo123456@10.7.77.66:27017/wallet

# Eureka配置
eureka.client.serviceUrl.defaultZone=http://10.7.18.17:7000/eureka/
eureka.instance.prefer-ip-address=true
eureka.instance.instance-id=${spring.cloud.client.ipAddress}:${spring.application.name}:${server.port}

# ETH节点RPC接口地址
coin.rpc=http://127.0.0.1:8545

# 币种名称，需要跟交易系统中新建的币种英文名保持一致
coin.name=EUSDT

# 币种缩写
coin.unit=EUSDT

# ETH链节点的keystore文件存储路径
coin.keystore-path=/data/blockchain/eth/data/keystore

# Gaslimit，具体含义可阅读官方文档了解
coin.gas-limit=90000

# 提现钱包：自动提现模式下，向用户提现地址打款的钱包
coin.withdraw-wallet=UTC--2022-03-31T11-23-18.116112123Z--25d8223f004a3ab0baf0d8c5604e10ff091c14a1

# 提现钱包与手续费钱包的密码
coin.withdraw-wallet-password=123456

# 最小归集数量
coin.min-collect-amount=0.01

# Gas提速
coin.gas-speed-up=1.5

# ERC20代币的合约地址
contract.address=0xdac17f958d2ee523a2206206994597c13d831ec7

# ETH中各种单位代表的精度
# wei:0, kwei:3, wwei:4, mwei:6, gwei:9, szabo:12, finney:15, ether:18, kether:21, mether:24, gether:27
contract.decimals=mwei

# 合约Gaslimit
contract.gas-limit=90000

# Etherscan，在etherscan.io中申请的apikey，用于广播交易使用
etherscan.token=BYFVKAANT5JVQPURWJMUAEUFCKGZ5W6P68

# 避免假充值使用的参数（该问题已经在2019年的ETH升级中解决）
contract.event-topic0=0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef

# 初始扫块高度
watcher.init-block-height=14493649

# 扫块步长
watcher.step=5

# 上账最小区块确认数
watcher.confirmation=5

# 每隔多久扫描一次
watcher.interval=20000
```

---

## ERC20代币合约地址查看方式

以 etherscan 区块链浏览器为例：https://etherscan.io/

1. 打开 etherscan.io 官网
2. 找到 ERC20 合约界面
3. 查看 contract 内容

> **示例**：以ERC20的USDT为例，查看到的合约地址为：`0xdAC17F958D2ee523a2206206994597C13D831ec7`
