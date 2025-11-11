package com.book.util;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DBUtil {
    private static Properties prop = new Properties();

    static {
        loadConfig();
    }

    private static void loadConfig() {
        try {
            // 兼容两种环境：IDE运行和Tomcat部署
            InputStream is = DBUtil.class.getClassLoader().getResourceAsStream("com/book/util/dbconfig.properties");

            if (is == null) {
                // Tomcat环境下的加载方式
                is = Thread.currentThread().getContextClassLoader()
                        .getResourceAsStream("com/book/util/dbconfig.properties");
            }

            if (is == null) {
                throw new RuntimeException("找不到数据库配置文件");
            }

            prop.load(is);
            Class.forName(prop.getProperty("jdbc.driver"));

            System.out.println("[DBUtil] 配置文件加载成功");
            System.out.println("Driver: " + prop.getProperty("jdbc.driver"));
            System.out.println("URL: " + prop.getProperty("jdbc.url"));
            System.out.println("Username: " + prop.getProperty("jdbc.username"));

        } catch (Exception e) {
            throw new RuntimeException("数据库配置加载失败", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
                prop.getProperty("jdbc.url"),
                prop.getProperty("jdbc.username"),
                prop.getProperty("jdbc.password")
        );
    }
}