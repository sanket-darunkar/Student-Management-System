package com.repository;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;

import com.entity.FileInfo;
import com.entity.MainData;

@Repository
public class MainDataRepo {

	@Autowired
	private HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}
	
	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}

	@Transactional
	public void saveMainData(MainData data) {
		this.hibernateTemplate.save(data);

	}

	// get the data from MainData
	public MainData findEnrollment(int studentId, int courseId) {

		String hql = "from MainData where studentId=?0 and courseId=?1";
		List<MainData> list = (List<MainData>) this.hibernateTemplate.find(hql, studentId, courseId);
		return list.isEmpty() ? null : list.get(0);
	}

	// get all the data
	public List<MainData> getAllMainData() {
		return hibernateTemplate.loadAll(MainData.class);
	}

	public List<MainData> getCoursesByStudentId(int studentId) {
		String hql = "FROM MainData WHERE studentId = :sid";
		return (List<MainData>) hibernateTemplate.findByNamedParam(hql, "sid", studentId);
	}
	
	
	//Upload File
	//first we save the file into database
	
	@Transactional
	public void saveFile(FileInfo fileInfo) {
		this.hibernateTemplate.save(fileInfo);
		
	}
	
	public MainData getMainDataById(int id) {
	    return hibernateTemplate.get(MainData.class, id);
	}

	
	public MainData getByStudentId(int studentId) {
	    String hql = "FROM MainData WHERE studentId = :sid";
	    List<MainData> list = (List<MainData>) hibernateTemplate.findByNamedParam(hql, "sid", studentId);
	    return list.isEmpty() ? null : list.get(0);
	}

	
	
	


}
