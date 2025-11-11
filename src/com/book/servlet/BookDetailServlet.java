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

@WebServlet("/bookDetail")
public class BookDetailServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 检查登录状态
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String bidParam = request.getParameter("bid");
        if (bidParam == null || bidParam.isEmpty()) {
            response.sendRedirect("bookList");
            return;
        }

        try {
            int bid = Integer.parseInt(bidParam);
            IBookDao bookDao = new BookDaoImpl();
            Book book = bookDao.getBookById(bid);

            if (book != null) {
                request.setAttribute("book", book);
                request.getRequestDispatcher("bookDetail.jsp").forward(request, response);
            } else {
                response.sendRedirect("bookList");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("bookList");
        }
    }
}