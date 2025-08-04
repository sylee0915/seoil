package member;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Collections;

@Service
public class MemberServiceImpl implements MemberService {

    @Autowired
    private MemberMapper memberMapper;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Override
    public void save(Member member) {
        // 이 메서드는 사용되지 않을 수 있습니다. registerAndReturnMember를 사용합니다.
        memberMapper.save(member);
    }

    @Override
    public Member findByUsername(String username) {
        return memberMapper.findByUsername(username);
    }

    @Override
    public Member registerAndReturnMember(RegisterForm form) {
        Member member = new Member();
        BeanUtils.copyProperties(form, member);

        // 비밀번호 암호화
        String encodedPassword = passwordEncoder.encode(member.getPassword());
        member.setPassword(encodedPassword);

        member.setRole("ROLE_USER");
        member.setRegdate(new java.sql.Date(new java.util.Date().getTime()));

        memberMapper.save(member);
        return member;
    }
}