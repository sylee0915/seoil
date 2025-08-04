<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<jsp:include page="/WEB-INF/views/common/header.jsp" />

<style>
.main-content {
	display: flex;
	justify-content: center;
	align-items: center;
	min-height: 500px;
	background-color: #f5f5f5;
}

.register-box {
	width: 500px;
	background: white;
	padding: 30px 40px;
	border: 10px solid #ddd;
	box-shadow: 0 0 0 5px #eee, 0 0 0 10px #ccc, 0 0 0 15px #eee, 0 0 0 20px
		#bbb;
}

.register-box h1 {
	font-size: 20px;
	margin-bottom: 25px;
	border-bottom: 2px solid #333;
	padding-bottom: 10px;
}

.register-box form div {
	margin-bottom: 15px;
	display: flex;
	align-items: center;
}

.register-box label {
	width: 110px;
	font-size: 14px;
	font-weight: bold;
}

.register-box input {
	flex: 1;
	padding: 8px;
	font-size: 14px;
	border: 1px solid #ccc;
	background-color: #fafafa;
}

.register-box button {
	width: 100%;
	padding: 10px;
	font-size: 15px;
	background-color: #444;
	color: white;
	border: none;
	cursor: pointer;
}

#message {
	margin-top: 15px;
	text-align: center;
	font-weight: bold;
}
</style>

<div class="main-content">
	<div class="register-box">
		<h1>회원가입</h1>
		<form id="registerForm">
			<div>
				<label>이름</label> <input type="text" name="name" required>
			</div>
			<div>
				<label>아이디</label> <input type="text" name="username" required>
			</div>
			<div>
				<label>비밀번호</label> <input type="password" id="password"
					name="password" required>
			</div>
			<div>
				<label>비밀번호 확인</label> <input type="password" id="passwordConfirm"
					name="passwordConfirm" required>
			</div>

			<div>
				<label>이메일</label> <input type="email" name="email" required>
			</div>
			<div>
				<button type="submit">회원가입</button>
			</div>
		</form>
		<p id="message"></p>
	</div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />

<script>
document.getElementById('registerForm').addEventListener('submit', function(event) {
    event.preventDefault();

    const password = document.getElementById('password').value;
    const passwordConfirm = document.getElementById('passwordConfirm').value;
    const messageDiv = document.getElementById('message');

    if (password !== passwordConfirm) {
        messageDiv.style.color = 'red';
        messageDiv.textContent = '비밀번호가 일치하지 않습니다.';
        return;
    }

    const form = event.target;
    const formData = new FormData(form);
    const data = Object.fromEntries(formData.entries());

    const csrfToken = document.querySelector('meta[name="_csrf_token"]')?.content;

    fetch('/api/member/register', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
            'X-CSRF-TOKEN': csrfToken
        },
        body: JSON.stringify(data),
    })
    .then(response => {
        if (!response.ok) {
            return response.json().then(err => { throw new Error(JSON.stringify(err)) });
        }
        return response.json();
    })
    .then(data => {
        messageDiv.style.color = 'blue';
        messageDiv.textContent = '회원가입 성공! 로그인 페이지로 이동합니다.';
        setTimeout(() => {
            window.location.href = '/login/login';
        }, 1500);
    })
    .catch((error) => {
        messageDiv.style.color = 'red';
        messageDiv.textContent = '회원가입 실패: ' + error.message;
    });
});
</script>
