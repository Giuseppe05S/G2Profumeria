window.parseStatString = str => {
    if (!str) return [];
    return str.split(';').map(item => {
        const parts = item.split(':');
        if (parts.length >= 3) {
            return {
                label: parts[0].trim().toLowerCase(),
                votes: parseInt(parts[1], 10),
                percent: parseFloat(parts[2])
            };
        }
        return null;
    }).filter(i => i !== null);
};

window.formatVotes = votes => {
    return votes >= 1000 ? (votes / 1000).toFixed(1).replace('.0', '') + 'k voti' : votes + ' voti';
};

window.updateStatCards = (cardNodes, statString) => {
    const tokens = parseStatString(statString);
    if (!cardNodes || cardNodes.length === 0 || tokens.length === 0) return;
    
    let maxVotes = -1, winnerIndex = -1;
    
    for (let i = 0; i < tokens.length && i < cardNodes.length; i++) {
        const token = tokens[i];
        const card = cardNodes[i];
        
        const votesEl = card.querySelector('.card-votes');
        if (votesEl) votesEl.textContent = formatVotes(token.votes);
        
        if (token.votes > maxVotes) {
            maxVotes = token.votes;
            winnerIndex = i;
        }
    }
    
    cardNodes.forEach((card, index) => card.classList.toggle('active-card', index === winnerIndex && maxVotes > 0));
};

window.updateColumnsByName = (columnNodes, tokens, zeroMissing = false) => {
    if (!columnNodes || columnNodes.length === 0 || tokens.length === 0) return;
    
    const maxVotes = Math.max(...tokens.map(t => t.votes), 1);
    
    columnNodes.forEach(col => {
        const labelEl = col.querySelector('.stat-label');
        if (!labelEl) return;
        const labelText = labelEl.textContent.trim().toLowerCase();
        
        const token = tokens.find(t => t.label === labelText);
        if (token) {
            const votesEl = col.querySelector('.stat-votes');
            if (votesEl) votesEl.textContent = formatVotes(token.votes);
            
            const fillEl = col.querySelector('.progress-fill');
            if (fillEl) fillEl.style.width = ((token.votes / maxVotes) * 100) + '%';
            
            const isWinner = token.votes === maxVotes && token.votes > 0;
            col.classList.toggle('winner', isWinner);
            const icon = col.querySelector('.stat-icon');
            if (icon) {
                icon.style.filter = isWinner ? 'drop-shadow(0px 4px 6px 0px rgba(0,0,0,0.3))' : 'none';
                icon.style.display = isWinner ? 'inline-block' : '';
                icon.style.transform = isWinner ? 'scale(1.2)' : 'none';
                icon.style.transition = isWinner ? 'transform 0.3s ease, filter 0.3s ease' : '';
            }
        } else if (zeroMissing) {
            const votesEl = col.querySelector('.stat-votes');
            if (votesEl) votesEl.textContent = '0 voti';
            const fillEl = col.querySelector('.progress-fill');
            if (fillEl) fillEl.style.width = '0%';
            col.classList.remove('winner');
        }
    });
};

document.addEventListener('DOMContentLoaded', () => {
    let hasLongevity = false, hasSillage = false, hasGender = false, hasPrice = false;
    let hasSeason = false, hasTime = false, hasAppreciation = false, hasProCons = false;

    if (typeof profumoStatsJSON !== 'undefined' && profumoStatsJSON) {
        const stats = profumoStatsJSON;
        
        const handleStatGroup = (selector, statData) => {
            const group = document.querySelector(selector);
            if (statData && parseStatString(statData).length > 0) {
                if (group) group.style.display = 'block';
                updateStatCards(group?.querySelectorAll('.stat-card'), statData);
                return true;
            } else {
                if (group) group.style.display = 'none';
                return false;
            }
        };

        hasLongevity = handleStatGroup('#tab-performance .community-stat-group:nth-child(1)', stats.longevity);
        hasSillage = handleStatGroup('#tab-performance .community-stat-group:nth-child(2)', stats.sillage);
        hasGender = handleStatGroup('#tab-performance .community-stat-group:nth-child(3)', stats.gender_votes);
        hasPrice = handleStatGroup('#tab-performance .community-stat-group:nth-child(4)', stats.price_value);

        if (!hasLongevity && !hasSillage && !hasGender && !hasPrice) {
            const btn = document.querySelector('button[onclick*="tab-performance"]');
            if (btn) btn.style.display = 'none';
        }

        hasSeason = stats.season && parseStatString(stats.season).length > 0;
        hasTime = stats.time_of_day && parseStatString(stats.time_of_day).length > 0;
        
        const quandoContainer = document.querySelector('#tab-quando .fragrantica-stats-container');
        if (hasSeason || hasTime) {
            if (quandoContainer) quandoContainer.style.display = 'flex';
            const allCols = Array.from(document.querySelectorAll('#tab-quando .stat-column'));
            const spacerIdx = allCols.findIndex(c => c.nextElementSibling?.classList.contains('stat-spacer'));
            
            const seasonCols = spacerIdx !== -1 ? allCols.slice(0, spacerIdx + 1) : allCols;
            const timeCols = spacerIdx !== -1 ? allCols.slice(spacerIdx + 1) : [];
            
            if (hasSeason) updateColumnsByName(seasonCols, parseStatString(stats.season), true);
            if (hasTime) updateColumnsByName(timeCols, parseStatString(stats.time_of_day), true);

            const seasonLabels = ['inverno', 'primavera', 'estate', 'autunno'];
            const timeLabels = ['giorno', 'notte'];
            
            document.querySelectorAll('#tab-quando .stat-column').forEach(col => {
                const labelText = col.querySelector('.stat-label')?.textContent.trim().toLowerCase() || '';
                if (seasonLabels.includes(labelText)) {
                    col.style.display = hasSeason ? 'flex' : 'none';
                    if (!hasSeason) col.style.setProperty('display', 'none', 'important');
                }
                if (timeLabels.includes(labelText)) {
                    col.style.display = hasTime ? 'flex' : 'none';
                    if (!hasTime) col.style.setProperty('display', 'none', 'important');
                }
            });

            const spacer = document.querySelector('#tab-quando .stat-spacer');
            if (spacer) spacer.style.display = (hasSeason && hasTime) ? 'block' : 'none';
        } else {
            if (quandoContainer) quandoContainer.style.display = 'none';
            const btn = document.querySelector('button[onclick*="tab-quando"]');
            if (btn) btn.style.display = 'none';
        }

        const appGroup = document.querySelector('#tab-pro-contro .community-stat-group:nth-child(1)');
        if (stats.appreciation && parseStatString(stats.appreciation).length > 0) {
            hasAppreciation = true;
            if (appGroup) appGroup.style.display = 'block';
            updateColumnsByName(document.querySelectorAll('#tab-pro-contro .fragrantica-stats-container .stat-column'), parseStatString(stats.appreciation), false);
        } else {
            if (appGroup) appGroup.style.display = 'none';
        }
    }

    const parentGroup = document.querySelector('#tab-pro-contro .pros-cons-container');
    if (typeof profumoProControJSON !== 'undefined' && profumoProControJSON?.raw) {
        const raw = profumoProControJSON.raw;
        const prosMatch = raw.match(/pros\((.*?)\)/);
        const consMatch = raw.match(/cons\((.*?)\)/);
        
        const prosList = (prosMatch?.[1] || '').split(';').map(x => x.split(',')[0]).filter(x => x?.trim().length > 0);
        const consList = (consMatch?.[1] || '').split(';').map(x => x.split(',')[0]).filter(x => x?.trim().length > 0);
        
        if (prosList.length > 0 || consList.length > 0) {
            hasProCons = true;
            if (parentGroup) parentGroup.style.display = 'flex';
            
            const renderList = (containerSelector, list, iconClass, iconColor, title) => {
                const container = document.querySelector(containerSelector);
                if (!container) return;
                if (list.length > 0) {
                    container.style.display = 'block';
                    const ul = container.querySelector('ul') || document.createElement('ul');
                    ul.style.listStyle = 'none';
                    ul.style.padding = '0';
                    ul.innerHTML = '';
                    list.forEach(item => {
                        ul.innerHTML += '<li style="margin-bottom: 12px; display: flex; align-items: flex-start; font-size: 0.95rem; line-height: 1.5; color: #444;"><i class="' + iconClass + '" style="color: ' + iconColor + '; margin-top: 4px; margin-right: 10px;"></i>' + item + '</li>';
                    });
                    container.innerHTML = '<h4 class="pros-cons-title" style="margin-bottom: 20px; font-size: 1.2rem;">' + title + '</h4>';
                    container.appendChild(ul);
                } else {
                    container.style.display = 'none';
                }
            };
            
            renderList('#tab-pro-contro .pros-box', prosList, 'fa-solid fa-check', '#4caf50', 'MOTIVI PER AMARLO');
            renderList('#tab-pro-contro .cons-box', consList, 'fa-solid fa-xmark', '#f44336', 'PUNTI DI ATTENZIONE');
        } else {
            if (parentGroup) parentGroup.style.display = 'none';
        }
    } else {
        if (parentGroup) parentGroup.style.display = 'none';
    }

    if (!hasAppreciation && !hasProCons) {
        const btn = document.querySelector('button[onclick*="tab-pro-contro"]');
        if (btn) btn.style.display = 'none';
    }

    if (document.querySelectorAll('#tab-nasi .perfumer-card').length === 0) {
        const btn = document.querySelector('button[onclick*="tab-nasi"]');
        if (btn) btn.style.display = 'none';
    }

    const activeBtn = document.querySelector('.tabs-header .tab-btn.active');
    if (activeBtn?.style.display === 'none') {
        document.querySelector('.tabs-header .tab-btn:not([style*="display: none"])')?.click();
    }
});
