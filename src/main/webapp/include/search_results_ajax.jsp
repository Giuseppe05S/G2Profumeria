<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<c:if test="${empty searchResults}">
    <div class="search-result-item no-results">
        <p>Nessun profumo trovato.</p>
    </div>
</c:if>

<c:if test="${not empty searchResults}">
    <c:forEach var="p" items="${searchResults}">
        <a href="${pageContext.request.contextPath}/prodotto?id=${p.idProfumo}" class="search-result-item">
            <div class="search-result-img">
                <img src="${pageContext.request.contextPath}/${p.fotoPrincipale}" alt="${p.nome}">
            </div>
            <div class="search-result-info">
                <span class="search-result-brand">${p.nomeBrand}</span>
                <span class="search-result-name">${p.nome}</span>
                <span class="search-result-price">
                    <c:set var="minP" value="9999.0" />
                    <c:set var="maxP" value="0.0" />
                    <c:forEach var="f" items="${p.formati}">
                        <c:set var="pr" value="${not empty f.prezzoScontato ? f.prezzoScontato : f.prezzo}" />
                        <c:if test="${pr < minP}"><c:set var="minP" value="${pr}" /></c:if>
                        <c:if test="${pr > maxP}"><c:set var="maxP" value="${pr}" /></c:if>
                    </c:forEach>
                    
                    <c:if test="${minP != 9999.0}">
                        <c:choose>
                            <c:when test="${minP == maxP}">
                                &euro; <fmt:formatNumber value="${minP}" pattern="#,##0.00" />
                            </c:when>
                            <c:otherwise>
                                &euro; <fmt:formatNumber value="${minP}" pattern="#,##0.00" /> - &euro; <fmt:formatNumber value="${maxP}" pattern="#,##0.00" />
                            </c:otherwise>
                        </c:choose>
                    </c:if>
                </span>
            </div>
        </a>
    </c:forEach>
    <a href="javascript:document.querySelector('#overlaySearchInput').form.submit();" class="search-result-all">Vedi tutti i risultati</a>
</c:if>
