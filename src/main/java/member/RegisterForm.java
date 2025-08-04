package member;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
@ToString
public class RegisterForm {
	String username;
	String password;
	String passwordConfirm; // 비밀번호 확인 필드 추가
	String name; // 이름 필드
	String email;
}