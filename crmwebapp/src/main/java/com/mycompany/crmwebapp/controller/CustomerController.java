package com.mycompany.crmwebapp.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.mycompany.crmwebapp.entity.Customer;
import com.mycompany.crmwebapp.service.ICustomerService;

@Controller
public class CustomerController {
	
	private ICustomerService service;
	
	@Autowired
	public void setService(ICustomerService service) {
		this.service = service;
	}
	
	@GetMapping("/customersList")
	public String getCustomersList(Model model) {
		List<Customer> customerList = service.getCustomerInfo();
		model.addAttribute("customers", customerList);
		return "customersData";
	}
	
	@GetMapping("/registrationForm")
	public String showForm(@ModelAttribute("customer") Customer customer) {
		return "registrationForm";
	}
	
	@PostMapping("/saveCustomer")
	public String saveCustomer(@ModelAttribute("customer")Customer customer) {
		service.registerCustomer(customer);
		return "redirect:/customersList";
	}
	
	@GetMapping("/updateCustomer")
	public String showUpdateForm(Integer id, Model model) {
		Customer customer = service.getCustomerById(id);
		model.addAttribute("customer", customer);
		return "registrationForm";
	}
	
	@GetMapping("/deleteCustomer")
	public String deleteData(@RequestParam Integer id) {
		service.deleteRecord(id);
		return "redirect:/customersList";
	}
	
}
