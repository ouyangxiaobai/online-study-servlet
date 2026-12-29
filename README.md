# 在线学习网

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/47572) · [GitHub](https://github.com/ouyangxiaobai/online-study-servlet) · [Gitee](https://gitee.com/asdfasdasdfe/online-study-servlet)

项目采用升级版源码。学生从学习门户访问课程资料、视频和练习，管理端维护班级、课程及题库。课程、视频和简答题分别由 kecheng_servlet、shipin_servlet 和 jiandati_servlet 处理。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 学习门户

![学习门户](docs/1.png)

### 在线答题

![在线答题](docs/2.png)

### 后台分类列表

![后台分类列表](docs/3.png)

### 题目与答案编辑

![题目与答案编辑](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 15 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE db_wljx CHARACTER SET utf8mb4;
USE db_wljx;
SOURCE schema.sql;
~~~

## 部署应用

使用 JDK 8，将 src 设为源码及资源目录，WebContent 设为 Web 根目录。按依赖清单补齐类库后部署到 Tomcat 8.5。 在 [DB.java](src/com/dao/DB.java) 核对 JDBC 连接地址，在 Tomcat 进程环境中设置 DB_USERNAME、DB_PASSWORD。前台入口为 qiantai/index.jsp，后台登录入口为 login.jsp。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/studyonline`，访问 `http://localhost:8080/studyonline/`。
请勿将本机数据库口令提交到仓库。

## 功能检查

添加一个班级和一门课程，录入一道简答题。使用测试学生账号打开课程，提交回答，再从管理端确认答题记录。视频文件需自行准备。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
FCKeditor-2.3.jar
commons-fileupload-1.2.1.jar
commons-io-1.3.2.jar
dwr.jar
fckeditor-java-core-2.4.1.jar
javaee.jar
jspsmartupload.jar
jstl-1.2.jar
jtds-1.2.jar
msbase.jar
mssqlserver.jar
msutil.jar
mysql-connector-java-8.0.15.jar
slf4j-api-1.5.2.jar
slf4j-simple-1.5.2.jar
sqljdbc.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
