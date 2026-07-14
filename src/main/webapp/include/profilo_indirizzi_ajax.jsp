<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:choose>
    <c:when test="${empty indirizzi}">
        <!-- Nessun indirizzo -->
    </c:when>
    <c:otherwise>
        <c:forEach var="ind" items="${indirizzi}">
            <div class="address-card">
                <c:if test="${ind.predefinito}">
                    <span class="card-badge"><i class="fa-solid fa-star"></i> Predefinito</span>
                </c:if>
                <h4><c:out value="${ind.via}"/></h4>
                <p><c:out value="${ind.cap}"/> <c:out value="${ind.citta}"/></p>
                <p><c:out value="${ind.paese}"/></p>
                <div class="address-card-footer">
                    <button type="button" class="btn-danger-sm" onclick="deleteIndirizzo(${ind.id})">
                        <i class="fa-regular fa-trash-can"></i> Rimuovi
                    </button>
                </div>
            </div>
        </c:forEach>
    </c:otherwise>
</c:choose>
