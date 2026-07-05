    document.addEventListener("DOMContentLoaded", () => {

    // Usiamo la variabile contextPath passata dalla JSP!
    // Questo garantisce che il percorso sia sempre corretto al 100%
    const perfumeBrands = [
        { name: "Creed", url: contextPath + "/images/brands/b50.jpg" },
        { name: "Amouage", url: contextPath + "/images/brands/b122.jpg" },
        { name: "Acqua di Parma", url: contextPath + "/images/brands/b184.jpg" },
        { name: "Jo Malone", url: contextPath + "/images/brands/b273.jpg" },
        { name: "Guerlain", url: contextPath + "/images/brands/b68.jpg" }
    ];

    const track = document.getElementById("brand-slider");

    if (!track) return;

    const repeatedBrands = [...perfumeBrands, ...perfumeBrands];

    repeatedBrands.forEach((brand) => {
        const itemDiv = document.createElement("div");
        itemDiv.className = "brand-item";

        const img = document.createElement("img");

        img.src = brand.url;
        img.alt = brand.name;
        img.className = "brand-logo";
        img.draggable = false;

        const span = document.createElement("span");
        span.className = "brand-name";
        span.textContent = brand.name;

        itemDiv.appendChild(img);
        itemDiv.appendChild(span);
        track.appendChild(itemDiv);
    });
});