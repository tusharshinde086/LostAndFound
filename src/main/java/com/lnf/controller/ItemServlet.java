package com.lnf.controller;

import com.lnf.dao.ItemDAO;
import com.lnf.model.Item;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ItemServlet")
public class ItemServlet extends HttpServlet {

    private ItemDAO dao;

    public ItemServlet() {
        super();
    }

    public void init(ServletConfig config) throws ServletException {
        dao = new ItemDAO();
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

        String action = req.getParameter("action");

        switch (action == null ? "LIST" : action) {

            case "LIST":
                req.setAttribute("items", dao.getAllItems());
                RequestDispatcher rd = req.getRequestDispatcher("list-items.jsp");
                rd.forward(req, res);
                break;

            case "EDIT":
                int id = Integer.parseInt(req.getParameter("id"));
                Item item = dao.getItem(id);
                req.setAttribute("item", item);
                req.getRequestDispatcher("edit-item.jsp").forward(req, res);
                break;

            case "DELETE":
                dao.deleteItem(Integer.parseInt(req.getParameter("id")));
                res.sendRedirect("ItemServlet");
                break;
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

        String id = req.getParameter("id");
        String itemName = req.getParameter("itemName");
        String description = req.getParameter("description");
        String status = req.getParameter("status");
        String contact = req.getParameter("contact");

        if (id == null || id.isEmpty()) {
            dao.insertItem(new Item(0, itemName, description, status, contact));
        } else {
            dao.updateItem(new Item(Integer.parseInt(id), itemName, description, status, contact));
        }

        res.sendRedirect("ItemServlet");
    }
}
