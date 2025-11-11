<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.book.dao.IBookDao, com.book.dao.impl.BookDaoImpl, com.book.model.Book" %>
<%
    String bidParam = request.getParameter("bid");
    Book book = null;

    if (bidParam != null && !bidParam.isEmpty()) {
        IBookDao bookDao = new BookDaoImpl();
        book = bookDao.getBookById(Integer.parseInt(bidParam));
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title><%= (book != null) ? "编辑图书" : "添加图书" %></title>
    <style>
        /* 添加居中样式 */
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
            box-sizing: border-box;
        }

        .main-container {
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            padding: 30px;
            width: 100%;
            max-width: 600px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            margin-bottom: 5px;
        }

        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 3px;
        }

        button {
            padding: 8px 15px;
            margin-right: 10px;
        }

        .login-time {
            font-weight: normal;
            color: #666;
            font-size: 14px;
            margin-left: 10px;
        }

        .header {
            text-align: right;
            margin-bottom: 20px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<body>
<div class="main-container">
    <div class="header">
        <!-- 用户信息保持不变 -->
    </div>

    <h2><%= (book != null) ? "编辑图书" : "添加图书" %></h2>

    <form action="manageBook" method="post">
        <input type="hidden" name="action" value="<%= (book != null) ? "update" : "add" %>">
        <% if (book != null) { %>
        <input type="hidden" name="bid" value="<%= book.getBid() %>">
        <% } %>

        <div class="form-group">
            <label for="bookname">书名:</label>
            <input type="text" id="bookname" name="bookname"
                   value="<%= (book != null) ? book.getBookname() : "" %>" required>
        </div>

        <div class="form-group">
            <label for="author">作者:</label>
            <input type="text" id="author" name="author"
                   value="<%= (book != null) ? book.getAuthor() : "" %>" required>
        </div>

        <div class="form-group">
            <label for="press">出版社:</label>
            <input type="text" id="press" name="press"
                   value="<%= (book != null) ? book.getPress() : "" %>" required>
        </div>

        <div class="form-group">
            <label for="pubdate">出版日期(格式: YYYY-MM-DD):</label>
            <input type="text" id="pubdate" name="pubdate"
                   value="<%= (book != null) ? book.getPubdate() : "" %>" required>
        </div>

        <div class="form-group">
            <label for="price">价格:</label>
            <input type="number" id="price" name="price" step="0.01" min="0"
                   value="<%= (book != null) ? book.getPrice() : "" %>" required>
        </div>

        <div class="form-group">
            <label for="amount">库存:</label>
            <input type="number" id="amount" name="amount" min="0"
                   value="<%= (book != null) ? book.getAmount() : "" %>" required>
        </div>

        <div style="text-align: center; margin-top: 20px;">
            <button type="submit" class="btn submit-btn">
                <%= (book != null) ? "更新图书" : "添加图书" %>
            </button>
            <button type="button" class="btn back-btn" onclick="history.back()">取消</button>
        </div>
    </form>
</div>
</body>
</html>