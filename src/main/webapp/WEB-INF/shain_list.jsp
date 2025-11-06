<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, model.Shain" %>
<%
    List<Shain> list = (List<Shain>) request.getAttribute("shainList");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>社員一覧</title>
<style>
    body {
           font-family: sans-serif; 
    	   background-color: #f9f9f9; 
    	   padding: 20px;
    }
    h2 { 
    	  text-align: center; 
    }
    .link-area { 
    			 text-align: center; 
    			 margin-top: 15px; 
    }
    a { 
    	color: #007bff; 
    	text-decoration: none; 
    	margin: 0 5px; 
    }
    a:hover { 
    		   text-decoration: underline; 
    }
    table { 
    		width: 80%; 
    		margin: 0 auto; 
    		border-collapse: collapse; 
    		background: #fff; 
    }
    th, td { 
    		 border: 1px solid #ddd; 
    		 padding: 8px 12px; 
    		 text-align: center; 
    }
    th { 
    	  background-color: #f1f1f1; 
    }
    tr:nth-child(even) { 
    					  background-color: #fafafa; 
    }
    .no-data { 
    		   text-align: center; 
               margin-top: 20px; 
    }
</style>
</head>
<body>

<h2>社員一覧</h2>

<!-- 検索フォーム -->
<form action="maintenance" method="get" style="text-align:center; margin-bottom:20px;">
    <input type="hidden" name="action" value="list">
    ID: <input type="text" name="userId" value="<%= request.getParameter("userId") != null ? request.getParameter("userId") : "" %>">
    氏名: <input type="text" name="name" value="<%= request.getParameter("name") != null ? request.getParameter("name") : "" %>">
    性別:
    <select name="gender">
        <option value="">--指定なし--</option>
        <option value="1" <%= "1".equals(request.getParameter("gender")) ? "selected" : "" %>>男性</option>
        <option value="2" <%= "2".equals(request.getParameter("gender")) ? "selected" : "" %>>女性</option>
        <option value="3" <%= "3".equals(request.getParameter("gender")) ? "selected" : "" %>>その他</option>
    </select>
    ソート:
    <select name="sortField">
        <option value="id" <%= "id".equals(request.getParameter("sortField")) ? "selected" : "" %>>ID</option>
        <option value="name" <%= "name".equals(request.getParameter("sortField")) ? "selected" : "" %>>氏名</option>
        <option value="gender" <%= "gender".equals(request.getParameter("sortField")) ? "selected" : "" %>>性別</option>
    </select>
    <select name="asc">
        <option value="true" <%= "false".equals(request.getParameter("asc")) ? "" : "selected" %>>昇順</option>
        <option value="false" <%= "false".equals(request.getParameter("asc")) ? "selected" : "" %>>降順</option>
    </select>
    <input type="submit" value="検索">
</form>

<% if (list == null || list.isEmpty()) { %>
    <p class="no-data">データが登録されていません</p>
    <p class="no-data">新規追加から新しい社員を登録しましょう</p>
<% } else { %>
    <table>
        <tr>
            <th>操作</th>
            <th>ID</th>
            <th>氏名</th>
            <th>性別</th>
            <th>備考</th>
        </tr>
        <% for (Shain s : list) { %>
        <tr>
            <td>
                <a href="maintenance?action=edit&id=<%= s.getId() %>">編集</a> |
                <a href="maintenance?action=delete&id=<%= s.getId() %>">削除</a>
            </td>
            <td><%= s.getId() %></td>
            <td><%= s.getName() %></td>
            <td><%= s.getGenderLabel() %></td>
            <td><%= s.getNote() %></td>
        </tr>
        <% } %>
    </table>
<% } %>

<div class="link-area">
    <a href="maintenance?action=add">新規追加</a>
</div>

</body>
</html>
