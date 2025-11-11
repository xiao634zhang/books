<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>图书管理系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Microsoft YaHei', sans-serif;
        }

        body {
            background-color: #f5f7fa;
            color: #333;
            padding: 20px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 30px;
            background: linear-gradient(135deg, #2c3e50, #4a6491);
            color: white;
            border-radius: 10px;
            margin-bottom: 25px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        .system-title {
            font-size: 28px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .user-info {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            font-size: 16px;
        }

        .username {
            font-weight: bold;
            margin-bottom: 5px;
            color: #ffd700;
        }

        .header-buttons {
            display: flex;
            gap: 10px;
            margin-top: 10px;
        }

        .header-btn {
            padding: 8px 15px;
            border: none;
            border-radius: 6px;
            background-color: #3498db;
            color: white;
            cursor: pointer;
            transition: all 0.3s;
        }

        .header-btn:hover {
            background-color: #2980b9;
            transform: translateY(-2px);
        }

        .search-section {
            background-color: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            margin-bottom: 25px;
        }

        .section-title {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            color: #2c3e50;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #3498db;
            position: relative;
        }

        .section-title:after {
            content: '';
            display: block;
            width: 60px;
            height: 3px;
            background: #e74c3c;
            position: absolute;
            bottom: -3px;
            left: 50%;
            transform: translateX(-50%);
        }

        .search-form {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .search-group {
            display: flex;
            align-items: center;
            gap: 15px;
            flex: 1;
            max-width: 800px;
        }

        .search-input {
            flex: 1;
            padding: 12px 15px;
            border: 2px solid #3498db;
            border-radius: 8px;
            font-size: 16px;
            outline: none;
            transition: all 0.3s;
        }

        .search-input:focus {
            border-color: #e74c3c;
            box-shadow: 0 0 8px rgba(231, 76, 60, 0.3);
        }

        .btn {
            padding: 10px 25px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-primary {
            background-color: #3498db;
            color: white;
        }

        .btn-primary:hover {
            background-color: #2980b9;
            transform: translateY(-2px);
        }

        .action-buttons {
            display: flex;
            gap: 15px;
        }

        .btn-success {
            background-color: #2ecc71;
            color: white;
        }

        .btn-success:hover {
            background-color: #27ae60;
            transform: translateY(-2px);
        }

        .btn-danger {
            background-color: #e74c3c;
            color: white;
        }

        .btn-danger:hover {
            background-color: #c0392b;
            transform: translateY(-2px);
        }

        .table-container {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
            margin-bottom: 25px;
            overflow-x: auto;
        }

        .book-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1000px;
        }

        .book-table th {
            background: linear-gradient(to bottom, #3498db, #2980b9);
            color: white;
            font-weight: bold;
            padding: 15px 10px;
            text-align: center;
            position: sticky;
            top: 0;
        }

        .book-table tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .book-table tr:hover {
            background-color: #e8f4fc;
        }

        .book-table td {
            padding: 12px 10px;
            text-align: center;
            border-bottom: 1px solid #e0e0e0;
        }

        .book-table tr:last-child td {
            border-bottom: none;
        }

        .price-cell {
            color: #e74c3c;
            font-weight: bold;
        }

        .book-link {
            color: #2980b9;
            text-decoration: none;
            transition: color 0.3s;
        }

        .book-link:hover {
            color: #e74c3c;
            text-decoration: underline;
        }

        .logout-section {
            text-align: center;
            margin-top: 20px;
        }

        .btn-logout {
            padding: 10px 30px;
            background-color: #95a5a6;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .btn-logout:hover {
            background-color: #7f8c8d;
        }

        /* 响应式调整 */
        @media (max-width: 768px) {
            .header {
                flex-direction: column;
                align-items: stretch;
                gap: 15px;
            }

            .user-info {
                align-items: center;
            }

            .search-form {
                flex-direction: column;
                gap: 15px;
            }

            .search-group {
                width: 100%;
            }

            .action-buttons {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <!-- 顶部导航栏 -->
    <div class="header">
        <div class="system-title">图书管理系统</div>
        <div class="user-info">
            <div class="username">管理员: ${sessionScope.username}</div>
            <div>登录时间: ${sessionScope.loginTime}</div>
            <div class="header-buttons">
                <button class="header-btn" onclick="location.reload()">刷新</button>
                <button class="header-btn" onclick="location.href='logoutServlet'">退出</button>
            </div>
        </div>
    </div>

    <!-- 搜索区域 -->
    <div class="search-section">
        <div class="section-title">图书查询</div>
        <form action="bookList" method="get" class="search-form">
            <div class="search-group">
                <input type="text" id="bookname" name="bookname" placeholder="输入书名关键字" class="search-input">
                <button type="submit" class="btn btn-primary">查询</button>
            </div>
            <div class="action-buttons">
                <button type="button" class="btn btn-success" onclick="location.href='addEditBook.jsp'">新增图书</button>
                <button type="button" class="btn btn-danger" onclick="deleteSelectedBooks()">批量删除</button>
            </div>
        </form>
    </div>

    <!-- 图书表格 -->
    <div class="table-container">
        <table class="book-table">
            <thead>
            <tr>
                <th width="50"><input type="checkbox" id="selectAll"></th>
                <th>图书ID</th>
                <th>书名</th>
                <th>作者</th>
                <th>出版社</th>
                <th>出版日期</th>
                <th>价格</th>
                <th>库存</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${books}" var="book">
                <tr>
                    <td><input type="checkbox" name="bookIds" value="${book.bid}"></td>
                    <td>${book.bid}</td>
                    <td>
                        <a class="book-link" href="bookDetail?bid=${book.bid}">${book.bookname}</a>
                    </td>
                    <td>${book.author}</td>
                    <td>${book.press}</td>
                    <td>${book.pubdate}</td>
                    <td class="price-cell">¥${book.price}</td>
                    <td>${book.amount}</td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- 底部退出 -->
    <div class="logout-section">
        <button class="btn-logout" onclick="location.href='logoutServlet'">退出系统</button>
    </div>
</div>

<script>
    // 全选/全不选
    document.getElementById('selectAll').addEventListener('change', function() {
        const checkboxes = document.querySelectorAll('input[name="bookIds"]');
        checkboxes.forEach(checkbox => {
            checkbox.checked = this.checked;
        });
    });

    // 批量删除
    function deleteSelectedBooks() {
        const checkboxes = document.querySelectorAll('input[name="bookIds"]:checked');
        if (checkboxes.length === 0) {
            alert('请选择要删除的图书');
            return;
        }

        if (confirm('确定要删除选中的图书吗？')) {
            const form = document.createElement('form');
            form.method = 'post';
            form.action = 'manageBook';

            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'delete';
            form.appendChild(actionInput);

            checkboxes.forEach(checkbox => {
                const input = document.createElement('input');
                input.type = 'hidden';
                input.name = 'bookIds';
                input.value = checkbox.value;
                form.appendChild(input);
            });

            document.body.appendChild(form);
            form.submit();
        }
    }
</script>
</body>
</html>