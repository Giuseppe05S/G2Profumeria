window.CustomModal = (() => {
    const icons = {
        success: '<i class="fa-solid fa-circle-check"></i>',
        error: '<i class="fa-solid fa-circle-xmark"></i>',
        warning: '<i class="fa-solid fa-triangle-exclamation"></i>',
        info: '<i class="fa-solid fa-circle-info"></i>',
        question: '<i class="fa-solid fa-circle-question"></i>'
    };

    const show = (...args) => {
        const overlay = document.getElementById('customModalOverlay');
        if (!overlay) return console.error('CustomModal: JSP component missing.');
        
        const opt = typeof args[0] === 'object' ? args[0] : { title: args[0], text: args[1], icon: args[2] };
        
        const els = {
            box: overlay.querySelector('.custom-modal-box'),
            icon: document.getElementById('customModalIcon'),
            title: document.getElementById('customModalTitle'),
            html: document.getElementById('customModalHtmlContainer'),
            text: document.getElementById('customModalText'),
            inputCont: document.getElementById('customModalInputContainer'),
            inputLbl: document.getElementById('customModalInputLabel'),
            input: document.getElementById('customModalInput'),
            btnConf: document.getElementById('customModalBtnConfirm'),
            btnCanc: document.getElementById('customModalBtnCancel')
        };

        els.icon.className = `custom-modal-icon ${opt.icon || ''}`;
        els.icon.innerHTML = icons[opt.icon] || '';
        els.icon.style.display = opt.icon ? 'block' : 'none';

        els.title.innerHTML = opt.title || '';
        
        els.html.innerHTML = opt.html || '';
        els.html.style.display = opt.html ? 'block' : 'none';
        
        els.text.innerHTML = !opt.html ? (opt.text || '') : '';
        els.text.style.display = (!opt.html && opt.text) ? 'block' : 'none';

        els.inputCont.style.display = opt.input ? 'block' : 'none';
        if (opt.input) {
            els.input.type = opt.input === 'password' ? 'password' : 'text';
            els.input.value = '';
            els.inputLbl.innerHTML = opt.inputLabel || '';
        }

        els.btnConf.innerHTML = opt.confirmButtonText || 'OK';
        els.btnConf.style.backgroundColor = opt.confirmButtonColor || '';

        els.btnCanc.innerHTML = opt.cancelButtonText || 'Annulla';
        els.btnCanc.style.display = opt.showCancelButton ? 'block' : 'none';
        els.btnCanc.style.backgroundColor = opt.cancelButtonColor || '';

        return new Promise(resolve => {
            const closeModal = (isConfirmed, value) => {
                overlay.classList.remove('show');
                els.btnConf.onclick = els.btnCanc.onclick = null;
                setTimeout(() => overlay.style.display = 'none', 300);
                resolve({ isConfirmed, value });
            };

            els.btnConf.onclick = () => {
                let val = opt.input ? els.input.value : undefined;
                if (opt.preConfirm) {
                    const res = opt.preConfirm();
                    if (res === false) return;
                    if (res !== undefined) val = res;
                }
                closeModal(true, val);
            };
            els.btnCanc.onclick = () => closeModal(false);

            overlay.style.display = 'flex';
            setTimeout(() => {
                overlay.classList.add('show');
                opt.didOpen?.(els.box);
            }, 10);
        });
    };

    const showValidationMessage = msg => {
        const text = document.getElementById('customModalText');
        if (text) {
            text.innerHTML = `<span style="color:red;">${msg}</span>`;
            text.style.display = 'block';
        }
    };

    return { show, fire: (...args) => show(...args), showValidationMessage };
})();

window.CustomModal = CustomModal;