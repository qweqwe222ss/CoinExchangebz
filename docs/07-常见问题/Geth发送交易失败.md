# Geth发送交易失败

使用Geth发送ETH或ERC20代币交易时，可能会遇到各种失败情况。

---

## 常见错误及解决方案

### 1. insufficient funds for gas * price + value

**错误原因**：账户余额不足以支付 gas费用 + 转账金额

**解决方案**：
- 检查账户ETH余额
- 减少转账金额
- 降低gas price

### 2. nonce too low

**错误原因**：交易nonce值已被使用

**解决方案**：

```javascript
// 获取正确的nonce值
eth.getTransactionCount("0x账户地址", "pending")
```

### 3. replacement transaction underpriced

**错误原因**：替换交易的gas price低于原交易

**解决方案**：
- 提高gas price（至少比原交易高10%）
- 等待原交易完成或超时

### 4. transaction pool is full

**错误原因**：节点交易池已满

**解决方案**：
- 提高gas price以提升优先级
- 稍后重试
- 或者更换节点

### 5. known transaction

**错误原因**：相同的交易已存在于交易池中

**解决方案**：
- 等待原交易处理
- 或者使用相同nonce但更高gas price的新交易替换

---

## 调试命令

### 查看交易池

```javascript
txpool.status
txpool.content
```

### 查看账户信息

```javascript
eth.getBalance("0x账户地址")
eth.getTransactionCount("0x账户地址", "pending")
```

### 查看交易详情

```javascript
eth.getTransaction("0x交易哈希")
eth.getTransactionReceipt("0x交易哈希")
```

---

## 建议

1. **监控gas price**：使用合理的gas price，过低可能导致交易长时间不被打包
2. **管理nonce**：确保nonce值连续，中间不能有空缺
3. **日志记录**：记录每笔交易的hash，方便追踪和排查
