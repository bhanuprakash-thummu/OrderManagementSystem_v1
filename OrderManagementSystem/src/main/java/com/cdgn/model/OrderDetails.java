package com.cdgn.model;

import java.util.Date;

public class OrderDetails {
	
	  private int orderId;
	    private int totalAmount;
	    private String customerName;
	    private String customerEmail;
	    private String customerPhone;
	    private String itemName;
	    private int quantity;
	    private int price;
	    private java.util.Date orderDate;
		public OrderDetails() {
			super();
		}
		public OrderDetails(int orderId, int totalAmount, String customerName, String customerEmail,
				String customerPhone, String itemName, int quantity, int price, Date orderDate) {
			super();
			this.orderId = orderId;
			this.totalAmount = totalAmount;
			this.customerName = customerName;
			this.customerEmail = customerEmail;
			this.customerPhone = customerPhone;
			this.itemName = itemName;
			this.quantity = quantity;
			this.price = price;
			this.orderDate = orderDate;
		}
		public int getOrderId() {
			return orderId;
		}
		public void setOrderId(int orderId) {
			this.orderId = orderId;
		}
		public int getTotalAmount() {
			return totalAmount;
		}
		public void setTotalAmount(int totalAmount) {
			this.totalAmount = totalAmount;
		}
		public String getCustomerName() {
			return customerName;
		}
		public void setCustomerName(String customerName) {
			this.customerName = customerName;
		}
		public String getCustomerEmail() {
			return customerEmail;
		}
		public void setCustomerEmail(String customerEmail) {
			this.customerEmail = customerEmail;
		}
		public String getCustomerPhone() {
			return customerPhone;
		}
		public void setCustomerPhone(String customerPhone) {
			this.customerPhone = customerPhone;
		}
		public String getItemName() {
			return itemName;
		}
		public void setItemName(String itemName) {
			this.itemName = itemName;
		}
		public int getQuantity() {
			return quantity;
		}
		public void setQuantity(int quantity) {
			this.quantity = quantity;
		}
		public int getPrice() {
			return price;
		}
		public void setPrice(int price) {
			this.price = price;
		}
		public java.util.Date getOrderDate() {
			return orderDate;
		}
		public void setOrderDate(java.util.Date orderDate) {
			this.orderDate = orderDate;
		}
		@Override
		public String toString() {
			return "OrderDetails [orderId=" + orderId + ", totalAmount=" + totalAmount + ", customerName="
					+ customerName + ", customerEmail=" + customerEmail + ", customerPhone=" + customerPhone
					+ ", itemName=" + itemName + ", quantity=" + quantity + ", price=" + price + ", orderDate="
					+ orderDate + "]";
		}
	    
	    


}
