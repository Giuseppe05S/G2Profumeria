<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<div id="wishlist-ajax-meta" data-count="${items.size()}" style="display:none;"></div>

<c:forEach var="item" items="${items}" varStatus="status">
    <c:set var="itemLink" value="${not empty item.idProfumo ? pageContext.request.contextPath.concat('/prodotto?id=').concat(item.idProfumo) : '#'}" />
    
    <div class="cart-mini-item" data-wishlist-id="${item.idProfumo}" style="position: relative;">
        <button class="cart-mini-item-remove-icon wishlist-remove-icon" onclick="window.removeClientWishlistItemById('${item.idProfumo}')" title="Rimuovi" style="position: absolute; top: 10px; right: 10px; background: none; border: none; cursor: pointer; color: var(--color-ash-grey); transition: all 0.2s; z-index: 2;">
            <i class="fa-solid fa-trash"></i>
        </button>
        <a href="${itemLink}" class="cart-mini-item-image">
            <img src="${item.fotoPrincipale}" alt="<c:out value='${item.nome}'/>" />
        </a>
        <div class="cart-mini-item-content">
            <div class="cart-mini-item-header">
                <c:if test="${not empty item.nomeBrand}">
                    <div style="font-size: 0.75rem; text-transform: uppercase; letter-spacing: 1px; color: #666; margin-bottom: 3px;"><c:out value="${item.nomeBrand}"/></div>
                </c:if>
                <a href="${itemLink}" class="cart-mini-item-title" style="margin-bottom: 2px;"><c:out value="${item.nome}"/></a>
                <c:if test="${not empty item.collezione}">
                    <div class="wishlist-mini-collection" style="font-size: 0.85rem; color: #888; font-style: italic; font-family: 'Philosopher', serif; margin-bottom: 5px;"><c:out value="${item.collezione}"/> Collection</div>
                </c:if>
                <div class="cart-mini-item-price">
                    <c:choose>
                        <c:when test="${not empty item.prezzoMassimo and item.prezzoMassimo > item.prezzoMinimo}">
                            &euro; <fmt:formatNumber value="${item.prezzoMinimo}" pattern="#,##0.00" /> &mdash; &euro; <fmt:formatNumber value="${item.prezzoMassimo}" pattern="#,##0.00" />
                        </c:when>
                        <c:otherwise>
                            &euro; <fmt:formatNumber value="${item.prezzoMinimo}" pattern="#,##0.00" />
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</c:forEach>
