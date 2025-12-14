package com.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.Courses;
import com.repository.CourseRepository;

@Service
public class CourseService {
	
	@Autowired
	private CourseRepository courseRepository;
	
	public void saveCourseDetaisService(Courses courses) {
		
		this.courseRepository.saveCourseDetails(courses);
	}
	
	//get the courses
	public List<Courses> getAllCourses(){
		
		List<Courses> listOfCourses = this.courseRepository.getAllCourses();
		return listOfCourses;
	}
	
	//single course by Id
	public Courses getSingleCourseById(int id) {
		
		return this.courseRepository.getCourseId(id);
		
	}
	
	//Delete 
	public void deleteCourse(int id) {
		this.courseRepository.deleteCourse(id);
		
	}
	//update 
	public void updateCourses(Courses courses) {
		this.courseRepository.updateCourse(courses);
	}

}
