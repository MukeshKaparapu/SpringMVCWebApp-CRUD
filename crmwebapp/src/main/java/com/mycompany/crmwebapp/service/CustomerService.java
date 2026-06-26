package com.mycompany.crmwebapp.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mycompany.crmwebapp.entity.Customer;
import com.mycompany.crmwebapp.repo.ICustomerRepo;

@Service
public class CustomerService implements ICustomerService {
	
	private ICustomerRepo repo;
	
	@Autowired
	public void setRepo(ICustomerRepo repo) {
		this.repo = repo;
	}

	@Override
	public List<Customer> getCustomerInfo() {
		// TODO Auto-generated method stub
		return (List<Customer>) repo.findAll();
	}

	@Override
	public void registerCustomer(Customer customer) {
		// TODO Auto-generated method stub
		repo.save(customer);

	}

	@Override
	public void updateRecord(Customer customer) {
		// TODO Auto-generated method stub
		repo.save(customer);
	}

	@Override
	public void deleteRecord(Integer id) {
		// TODO Auto-generated method stub
		repo.deleteById(id);
	}

	@Override
	public Customer getCustomerById(Integer id) {

	    return repo.findById(id)
	            .orElseThrow(() ->
	                new RuntimeException("Customer not found with id : " + id));
	}

}
