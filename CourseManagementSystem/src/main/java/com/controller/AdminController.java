package com.controller;

import java.io.File;
import java.io.IOException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import javax.servlet.ServletContext;
import javax.servlet.http.HttpServletRequest;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.multipart.commons.CommonsMultipartFile;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.Courses;
import com.entity.FileInfo;
import com.entity.MainData;
import com.service.CourseService;
import com.service.MainDataService;

@Controller
public class AdminController {

	// Courses courses;

	@Autowired
	private CourseService courseService;

	@Autowired
	private MainDataService mainDataService;

	@Autowired
	ServletContext context;

	@RequestMapping(path = "/addCourse")
	public String getAddCoursePage() {
		return "addCourse";

	}

	@RequestMapping(path = "saveCourse", method = RequestMethod.POST)
	public String saveCourseDetails(@ModelAttribute Courses course) {

		this.courseService.saveCourseDetaisService(course);

		return "saveCourse";

	}

	@RequestMapping(path = "/viewCourses")
	public String viewCourse(Model model) {
		List<Courses> listOfCourses = this.courseService.getAllCourses();
		model.addAttribute("courses", listOfCourses);
		return "viewCourses";
	}

	// delete
	// DELETE COURSE BY ID
	@RequestMapping(value = "/delete/{id}", method = RequestMethod.GET)
	public String deleteCourseById(@PathVariable("id") int id) {

		// call service to delete course
		this.courseService.deleteCourse(id);

		// redirect back to the courses page
		return "redirect:/viewCourses";
	}

	// update course data
	@RequestMapping(path = "update/{id}")
	public String updateCourseData(@PathVariable int id, Model model) {
		Courses courses = this.courseService.getSingleCourseById(id);
		model.addAttribute("singleCourseData", courses);
		return "updateForm";

	}

	// update Sucess Handler
	@RequestMapping(path = "update/updateSuccess")
	public String updateFormData(@ModelAttribute Courses courses, Model model) {

		this.courseService.updateCourses(courses);
		List<Courses> listOfCourses = this.courseService.getAllCourses();
		model.addAttribute("courses", listOfCourses);
		return "viewCourses";

	}

	@RequestMapping(path = "/adminDashboard")
	public String adminDashboard() {
		return "adminDashboard";
	}

	// View All Student Page ADMIN
	@RequestMapping("viewStudents")
	public String viewStudents(Model model) {

		List<MainData> allStudents = this.mainDataService.getAllMainData();
		model.addAttribute("allStudents", allStudents);

		return "viewStudents";
	}

	@RequestMapping(value = "uploadCertificate", method = RequestMethod.POST)
	public String saveFile(
	    @RequestParam("file") CommonsMultipartFile file,
	    @RequestParam("studentId") int studentId
	) throws IOException  {

	    String uploadDir = context.getRealPath("/uploadFiles");

	    File dir = new File(uploadDir);
	    if (!dir.exists()) {
	        dir.mkdirs();
	    }

	    String fileName = file.getOriginalFilename();
	    File serverFile = new File(dir, fileName);
	    file.transferTo(serverFile);

	    FileInfo fileInfo = new FileInfo();
	    fileInfo.setFileName(fileName);
	    fileInfo.setFilePath(serverFile.getAbsolutePath());

	    // FIXED LINE
	    MainData mainData = mainDataService.getMainDataById(studentId);
	    fileInfo.setMainData(mainData);

	    mainDataService.saveFile(fileInfo);

	    return "redirect:/viewStudents";
	}


}
