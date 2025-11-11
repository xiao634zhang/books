package com.book.dao;

import com.book.model.Book;
import java.util.List;

public interface IBookDao {
    // 登录验证（保持不变）
    boolean checkLogin(String username, String password);

    // 图书操作
    List<Book> getAllBooks();
    Book getBookById(int bid);
    boolean addBook(Book book);
    boolean updateBook(Book book);
    boolean deleteBooks(List<Integer> bids);

    // 按书名查询
    List<Book> findBooksByName(String bookname);
}