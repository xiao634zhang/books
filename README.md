# 📚 基于 Java Web 的图书管理系统

一个使用 **Servlet + JSP + MySQL** 实现的图书管理系统，采用经典 **MVC 架构**，支持管理员登录、图书信息管理、批量删除等功能。

---

## 🏗️ 项目简介

- **后端技术**：Java Servlet、JSP、JDBC  
- **前端技术**：HTML、CSS、JavaScript、JSTL  
- **数据库**：MySQL  
- **架构模式**：MVC（三层架构）  

---

## ⚙️ 主要功能

- 管理员登录认证  
- 图书信息增删改查（CRUD）  
- 模糊搜索与批量删除  
- 数据库连接工具类 `DBUtil.java`  
- 响应式网页界面  

---

## 🗄️ 数据库设计

```sql
CREATE TABLE users (
  username VARCHAR(50) PRIMARY KEY,
  password VARCHAR(50) NOT NULL
);

CREATE TABLE book (
  bid INT AUTO_INCREMENT PRIMARY KEY,
  bookname VARCHAR(100) NOT NULL,
  author VARCHAR(50) NOT NULL,
  press VARCHAR(100) NOT NULL,
  pubdate DATE NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  amount INT NOT NULL
);
---

##🚀 启动方法

1.在 MySQL 中创建数据库 bookdb 并导入表结构

2.修改 dbconfig.properties 中的数据库连接配置：
```
jdbc.driver=com.mysql.cj.jdbc.Driver
jdbc.url=jdbc:mysql://localhost:3306/bookdb
jdbc.username=root
jdbc.password=123456


3.将项目导入到 IDEA 或 Eclipse

4.部署到 Tomcat，访问：

http://localhost:8080/BookManager/login.jsp

##📁 项目结构
BookManager/
├── src/
│   ├── com/book/dao/
│   ├── com/book/dao/impl/
│   ├── com/book/model/
│   ├── com/book/servlet/
│   └── com/book/util/
├── web/
│   ├── login.jsp
│   ├── bookList.jsp
│   └── WEB-INF/web.xml
└── dbconfig.properties

##👨‍💻 作者

张远宁 · 信息与计算科学专业

Java Web 实训项目，仅供学习交流使用。
