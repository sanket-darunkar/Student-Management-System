package com.service;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.Signup;
import com.repository.SignupRepository;

@Service
public class SignupService {
	
	@Autowired
	private SignupRepository signupRepository; 
	
	public void saveSignupDetailsService(Signup signup) {
		this.signupRepository.saveSignUpDetailsRepo(signup);
	}
	
	public Signup LoginDetails(String username,String password) {
		
		Signup list = signupRepository.findByUsernameAndPassword(username, password);
		
		return list;
	}
	
	public Signup getStudentByUsername(String username) {
	    return signupRepository.getStudentByUsername(username);
	}
	
	@Transactional
    public void updateStudent(Signup signup) {
        signupRepository.updateStudent(signup);
    }
	


}
