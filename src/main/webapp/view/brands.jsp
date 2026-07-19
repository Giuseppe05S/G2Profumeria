<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profumeria G² - Brand</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/brands.css?v=fix11">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<jsp:include page="/include/header.jsp" />

<section class="brands-hero">
    <h1 class="brands-hero-title">I Maestri Profumieri</h1>
    <p class="brands-hero-subtitle">Una selezione curata delle maison pi&ugrave; prestigiose al mondo.</p>
</section>
<div class="custom-container">
    <!-- Bottone apertura filtri (solo mobile) -->
    <button type="button" id="mobile-brand-filter-open" class="mobile-brand-filter-btn" title="Filtra Brand">
        <i class="fa-solid fa-sliders"></i>
    </button>
    <!-- Overlay scuro -->
    <div id="mobile-brand-filter-overlay" class="filter-overlay"></div>

    <div class="brands-anchor" id="brands-sidebar">
        <div class="sidebar-header-mobile">
            <h3>Filtri</h3>
            <button type="button" id="mobile-brand-filter-close" class="mobile-filter-close-btn"><i class="fa-solid fa-xmark"></i></button>
        </div>
        <div class="brands-filter-container">
            
            <div class="view-toggles">
                <button class="view-btn active" id="btn-grid" title="Vista a Griglia">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
                </button>
                <button class="view-btn" id="btn-list" title="Vista a Lista">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="8" y1="6" x2="21" y2="6"></line><line x1="8" y1="12" x2="21" y2="12"></line><line x1="8" y1="18" x2="21" y2="18"></line><line x1="3" y1="6" x2="3.01" y2="6"></line><line x1="3" y1="12" x2="3.01" y2="12"></line><line x1="3" y1="18" x2="3.01" y2="18"></line></svg>
                </button>
            </div>

            <div class="custom-dropdown" id="customOriginDropdown">
                <div class="custom-dropdown-selected" id="customOriginSelected">
                    <img src="https://flagcdn.com/w20/un.png" class="flag-icon" alt="All">
                    <span class="dropdown-text">Tutte le Nazioni</span>
                </div>
                <ul class="custom-dropdown-options" id="customOriginOptions">
                    <li data-value="all"><img src="https://flagcdn.com/w20/un.png" class="flag-icon" alt="All"> Tutte le Nazioni</li>
                    <c:forEach var="country" items="${availableCountries}">
                        <c:set var="countryLower" value="${fn:toLowerCase(country)}" />
                        <c:set var="flagCode" value="${not empty countryFlags[countryLower] ? countryFlags[countryLower] : 'un'}" />
                        <li data-value="${countryLower}"><img src="https://flagcdn.com/w20/${flagCode}.png" class="flag-icon" alt="${country}"> ${country}</li>
                    </c:forEach>
                </ul>
            </div>
        </div>
        <ul class="brands-alphabet">
            <c:set var="alphabet" value="0-9,A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R,S,T,U,V,W,X,Y,Z" />
            <c:forEach var="letter" items="${fn:split(alphabet, ',')}">
                <li>
                    <c:choose>
                        <c:when test="${availableLetters.contains(letter)}">
                            <a href="#letter-${letter}" class="link link-${letter}">${letter}</a>
                        </c:when>
                        <c:otherwise>
                            <a class="link link-${letter} disabled">${letter}</a>
                        </c:otherwise>
                    </c:choose>
                </li>
            </c:forEach>
        </ul>
    </div>

    <!-- GRIGLIE DINAMICHE -->

<c:set var="currentLetter" value="" />
    <c:forEach var="brand" items="${allBrands}">
        <c:set var="firstLetter" value="${fn:substring(fn:toUpperCase(brand.nome), 0, 1)}" />
        <c:if test="${firstLetter == '0' || firstLetter == '1' || firstLetter == '2' || firstLetter == '3' || firstLetter == '4' || firstLetter == '5' || firstLetter == '6' || firstLetter == '7' || firstLetter == '8' || firstLetter == '9'}">
            <c:set var="firstLetter" value="0-9" />
        </c:if>
        
        <c:if test="${firstLetter != currentLetter}">
            <c:if test="${not empty currentLetter}">
                </ul> <!-- Chiude la griglia precedente -->
            </c:if>
            
            <div id="letter-${firstLetter}" class="brand-letter-wrapper reveal">
                <span class="brand-letter">${firstLetter}</span>
            </div>
            <ul class="brand-grid reveal">
            <c:set var="currentLetter" value="${firstLetter}" />
        </c:if>
        
        <li class="brand-item" data-name="${fn:toLowerCase(brand.nome)}" data-origin="${not empty brand.paese ? fn:toLowerCase(brand.paese) : 'sconosciuto'}">
            <a href="${pageContext.request.contextPath}/catalogo?brandId=${brand.id}" title="${brand.nome}" style="text-decoration: none; color: inherit; display: block;">
                <div class="custom-card">
                    <div class="custom-card-img-wrap">
                        <img src="${pageContext.request.contextPath}/${brand.urlLogo}" alt="${brand.nome}" loading="lazy">
                    </div>
                    <div class="custom-card-body">
                        <h3 class="custom-card-title">
                            <span>${brand.nome}</span>
                        </h3>
                    </div>
                </div>
            </a>
        </li>
    </c:forEach>
    <c:if test="${not empty currentLetter}">
        </ul>
    </c:if>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const btnGrid = document.getElementById('btn-grid');
        const btnList = document.getElementById('btn-list');
        const brandsGrids = document.querySelectorAll('.brand-grid'); // Prende TUTTE le griglie (una per lettera)

        if (btnGrid && btnList && brandsGrids.length > 0) {
            btnList.addEventListener('click', function() {
                brandsGrids.forEach(grid => grid.classList.add('list-view'));
                btnList.classList.add('active');
                btnGrid.classList.remove('active');
                
                // Forza un piccolo scroll per triggare i parallax observer se alcuni saltano
                window.dispatchEvent(new Event('scroll'));
            });

            btnGrid.addEventListener('click', function() {
                brandsGrids.forEach(grid => grid.classList.remove('list-view'));
                btnGrid.classList.add('active');
                btnList.classList.remove('active');
                
                window.dispatchEvent(new Event('scroll'));
            });
        }
    });
</script>
<jsp:include page="/include/footer.jsp" />

<script>
document.addEventListener("DOMContentLoaded", function() {
    // Gestione apertura/chiusura tendina personalizzata
    const dropdown = document.getElementById('customOriginDropdown');
    const selected = document.getElementById('customOriginSelected');
    const optionsList = document.getElementById('customOriginOptions');
    const options = optionsList.querySelectorAll('li');
    const brandGrids = document.querySelectorAll('.brand-grid');

    if(dropdown) {
        selected.addEventListener('click', function(e) {
            e.stopPropagation();
            dropdown.classList.toggle('active');
        });

        document.addEventListener('click', function(e) {
            if(!dropdown.contains(e.target)) {
                dropdown.classList.remove('active');
            }
        });

        options.forEach(option => {
            option.addEventListener('click', function() {
                // Aggiorna visivamente il filtro selezionato
                const htmlContent = this.innerHTML;
                const value = this.getAttribute('data-value');
                selected.innerHTML = htmlContent;
                dropdown.classList.remove('active');

                // Nasconde/mostra i brand in base alla selezione
                brandGrids.forEach(grid => {
                    let hasVisibleBrands = false;
                    const items = grid.querySelectorAll('.brand-item');
                    
                    items.forEach(item => {
                        if (value === 'all' || item.getAttribute('data-origin') === value) {
                            item.style.display = '';
                            hasVisibleBrands = true;
                        } else {
                            item.style.display = 'none';
                        }
                    });

                    const letterWrapper = grid.previousElementSibling;
                    if (hasVisibleBrands) {
                        grid.style.display = '';
                        if(letterWrapper && letterWrapper.classList.contains('brand-letter-wrapper')) {
                            letterWrapper.style.display = '';
                        }
                    } else {
                        grid.style.display = 'none';
                        if(letterWrapper && letterWrapper.classList.contains('brand-letter-wrapper')) {
                            letterWrapper.style.display = 'none';
                        }
                    }
                });
            });
        });
    }   
    
    // Gestione Sidebar Mobile
    const mobileOpenBtn = document.getElementById('mobile-brand-filter-open');
    const mobileCloseBtn = document.getElementById('mobile-brand-filter-close');
    const mobileOverlay = document.getElementById('mobile-brand-filter-overlay');
    const sidebar = document.getElementById('brands-sidebar');

    if(mobileOpenBtn && mobileCloseBtn && mobileOverlay && sidebar) {
        mobileOpenBtn.addEventListener('click', function() {
            sidebar.classList.add('active');
            mobileOverlay.classList.add('active');
            document.body.style.overflow = 'hidden'; // blocca scroll
        });

        function closeSidebar() {
            sidebar.classList.remove('active');
            mobileOverlay.classList.remove('active');
            document.body.style.overflow = '';
        }

        mobileCloseBtn.addEventListener('click', closeSidebar);
        mobileOverlay.addEventListener('click', closeSidebar);
        
        // Chiudi la sidebar se si clicca su una lettera su mobile
        const letterLinks = sidebar.querySelectorAll('.brands-alphabet li a');
        letterLinks.forEach(link => {
            link.addEventListener('click', function() {
                if (window.innerWidth <= 1024) {
                    closeSidebar();
                }
            });
        });
    }

});
</script>

</body>
</html>
