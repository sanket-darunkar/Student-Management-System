package com.entity;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.OneToMany;

import java.util.List;

import javax.persistence.CascadeType;
import javax.persistence.Column;

@Entity
public class MainData {
	
	@javax.persistence.Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int Id;

	private int studentId;
	private String studentUsername;
	private String studentEmail;
	private int courseId;
	private String courseName;
	
	//this is the Secondary class "Is this Right way to write gpt"
	  @OneToMany(mappedBy = "mainData", cascade = CascadeType.ALL)
	private List<FileInfo> fileInfo;
	  
	  
	  public List<FileInfo> getFileInfo() {
		    return fileInfo;
		}

		public void setFileInfo(List<FileInfo> fileInfo) {
		    this.fileInfo = fileInfo;
		}


	public int getId() {
		return Id;
	}
	public void setId(int id) {
		Id = id;
	}

	public int getStudentId() {
		return studentId;
	}
	public void setStudentId(int studentId) {
		this.studentId = studentId;
	}

	public String getStudentUsername() {
		return studentUsername;
	}
	public void setStudentUsername(String studentUsername) {
		this.studentUsername = studentUsername;
	}

	public String getStudentEmail() {
		return studentEmail;
	}
	public void setStudentEmail(String studentEmail) {
		this.studentEmail = studentEmail;
	}

	public int getCourseId() {
		return courseId;
	}
	public void setCourseId(int courseId) {
		this.courseId = courseId;
	}

	public String getCourseName() {
		return courseName;
	}
	public void setCourseName(String courseName) {
		this.courseName = courseName;
	}

	@Override
	public String toString() {
		return "MainData [Id=" + Id + ", studentId=" + studentId + ", studentUsername="
				+ studentUsername + ", studentEmail=" + studentEmail + ", courseId=" + courseId + ", courseName="
				+ courseName + "]";
	}

	public MainData(int id, int studentId, String studentUsername, String studentEmail,
			int courseId, String courseName) {
		super();
		Id = id;
		this.studentId = studentId;
		this.studentUsername = studentUsername;
		this.studentEmail = studentEmail;
		this.courseId = courseId;
		this.courseName = courseName;
	}

	public MainData() {
		super();
	}
}
