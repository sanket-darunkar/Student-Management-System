package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.entity.Signup;
import com.service.SignupService;

@Controller
public class SignupController {
	
	@Autowired
	private SignupService signupService;
	
	
	//home page 
	@RequestMapping(path="/")
	public String getIndexPage() {
		return "index";
	}
	
	@RequestMapping(path="/signup")
	public String signupForm() {
		return "signup";
	}
	
	@RequestMapping(path="signupSuccessfully",method = RequestMethod.POST)
	public String saveSignUpDetails(@ModelAttribute Signup signup) {
		
		//save
		this.signupService.saveSignupDetailsService(signup);
		return "signupSuccessfully";
	}

}
