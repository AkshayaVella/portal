package com.studentportal.portal.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class PageController {

    @GetMapping("/")
    public String login(){
        return "login";
    }

    @GetMapping("/register")
    public String register(){
        return "register";
    }

    @PostMapping("/registerUser")
    public String registerUser(){
        return "login";
    }

    // 🔥 UPDATED LOGIN METHOD
    @PostMapping("/login")
    public String loginUser(
            @RequestParam String email,
            @RequestParam String password,
            @RequestParam String role){

        if(role.equals("ADMIN")){
            return "adminDashboard";
        }
        else{
            return "studentDashboard";
        }
    }

    @GetMapping("/addProject")
    public String addProject(){
        return "addProject";
    }

    @GetMapping("/viewProjects")
    public String viewProjects(){
        return "viewProjects";
    }
    @GetMapping("/portfolioSubmissions")
    public String portfolioSubmissions(){
        return "portfolioSubmissions";
    }
    
    @GetMapping("/adminDashboard")
    public String adminDashboard(){
        return "adminDashboard";
    }
    
    @GetMapping("/reviewSubmission")
    public String reviewSubmission(){
        return "reviewSubmission";
    }
    
    @GetMapping("/feedback")
    public String feedback(){
        return "feedback";
    }
    
    @GetMapping("/studentDashboard")
    public String studentDashboard() {
        return "studentDashboard";
    }
    
    @GetMapping("/myProjects")
    public String myProjects() {
        return "myProjects";
    }
    
    @GetMapping("/projectDetails")
    public String projectDetails() {
        return "projectDetails";
    }
    
    @GetMapping("/uploadFiles")
    public String uploadFilesPage(){
        return "uploadFiles";
    }
    
    @GetMapping("/trackProgress")
    public String trackProgress(){
        return "trackProgress";
    }
    
    @GetMapping("/viewFeedback")
    public String feedbackScreen(){
        return "feedbackScreen";
    }
    
    @GetMapping("/updatePortfolio")
    public String updatePortfolio(){
        return "updatePortfolio";
    }
}
