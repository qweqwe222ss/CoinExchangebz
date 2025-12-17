# Nginx新增TCP转发支持

默认安装的Nginx只支持HTTP/HTTPS转发，如果需要TCP转发（如数据库、Redis等），需要安装stream模块。

---

## 检查是否已安装stream模块

```bash
nginx -V 2>&1 | grep -o with-stream
```

如果输出 `with-stream`，则表示已安装。

---

## 安装stream模块

### 方法一：重新编译Nginx

```bash
# 进入nginx源码目录
cd /usr/local/src/nginx-1.x.x

# 重新配置，添加stream模块
./configure --prefix=/usr/local/nginx --with-stream

# 编译（不要make install）
make

# 备份原来的nginx
cp /usr/local/nginx/sbin/nginx /usr/local/nginx/sbin/nginx.bak

# 停止nginx服务
systemctl stop nginx

# 替换nginx二进制文件
cp objs/nginx /usr/local/nginx/sbin/nginx

# 启动nginx
systemctl start nginx
```

### 方法二：使用yum安装（推荐）

如果是yum安装的nginx：

```bash
yum install nginx-mod-stream
```

---

## 配置TCP转发

在 `nginx.conf` 中添加stream配置块（与http块同级）：

```nginx
stream {
    upstream mysql_backend {
        server 172.19.0.5:3306;
    }
    
    server {
        listen 3306;
        proxy_pass mysql_backend;
    }
    
    upstream redis_backend {
        server 172.19.0.5:6379;
    }
    
    server {
        listen 6379;
        proxy_pass redis_backend;
    }
}
```

---

## 重新加载配置

```bash
nginx -t
nginx -s reload
```

---

## 常见用途

| 用途 | 说明 |
|------|------|
| MySQL转发 | 将外部请求转发到内网MySQL |
| Redis转发 | 将外部请求转发到内网Redis |
| MongoDB转发 | 将外部请求转发到内网MongoDB |
| 其他TCP服务 | 任何基于TCP协议的服务 |

> ⚠️ **安全提示**：TCP转发可能会带来安全风险，建议仅在内网环境使用，或者配合防火墙策略使用。
