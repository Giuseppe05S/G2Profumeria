// Interazioni del Checkout

function toggleNewAddressForm(show) {
    const form = document.getElementById('newAddressForm');
    if (form) {
        form.style.display = show ? 'block' : 'none';
        
        // Imposta i campi come required o no in base alla visibilita
        const inputs = form.querySelectorAll('input');
        inputs.forEach(input => {
            if (show) {
                input.setAttribute('required', 'required');
            } else {
                input.removeAttribute('required');
            }
        });
    }

    // Gestione classe active per le card
    document.querySelectorAll('.address-card').forEach(card => {
        const radio = card.querySelector('input[type="radio"]');
        if (radio && radio.checked) {
            card.classList.add('active');
        } else {
            card.classList.remove('active');
        }
    });
}

document.addEventListener("DOMContentLoaded", function() {
    
    const checkoutForm = document.getElementById('checkoutForm');
    if (checkoutForm) {
        checkoutForm.addEventListener('submit', function(e) {
            let isValid = true;
            
            // Controlla quale indirizzo è selezionato
            const selectedRadio = document.querySelector('input[name="id_indirizzo"]:checked');
            const isNewAddress = !selectedRadio || selectedRadio.value === 'nuovo';

            if (isNewAddress) {
                const requiredFields = ['indirizzo', 'citta', 'cap', 'paese'];
                requiredFields.forEach(id => {
                    const el = document.getElementById(id);
                    if (el) {
                        let valid = false;
                        const val = el.value.trim();
                        if (id === 'indirizzo') valid = val.length >= 5;
                        else if (id === 'citta') valid = /^[a-zA-Z\u00C0-\u017F\s']{2,50}$/.test(val);
                        else if (id === 'cap') valid = /^\d{5}$/.test(val);
                        else if (id === 'paese') valid = /^[a-zA-Z\u00C0-\u017F\s']{2,50}$/.test(val);

                        if (!valid) {
                            el.parentElement.style.borderColor = 'red';
                            isValid = false;
                        } else {
                            el.parentElement.style.borderColor = '#d9d9d9';
                        }
                    }
                });

                if (!isValid) {
                    if (window.CustomModal) {
                        window.CustomModal.show('Errore', 'Compila correttamente tutti i campi del nuovo indirizzo.', 'error');
                    } else {
                        alert("Compila correttamente tutti i campi del nuovo indirizzo.");
                    }
                }
            }

            // Validazione Carta di Credito
            const cardNumber = document.getElementById('cardNumber');
            const cardExpiry = document.getElementById('cardExpiry');
            const cardCvv = document.getElementById('cardCvv');
            const nameOnCard = document.getElementById('cardName');

            let ccValid = true;
            if (cardNumber && !cardNumber.value.replace(/\s+/g, '').match(/^\d{16}$/)) ccValid = false;
            if (cardCvv && !cardCvv.value.match(/^\d{3,4}$/)) ccValid = false;
            if (nameOnCard && !nameOnCard.value.trim()) ccValid = false;
            
            if (cardExpiry) {
                const match = cardExpiry.value.match(/^(0[1-9]|1[0-2])\/(\d{2})$/);
                if (!match) {
                    ccValid = false;
                } else {
                    const month = parseInt(match[1], 10);
                    const year = parseInt("20" + match[2], 10);
                    const today = new Date();
                    const currentMonth = today.getMonth() + 1;
                    const currentYear = today.getFullYear();
                    
                    if (year < currentYear || (year === currentYear && month < currentMonth)) {
                        ccValid = false;
                    }
                }
            }

            if (!ccValid) {
                isValid = false;
                if (window.CustomModal) {
                    window.CustomModal.show('Errore', 'Controlla i dati della carta di credito. Assicurati che non sia scaduta.', 'error');
                } else {
                    alert("Controlla i dati della carta di credito. Assicurati che non sia scaduta.");
                }
            }

            if (!isValid) {
                e.preventDefault();
                
                // Scorre verso l'alto fino al form
                const shippingSection = document.querySelector('.checkout-section');
                if (shippingSection) shippingSection.scrollIntoView({ behavior: 'smooth' });
            }
        });
    }

    // Formattazione Carta di Credito
    const cardNumber = document.getElementById('cardNumber');
    if (cardNumber) {
        cardNumber.addEventListener('input', function(e) {
            let value = e.target.value.replace(/\D/g, '');
            if (value.length > 16) value = value.slice(0,16);
            let formatted = value.match(/.{1,4}/g)?.join(' ') || value;
            e.target.value = formatted;
        });
    }

    const cardExpiry = document.getElementById('cardExpiry');
    if (cardExpiry) {
        cardExpiry.addEventListener('input', function(e) {
            let value = e.target.value.replace(/\D/g, '');
            if (value.length > 4) value = value.slice(0,4);
            if (value.length > 2) {
                e.target.value = value.slice(0,2) + '/' + value.slice(2);
            } else {
                e.target.value = value;
            }
        });
    }

    const cardCvv = document.getElementById('cardCvv');
    if (cardCvv) {
        cardCvv.addEventListener('input', function(e) {
            e.target.value = e.target.value.replace(/\D/g, '').slice(0,4);
        });
    }
});
