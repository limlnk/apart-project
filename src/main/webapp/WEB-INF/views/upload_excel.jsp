
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h2>upload excel</h2>

<form action="/uploadExcel" method="post" enctype="multipart/form-data">
    <input type="file" name="file"/>
    <button type="submit">엑셀 업로드</button>
</form>
</body>
</html>