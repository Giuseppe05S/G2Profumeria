<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div id="customModalOverlay" class="custom-modal-overlay" style="display: none;">
    <div class="custom-modal-box">
        <div id="customModalIcon" class="custom-modal-icon"></div>
        <h2 id="customModalTitle" class="custom-modal-title"></h2>
        <div id="customModalHtmlContainer" class="custom-modal-html"></div>
        <p id="customModalText" class="custom-modal-text"></p>
        <div id="customModalInputContainer" style="display:none; margin-bottom: 20px; text-align: left;">
            <label id="customModalInputLabel" style="font-size: 0.85rem; color: #666; margin-bottom: 5px; display: block;"></label>
            <input id="customModalInput" class="custom-modal-input" style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; font-family: inherit;">
        </div>
        <div class="custom-modal-actions">
            <button id="customModalBtnCancel" class="custom-modal-btn custom-modal-btn-cancel" style="display:none;"></button>
            <button id="customModalBtnConfirm" class="custom-modal-btn custom-modal-btn-confirm"></button>
        </div>
    </div>
</div>
