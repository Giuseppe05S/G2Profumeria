<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<div id="cart-ajax-meta" data-count="${totalQty}" data-total="${totalPrice}" style="display:none;"></div>

<c:forEach var="item" items="${items}" varStatus="status">
    <c:set var="itemLink" value="${not empty item.idProfumo ? pageContext.request.contextPath.concat('/prodotto?id=').concat(item.idProfumo) : '#'}" />
    <c:set var="isMaxReached" value="${item.quantita >= item.stock}" />
    
    <div class="cart-mini-item" data-id-formato="${item.idFormato}" data-qty="${item.quantita}">
        <c:set var="imgUrl" value="${pageContext.request.contextPath}/images/profumo-base.jpg" />
        <c:if test="${not empty item.immagine}">
            <c:choose>
                <c:when test="${fn:startsWith(item.immagine, 'http')}">
                    <c:set var="imgUrl" value="${item.immagine}" />
                </c:when>
                <c:when test="${fn:startsWith(item.immagine, pageContext.request.contextPath)}">
                    <c:set var="imgUrl" value="${item.immagine}" />
                </c:when>
                <c:when test="${fn:startsWith(item.immagine, '/')}">
                    <c:set var="imgUrl" value="${pageContext.request.contextPath}${item.immagine}" />
                </c:when>
                <c:otherwise>
                    <c:set var="imgUrl" value="${pageContext.request.contextPath}/${item.immagine}" />
                </c:otherwise>
            </c:choose>
        </c:if>
        <a href="${itemLink}" class="cart-mini-item-image">
            <img src="${imgUrl}" alt="<c:out value='${item.nomeProfumo}'/>" />
        </a>
        <div class="cart-mini-item-content">
            <div class="cart-mini-item-header">
                <a href="${itemLink}" class="cart-mini-item-title"><c:out value="${item.nomeProfumo}"/></a>
                <div class="cart-mini-item-price">&euro; <fmt:formatNumber value="${item.prezzo}" pattern="#,##0.00" /></div>
            </div>
            <c:if test="${not empty item.collezione}">
                <div class="cart-mini-item-collection" style="font-size: 0.85rem; color: #666; font-family: 'Philosopher', serif; font-style: italic; margin-bottom: 2px;">
                    <c:out value="${item.collezione}"/>
                </div>
            </c:if>
            <div class="cart-mini-item-meta" style="font-size: 0.75rem; color: #888; margin-bottom: 8px;">
                <c:if test="${not empty item.concentrazione}">
                    <span class="cart-mini-item-concentration"><c:out value="${item.concentrazione}"/> &mdash;</span>
                </c:if>
                <span class="cart-mini-item-format"><c:out value="${item.nomeFormato}"/></span>
            </div>
            <div class="cart-mini-item-actions">
                <div class="cart-quantity-wrapper">
                    <button class="cart-quantity-btn cart-quantity-minus" onclick="window.updateClientCartQtyById(${item.idFormato}, -1, ${item.stock}, ${item.quantita})">
                        <svg fill="none" viewBox="0 0 10 2" width="10"><path fill-rule="evenodd" clip-rule="evenodd" d="M.5 1C.5.7.7.5 1 .5h8a.5.5 0 110 1H1A.5.5 0 01.5 1z" fill="currentColor"></path></svg>
                    </button>
                    <input class="cart-quantity-number" type="number" value="${item.quantita}" min="1" max="${item.stock}" readonly>
                    <button class="cart-quantity-btn cart-quantity-plus" onclick="window.updateClientCartQtyById(${item.idFormato}, 1, ${item.stock}, ${item.quantita})" ${isMaxReached ? 'disabled style="opacity: 0.5; cursor: not-allowed;" title="Quantit&agrave; massima disponibile raggiunta"' : ''}>
                        <svg fill="none" viewBox="0 0 10 10" width="10"><path fill-rule="evenodd" clip-rule="evenodd" d="M1 4.51a.5.5 0 000 1h3.5l.01 3.5a.5.5 0 001-.01V5.5l3.5-.01a.5.5 0 00-.01-1H5.5L5.49.99a.5.5 0 00-1 .01v3.5l-3.5.01H1z" fill="currentColor"></path></svg>
                    </button>
                </div>
                <div class="cart-mini-item-remove-wrapper" style="position: absolute; top: 10px; right: 10px;">
                    <button class="cart-mini-item-remove-icon" onclick="window.removeClientCartItemById(${item.idFormato})" title="Rimuovi" style="background: none; border: none; cursor: pointer; color: var(--color-ash-grey); transition: all 0.2s; z-index: 2;">
                        <i class="fa-solid fa-trash"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>
</c:forEach>
