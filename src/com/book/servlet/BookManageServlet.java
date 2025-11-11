package com.book.servlet;

import com.book.dao.IBookDao;
import com.book.dao.impl.BookDaoImpl;
import com.book.model.Book;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.ArrayList;

@WebServlet("/manageBook")
public class BookManageServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        IBookDao bookDao = new BookDaoImpl();
        String action = request.getParameter("action");

        // 处理删除操作
        if ("delete".equals(action)) {
            String[] bids = request.getParameterValues("bookIds");
            if (bids != null && bids.length > 0) {
                List<Integer> bidList = new ArrayList<>();
                for (String bid : bids) {
                    bidList.add(Integer.parseInt(bid));
                }
                bookDao.deleteBooks(bidList);
            }
            response.sendRedirect("bookList");
            return;
        }

        // 处理添加/更新图书操作
        Book book = new Book();
        book.setBookname(request.getParameter("bookname"));
        book.setAuthor(request.getParameter("author"));
        book.setPress(request.getParameter("press"));
        book.setPubdate(LocalDate.parse(request.getParameter("pubdate")));
        book.setPrice(Double.parseDouble(request.getParameter("price")));
        book.setAmount(Integer.parseInt(request.getParameter("amount")));

        if ("update".equals(action)) {
            book.setBid(Integer.parseInt(request.getParameter("bid")));
            bookDao.updateBook(book);
        } else {
            bookDao.addBook(book);
        }

        response.sendRedirect("bookList");

    }
}