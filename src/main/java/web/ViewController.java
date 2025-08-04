package web;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class ViewController {

    // 메인 페이지
    @GetMapping("/")
    public String root() {
        return "page/user/index";
    }

    // 로그인 페이지
    @GetMapping("/login/login")
    public String login() {
        return "login/login";
    }

    // 회원가입 페이지
    @GetMapping("/member/register")
    public String showRegisterPage() {
        return "member/register";
    }


    @GetMapping("/logout")
    public String loginAfterLogout() {
        return "page/user/index";
    }
}