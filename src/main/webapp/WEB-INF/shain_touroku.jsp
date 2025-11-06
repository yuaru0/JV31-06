<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>社員新規登録</title>
<style>
    body {
        font-family: sans-serif;
        background-color: #f9f9f9;
        padding: 20px;
    }
    h3 {
        text-align: center;
    }
    form {
        max-width: 400px;
        margin: 0 auto;
        background: #fff;
        padding: 15px;
        border: 1px solid #ddd;
    }
    label {
        display: block;
        margin-top: 10px;
    }
    input[type="text"], textarea {
        width: 95%;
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
        margin-top: 10px;
    }
</style>
</head>
<body>

<h3>社員新規登録</h3>

<form action="maintenance" method="post">
    <input type="hidden" name="action" value="add">

    <label>氏名:</label>
    <input type="text" name="shimei" required>

    <label>性別:</label>
    <input type="radio" name="seibetsu" value="1" required>男性
    <input type="radio" name="seibetsu" value="2">女性
    <input type="radio" name="seibetsu" value="3">その他

    <label>備考:</label>
    <textarea id="bikou" name="bikou" rows="4"></textarea>

    <input type="submit" value="登録">
</form>

<p><a href="maintenance">一覧に戻る</a></p>

</body>
</html>
