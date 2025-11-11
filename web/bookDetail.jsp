<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>学生详细信息</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f8f9fa;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #dee2e6;
        }
        .header-info {
            font-size: 14px;
            color: #6c757d;
        }
        .student-info {
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 0.125rem 0.25rem rgba(0,0,0,.075);
            overflow: hidden;
        }
        h2 {
            text-align: center;
            padding: 15px 0;
            margin: 0;
            background-color: #f1f1f1;
            font-size: 1.5rem;
        }
        .info-table {
            width: 100%;
            border-collapse: collapse;
        }
        .info-table th, .info-table td {
            padding: 12px 15px;
            border-bottom: 1px solid #dee2e6;
        }
        .info-table th {
            background-color: #f8f9fa;
            text-align: right;
            width: 30%;
            color: #495057;
            font-weight: normal;
        }
        .info-table td {
            text-align: left;
            font-weight: 500;
        }
        .actions {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 30px;
            padding: 10px;
        }
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1rem;
            transition: all 0.2s;
        }
        .btn-edit {
            background-color: #007bff;
            color: white;
        }
        .btn-back {
            background-color: #6c757d;
            color: white;
        }
        .btn:hover {
            opacity: 0.85;
            transform: translateY(-2px);
        }
        .login-time {
            font-weight: normal;
            color: #666;
            font-size: 14px;
            margin-left: 10px;
        }
    </style>
</head>
<body>
<div class="header">
    <div class="user-info">
        管理员: ${sessionScope.username}
        <span class="login-time">登录时间: ${sessionScope.loginTime}</span>
    </div>
    <button class="back-btn" onclick="location.href='studentList'">返回列表</button>
</div>

<div class="book-info">
    <h2>图书信息</h2>
    <table class="info-table">
        <tr><th>书名:</th><td>${book.bookname}</td></tr>
        <tr><th>图书ID:</th><td>${book.bid}</td></tr>
        <tr><th>作者:</th><td>${book.author}</td></tr>
        <tr><th>出版社:</th><td>${book.press}</td></tr>
        <tr><th>出版日期:</th><td>${book.pubdate}</td></tr>
        <tr><th>价格:</th><td>¥${book.price}</td></tr>
        <tr><th>库存:</th><td>${book.amount}</td></tr>
    </table>
</div>

<div class="action-buttons">
    <a href="addEditBook.jsp?bid=${book.bid}" class="btn edit-btn">编辑</a>
    <button class="btn back-btn" onclick="history.back()">返回</button>
</div>
</body>
</html>