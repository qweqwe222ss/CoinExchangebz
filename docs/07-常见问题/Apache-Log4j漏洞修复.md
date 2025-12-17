# Apache Log4j漏洞修复

## 漏洞概述

Apache Log4j2 远程代码执行漏洞（CVE-2021-44228），又名 Log4Shell，是一个严重的安全漏洞。

攻击者可以通过构造特殊的日志消息，触发JNDI注入，从而执行任意代码。

---

## 受影响版本

- Apache Log4j 2.0-beta9 到 2.14.1

---

## 修复方案

### 方案一：升级Log4j版本（推荐）

升级到 Log4j 2.17.0 或更高版本。

#### Maven项目修改 `pom.xml`

```xml
<properties>
    <log4j2.version>2.17.1</log4j2.version>
</properties>

<dependency>
    <groupId>org.apache.logging.log4j</groupId>
    <artifactId>log4j-core</artifactId>
    <version>${log4j2.version}</version>
</dependency>
<dependency>
    <groupId>org.apache.logging.log4j</groupId>
    <artifactId>log4j-api</artifactId>
    <version>${log4j2.version}</version>
</dependency>
```

### 方案二：临时缓解措施

如果无法立即升级，可以采用以下临时措施：

#### 1. 设置JVM参数

```bash
-Dlog4j2.formatMsgNoLookups=true
```

#### 2. 删除JndiLookup类

```bash
zip -q -d log4j-core-*.jar org/apache/logging/log4j/core/lookup/JndiLookup.class
```

#### 3. 设置环境变量

```bash
export LOG4J_FORMAT_MSG_NO_LOOKUPS=true
```

---

## 检查方法

### 检查是否存在漏洞版本

```bash
# 查找log4j-core jar文件
find / -name "log4j-core*.jar" 2>/dev/null

# 检查版本
unzip -p log4j-core-2.x.x.jar META-INF/MANIFEST.MF | grep "Implementation-Version"
```

### 在线检测工具

可以使用在线工具检测是否存在漏洞，如：
- https://log4j2-detector.chaitin.cn/

---

## 修复后验证

1. 重新编译打包项目
2. 重启所有Java服务
3. 使用检测工具验证漏洞是否已修复

---

## 相关链接

- [Apache Log4j 安全公告](https://logging.apache.org/log4j/2.x/security.html)
- [CVE-2021-44228](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2021-44228)
