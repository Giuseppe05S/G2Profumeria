<%--
  Created by IntelliJ IDEA.
  User: Giuseppe
  Date: 16/05/2026
  Time: 13:11
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<a href="${pageContext.request.contextPath}/view/product_page.jsp" class="product-card">
    <div class="product-image">
        <img src="${pageContext.request.contextPath}/images/profumo-base.jpg" alt="Profumo" class="img-base">

        <img src="${pageContext.request.contextPath}/images/profumo-note.jpg" alt="Profumo Note" class="img-hover">
    </div>

    <h3>Eternal Vanille</h3>
    <p class="brand">Brand Lusso</p>
    <p class="format">Edp - 50 ML</p>

    <div class="price-container">
        <span class="price">€ 150,00</span>
    </div>

    <div class="btn-cart">Aggiungi al carrello</div>
</a>
