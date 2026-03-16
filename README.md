# 个人财务管理系统 (Finance Management System)

一个基于 Java Web 的轻量级个人财务管理系统，旨在帮助用户高效地记录支出、分析消费趋势并管理月度预算。

## 🚀 功能特性

- **仪表盘 (Dashboard)**: 实时展示本月总支出、最近一笔交易及月度预算进度。
- **收支明细**: 支持记录的增删改查，提供分类过滤和关键词搜索功能。
- **月度统计**: 自动汇总历史月度支出，并通过 Chart.js 生成直观的消费趋势图。
- **预算管理**: 支持设置月度预算，实时计算剩余额度并以进度条形式预警。
- **安全管理**: 采用 MD5 加密存储用户密码，支持个人资料（邮箱、密码）修改。
- **数据导出**: 支持将收支明细一键导出为 CSV 文件，方便离线分析。

## 🛠️ 技术栈

- **后端**: Java 8, Servlet 3.1, Maven
- **前端**: JSP, JSTL, HTML5, CSS3, JavaScript (Chart.js, Font Awesome)
- **数据库**: MySQL 8.0+
- **服务器**: Tomcat 8.5 / 9.0

## 📂 项目结构

```text
├── sql/                # 数据库初始化脚本
├── src/main/java/      # 后端 Java 源码 (DAO, Model, Servlet, Filter, Utils)
├── src/main/webapp/    # 前端页面 (JSP, CSS, 静态资源)
├── src/test/java/      # 单元测试代码
└── pom.xml             # Maven 项目配置文件
```

## 💻 本地部署指南 (Windows)

### 1. 环境准备
- 安装 **JDK 8**。
- 安装 **MySQL 8.0**。
- 安装 **Maven**。

### 2. 数据库初始化
- 登录 MySQL，创建一个名为 `finance_db` 的数据库：
  ```sql
  CREATE DATABASE finance_db CHARACTER SET utf8mb4;
  USE finance_db;
  SOURCE ./sql/init.sql;
  ```
- 修改 `src/main/java/com/finance/util/DBUtils.java` 中的数据库连接信息（URL、用户名、密码）。

### 3. 运行项目
- 在项目根目录下运行：
  ```bash
  mvn clean tomcat7:run
  ```
- 访问地址：`http://localhost:8081/`

---

## 🐧 服务器部署指南 (Linux)

### 1. 编译打包
- 在本地或服务器上执行 Maven 打包命令：
  ```bash
  mvn clean package
  ```
- 在 `target/` 目录下会生成 `caiwu.war` 文件。

### 2. 环境配置
- 确保 Linux 服务器已安装 **JDK 8**, **MySQL 8.0** 和 **Tomcat 8.5/9.0**。
- 参考上述步骤初始化 MySQL 数据库。

### 3. 部署到 Tomcat
- 将 `caiwu.war` 上传至服务器。
- 将文件移动到 Tomcat 的 `webapps` 目录：
  ```bash
  cp caiwu.war /path/to/tomcat/webapps/
  ```
- 启动 Tomcat：`./bin/startup.sh`。
- 访问地址：`http://服务器IP:8080/caiwu/`

## 📝 许可证

该项目采用 MIT 许可证，详情请参阅 LICENSE 文件。
