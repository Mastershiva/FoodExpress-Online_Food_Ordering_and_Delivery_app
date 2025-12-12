package com.Servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.model.Cart;
import com.model.CartItem;

@WebServlet("/downloadInvoice")
public class DownloadInvoiceServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Integer orderId = null;
        String idParam = request.getParameter("orderId");
        if (idParam != null && !idParam.isEmpty()) {
            orderId = Integer.parseInt(idParam);
        }

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Session expired");
            return;
        }

        Cart cart = (Cart) session.getAttribute("lastOrderCart");
        if (cart == null) {
            cart = (Cart) session.getAttribute("cart");
        }
        if (cart == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "No order data found");
            return;
        }

        String customerName   = (String) session.getAttribute("customerName");
        String customerPhone  = (String) session.getAttribute("customerPhone");
        String customerAddr   = (String) session.getAttribute("customerAddress");
        String paymentMethod  = (String) session.getAttribute("paymentMethod");

        List<CartItem> items = cart.getItems();
        double subtotal = cart.getTotal();
        double gstRate = 5.0;
        double gstAmount = subtotal * gstRate / 100.0;
        double delivery = (subtotal > 0) ? 20.0 : 0.0;
        double grandTotal = subtotal + gstAmount + delivery;

        response.setContentType("text/html");
        response.setHeader("Content-Disposition",
                "attachment; filename=Invoice-" + (orderId != null ? orderId : 0) + ".html");

        StringBuilder html = new StringBuilder();
        html.append("<!DOCTYPE html><html lang='en'><head>");
        html.append("<meta charset='UTF-8'><title>Invoice - FoodExpress</title>");
        html.append("<style>");
        html.append("body{font-family:Arial,Helvetica,sans-serif;background:#f9fafb;margin:0;padding:20px;color:#111827;}");
        html.append(".invoice{max-width:700px;margin:0 auto;background:#ffffff;border-radius:10px;padding:20px 24px;box-shadow:0 10px 30px rgba(0,0,0,.12);}");
        html.append("h1{font-size:22px;margin-bottom:4px;}");
        html.append(".sub{color:#6b7280;font-size:13px;margin-bottom:16px;}");
        html.append(".section-title{margin-top:14px;margin-bottom:6px;font-size:15px;font-weight:bold;}");
        html.append(".line{font-size:14px;margin:2px 0;color:#374151;}");
        html.append(".label{color:#6b7280;}");
        html.append("table{width:100%;border-collapse:collapse;margin-top:10px;font-size:14px;}");
        html.append("th,td{border:1px solid #e5e7eb;padding:6px 8px;text-align:left;}");
        html.append("th{background:#f3f4f6;font-weight:600;}");
        html.append(".right{text-align:right;}");
        html.append(".totals{margin-top:10px;max-width:260px;margin-left:auto;font-size:14px;}");
        html.append(".totals-row{display:flex;justify-content:space-between;margin:2px 0;}");
        html.append(".grand{font-weight:700;font-size:15px;border-top:1px solid #e5e7eb;margin-top:6px;padding-top:4px;}");
        html.append(".footer{text-align:center;margin-top:20px;font-size:12px;color:#9ca3af;}");
        html.append("</style></head><body><div class='invoice'>");

        html.append("<h1>FoodExpress Invoice</h1>");
        html.append("<p class='sub'>Thank you for ordering with us.</p>");

        html.append("<div class='section-title'>Order details</div>");
        html.append("<p class='line'><span class='label'>Order ID: </span>")
            .append(orderId != null ? orderId : "-").append("</p>");
        html.append("<p class='line'><span class='label'>Payment method: </span>")
            .append(paymentMethod != null ? paymentMethod : "-").append("</p>");

        html.append("<div class='section-title'>Customer information</div>");
        html.append("<p class='line'><span class='label'>Name: </span>")
            .append(customerName != null ? customerName : "-").append("</p>");
        html.append("<p class='line'><span class='label'>Mobile: </span>")
            .append(customerPhone != null ? customerPhone : "-").append("</p>");
        html.append("<p class='line'><span class='label'>Address: </span>")
            .append(customerAddr != null ? customerAddr : "-").append("</p>");

        html.append("<div class='section-title'>Items</div>");
        html.append("<table><thead><tr>");
        html.append("<th>Item</th><th class='right'>Qty</th><th class='right'>Price (₹)</th><th class='right'>Total (₹)</th>");
        html.append("</tr></thead><tbody>");
        for (CartItem item : items) {
            double lineTotal = item.getPrice() * item.getQuantity();

            html.append("<tr>");
            html.append("<td>").append(item.getItemName()).append("</td>");
            html.append("<td class='right'>").append(item.getQuantity()).append("</td>");
            html.append("<td class='right'>")
                .append(String.format("%.2f", item.getPrice()))
                .append("</td>");
            html.append("<td class='right'>")
                .append(String.format("%.2f", lineTotal))
                .append("</td>");
            html.append("</tr>");
        }
        html.append("</tbody></table>");

        html.append("<div class='totals'>");
        html.append("<div class='totals-row'><span>Subtotal</span><span>₹")
            .append(String.format("%.2f", subtotal))
            .append("</span></div>");
        html.append("<div class='totals-row'><span>GST (5%)</span><span>₹")
            .append(String.format("%.2f", gstAmount))
            .append("</span></div>");
        html.append("<div class='totals-row'><span>Delivery</span><span>₹")
            .append(String.format("%.2f", delivery))
            .append("</span></div>");
        html.append("<div class='totals-row grand'><span>Grand Total</span><span>₹")
            .append(String.format("%.2f", grandTotal))
            .append("</span></div>");
        html.append("</div>");

        html.append("<div class='footer'>This is a system generated invoice.</div>");
        html.append("</div></body></html>");

        response.getWriter().write(html.toString());
    }
}
