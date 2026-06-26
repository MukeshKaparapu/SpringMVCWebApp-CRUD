package com.mycompany.crmwebapp.service;

import java.util.List;

import com.mycompany.crmwebapp.entity.Customer;

public interface ICustomerService {
	public List<Customer> getCustomerInfo();
	
	public void registerCustomer(Customer customer);
	
	public Customer getCustomerById(Integer id);
	
	public void updateRecord(Customer customer);
	
	public void deleteRecord(Integer id);
}
