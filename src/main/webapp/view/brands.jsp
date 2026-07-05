<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profumeria G2 - Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
    <link rel="stylesheet" href="/css/footer.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/brands.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<jsp:include page="/include/header.jsp" />

<section class="brands-hero">
    <h1 class="brands-hero-title">I Maestri Profumieri</h1>
    <p class="brands-hero-subtitle">Una selezione curata delle maison piÃ¹ prestigiose al mondo.</p>
</section>
<div class="custom-container">
    <div class="brands-anchor">
        <div class="brands-filter-container" style="display:flex; align-items:center; gap:15px; justify-content:flex-end;">
            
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
                    <li data-value="francia"><img src="https://flagcdn.com/w20/fr.png" class="flag-icon" alt="Francia"> Francia</li>
                    <li data-value="italia"><img src="https://flagcdn.com/w20/it.png" class="flag-icon" alt="Italia"> Italia</li>
                    <li data-value="oman"><img src="https://flagcdn.com/w20/om.png" class="flag-icon" alt="Oman"> Oman</li>
                    <li data-value="spagna"><img src="https://flagcdn.com/w20/es.png" class="flag-icon" alt="Spagna"> Spagna</li>
                    <li data-value="svezia"><img src="https://flagcdn.com/w20/se.png" class="flag-icon" alt="Svezia"> Svezia</li>
                    <li data-value="arabiasaudita"><img src="https://flagcdn.com/w20/sa.png" class="flag-icon" alt="Arabia Saudita"> Arabia Saudita</li>
                    <li data-value="usa"><img src="https://flagcdn.com/w20/us.png" class="flag-icon" alt="USA"> Stati Uniti</li>
                </ul>
            </div>
        </div>
        <ul class="brands-alphabet">
            <li><a href="#anchor-A" class="link link-A">A</a></li>
            <li><a href="#anchor-B" class="link link-B">B</a></li>
            <li><a href="#anchor-C" class="link link-C">C</a></li>
            <li><a href="#anchor-D" class="link link-D">D</a></li>
            <li><a href="#anchor-E" class="link link-E">E</a></li>
            <li><a href="#anchor-F" class="link link-F">F</a></li>
            <li><a href="#anchor-G" class="link link-G">G</a></li>
            <li><a href="#anchor-H" class="link link-H">H</a></li>
            <li><a href="#anchor-I" class="link link-I">I</a></li>
            <li><a href="#anchor-J" class="link link-J">J</a></li>
            <li><a href="#anchor-K" class="link link-K">K</a></li>
            <li><a href="#anchor-L" class="link link-L">L</a></li>
            <li><a href="#anchor-M" class="link link-M">M</a></li>
            <li><a href="#anchor-N" class="link link-N">N</a></li>
            <li><a href="#anchor-O" class="link link-O">O</a></li>
            <li><a href="#anchor-P" class="link link-P">P</a></li>
            <li><a href="#anchor-Q" class="link link-Q disabled">Q</a></li>
            <li><a href="#anchor-R" class="link link-R">R</a></li>
            <li><a href="#anchor-S" class="link link-S">S</a></li>
            <li><a href="#anchor-T" class="link link-T">T</a></li>
            <li><a href="#anchor-U" class="link link-U">U</a></li>
            <li><a href="#anchor-V" class="link link-V disabled">V</a></li>
            <li><a href="#anchor-W" class="link link-W">W</a></li>
            <li><a href="#anchor-X" class="link link-X">X</a></li>
            <li><a href="#anchor-Y" class="link link-Y disabled">Y</a></li>
            <li><a href="#anchor-Z" class="link link-Z disabled">Z</a></li>
            <li><a href="#anchor-0-9" class="link link-0-9">0-9</a></li>
        </ul>
    </div>

    <!-- MAIN GRIDS -->
    <div id="letter-09" class="brand-letter-wrapper reveal">
        <span class="brand-letter">0-9</span>
    </div>

    <ul class="brand-grid reveal">
        <li class="brand-item" data-name="19-69" data-origin="svezia">
            <div class="custom-card">
                <p class="custom-card-meta">3 prodotti</p>
                <div class="custom-card-img-wrap">
                    <img src="${pageContext.request.contextPath}/images/brands/b3554.jpg" alt="19-69" loading="lazy">
                </div>
                <div class="custom-card-body">
                    <h3 class="custom-card-title">
                        <a href="#" title="19-69"><span>19-69</span></a>
                    </h3>
                </div>
            </div>
        </li>
        <li class="brand-item" data-name="27 87" data-origin="spagna">
            <div class="custom-card">
                <div class="custom-card-img-wrap">
                    <img src="${pageContext.request.contextPath}/images/brands/b2670.jpg" alt="27 87" loading="lazy">
                </div>
                <div class="custom-card-body">
                    <h3 class="custom-card-title">
                        <a href="#" title="27 87"><span>27 87</span></a>
                    </h3>
                </div>
            </div>
        </li>
    </ul>

    <div id="letter-A" class="brand-letter-wrapper reveal">
        <span class="brand-letter">A</span>
    </div>

    <ul class="brand-grid reveal">
        <li class="brand-item" data-name="abdul samad al qurashi" data-origin="arabiasaudita">
            <div class="custom-card">
                <p class="custom-card-meta">3 prodotti</p>
                <div class="custom-card-img-wrap">
                    <img src="${pageContext.request.contextPath}/images/brands/b1716.jpg" alt="Abdul Samad Al Qurashi" loading="lazy">
                </div>
                <div class="custom-card-body">
                    <h3 class="custom-card-title">
                        <a href="#" title="Abdul Samad Al Qurashi"><span>Abdul Samad Al Qurashi</span></a>
                    </h3>
                </div>
            </div>
        </li>

        <li class="brand-item" data-name="abercrombie  fitch" data-origin="usa">
            <div class="custom-card">
                <div class="custom-card-img-wrap">
                    <img src="${pageContext.request.contextPath}/images/brands/b384.jpg" alt="Abercrombie & Fitch" loading="lazy">
                </div>
                <div class="custom-card-body">
                    <h3 class="custom-card-title">
                        <a href="#" title="Abercrombie & Fitch"><span>Abercrombie & Fitch</span></a>
                    </h3>
                </div>
            </div>
        </li>

        <li class="brand-item" data-name="acqua di parma" data-origin="italia">
            <div class="custom-card">
                <div class="custom-card-img-wrap">
                    <img src="${pageContext.request.contextPath}/images/brands/b184.jpg" alt="Acqua di Parma" loading="lazy">
                </div>
                <div class="custom-card-body">
                    <h3 class="custom-card-title">
                        <a href="#" title="Acqua di Parma"><span>Acqua di Parma</span></a>
                    </h3>
                </div>
            </div>
        </li>

        <li class="brand-item" data-name="amouage" data-origin="oman">
            <div class="custom-card">
                <div class="custom-card-img-wrap">
                    <img src="${pageContext.request.contextPath}/images/brands/b122.jpg" alt="Amouage" loading="lazy">
                </div>
                <div class="custom-card-body">
                    <h3 class="custom-card-title">
                        <a href="#" title="Amouage"><span>Amouage</span></a>
                    </h3>
                </div>
            </div>
        </li>

        <li class="brand-item" data-name="antonio banderas" data-origin="spagna">
            <div class="custom-card">
                <div class="custom-card-img-wrap">
                    <img src="${pageContext.request.contextPath}/images/brands/b5.jpg" alt="Antonio Banderas" loading="lazy">
                </div>
                <div class="custom-card-body">
                    <h3 class="custom-card-title">
                        <a href="#" title="Antonio Banderas"><span>Antonio Banderas</span></a>
                    </h3>
                </div>
            </div>
        </li>
    </ul>

    <div id="letter-B" class="brand-letter-wrapper reveal">
        <span class="brand-letter">B</span>
    </div>

    <ul class="brand-grid reveal">
        <li class="brand-item" data-name="bdk parfums" data-origin="francia">
            <div class="custom-card">
                <div class="custom-card-img-wrap">
                    <img src="${pageContext.request.contextPath}/images/brands/b2768.jpg" alt="BDK Parfums" loading="lazy">
                </div>
                <div class="custom-card-body">
                    <h3 class="custom-card-title">
                        <a href="#" title="BDK Parfums"><span>BDK Parfums</span></a>
                    </h3>
                </div>
            </div>
        </li>

        <li class="brand-item" data-name="bvlgari" data-origin="italia">
            <div class="custom-card">
                <div class="custom-card-img-wrap">
                    <img src="${pageContext.request.contextPath}/images/brands/b14.jpg" alt="Bvlgari" loading="lazy">
                </div>
                <div class="custom-card-body">
                    <h3 class="custom-card-title">
                        <a href="#" title="Bvlgari"><span>Bvlgari</span></a>
                    </h3>
                </div>
            </div>
        </li>

        <li class="brand-item" data-name="byredo" data-origin="svezia">
            <div class="custom-card">
                <div class="custom-card-img-wrap">
                    <img src="${pageContext.request.contextPath}/images/brands/b390.jpg" alt="Byredo" loading="lazy">
                </div>
                <div class="custom-card-body">
                    <h3 class="custom-card-title">
                        <a href="#" title="Byredo"><span>Byredo</span></a>
                    </h3>
                </div>
            </div>
        </li>
    </ul>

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
    
});
</script>

</body>
</html>
