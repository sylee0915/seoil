<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<jsp:include page="/WEB-INF/views/common/header.jsp" />

<section class="main-container">
    <style>
        .login-box {
            width: 300px;
            margin: 80px auto;
            padding: 40px;
            background: white;
            border: 10px solid #ddd;
            box-shadow: 0 0 0 5px #eee, 0 0 0 10px #ccc, 0 0 0 15px #eee, 0 0 0 20px #bbb;
        }

        .login-input {
            display: flex;
            flex-direction: column;
            margin-bottom: 20px;
        }

        .login-input label {
            font-size: 14px;
            margin-bottom: 5px;
        }

        .login-input input {
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ccc;
            background: #f9f9f9;
        }

        .login-submit {
            display: flex;
            justify-content: flex-end;
        }

        .login-submit button {
            background-color: #e49f1f;
            color: white;
            border: none;
            padding: 10px 20px;
            font-weight: bold;
            cursor: pointer;
        }

    </style>

    <div class="login-box">
        <form id="loginForm">
            <div class="login-input">
                <label for="username">아이디</label>
                <input type="text" id="username" name="username" required />
            </div>
            <div class="login-input">
                <label for="password">비밀번호</label>
                <input type="password" id="password" name="password" required />
            </div>
            <div class="login-submit">
                <button type="submit">로그인</button>
            </div>
        </form>
    </div>
</section>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />

<script>
document.getElementById('loginForm').addEventListener('submit', function(event) {
    event.preventDefault();

    const form = event.target;
    const formData = new FormData(form);
    const data = Object.fromEntries(formData.entries());

    const csrfToken = document.querySelector('meta[name="_csrf_token"]').content;

    fetch('/api/member/login', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
            'X-CSRF-TOKEN': csrfToken
        },
        body: JSON.stringify(data),
    })
    .then(response => {
        if (!response.ok) {
            return response.text().then(text => { throw new Error('로그인 실패: ' + response.status + ' - ' + text) });
        }
        return response.text();
    })
    .then(data => {
        document.getElementById('message').style.color = 'blue';
        document.getElementById('message').textContent = '로그인 성공! 메인 페이지로 이동합니다.';
        setTimeout(() => {
            window.location.href = '/'; // 메인 페이지로 리다이렉트
        }, 1500);
    })
    .catch((error) => {
        document.getElementById('message').style.color = 'red';
        document.getElementById('message').textContent = '로그인 실패: ' + error.message;
    });
});
</script>
