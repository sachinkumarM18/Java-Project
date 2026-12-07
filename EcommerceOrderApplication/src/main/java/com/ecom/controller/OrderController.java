package com.ecom.controller;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ecom.request.OrderRequest;
import com.ecom.response.OrderResponse;
import com.ecom.service.OrderService;

@Controller
public class OrderController {

	private static final Logger logger = LogManager.getLogger(OrderController.class);

	@Autowired
	private OrderService orderService;

	// Open Place Order Page
	@GetMapping("/place-order")
	public String showOrderPage(Model model) {
		logger.info("Opening Place Order page");
		model.addAttribute("orderRequest", new OrderRequest());
		return "place-order";
	}

	// Submit Order
	@PostMapping("/place-order")
	public String placeOrder(@ModelAttribute("orderRequest") OrderRequest orderRequest, Model model) {
		logger.info("Order placement Requested received");
		OrderResponse response = orderService.doOrder(orderRequest);
		model.addAttribute("order", response);
		logger.info("Order Placed Successfully. Order ID :{}", response.getOrderId());
		return "order-success";
	}

	// Open Track Order Page
	@GetMapping("/track-order")
	public String showTrackOrderPage() {
		logger.info("Opening Track Order page");
		return "track-order";
	}

	// Track Order
	@PostMapping("/track-order")
	public String trackOrder(@RequestParam("orderId") String orderId, Model model) {
		logger.info("Order Tracking request for ID : {}", orderId);
		OrderResponse response = orderService.getOrderStatus(orderId);
		model.addAttribute("order", response);
		return "order-details";
	}
}