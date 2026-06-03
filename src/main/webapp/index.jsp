  <%@ page contentType="text/html;charset=UTF-8" language="java" %>
  <%-- Bước 4 theo hướng dẫn: Khai báo thư viện JSTL Core --%>
  <%@ taglib prefix="c" uri="jakarta.tags.core" %>
  <!DOCTYPE html>
  <html>
  <head>
    <meta charset="UTF-8">
    <title>Danh sách khách hàng</title>
    <style>
      body { font-family: Arial, sans-serif; display: flex; flex-direction: column; align-items: center; }
      h2 { color: #333; margin-top: 20px; }
      table { width: 80%; border-collapse: collapse; margin-top: 20px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
      th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
      th { background-color: #f8f9fa; font-weight: bold; }
      tr:nth-child(even) { background-color: #fdfdfd; }
      img { width: 80px; height: auto; border-radius: 4px; }
    </style>
  </head>
  <body>

  <h2>Danh sách khách hàng</h2>

  <table>
    <thead>
    <tr>
      <th>Tên</th>
      <th>Ngày sinh</th>
      <th>Địa chỉ</th>
      <th>Ảnh</th>
    </tr>
    </thead>
    <tbody>
    <%-- Bước 6 theo hướng dẫn: Dùng vòng lặp JSTL để duyệt danh sách --%>
    <%-- 'items' gọi đúng key "customerList" từ Servlet. 'var' là biến đại diện cho từng khách hàng --%>
    <c:forEach var="cus" items="${customerList}">
      <tr>
          <%-- Các thuộc tính name, birthDate... sẽ tự kích hoạt hàm getName(), getBirthDate() trong Model --%>
        <td>${cus.name}</td>
        <td>${cus.birthDate}</td>
        <td>${cus.address}</td>
        <td>
          <img src="${cus.image}" alt="Ảnh của ${cus.name}">
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>

  </body>
  </html>