package com.book.servlet;

import com.book.dao.IBookDao;
import com.book.dao.impl.BookDaoImpl;
import com.book.model.Book;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/bookList")
public class BookListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 检查登录状态
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        IBookDao bookDao = new BookDaoImpl();
        List<Book> books;

        // 处理搜索条件
        String bookname = request.getParameter("bookname");

        if (bookname != null && !bookname.isEmpty()) {
            books = bookDao.findBooksByName(bookname);
        } else {
            books = bookDao.getAllBooks();
        }

        request.setAttribute("books", books);
        request.getRequestDispatcher("bookList.jsp").forward(request, response);
    }
}