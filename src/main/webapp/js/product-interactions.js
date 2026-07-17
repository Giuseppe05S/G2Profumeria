window.cambiaImmagine = elemento => {
    const mainImage = document.getElementById('mainImage');
    if (mainImage) mainImage.src = elemento.src;
    document.querySelectorAll('.thumb').forEach(t => t.classList.remove('active'));
    elemento.classList.add('active');
};

window.matchGalleryHeight = () => {
    const mainImg = document.getElementById('mainImage');
    const sliderContainer = document.querySelector('.thumb-slider-container');
    if (mainImg && sliderContainer) sliderContainer.style.height = window.innerWidth > 768 ? mainImg.offsetHeight + 'px' : 'auto';
};
window.addEventListener('load', matchGalleryHeight);
window.addEventListener('resize', matchGalleryHeight);
document.getElementById('mainImage')?.addEventListener('load', matchGalleryHeight);

const initImageZoom = () => {
    const container = document.querySelector('.main-image-container');
    const img = document.getElementById('mainImage');
    if (!container || !img) return;

    img.style.transition = 'transform 0.15s ease-out';

    container.addEventListener('mousemove', e => {
        const rect = container.getBoundingClientRect();
        const xPercent = ((e.clientX - rect.left) / rect.width) * 100;
        const yPercent = ((e.clientY - rect.top) / rect.height) * 100;
        img.style.transformOrigin = xPercent + '% ' + yPercent + '%';
        img.style.transform = 'scale(   2.2)';
    });

    container.addEventListener('mouseleave', () => {
        img.style.transformOrigin = 'center center';
        img.style.transform = 'scale(1)';
        img.style.transition = 'transform 0.5s ease-out';
    });
    
    container.addEventListener('mouseenter', () => img.style.transition = 'transform 0.15s ease-out');
};
document.addEventListener('DOMContentLoaded', initImageZoom);


/* Logica Carosello Collezione */
const dragCarousel = document.getElementById('collectionCarousel');

if (dragCarousel) {
    window.updateCarouselArrows = () => {
        const prevBtn = dragCarousel.parentElement.querySelector('.carousel-prev');
        const nextBtn = dragCarousel.parentElement.querySelector('.carousel-next');
        if (prevBtn) prevBtn.style.display = dragCarousel.scrollLeft <= 10 ? 'none' : 'flex';
        if (nextBtn) nextBtn.style.display = dragCarousel.scrollLeft + dragCarousel.clientWidth >= dragCarousel.scrollWidth - 10 ? 'none' : 'flex';
    };

    dragCarousel.addEventListener('scroll', updateCarouselArrows);
    window.addEventListener('resize', updateCarouselArrows);
    setTimeout(updateCarouselArrows, 100);
}

window.scrollCarousel = direction => {
    if (dragCarousel) {
        dragCarousel.style.scrollBehavior = 'smooth';
        dragCarousel.scrollLeft += direction * 285;
    }
};

window.toggleReadMore = (wrapperId, btn) => {
    const wrapper = document.getElementById(wrapperId);
    if (wrapper) {
        wrapper.classList.toggle('expanded');
        btn.innerHTML = wrapper.classList.contains('expanded') ? 'Riduci' : 'Leggi di pi&ugrave;';
    }
};

const getAvailableStock = (btn) => {
    const stockAttr = btn?.getAttribute('data-stock');
    const totalStock = stockAttr != null ? parseInt(stockAttr) : 99;
    const idFormato = btn?.getAttribute('data-id-formato');
    let qtyInCart = 0;
    if (idFormato) {
        const cartItem = document.querySelector(`.cart-mini-item[data-id-formato="${idFormato}"]`);
        if (cartItem) {
            qtyInCart = parseInt(cartItem.getAttribute('data-qty')) || 0;
        }
    }
    return Math.max(0, totalStock - qtyInCart);
};

window.updateButtonsState = () => {
    const activeBtn = document.querySelector('.variant-button.active[data-stock]');
    if (!activeBtn) return;
    
    const stockAttr = activeBtn.getAttribute('data-stock');
    const totalStock = stockAttr != null ? parseInt(stockAttr) : 99;
    const currentMaxStock = getAvailableStock(activeBtn);
    
    const addToCartBtns = document.querySelectorAll('.btn-add-cart-custom');
    const buyNowBtns = document.querySelectorAll('.btn-buy-now-custom');
    
    if (currentMaxStock <= 0) {
        addToCartBtns.forEach(btn => {
            btn.disabled = true;
            btn.style.opacity = '0.5';
            btn.style.cursor = 'not-allowed';
            if (totalStock > 0) {
                btn.textContent = "HAI GIÀ LA QUANTITÀ MASSIMA DISPONIBILE NEL CARRELLO";
                btn.style.fontSize = '0.75rem';
                btn.style.lineHeight = '1.2';
            } else {
                btn.textContent = "ESAURITO";
                btn.style.fontSize = '';
                btn.style.lineHeight = '';
            }
        });
        buyNowBtns.forEach(btn => {
            btn.disabled = true;
            btn.style.opacity = '0.5';
            btn.style.cursor = 'not-allowed';
        });
    } else {
        addToCartBtns.forEach(btn => {
            btn.disabled = false;
            btn.style.opacity = '';
            btn.style.cursor = '';
            btn.textContent = "Aggiungi al carrello";
            btn.style.fontSize = '';
            btn.style.lineHeight = '';
        });
        buyNowBtns.forEach(btn => {
            btn.disabled = false;
            btn.style.opacity = '';
            btn.style.cursor = '';
        });
    }
};

let currentMaxStock = getAvailableStock(document.querySelector('.variant-button.active[data-stock]'));

window.updateQty = change => {
    const input = document.getElementById('qtyInputMain');
    const activeBtn = document.querySelector('.variant-button.active[data-stock]');
    if (activeBtn) currentMaxStock = getAvailableStock(activeBtn);
    
    if (input) {
        input.max = currentMaxStock;
        let current = parseInt(input.value) || 0;
        let newVal = current + change;
        if (currentMaxStock === 0) {
            newVal = 0;
        } else {
            newVal = Math.max(1, Math.min(newVal, currentMaxStock));
        }
        input.value = newVal;
    }
    window.updateButtonsState();
};

window.syncFormat = (btn, formatValue, currentPrice, oldPrice, stock) => {
    if (btn) {
        currentMaxStock = getAvailableStock(btn);
    } else if (stock != null) {
        currentMaxStock = parseInt(stock) || 99;
    }
    
    const qtyInput = document.getElementById('qtyInputMain');
    if (qtyInput) {
        qtyInput.max = currentMaxStock;
        qtyInput.value = currentMaxStock > 0 ? 1 : 0;
    }

    const mainBtns = document.querySelectorAll('.variant-button');
    mainBtns.forEach(b => b.classList.remove('active'));
    btn?.classList.add('active');
    
    mainBtns.forEach(b => {
        const text = b.textContent.trim();
        if (text.startsWith(formatValue + ' ML') || text.includes(' ' + formatValue + ' ML') || text === formatValue + ' ML') b.classList.add('active');
    });

    const formInput = document.getElementById('formato-input');
    if (formInput) formInput.value = formatValue;

    const priceStr = '&euro; ' + currentPrice;
    const mainPrice = document.getElementById('mainPriceDisplay');
    if (mainPrice) mainPrice.innerHTML = priceStr;
    const stickyPrice = document.getElementById('stickyPriceDisplay');
    if (stickyPrice) stickyPrice.innerHTML = priceStr;
    
    const oldPriceDisplay = document.getElementById('oldPriceDisplay');
    const discountBadge = document.getElementById('discountBadge');
    const discountValue = document.getElementById('discountValue');
    
    if (oldPrice && oldPrice.trim() !== '') {
        if (oldPriceDisplay) {
            oldPriceDisplay.innerHTML = '&euro; ' + oldPrice;
            oldPriceDisplay.style.display = 'inline-block';
        }
        let cp = parseFloat(currentPrice.replace(',', '.'));
        let op = parseFloat(oldPrice.replace(',', '.'));
        if (op > 0 && cp < op) {
            if (discountBadge && discountValue) {
                discountValue.innerHTML = ((1 - (cp / op)) * 100).toFixed(0) + '%';
                discountBadge.style.display = 'flex';
            }
        }
    } else {
        if (oldPriceDisplay) oldPriceDisplay.style.display = 'none';
        if (discountBadge) discountBadge.style.display = 'none';
    }
    
    const mainData = document.getElementById('mainProductCardData');
    if (mainData) {
        mainData.setAttribute('data-format', formatValue + ' ML');
        mainData.setAttribute('data-price', currentPrice);
    }
    const stickyData = document.getElementById('stickyProductData');
    if (stickyData) {
        stickyData.setAttribute('data-format', formatValue + ' ML');
        stickyData.setAttribute('data-price', currentPrice);
    }
    
    window.updateButtonsState();
};

document.addEventListener('DOMContentLoaded', () => {
    window.updateButtonsState();
    
    document.querySelector('.btn-buy-now-custom')?.addEventListener('click', e => {
        e.preventDefault();
        const viewIndex = window.location.pathname.indexOf('/view');
        const basePath = viewIndex !== -1 ? window.location.pathname.substring(0, viewIndex) : '';
        window.location.href = basePath + '/view/carrello.jsp?buyNow=true';
    });

    document.querySelectorAll('.add-to-cart-btn').forEach(btn => {
        btn.addEventListener('click', e => {
            const navCartIcon = document.getElementById('cartIconBtn');
            if (navCartIcon) {
                navCartIcon.classList.remove('cart-bounce');
                void navCartIcon.offsetWidth; 
                navCartIcon.classList.add('cart-bounce');
            }
        });
    });
});

/* Logica Tab Orizzontali */
window.openTab = (tabId, btnElement) => {
    document.querySelectorAll('.tab-content').forEach(content => {
        content.style.display = 'none';
        content.classList.remove('active');
    });
    document.querySelectorAll('.tab-btn').forEach(btn => btn.classList.remove('active'));

    const selectedTab = document.getElementById(tabId);
    if (selectedTab) {
        selectedTab.style.display = 'block';
        setTimeout(() => selectedTab.classList.add('active'), 10);
    }
    btnElement?.classList.add('active');
};

/* Logica Modali Aggiuntivi */
window.openAddonModal = modalId => {
    const modal = document.getElementById(modalId);
    if (modal) {
        modal.classList.add('active');
        document.body.style.overflow = 'hidden';
    }
};

window.closeAddonModal = modalId => {
    const modal = document.getElementById(modalId);
    if (modal) {
        modal.classList.remove('active');
        document.body.style.overflow = '';
    }
};

window.scrollMiniSlider = direction => {
    const container = document.getElementById('miniSliderContainer');
    if (container) container.scrollBy({ left: direction * (container.querySelector('div').offsetWidth + 15), behavior: 'smooth' });
};

const updateMiniSliderUI = () => {
    const container = document.getElementById('miniSliderContainer');
    const leftArrow = document.getElementById('miniSliderLeftArrow');
    const rightArrow = document.getElementById('miniSliderRightArrow');
    const dotsContainer = document.getElementById('miniSliderDots');
    
    if (!container || !leftArrow || !rightArrow || !dotsContainer) return;
    
    const maxScrollLeft = container.scrollWidth - container.clientWidth;
    const showLeft = container.scrollLeft > 5;
    leftArrow.style.opacity = showLeft ? '1' : '0';
    leftArrow.style.pointerEvents = showLeft ? 'auto' : 'none';
    
    const showRight = container.scrollLeft < maxScrollLeft - 5;
    rightArrow.style.opacity = showRight ? '1' : '0';
    rightArrow.style.pointerEvents = showRight ? 'auto' : 'none';
    
    const items = container.querySelectorAll(':scope > div');
    if (!items.length) return;
    
    const itemWidth = items[0].offsetWidth + 15;
    const steps = Math.max(1, items.length - Math.round(container.clientWidth / itemWidth) + 1);
    const currentStep = Math.min(Math.round(container.scrollLeft / itemWidth), steps - 1);
    
    dotsContainer.innerHTML = '';
    for (let i = 0; i < steps; i++) {
        const dot = document.createElement('div');
        dot.className = 'mini-slider-dot' + (i === currentStep ? ' active' : '');
        dot.onclick = () => container.scrollTo({ left: i * itemWidth, behavior: 'smooth' });
        dotsContainer.appendChild(dot);
    }
};

document.addEventListener('DOMContentLoaded', () => {
    const container = document.getElementById('miniSliderContainer');
    if (container) {
        container.addEventListener('scroll', updateMiniSliderUI);
        setTimeout(updateMiniSliderUI, 100);
        window.addEventListener('resize', updateMiniSliderUI);
    }
});



document.addEventListener('DOMContentLoaded', () => {
    const readMoreBtn = document.getElementById('readMoreBtn');
    const descWrapper = document.getElementById('descWrapper');
    if (readMoreBtn && descWrapper) {
        readMoreBtn.addEventListener('click', () => {
            descWrapper.classList.toggle('expanded');
            readMoreBtn.textContent = descWrapper.classList.contains('expanded') ? 'Leggi meno' : 'Leggi di piÃ¹';
        });
    }
});

window.scrollSimilarCarousel = direction => {
    const track = document.getElementById('similarCarouselTrack');
    if (track) {
        track.style.scrollBehavior = 'smooth';
        track.scrollLeft += direction * 285;
    }
};

document.addEventListener('DOMContentLoaded', () => {
    const bannerContainer = document.getElementById('brandBannersContainer');
    if (!bannerContainer) return;

    const slides = bannerContainer.querySelectorAll('.brand-banner-slide');
    if (slides.length > 1) {
        const fallback = document.getElementById('fallbackBrandBanner');
        if (fallback) fallback.style.display = 'none';

        let currentIndex = 0;
        setInterval(() => {
            slides[currentIndex].classList.remove('active');
            currentIndex = (currentIndex + 1) % slides.length;
            slides[currentIndex].classList.add('active');
        }, 4000);
    } else if (slides.length === 1) {
        const fallback = document.getElementById('fallbackBrandBanner');
        if (fallback) fallback.style.display = 'none';
    }
});




// Gestione della maschera di dissolvenza sulle miniature
document.addEventListener('DOMContentLoaded', () => {
    const slider = document.querySelector('.thumb-slider');
    const container = document.querySelector('.thumb-slider-container');
    
    if (slider && container) {
        const updateMask = () => {
            // Controlla se il contenitore è scrollabile in verticale (desktop) o orizzontale (mobile)
            const isVertical = slider.scrollHeight > slider.clientHeight;
            const isHorizontal = slider.scrollWidth > slider.clientWidth;
            
            if (!isVertical && !isHorizontal) {
                // Non ci sono abbastanza immagini per lo scroll, rimuovi tutte le maschere
                container.classList.remove('mask-bottom', 'mask-top', 'mask-both');
                return;
            }
            
            let pos, max;
            if (isVertical) {
                pos = slider.scrollTop;
                max = slider.scrollHeight - slider.clientHeight;
            } else {
                pos = slider.scrollLeft;
                max = slider.scrollWidth - slider.clientWidth;
            }
            
            // Margine di errore di 2px per i decimali di scroll
            const atStart = pos <= 2;
            const atEnd = pos >= max - 2;
            
            container.classList.remove('mask-bottom', 'mask-top', 'mask-both');
            
            if (atStart && !atEnd) {
                container.classList.add('mask-bottom');
            } else if (!atStart && atEnd) {
                container.classList.add('mask-top');
            } else if (!atStart && !atEnd) {
                container.classList.add('mask-both');
            }
        };

        // Aggiorna la maschera al caricamento, al ridimensionamento della finestra e allo scroll
        updateMask();
        slider.addEventListener('scroll', updateMask, { passive: true });
        window.addEventListener('resize', updateMask);
    }
});
