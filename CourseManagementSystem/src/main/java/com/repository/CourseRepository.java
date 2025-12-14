package com.repository;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;

import com.entity.Courses;

@Repository
public class CourseRepository {
	
	private HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
	
	//save the course data to database
	@Transactional
	public void saveCourseDetails(Courses course) {
		this.hibernateTemplate.save(course);
	}
	
	//get the all course 
	//in view course page 
	public List<Courses> getAllCourses() {
		
		List<Courses> listOfCourses = this.hibernateTemplate.loadAll(Courses.class);
		return listOfCourses;
		
	}
	
	//delete course
	@Transactional
	public void deleteCourse(int id) {
		Courses c = (Courses)this.hibernateTemplate.get(Courses.class, id);
		this.hibernateTemplate.delete(c);
	}
	// id get karna hai
	public Courses getCourseId(int courseId) {
		Courses id=this.hibernateTemplate.get(Courses.class, courseId);
		return id;
	}
	//update
	@Transactional
	public void updateCourse(Courses courses) {
		this.hibernateTemplate.update(courses);
	}
	
	

}
