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

let currentMaxStock = parseInt(document.querySelector('.variant-button.active[data-stock]')?.getAttribute('data-stock')) || 99;

window.updateQty = change => {
    const input = document.getElementById('qtyInputMain');
    if (input) {
        let current = parseInt(input.value) || 1;
        input.value = Math.max(1, Math.min(current + change, currentMaxStock));
    }
};

window.syncFormat = (btn, formatValue, currentPrice, oldPrice, stock) => {
    if (stock != null) currentMaxStock = parseInt(stock) || 99;
    const qtyInput = document.getElementById('qtyInputMain');
    if (qtyInput) qtyInput.value = 1;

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
};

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

window.scrollThumbs = direction => document.getElementById('thumbSlider')?.scrollBy({ top: direction * 150, behavior: 'smooth' });

const checkThumbScroll = () => {
    const slider = document.getElementById('thumbSlider');
    if (!slider) return;

    const needsScroll = slider.scrollHeight > Math.ceil(slider.clientHeight) + 2;
    const fadeTop = document.getElementById('thumbFadeTop');
    const arrowTop = document.getElementById('thumbArrowTop');
    const fadeBottom = document.getElementById('thumbFadeBottom');
    const arrowBottom = document.getElementById('thumbArrowBottom');

    const showTop = slider.scrollTop > 5 && needsScroll;
    if (fadeTop) fadeTop.style.opacity = showTop ? '1' : '0';
    if (arrowTop) { arrowTop.style.opacity = showTop ? '1' : '0'; arrowTop.style.pointerEvents = showTop ? 'auto' : 'none'; }

    const showBottom = needsScroll && (slider.scrollHeight - slider.scrollTop - slider.clientHeight >= 5);
    if (fadeBottom) fadeBottom.style.opacity = showBottom ? '1' : '0';
    if (arrowBottom) { arrowBottom.style.opacity = showBottom ? '1' : '0'; arrowBottom.style.pointerEvents = showBottom ? 'auto' : 'none'; }
};

document.addEventListener('DOMContentLoaded', () => {
    checkThumbScroll();
    const slider = document.getElementById('thumbSlider');
    if (slider) {
        slider.addEventListener('scroll', checkThumbScroll);
        new ResizeObserver(checkThumbScroll).observe(slider);
        
        const mainImg = document.getElementById('mainImage');
        if (mainImg) mainImg.complete ? checkThumbScroll() : mainImg.addEventListener('load', checkThumbScroll);
    }
});

const syncStickyHeight = () => {
    if (window.innerWidth <= 991) return;
    const leftCol = document.querySelector('.product-left-column');
    const rightSticky = document.querySelector('.product-info-column');
    if (leftCol && rightSticky) rightSticky.style.maxHeight = Math.min(leftCol.offsetHeight, window.innerHeight - 130) + 'px';
};

window.addEventListener('load', syncStickyHeight);
window.addEventListener('resize', syncStickyHeight);
document.addEventListener('DOMContentLoaded', () => {
    const leftCol = document.querySelector('.product-left-column');
    if (leftCol) new ResizeObserver(syncStickyHeight).observe(leftCol);
});

document.addEventListener('DOMContentLoaded', () => {
    document.querySelector('.btn-buy-now-custom')?.addEventListener('click', e => {
        e.preventDefault();
        const viewIndex = window.location.pathname.indexOf('/view');
        const basePath = viewIndex !== -1 ? window.location.pathname.substring(0, viewIndex) : '';
        window.location.href = basePath + '/view/carrello.jsp?buyNow=true';
    });

    document.querySelectorAll('.add-to-cart-btn').forEach(btn => {
        btn.addEventListener('click', e => {
            e.preventDefault();
            const navCartIcon = document.getElementById('cartIconBtn');
            if (navCartIcon) {
                navCartIcon.classList.remove('cart-bounce');
                void navCartIcon.offsetWidth; 
                navCartIcon.classList.add('cart-bounce');
            }
        });
    });
});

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
            readMoreBtn.textContent = descWrapper.classList.contains('expanded') ? 'Leggi meno' : 'Leggi di più';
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


