<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="model.Shain" %>
<%
    Shain s = (Shain) request.getAttribute("shain");
%>
<html>
<head>
    <title>社員編集</title>
    <style>
        body {
            font-family: sans-serif;
            background-color: #f9f9f9;
            padding: 20px;
        }
        h2 {
            text-align: center;
        }
        form {
            background: #fff;
            max-width: 400px;
            margin: 20px auto;
            padding: 15px;
            border: 1px solid #ddd;
        }
        label {
            display: block;
            margin-top: 10px;
        }
        input[type="text"], textarea {
            width: 100%;
            padding: 6px;
            border: 1px solid #ccc;
        }
        input[type="radio"] {
            margin-left: 5px;
        }
        input[type="submit"] {
            margin-top: 15px;
            padding: 8px 15px;
            border: 1px solid #007bff;
            background: #007bff;
            color: #fff;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background: #0056b3;
        }
        p {
            text-align: center;
            margin-top: 15px;
        }
        a {
            color: #007bff;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
    <script>
        function validateForm() {
            const name = document.forms["shainForm"]["shimei"].value;
            const gender = document.forms["shainForm"]["seibetsu"].value;
            if (name === "" || gender === "") {
                alert("氏名と性別は必須です。");
                return false;
            }
            return true;
        }
    </script>
</head>
<body>
<h2>社員編集</h2>
<form name="shainForm" action="maintenance" method="post" onsubmit="return validateForm()">
    <input type="hidden" name="action" value="update">
    <input type="hidden" name="id" value="<%= s.getId() %>">

    <label>氏名:</label>
    <input type="text" name="shimei" value="<%= s.getName() %>">

    <label>性別:</label>
    <input type="radio" name="seibetsu" value="1" <%= s.getGender().equals("1") ? "checked" : "" %>>男性
    <input type="radio" name="seibetsu" value="2" <%= s.getGender().equals("2") ? "checked" : "" %>>女性
    <input type="radio" name="seibetsu" value="3" <%= s.getGender().equals("3") ? "checked" : "" %>>その他

    <label>備考:</label>
    <textarea id="bikou" name="bikou" rows="4"><%= s.getNote() %></textarea>

    <input type="submit" value="更新">
</form>

<p><a href="maintenance">一覧に戻る</a></p>
</body>
</html>
