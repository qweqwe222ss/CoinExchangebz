# Java项目配置修改

如果你通读了我项目主页的文档，通过架构图就应该知道，每个Java的微服务有什么作用，以下仅仅是关于配置修改的建议，你可以自己灵活处理。

## 配置文件

`application.properties`

该文件位于每个java模块的 `resource` 目录下（对于懂SpringBoot开发的人来说，这句话就是废话，但是为了防止仍然有人不知道，就这么写了…）

---

## 修改内容

### 1. Eureka配置

```properties
eureka.client.serviceUrl.defaultZone=http://172.19.0.8:7000/eureka/
```

> 这个配置的IP地址改成 `Cloud.jar` 文件运行的服务器所在IP地址即可

### 2. 数据库配置

```properties
spring.datasource.url=jdbc:mysql://172.19.0.5:3306/bizzan?characterEncoding=utf-8&serverTimezone=GMT%2B8&useSSL=false
spring.datasource.driver-class-name=com.mysql.jdbc.Driver
spring.datasource.username=bizzan
spring.datasource.password=123456789
```

> 非常显然，数据库的配置，无需多说。

### 3. Kafka配置

```properties
spring.kafka.bootstrap-servers=172.19.0.6:9092
```

> Kafka的IP配置，改个IP地址的事

### 4. MongoDB配置

```properties
spring.data.mongodb.uri=mongodb://bizzan:123456@172.19.0.6:27017/bitrade
spring.data.mongodb.database=bitrade
```

### 5. 短信配置

```properties
sms.driver=diyi
sms.gateway=
sms.username=111111
sms.password=xxxxxxxxxxxxxxxxxx
sms.sign=BBEX
sms.internationalGateway=
sms.internationalUsername=
sms.internationalPassword=
```

> 为了满足不同客户的需求，已经开发了不少支持各种短信平台的Provider，你可以在 `core` 项目下的 `provider/support` 下找到各种支持的实现。

### 6. 其他配置

- 阿里云OSS的 AccessKey & AccessSecret 配置
- Redis配置
- 等等...

---

## 常见问题

| 问题 | 解决方案 |
|------|----------|
| 遇到缺少Q开头的实体类 | 先编译带有"core"的模块会自动生成，因为用了QueryDsl |
| 出现一堆莫名其妙的错误 | 请等待Maven依赖包下载完成再编译 |
| 其他IDE不对 | 如果你不是用IDEA，也可以用eclipse等其他开发工具，甚至记事本，但是不要跑过来问我这这那那怎么不对 |
| 依赖包问题 | 如果不是代码的问题，比如一些很明显的是依赖包的问题，请检查本地开发环境 |
