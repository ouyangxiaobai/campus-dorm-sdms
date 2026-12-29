# 校园宿舍与学生住宿管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/52728) · [GitHub](https://github.com/ouyangxiaobai/campus-dorm-sdms) · [Gitee](https://gitee.com/asdfasdasdfe/campus-dorm-sdms)

系统用院系、专业、班级组织学生档案，住宿模块维护宿舍信息。先从 StudentController 和 DormitoryController 阅读业务，再查看 BulletinController 的公告管理。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 宿舍系统登录

![宿舍系统登录](docs/1.png)

### 组织结构

![组织结构](docs/2.png)

### 资料录入

![资料录入](docs/3.png)

### 维护表单

![维护表单](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 9 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE sdms CHARACTER SET utf8mb4;
USE sdms;
SOURCE schema.sql;
~~~

## 部署应用

将 src 设为 Java 源码和资源目录，web 设为站点根目录。编辑 [DBConfig.properties](src/DBConfig.properties)，将 [web.xml](web/WEB-INF/web.xml) 用作部署描述符。 原有的固定初始口令已改用随机值，请在本地为测试账号配置独立口令后再验证登录。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/SDMS`，访问 `http://localhost:8080/SDMS/`。
请勿将本机数据库口令提交到仓库。

## 功能检查

依次建立院系、专业和班级，添加虚构学生和测试宿舍。录入住宿信息后按班级查询，核对宿舍与学生的关联。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
commons-beanutils-1.8.3.jar
commons-fileupload-1.2.2.jar
commons-io-2.2.jar
commons-logging-1.1.1.jar
druid-1.1.10.jar
fastjson-1.2.73.jar
jsp-api.jar
jstl-1.2.jar
junit-4.7.jar
mysql-connector-java-8.0.15.jar
servlet-api.jar
standard-1.1.2.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
