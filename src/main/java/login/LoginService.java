package login;

import member.Member;
import member.MemberMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Collections;

@Service
public class LoginService implements UserDetailsService {

    @Autowired
    private MemberMapper memberMapper;

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        System.out.println("전달된 username: " + username);

        Member member = memberMapper.findByUsername(username); // MemberMapper를 통해 사용자 조회

        if (member == null) {
            throw new UsernameNotFoundException("사용자를 찾을 수 없습니다: " + username);
        }

        // 조회된 Member 정보를 기반으로 Spring Security의 User 객체 생성
        // 비밀번호는 암호화된 상태여야 합니다.
        return new User(member.getUsername(), member.getPassword(), Collections.emptyList()); // 권한은 일단 비워둡니다.
    }
}