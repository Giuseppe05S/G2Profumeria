document.addEventListener('DOMContentLoaded', () => {
    // --- HEADER GLASSMORPHISM MANAGEMENT ---
    const header = document.querySelector('header');
    window.addEventListener('scroll', () => header?.classList.toggle('scrolled', window.scrollY > 30));

    // --- DOM ELEMENTS ---
    const sideCart = document.getElementById('sideCart');
    const sideWishlist = document.getElementById('sideWishlist');
    const cartOverlay = document.getElementById('cartOverlay');

    // --- SEARCH OVERLAY ---
    const overlaySearchInput = document.getElementById('overlaySearchInput');
    document.getElementById('openSearchOverlayBtn')?.addEventListener('click', e => {
        e.preventDefault();
        document.body.classList.add('search-active');
        setTimeout(() => overlaySearchInput?.focus(), 100);
    });
    document.getElementById('closeSearchOverlay')?.addEventListener('click', e => {
        e.preventDefault();
        document.body.classList.remove('search-active');
    });
    
    document.getElementById('overlayCartBtn')?.addEventListener('click', e => { e.preventDefault(); document.body.classList.remove('search-active'); openMenu(sideCart); });
    document.getElementById('overlayWishlistBtn')?.addEventListener('click', e => { e.preventDefault(); document.body.classList.remove('search-active'); openMenu(sideWishlist); });

    // --- GESTIONE MENU LATERALI ---
    const openMenu = menu => {
        if (!menu) return;
        menu.classList.add('open');
        cartOverlay?.classList.add('active');
        document.body.style.overflow = 'hidden';
    };

    const closeAllMenus = () => {
        sideCart?.classList.remove('open');
        sideWishlist?.classList.remove('open');
        cartOverlay?.classList.remove('active');
        document.body.style.overflow = '';
        
        if (window.location.pathname.includes('/carrello')) {
            window.location.reload();
        }
    };

    document.getElementById('cartIconBtn')?.addEventListener('click', e => { e.preventDefault(); openMenu(sideCart); });
    document.getElementById('wishlistIconBtn')?.addEventListener('click', e => { e.preventDefault(); openMenu(sideWishlist); });
    
    document.getElementById('closeCartBtn')?.addEventListener('click', closeAllMenus);
    document.getElementById('closeWishlistBtn')?.addEventListener('click', closeAllMenus);
    cartOverlay?.addEventListener('click', closeAllMenus);

    // Order Note Drawer Logic (UI Only)
    const noteDrawer = document.getElementById('orderNoteDrawer');
    document.querySelector('.cart-order-note')?.addEventListener('click', () => noteDrawer?.classList.add('open'));
    document.getElementById('saveOrderNoteBtn')?.addEventListener('click', () => {
        noteDrawer?.classList.remove('open');
        const note = document.getElementById('orderNoteText')?.value || '';
        const formData = new URLSearchParams({ action: 'saveNote', note: note });
        fetch(window.contextPath + '/cart-ajax', {
            method: 'POST',
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: formData.toString()
        }).catch(err => console.error("Error saving note", err));
    });
    document.getElementById('cancelOrderNoteBtn')?.addEventListener('click', () => noteDrawer?.classList.remove('open'));

    // --- POP-DOWN NOTIFICATION ---
    const cartNotificationBanner = document.getElementById('cartNotificationBanner');
    const cartNotificationImg = document.getElementById('cartNotificationImg');
    let notificationTimeout;

    const showCartNotification = imageSrc => {
        if (!cartNotificationBanner) return;
        if (cartNotificationImg && imageSrc) cartNotificationImg.src = imageSrc;

        cartNotificationBanner.classList.add('show');
        clearTimeout(notificationTimeout);
        notificationTimeout = setTimeout(() => cartNotificationBanner.classList.remove('show'), 4000);
    };

    document.getElementById('cartNotificationRemove')?.addEventListener('click', () => cartNotificationBanner?.classList.remove('show'));
    document.getElementById('cartNotificationOpen')?.addEventListener('click', () => {
        cartNotificationBanner?.classList.remove('show');
        openMenu(document.getElementById('sideCart'));
    });

    // --- EVENT DELEGATION PER INTERAZIONI UI CARDS ---
    document.addEventListener('click', e => {
        const addToCartBtn = e.target.closest('.add-to-cart-btn') || e.target.closest('.cart-carousel-add-btn');
        if (addToCartBtn) {
            let imgSrc = '/Project_G2Profumeria/images/profumo-base.jpg';
            const card = addToCartBtn.closest('.product-card') || addToCartBtn.closest('.collection-product-footer');
            
            if (card) {
                imgSrc = card.dataset.image || card.querySelector('img')?.src || imgSrc;
            } else {
                const mainCard = document.getElementById('mainProductCardData');
                imgSrc = mainCard?.dataset.image || (document.querySelector('.main-image') || document.querySelector('.main-image-container img'))?.src || imgSrc;
            }

            showCartNotification(imgSrc);
            
            const cartIconBtn = document.getElementById('cartIconBtn');
            if (cartIconBtn) {
                cartIconBtn.classList.remove('icon-bounce');
                void cartIconBtn.offsetWidth;
                cartIconBtn.classList.add('icon-bounce');
                setTimeout(() => cartIconBtn.classList.remove('icon-bounce'), 600);
            }
        }
    });

    // --- GENERIC CAROUSEL LOGIC ---
    const scrollCarouselGeneric = (btn, direction) => {
        const track = btn.closest('.carousel-wrapper, .js-carousel-wrapper')?.querySelector('.carousel-track');
        if (track) {
            track.style.scrollBehavior = 'smooth';
            track.scrollLeft += direction * (track.firstElementChild?.offsetWidth + 15 || 285);
        }
    };

    document.querySelectorAll('.carousel-wrapper, .js-carousel-wrapper').forEach(wrapper => {
        const track = wrapper.querySelector('.carousel-track');
        const prevBtn = wrapper.querySelector('.carousel-prev');
        const nextBtn = wrapper.querySelector('.carousel-next');
        
        if (track) {
            const updateArrows = () => {
                if (prevBtn) {
                    const showPrev = Math.round(track.scrollLeft) > 60;
                    prevBtn.style.opacity = showPrev ? '1' : '0';
                    prevBtn.style.pointerEvents = showPrev ? 'auto' : 'none';
                }
                if (nextBtn) {
                    const isEnd = Math.ceil(track.scrollLeft + track.clientWidth) >= track.scrollWidth - 10;
                    nextBtn.style.opacity = isEnd ? '0' : '1';
                    nextBtn.style.pointerEvents = isEnd ? 'none' : 'auto';
                }
            };
            
            track.addEventListener( 'scroll', updateArrows);
            window.addEventListener('resize', updateArrows);
            
            prevBtn?.addEventListener('click', () => scrollCarouselGeneric(prevBtn, -1));
            nextBtn?.addEventListener('click', () => scrollCarouselGeneric(nextBtn, 1));
            setTimeout(updateArrows, 100);
        }
    });

    // --- GESTIONE HOVER IMMAGINI SLIDESHOW SULLE PRODUCT CARDS ---
    window.initProductCardsHover?.();
});

window.initProductCardsHover = () => {
    document.querySelectorAll('.product-card').forEach(card => {
        if (card.dataset.slideshowInit === 'true') return;
        card.dataset.slideshowInit = 'true';

        const imageContainer = card.querySelector('.product-image');
        const slides = imageContainer?.querySelectorAll('.img-slide');
        const progressBars = imageContainer?.querySelectorAll('.progress-bar');
        
        if (!slides || slides.length <= 1) return;
        
        let slideInterval, currentSlide = 0;
        
        const goToSlide = index => {
            slides.forEach(s => s.classList.remove('slide-active'));
            progressBars.forEach(pb => {
                pb.classList.remove('active');
                const p = pb.querySelector('.progress');
                p.style.width = '0%';
                p.style.transition = 'none';
            });
            
            slides[index].classList.add('slide-active');
            progressBars[index].classList.add('active');
            
            void progressBars[index].offsetWidth;
            const prog = progressBars[index].querySelector('.progress');
            prog.style.transition = 'width 2s linear';
            prog.style.width = '100%';
            currentSlide = index;
        };
    
        const startSlideshow = () => {
            // Disabilita lo slideshow automatico su tablet e smartphone
            if (window.matchMedia("(max-width: 1024px)").matches) return;

            const barsContainer = imageContainer.querySelector('.card-progress-bars');
            if (barsContainer) barsContainer.style.opacity = '1';
            
            goToSlide(0);
            slideInterval = setInterval(() => goToSlide((currentSlide + 1) % slides.length), 2000);
        };
    
        const stopSlideshow = () => {
            clearInterval(slideInterval);
            slideInterval = null;
            
            const barsContainer = imageContainer.querySelector('.card-progress-bars');
            if (barsContainer) barsContainer.style.opacity = '0';
            
            slides.forEach(s => s.classList.remove('slide-active'));
            progressBars.forEach(pb => {
                pb.classList.remove('active');
                const p = pb.querySelector('.progress');
                p.style.width = '0%';
                p.style.transition = 'none';
            });
            
            slides[0].classList.add('slide-active');
            currentSlide = 0;
        };
    
        imageContainer.addEventListener('mouseenter', startSlideshow);
        imageContainer.addEventListener('mouseleave', stopSlideshow);
        imageContainer.addEventListener('touchstart', () => { if (!slideInterval) startSlideshow(); }, {passive: true});
    });
};

