<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<div class="catalog-controls">
    <div class="results-count">
        <c:set var="startItem" value="${(currentPage - 1) * limit + 1}" />
        <c:set var="endItem" value="${(currentPage * limit) > risultatiCount ? risultatiCount : (currentPage * limit)}" />
        <span id="results-label">
            <c:choose>
                <c:when test="${risultatiCount > 0}">
                    Risultati: ${startItem}-${endItem} di ${risultatiCount} fragranze
                </c:when>
                <c:otherwise>
                    Nessun risultato
                </c:otherwise>
            </c:choose>
        </span>
    </div>
    <div class="view-toggles">
        <button id="btn-grid" class="view-btn active" onclick="toggleView('grid')"><i class="fa-solid fa-grip"></i></button>
        <button id="btn-list" class="view-btn" onclick="toggleView('list')"><i class="fa-solid fa-list"></i></button>
    </div>
</div>

<div class="catalog-grid">
    <c:choose>
        <c:when test="${empty profumi}">
            <div style="grid-column: 1 / -1; text-align: center; padding: 50px 0;">
                <p style="font-size: 1.2rem; color: #666;">Nessuna fragranza trovata con i filtri correnti.</p>
            </div>
        </c:when>
        <c:otherwise>
            <c:forEach items="${profumi}" var="p">
                <c:set var="currentProfumo" value="${p}" scope="request" />
                <jsp:include page="/include/card_prodotto.jsp">
                    <jsp:param name="id" value="${p.idProfumo}" />
                    <jsp:param name="name" value="${p.nome}" />
                    <jsp:param name="brand" value="${p.nomeBrand}" />
                    <jsp:param name="price" value="${not empty p.prezzoScontato ? p.prezzoScontato : p.prezzoMinimo}" />
                    <jsp:param name="oldPrice" value="${not empty p.prezzoScontato ? p.prezzoMinimo : ''}" />
                    <jsp:param name="image" value="${pageContext.request.contextPath}/${p.fotoPrincipale}" />
                    <jsp:param name="hoverImage" value="${not empty p.hoverImage ? p.hoverImage : ''}" />
                    <jsp:param name="format" value="${p.concentrazione}" />
                    <jsp:param name="ml" value="${p.formatoMl}" />
                    <jsp:param name="stock" value="${p.defaultFormato.quantitaMagazzino}" />
                    <jsp:param name="genere" value="${p.genere}" />
                    <jsp:param name="rating" value="${p.mediaVoti != null ? p.mediaVoti : 4.5}" />
                    <jsp:param name="reviews" value="${p.numeroVoti != null ? p.numeroVoti : 12}" />
                    <jsp:param name="badge" value="${p.famigliaPrincipale}" />
                </jsp:include>
            </c:forEach>
        </c:otherwise>
    </c:choose>
</div>

<c:if test="${totalPages > 1}">
    <div class="pagination">
        <c:if test="${currentPage > 1}">
            <a href="javascript:void(0)" class="page-nav" onclick="changePage(${currentPage - 1})"><i class="fa-solid fa-chevron-left"></i></a>
        </c:if>
        
        <c:set var="startPage" value="${currentPage - 2}" />
        <c:set var="endPage" value="${currentPage + 2}" />
        <c:if test="${startPage < 1}">
            <c:set var="endPage" value="${endPage + (1 - startPage)}" />
            <c:set var="startPage" value="1" />
        </c:if>
        <c:if test="${endPage > totalPages}">
            <c:set var="startPage" value="${startPage - (endPage - totalPages)}" />
            <c:if test="${startPage < 1}"><c:set var="startPage" value="1" /></c:if>
            <c:set var="endPage" value="${totalPages}" />
        </c:if>
        
        <c:forEach begin="${startPage}" end="${endPage}" var="i">
            <a href="javascript:void(0)" class="page-btn ${currentPage == i ? 'active' : ''}" onclick="changePage(${i})">${i}</a>
        </c:forEach>
        
        <c:if test="${currentPage < totalPages}">
            <a href="javascript:void(0)" class="page-nav" onclick="changePage(${currentPage + 1})"><i class="fa-solid fa-chevron-right"></i></a>
        </c:if>
    </div>
</c:if>
