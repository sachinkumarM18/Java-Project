package com.ecom.service;

import java.time.LocalDate;
import java.util.UUID;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ecom.entity.OrderEntity;
import com.ecom.repository.OrderRepository;
import com.ecom.request.OrderRequest;
import com.ecom.response.OrderResponse;

@Service
public class OrderService {
	private static final Logger logger = LogManager.getLogger(OrderService.class);

	@Autowired
	private OrderRepository orderRepository;

	// PLACE ORDER
	public OrderResponse doOrder(OrderRequest request) {

		logger.info("Starting Order Creation");

		// Entity object
		OrderEntity orderEntity = new OrderEntity();

		// Generate unique Order ID
		orderEntity.setOrderId("ORD" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());

		// Copy request data into Entity
		orderEntity.setCustomerName(request.getCustomerName());
		orderEntity.setMobileNumber(request.getMobileNumber());
		orderEntity.setProductName(request.getProductName());
		orderEntity.setProductQuantity(request.getProductQuantity());
		orderEntity.setDeliveryAddress(request.getDeliveryAddress());

		// Set order date and initial status
		orderEntity.setOrderDate(LocalDate.now());
		orderEntity.setOrderStatus("PLACED");

		// Save order in database
		OrderEntity savedOrder = orderRepository.save(orderEntity);

		logger.info("Order saved in database. Order ID : {}", orderEntity.getOrderId());

		// Prepare response object
		OrderResponse response = new OrderResponse();

		response.setOrderId(savedOrder.getOrderId());
		response.setCustomerName(savedOrder.getCustomerName());
		response.setMobileNumber(savedOrder.getMobileNumber());
		response.setProductName(savedOrder.getProductName());
		response.setProductQuantity(savedOrder.getProductQuantity());
		response.setDeliveryAddress(savedOrder.getDeliveryAddress());
		response.setOrderDate(savedOrder.getOrderDate().toString());
		response.setOrderStatus(savedOrder.getOrderStatus());
		response.setMessage("Order placed successfully.");

		return response;
	}

	// GET ORDER STATUS
	public OrderResponse getOrderStatus(String orderId) {

		logger.info("Searching order with ID : {}", orderId);

		// Find order using Order ID
		OrderEntity orderEntity = orderRepository.findById(orderId).orElse(null);

		// Check whether order exists
		if (orderEntity == null) {
			return null;
		}

		logger.info("Order founf Successfully. Order ID: {}", orderId);
		// Prepare response
		OrderResponse response = new OrderResponse();

		response.setOrderId(orderEntity.getOrderId());
		response.setCustomerName(orderEntity.getCustomerName());
		response.setMobileNumber(orderEntity.getMobileNumber());
		response.setProductName(orderEntity.getProductName());
		response.setProductQuantity(orderEntity.getProductQuantity());
		response.setDeliveryAddress(orderEntity.getDeliveryAddress());
		response.setOrderDate(orderEntity.getOrderDate().toString());
		response.setOrderStatus(orderEntity.getOrderStatus());

		return response;
	}
}