package com.workflowx.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class SpaController {

    @GetMapping({
        "/",
        "/login",
        "/register",
        "/forgot-password",
        "/reset-password",
        "/dashboard",
        "/projects",
        "/projects/{projectId}",
        "/tasks",
        "/team",
        "/calendar",
        "/notifications",
        "/reports",
        "/profile",
        "/settings",
        "/admin/users",
        "/admin/teams",
        "/admin/audit-logs"
    })
    public String forwardToSpa() {
        return "forward:/index.html";
    }
}
