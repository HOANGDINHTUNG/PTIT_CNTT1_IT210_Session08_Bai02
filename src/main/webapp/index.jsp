<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>JSP - Hello World</title>
</head>
<body>
<form th:action="@{/employees/add}" th:object="${employee}" method="post">

    <div>
        <label for="age">Tuổi</label>

        <input type="number"
               id="age"
               th:field="*{age}"
               placeholder="Nhập tuổi nhân viên">

        <p th:if="${#fields.hasErrors('age')}"
           th:errors="*{age}"
           style="color: red;">
            Lỗi tuổi
        </p>
    </div>

    <button type="submit">Thêm nhân viên</button>

</form>
</body>
</html>