package com.controller;

import java.lang.ProcessBuilder.Redirect;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.entity.Courses;
import com.entity.MainData;
import com.entity.Signup;
import com.service.CourseService;
import com.service.MainDataService;
import com.service.SignupService;

@Controller
public class LoginController {
	
	 String username;
	 String password;
	 
	 List<Courses> listofCourses;
	public Signup studentData;
	 
	
	@Autowired
	private SignupService signupService;
	
	@Autowired
	private CourseService courseService;
	
	@Autowired
	private MainDataService mainDataService;
	
	
	@RequestMapping(path="/login")
	public String loginForm() {
		return "login";
	}
	
	//admin back hai 
	@RequestMapping(path="/loginSucess")
	public String backtoDashboard() {
		return "adminDashboard";
		
	}
	
	// Get the login details
	@RequestMapping(path="/loginSuccess", method = RequestMethod.POST)
	public String login(@ModelAttribute Signup loginDetails, Model model) {

	     username = loginDetails.getUsername();
	     password = loginDetails.getPassword();

	    // 1️⃣ Static admin login check first
	    if ("admin".equalsIgnoreCase(username) && "admin".equals(password)) {
	        return "adminDashboard";
	    }

	    // 2️⃣ Normal user validation from database
	 // Normal user validation from database
	    Signup existingUser = signupService.LoginDetails(username, password);

	    if (existingUser != null) {

	        model.addAttribute("username", existingUser.getUsername());

	        // Courses
	        this.listofCourses = courseService.getAllCourses();
	        model.addAttribute("listofCourses", this.listofCourses);

	        // Only logged-in student details
	         this.studentData = signupService.getStudentByUsername(existingUser.getUsername());
	        model.addAttribute("student", this.studentData);

	        return "studentCoursePage";
	    }


	    // 3️⃣ Invalid login case
	    model.addAttribute("error", "Invalid Username or Password!");
	    return "login";
	}
	
	//get all courses into Available course page STUDENT
	@RequestMapping(path="/goToAvailableCourses", method = RequestMethod.GET)
	public String goToAvailableCourses(Model model) {
	    
	    List<Courses> listofCourses = courseService.getAllCourses();
	    model.addAttribute("listofCourses", listofCourses);
	    
	    Signup existingUser = signupService.LoginDetails(username,password);
	    studentData = signupService.getStudentByUsername(existingUser.getUsername());
        model.addAttribute("student", studentData);

	    return "studentCoursePage";  // your JSP page
	}
	
	//Ready to ENROLL page 
	@RequestMapping(path="/alreadyEnrolled")
	public String readyToEnroll(Model model) {

	    // Re-fetch logged-in student data again
	    Signup existingUser = signupService.LoginDetails(username, password);

	    if (existingUser == null) {
	        model.addAttribute("error", "Please login again");
	        return "login"; // safety
	    }

	    // assign studentData again properly
	    this.studentData = signupService.getStudentByUsername(existingUser.getUsername());

	    int studentId = this.studentData.getId();

	    // Fetch enrolled courses for this student
	    List<MainData> enrolledCourse = this.mainDataService.getCoursesByStudentId(studentId);

	    model.addAttribute("allData", enrolledCourse);
	    model.addAttribute("student", this.studentData);

	    return "alreadyEnrolled";
	}


	
	
	


}
