package com.babycare.model;

import java.io.Serializable;

/** Maps Food_Prod table (Synopsis 7.4). */
public class Product implements Serializable {

    private String productId, name, type, brand, details;
    private int quantity;

    public String getProductId()       { return productId; }
    public void setProductId(String v) { this.productId = v; }
    public String getName()            { return name; }
    public void setName(String v)      { this.name = v; }
    public String getType()            { return type; }
    public void setType(String v)      { this.type = v; }
    public String getBrand()           { return brand; }
    public void setBrand(String v)     { this.brand = v; }
    public String getDetails()         { return details; }
    public void setDetails(String v)   { this.details = v; }
    public int getQuantity()           { return quantity; }
    public void setQuantity(int v)     { this.quantity = v; }

    public boolean isOutOfStock() { return quantity <= 0; }
}