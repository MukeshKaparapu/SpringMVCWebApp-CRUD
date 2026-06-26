package com.mycompany.crmwebapp.repo;

import org.springframework.data.repository.CrudRepository;

import com.mycompany.crmwebapp.entity.Customer;

public interface ICustomerRepo extends CrudRepository<Customer, Integer> {

}
