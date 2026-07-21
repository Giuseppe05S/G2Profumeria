document.addEventListener("DOMContentLoaded", () => {
    const categoryTabs = document.querySelectorAll(".tab-item");
    const featuredGraphic = document.getElementById("olfactive-burst-image");
    const graphicWrapper = document.querySelector(".olfactive-burst-container");
    const descriptionParagraph = document.getElementById("olfactive-desc");
    const callToActionButton = document.getElementById("olfactive-btn");
    
    const olfactiveCategories = {
        agrumate: {
            description: "Fresche, luminose e frizzanti: le note agrumate risvegliano i sensi con energia e vitalità.",
            buttonLabel: "Tutti i Profumi Agrumati",
            targetUrl: contextPath + "/catalogo?famigliaOlfattiva=Agrumate",
            imageUrl: contextPath + "/images/olfactive/citrus_burst.png"
        },
        floreali: {
            description: "Delicate, romantiche e senza tempo: le fragranze floreali sono un inno alla femminilità.",
            buttonLabel: "Tutti i Profumi Floreali",
            targetUrl: contextPath + "/catalogo?famigliaOlfattiva=Floreali",
            imageUrl: contextPath + "/images/olfactive/floral_burst.png"
        },
        legnose: {
            description: "Calde, sofisticate e profonde: i profumi legnosi raccontano una storia di equilibrio e intensità.",
            buttonLabel: "Tutti i Profumi Legnosi",
            targetUrl: contextPath + "/catalogo?famigliaOlfattiva=Legnose",
            imageUrl: contextPath + "/images/olfactive/woody_burst.png"
        },
        aromatiche: {
            description: "Verdi, balsamiche e rinvigorenti: le note aromatiche evocano natura e libertà con il loro carattere vibrante.",
            buttonLabel: "Tutti i Profumi Aromatici",
            targetUrl: contextPath + "/catalogo?famigliaOlfattiva=Aromatiche",
            imageUrl: contextPath + "/images/olfactive/aromatic_burst.png"
        },
        cuoiate: {
            description: "Avvolgenti, intense e sofisticate: le note cuoiate seducono con un'eleganza decisa e un fascino senza tempo.",
            buttonLabel: "Vedi Tutti i Profumi Cuoiati",
            targetUrl: contextPath + "/catalogo?famigliaOlfattiva=Cuoiate",
            imageUrl: contextPath + "/images/olfactive/leather_burst.png"
        },
        ambrate: {
            description: "Calde, avvolgenti e misteriose: le note ambrate e speziate accarezzano i sensi con un fascino orientale e profondo.",
            buttonLabel: "Tutti i Profumi Ambrati",
            targetUrl: contextPath + "/catalogo?famigliaOlfattiva=Ambrate",
            imageUrl: contextPath + "/images/olfactive/amber_spicy_burst.png"
        },
        acquatiche: {
            description: "Cristalline, pure e rinfrescanti: le note acquatiche e marine trasportano la mente verso brezze oceaniche.",
            buttonLabel: "Tutti i Profumi Acquatici",
            targetUrl: contextPath + "/catalogo?famigliaOlfattiva=Acquatiche",
            imageUrl: contextPath + "/images/olfactive/aquatic_burst.png"
        },
        gourmand: {
            description: "Golose, dolci e irresistibili: le note gourmand tentano il palato con ricordi d'infanzia e puro piacere.",
            buttonLabel: "Tutti i Profumi Gourmand",
            targetUrl: contextPath + "/catalogo?famigliaOlfattiva=Gourmand",
            imageUrl: contextPath + "/images/olfactive/gourmand_burst.png"
        }
    };
    //Codice per lo scambio di informazioni quando si passa da una famiglia ad un altra
    categoryTabs.forEach(selectedTab => {
        selectedTab.addEventListener("click", () => {
            //Evita di rimostrare l'animazione se si clicca sulla stessa famiglia
            if (selectedTab.classList.contains("active")) {
                return;
            }

            const requestedFamily = selectedTab.getAttribute("data-family");
            const categoryData = olfactiveCategories[requestedFamily];

            if (!categoryData) {
                return;
            }

            const currentActiveTab = document.querySelector(".tab-item.active");
            if (currentActiveTab) {
                currentActiveTab.classList.remove("active");
            }
            selectedTab.classList.add("active");

            if (graphicWrapper) {
                graphicWrapper.classList.add("olfactive-fade-out");
            }
            descriptionParagraph.classList.add("olfactive-fade-out");
            callToActionButton.classList.add("olfactive-fade-out");

            setTimeout(() => {
                if (featuredGraphic) {
                    featuredGraphic.src = categoryData.imageUrl;
                }
                descriptionParagraph.textContent = categoryData.description;
                callToActionButton.textContent = categoryData.buttonLabel;
                callToActionButton.setAttribute("href", categoryData.targetUrl);

                if (graphicWrapper) {
                    graphicWrapper.classList.remove("olfactive-fade-out");
                }
                descriptionParagraph.classList.remove("olfactive-fade-out");
                callToActionButton.classList.remove("olfactive-fade-out");
            }, 250);
        });
    });
});
