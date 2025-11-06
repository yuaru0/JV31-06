<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="model.Shain" %>
<%
    Shain s = (Shain) request.getAttribute("shain");
%>
<html>
<head>
    <title>削除確認</title>
    <style>
        body {
            font-family: sans-serif;
            background-color: #f9f9f9;
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #c00;
        }
        p {
            text-align: center;
        }
        ul {
            max-width: 400px;
            margin: 20px auto;
            padding: 15px;
            background: #fff;
            border: 1px solid #ddd;
            list-style: none;
        }
        li {
            margin: 8px 0;
        }
        form {
            text-align: center;
            margin-top: 20px;
        }
        input[type="submit"] {
            padding: 8px 15px;
            border: 1px solid #c00;
            background: #c00;
            color: #fff;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background: #900;
        }
        .cancel {
            text-align: center;
            margin-top: 15px;
        }
        .cancel a {
            color: #007bff;
            text-decoration: none;
        }
        .cancel a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<h2>削除確認</h2>
<p>以下のデータを削除してよろしいですか？</p>
<p>削除したデータは元には戻せません。本当に削除しますか？</p>
<ul>
    <li>氏名: <%= s.getName() %></li>
    <li>性別: <%= s.getGenderLabel() %></li>
    <li>備考:
        <%= (s.getNote() == null || s.getNote().trim().isEmpty())
                ? "(登録されていません)"
                : s.getNote() %>
    </li>
</ul>
<form action="maintenance" method="post">
    <input type="hidden" name="action" value="delete">
    <input type="hidden" name="id" value="<%= s.getId() %>">
    <input type="submit" value="削除">
</form>
<div class="cancel">
    <a href="maintenance">キャンセル</a>
</div>
</body>
</html>
