package member;

public interface MemberService {
    void save(Member member);
    Member findByUsername(String username);
    Member registerAndReturnMember(RegisterForm form);
}
