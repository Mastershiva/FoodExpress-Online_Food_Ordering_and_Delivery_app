package com.model;

import java.util.ArrayList;
import java.util.List;

public class Cart {
    private List<CartItem> items = new ArrayList<>();

    public void addItem(CartItem item) {
        for (CartItem c : items) {
            if (c.getMenuId() == item.getMenuId()) {
                c.setQuantity(c.getQuantity() + item.getQuantity());
                return;
            }
        }
        items.add(item);
    }

    public List<CartItem> getItems() {
        return items;
    }

    public double getTotal() {
        double sum = 0;
        for (CartItem c : items) {
            sum += c.getSubtotal();
        }
        return sum;
    }
}
