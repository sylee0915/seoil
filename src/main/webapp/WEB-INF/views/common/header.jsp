<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html>
<head>
    <title>메인 페이지</title>
    <style>
        body {
            margin: 0;
            font-family: '맑은 고딕', sans-serif;
            background-color: #f9f9f9;
        }
        .navbar {
            background-color: #222;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar .logo {
            font-size: 20px;
            font-weight: bold;
        }
        .navbar .buttons button {
            margin-left: 10px;
            padding: 5px 10px;
            border: none;
            cursor: pointer;
        }
        .nav-menu {
            background-color: #eee;
            padding: 10px 20px;
        }
        .nav-menu a {
            margin-right: 15px;
            text-decoration: none;
            color: #444;
        }
        .main-content {
            padding: 40px 20px;
            min-height: 500px; /* 높이 증가 */
            background-color: white;
        }
        
    </style>
</head>
<body>

    <div class="navbar">
        <div class="logo">로고</div>
        <div class="buttons">
            <sec:authorize access="isAnonymous()">
                <button onclick="location.href='/login/login'">로그인</button>
                <button onclick="location.href='/member/register'">회원가입</button>
            </sec:authorize>
            <sec:authorize access="isAuthenticated()">
                <span>환영합니다, <sec:authentication property="principal.username" />님!</span>
                <form action="/logout" method="post" style="display:inline;">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                    <button type="submit">로그아웃</button>
                </form>
            </sec:authorize>
        </div>
    </div>

    <div class="nav-menu">
        <a href="/">메인페이지</a>
        <a href="#">관리리</a>
        <a href="#">외부데이터</a>
        <a href="#">게시판</a>
    </div>

