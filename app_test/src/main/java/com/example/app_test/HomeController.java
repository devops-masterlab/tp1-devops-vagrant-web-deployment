package com.example.app_test;



import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("name", "Ahmadou Macka DIALLO");
        return "index"; // Thymeleaf va chercher index.html dans src/main/resources/templates/
    }
}

