package com.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.FileInfo;
import com.entity.MainData;
import com.repository.MainDataRepo;

@Service
public class MainDataService {

	@Autowired
	private MainDataRepo mainDataRepo;

	public void saveMainData(MainData data) {
		this.mainDataRepo.saveMainData(data);
	}

	public MainData findEnrollment(int studentId, int courseId) {
		return this.mainDataRepo.findEnrollment(studentId, courseId);

	}

	public List<MainData> getAllMainData() {
		return mainDataRepo.getAllMainData();
	}

	// get student course by id
	public List<MainData> getCoursesByStudentId(int studentId) {
		return this.mainDataRepo.getCoursesByStudentId(studentId);
	}
	
	//Save File 
	public void saveFile(FileInfo fileInfo) {
		this.mainDataRepo.saveFile(fileInfo);
	}
	
	public MainData getMainDataById(int id) {
	     MainData byId = mainDataRepo.getMainDataById(id);
	     return byId;
	}
	
	public MainData getByStudentId(int studentId) {
	    return mainDataRepo.getByStudentId(studentId);
	}



}
