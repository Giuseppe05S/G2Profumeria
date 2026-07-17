<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<c:choose>
    <c:when test="${empty ordini}">
        <div class="orders-empty"><i class="fa-solid fa-box-open"></i>Nessun ordine trovato.</div>
    </c:when>
    <c:otherwise>
        <c:forEach var="ord" items="${ordini}">
            <div class="order-panel">
                <div class="order-header-row" onclick="toggleOrder(this)">
                    <div class="order-meta-group">
                        <span class="order-meta-label">Data ordine</span>
                        <span class="order-meta-value"><fmt:formatDate value="${ord.dataOrdine}" pattern="dd MMMM yyyy"/></span>
                    </div>
                    <div class="order-meta-group">
                        <span class="order-meta-label">Totale</span>
                        <span class="order-meta-value">&euro; <fmt:formatNumber value="${ord.importoTotale}" pattern="#,##0.00" /></span>
                    </div>
                    <div class="order-meta-group">
                        <span class="order-meta-label">N&deg; ordine</span>
                        <span class="order-meta-value">#<c:out value="${ord.id}"/></span>
                    </div>
                    
                    <c:set var="statoKey" value="${ord.stato.toLowerCase().replace(' ', '_')}" />
                    <span class="order-status-badge status-${statoKey}"><c:out value="${ord.stato}"/></span>
                    <i class="fa-solid fa-chevron-down order-chevron"></i>
                </div>
                
                <div class="order-body-content" style="display:none;">
                    <c:forEach var="voce" items="${ord.voci}">
                        <div class="order-product-row">
                            <c:choose>
                                <c:when test="${not empty voce.fotoPrincipale}">
                                    <img src="${pageContext.request.contextPath}/${voce.fotoPrincipale}" alt="<c:out value='${voce.nomeProfumo}'/>" class="order-product-img" onerror="this.style.display='none'">
                                </c:when>
                                <c:otherwise>
                                    <div class="order-product-img-placeholder"><i class="fa-solid fa-spray-can-sparkles"></i></div>
                                </c:otherwise>
                            </c:choose>
                            
                            <div class="order-product-info">
                                <div class="order-product-name">
                                    <c:out value="${not empty voce.nomeProfumo ? voce.nomeProfumo : 'Prodotto #'.concat(voce.idFormato)}"/>
                                </div>
                                <div class="order-product-meta">
                                    <c:if test="${voce.formatoMl > 0}">
                                        <c:out value="${voce.formatoMl}"/> ML &middot; 
                                    </c:if>
                                    Qt&agrave;: <c:out value="${voce.quantita}"/>
                                </div>
                            </div>
                            <div class="order-product-price">
                                &euro; <fmt:formatNumber value="${voce.prezzoUnitario}" pattern="#,##0.00" />
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </c:forEach>
    </c:otherwise>
</c:choose>
