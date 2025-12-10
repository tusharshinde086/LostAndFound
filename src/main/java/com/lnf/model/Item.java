package com.lnf.model;

public class Item {

    private int id;
    private String itemName;
    private String description;
    private String status;
    private String contact;

    public Item() {}

    public Item(int id, String itemName, String description, String status, String contact) {
        this.id = id;
        this.itemName = itemName;
        this.description = description;
        this.status = status;
        this.contact = contact;
    }

    // getters & setters
    public int getId() { 
        return id; 
    }
    public void setId(int id) { 
        this.id = id; 
    }

    public String getItemName() { 
        return itemName; 
    }
    public void setItemName(String itemName) { 
        this.itemName = itemName; 
    }

    public String getDescription() { 
        return description; 
    }
    public void setDescription(String description) { 
        this.description = description; 
    }

    public String getStatus() { 
        return status; 
    }
    public void setStatus(String status) { 
        this.status = status; 
    }

    public String getContact() { 
        return contact; 
    }
    public void setContact(String contact) { 
        this.contact = contact; 
    }
}
