package model;

import java.util.ArrayList;
import java.util.List;

public class Cart {

    private List<Item> items;

    public Cart() {
        items = new ArrayList<>();
    }

    private Item getItemByDetailID(int detailID) {
        for (Item item : items) {
            if (item.getProduct().getDetailID() == detailID) {
                return item;
            }
        }
        return null;
    }

    public void addItem(Item newItem) {
        Item existingItem = getItemByDetailID(newItem.getProduct().getDetailID());

        if (existingItem != null) {
            existingItem.setQuantity(existingItem.getQuantity() + newItem.getQuantity());
        } else {
            items.add(newItem);
        }
    }

    public void removeItem(int detailID) {
        Item item = getItemByDetailID(detailID);
        if (item != null) {
            items.remove(item);
        }
    }

    public double getTotalMoney() {
        double total = 0;
        for (Item item : items) {
            total += item.getQuantity() * item.getProduct().getGia().doubleValue();
        }
        return total;
    }

    public List<Item> getItems() {
        return items;
    }
}
