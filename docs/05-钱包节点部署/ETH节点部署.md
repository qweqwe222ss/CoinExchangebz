# ETH节点部署

> **注意**：本文只是告诉你基本操作，因为区块链节点的版本一直在更新，我也不可能一直修改这个文档里的版本号，你可以到官网下载最新的版本，按照本文的步骤操作即可。

---

## 步骤

### 下载ETH节点

下载地址：https://geth.ethereum.org/downloads/

```bash
wget https://gethstore.blob.core.windows.net/builds/geth-linux-amd64-1.9.15-0f77f34b.tar.gz
```

### 启动ETH节点

将下载的tar包移动到 `/data/eth/geth-linux-amd64-1.9.1-b7b2f60f/` 目录下，执行命令：

```bash
./geth --datadir /blockchain/eth/data --cache 1024 --rpc --rpcport 8545 --rpcaddr 127.0.0.1 --syncmode "light"
```

---

## ETH节点RPC常用操作

### 打开控制台

```bash
./geth attach rpc:"/data/eth/data/geth.ipc"
```

上述命令表示用本地RPC方式连接ETH节点

### 创建账户

在控制台输入下面命令（参数是密码）：

```javascript
personal.newAccount("your password")
// 返回: "0x0fec688d601909d28faf6fe18cf6230d08b698b6"
```

> **说明**：默认第一个创建的用户为主用户，同时，你可以在keystore目录下找到这个账户的私钥文件，并将其配置到wallet-rpc文件夹下的eth相关项目的配置文件中。

### 查看用户

```javascript
eth.accounts
// 返回: ["0x0fec688d601909d28faf6fe18cf6230d08b698b6"]
```

### 解锁帐户

```javascript
personal.unlockAccount("0xf9ab190a9c56fd0d945eac9659c0c9519b13c64e")

// 或者给第一个账户解锁
user1 = eth.accounts[0]
personal.unlockAccount(user1)
```

### 查看帐号余额

```javascript
eth.getBalance(eth.accounts[0])
```

`getBalance()` 返回值的单位是 wei，wei是以太币的最小单位，1个以太币 = 10^18 个wei。

要查看有多少个以太币，可以用 `web3.fromWei()` 换算：

```javascript
web3.fromWei(eth.getBalance(eth.accounts[0]),'ether')
// 返回: 340
```

### 单位转换

```javascript
// Ether -> Wei
web3.toWei(1)

// Wei -> Ether
web3.fromWei(10000000000000000)
```

### 转账

> 转账前需要解锁帐号，就像输入银行卡号密码

```javascript
eth.sendTransaction({
    "from": "0x67128734480a0741595538d9d726f33addf83978", 
    "to": "0x29a9a6bcf1ce7101ab93a029e2692298fc15e076", 
    "gas": 31000,
    "gasPrice": web3.toWei(300,'gwei'),
    "value": "1"
})
```

### 查看当前区块总数

```javascript
eth.blockNumber
// 返回: 69
```

### 通过区块号查看区块里打包的交易信息

```javascript
eth.getBlock(6)
```

### 通过交易hash查看交易

```javascript
eth.getTransaction("0x54325698db1fbc85799b2f72070cddc457932abf0eef0d30d4fb2710ddafa941")
```

### 查看交易状态

```javascript
txpool.status
// 返回: { pending: 0, queued: 0 }
```

---

## 常见错误

### 异常现象

使用geth客户端，当执行 `personal.unlockAccount()` 或在程序中调用 `personal_unlockAccount` 接口时，会出现：

```
account unlock with HTTP access is forbidden
```

### 异常分析

出于安全考虑，默认禁止了HTTP通道解锁账户。

相关issue：https://github.com/ethereum/go-ethereum/pull/17037

### 解决方法

如果已经了解打开此功能的风险，可通过启动命令中添加参数：

```bash
--allow-insecure-unlock
```

示例：

```bash
./geth --datadir /blockchain/eth/data --cache 1024 --rpc --rpcport 8545 --rpcaddr 127.0.0.1 --syncmode "light" --allow-insecure-unlock
```
