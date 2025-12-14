package com.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.Courses;
import com.entity.MainData;
import com.entity.Signup;
import com.service.CourseService;
import com.service.MainDataService;
import com.service.SignupService;

@Controller
public class StudentController {

	@Autowired
	private SignupService signupService;

	@Autowired
	private LoginController loginController;

	@Autowired
	private MainDataService mainDataService;

	// get student detail page
	@RequestMapping(path = "/student-details")
	public String getStudentDetailPage(Model model) {

		// signup
		String username = this.loginController.username;

		Signup studentData = this.signupService.getStudentByUsername(username);
		model.addAttribute("student", studentData);
		return "student-details";

	}

	// Student Details Section handler
	@RequestMapping(path = "/update-student", method = RequestMethod.GET)
	public String updateStudentDetail(@RequestParam("username") String username, Model model) {

		Signup studentData = signupService.getStudentByUsername(username);

		model.addAttribute("student", studentData);

		return "updateStudent"; // JSP form page
	}

	@RequestMapping(path = "/update-student", method = RequestMethod.POST)
	public String saveUpdatedStudent(@ModelAttribute Signup student) {

		signupService.updateStudent(student);

		return "redirect:/student-details?username=" + student.getUsername();
	}

	// Enroll Now Button
	@RequestMapping(path = "/enroll")
	public String enrolledCourses(@RequestParam("courseId") int courseId, Model model) {

		// get all course
		List<Courses> listofCourses = loginController.listofCourses;

		// find selected course
		Courses selected = null;
		for (Courses c : listofCourses) {
			if (c.getId() == courseId) {
				selected = c;
				break;
			}
		}

		// Get student details from login
		Signup student = loginController.studentData;

		// here check student and course are already present or not if present do not
		// add this render diffrent page here

		MainData presentData = this.mainDataService.findEnrollment(student.getId(), selected.getId());

		if (presentData != null) {

			model.addAttribute("student", student);
			model.addAttribute("course", selected);

			return "studentEnrolledMsg";

		}

		// create object of maindata

		MainData data = new MainData();
		data.setStudentId(student.getId());
		data.setStudentUsername(student.getUsername());
		data.setStudentEmail(student.getEmail());

		data.setCourseId(selected.getId());
		data.setCourseName(selected.getCourseName());

		// save this details to database
		mainDataService.saveMainData(data);

		model.addAttribute("student", student);
		model.addAttribute("course", selected);
		return "enrolledSuccess";

	}

	@RequestMapping(path = "/backToAvaCourses")
	public String backToAvaCourse(Model model) {

		List<Courses> listofCourses = loginController.listofCourses;
		model.addAttribute("listofCourses", listofCourses);

		Signup studentData = loginController.studentData;
		model.addAttribute("student", studentData);

		return "studentCoursePage";
	}
}
