package com.example.showlistcustomers;

import java.io.*;

import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("")
public class CustomerServlet extends HttpServlet {
 @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{

     List<Customer> list = new ArrayList<>();
     list.add(new Customer("Mai Văn Hoàn", "1983-08-20", "Hà Nội", "images/hoan.jpg"));
     list.add(new Customer("Nguyễn Văn Nam", "1983-08-21", "Bắc Giang", "images/nam.jpg"));
     list.add(new Customer("Nguyễn Thái Hòa", "1983-08-22", "Nam Định", "images/hoa.jpg"));
     list.add(new Customer("Trần Đăng Khoa", "1983-08-17", "Hà Tây", "images/khoa.jpg"));
     list.add(new Customer("Nguyễn Đình Thi", "1983-08-19", "Hà Nội", "images/thi.jpg"));
     request.setAttribute("customerList", list);
     request.getRequestDispatcher("index.jsp").forward(request, response);
 }
}