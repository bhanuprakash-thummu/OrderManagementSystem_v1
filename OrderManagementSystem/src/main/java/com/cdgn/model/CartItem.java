package com.cdgn.model;

public class CartItem {
	 private int id;
	    private String name;
	    private int price;
	    private String imageUrl;
	    private int quantity;
	    
	    public CartItem() {
			// TODO Auto-generated constructor stub
		}

	    public CartItem(int id, String name, int price, String imageUrl, int quantity) {
	        this.id = id;
	        this.name = name;
	        this.price = price;
	        this.imageUrl = imageUrl;
	        this.quantity = quantity;
	    }

		public int getId() {
			return id;
		}

		public void setId(int id) {
			this.id = id;
		}

		public String getName() {
			return name;
		}

		public void setName(String name) {
			this.name = name;
		}

		public int getPrice() {
			return price;
		}

		public void setPrice(int price) {
			this.price = price;
		}

		public String getImageUrl() {
			return imageUrl;
		}

		public void setImageUrl(String imageUrl) {
			this.imageUrl = imageUrl;
		}

		public int getQuantity() {
			return quantity;
		}

		public void setQuantity(int quantity) {
			this.quantity = quantity;
		}

		@Override
		public String toString() {
			return "CartItem [id=" + id + ", name=" + name + ", price=" + price + ", imageUrl=" + imageUrl
					+ ", quantity=" + quantity + "]";
		}
	    
}