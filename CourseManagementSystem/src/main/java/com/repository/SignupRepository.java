package com.repository;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Repository;

import com.entity.Signup;

@Repository
public class SignupRepository {

	private HibernateTemplate hibernateTemplate;

	public HibernateTemplate getHibernateTemplate() {
		return hibernateTemplate;
	}

	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}

	// save the Signup Details
	@Transactional
	public void saveSignUpDetailsRepo(Signup signup) {
		this.hibernateTemplate.save(signup);
	}

	// getting login details username and password only

	public Signup findByUsernameAndPassword(String username, String password) {

		String query = "From Signup where username=?0 and password =?1";
		List<Signup> list = (List<Signup>) hibernateTemplate.find(query, username, password);

		if (!list.isEmpty()) {

			return list.get(0);// user Found
		} else {
			return null;// User Not Found
		}

	}

	// fetch ONE student by username
	public Signup getStudentByUsername(String username) {
	    String hql = "FROM Signup S WHERE S.username = :username";
	    List<Signup> list = (List<Signup>) hibernateTemplate.findByNamedParam(hql, "username", username);

	    return list.isEmpty() ? null : list.get(0);
	}
	
	// UPDATE student details
	@Transactional
	public void updateStudent(Signup signup) {
	    this.hibernateTemplate.update(signup);
	}



}
