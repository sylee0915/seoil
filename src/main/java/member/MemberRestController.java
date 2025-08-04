package member;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/member")
public class MemberRestController {

    @Autowired
    private MemberService memberService;

    /**
     * 회원가입 API
     * @param registerForm 클라이언트에서 JSON 형태로 보낸 회원가입 정보
     * @return 생성된 회원 정보와 HTTP 상태 코드 201 (Created)
     */
    @PostMapping("/register")
    public ResponseEntity<Member> registerMember(@RequestBody RegisterForm registerForm) {
        // MemberService를 호출하여 회원가입 처리
        Member newMember = memberService.registerAndReturnMember(registerForm);
        // 성공적으로 생성되었음을 알리는 201 Created 상태와 생성된 회원 정보를 반환
        return new ResponseEntity<>(newMember, HttpStatus.CREATED);
    }
}