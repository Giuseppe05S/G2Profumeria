<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
    String id = request.getParameter("id");
    String name = request.getParameter("name");
    if (name == null) name = "Eternal Vanille";
    String brand = request.getParameter("brand");
    if (brand == null) brand = "Brand Lusso";
    String format = request.getParameter("format");
    if (format == null) format = "Eau de Parfum";
    String ml = request.getParameter("ml");
    if (ml == null) ml = "50";
    String price = request.getParameter("price");
    if (price == null) price = "150,00";
    String oldPrice = request.getParameter("oldPrice");
    String priceMax = request.getParameter("priceMax");
    String ratingStr = request.getParameter("rating");
    double rating = (ratingStr != null && !ratingStr.isEmpty() && !ratingStr.equals("null")) ? Double.parseDouble(ratingStr) : 4.5;
    String reviewsStr = request.getParameter("reviews");
    int reviews = (reviewsStr != null && !reviewsStr.isEmpty() && !reviewsStr.equals("null")) ? Integer.parseInt(reviewsStr) : 42;
    String stockStr = request.getParameter("stock");
    int stock = (stockStr != null && !stockStr.isEmpty() && !stockStr.equals("null")) ? Integer.parseInt(stockStr) : 99;
    String image = request.getParameter("image");
    if (image == null) image = request.getContextPath() + "/images/profumo-base.jpg";
    String genere = request.getParameter("genere");
    if (genere == null) genere = "unisex";
    String iconHtml = "";
    if (genere.equalsIgnoreCase("maschile")) {
        iconHtml = "<i class=\"fa-solid fa-mars\" style=\"font-size: 0.9rem; color: #64b5f6;\"></i>";
    } else if (genere.equalsIgnoreCase("femminile")) {
        iconHtml = "<i class=\"fa-solid fa-venus\" style=\"font-size: 0.9rem; color: #f48fb1;\"></i>";
    } else {
        iconHtml = "<i class=\"fa-solid fa-venus-mars\" style=\"font-size: 0.9rem; background: linear-gradient(135deg, #f48fb1 50%, #64b5f6 50%); -webkit-background-clip: text; -webkit-text-fill-color: transparent; display: inline-block;\"></i>";
    }
    // Aggiungi hoverImage
    String hoverImage = request.getParameter("hoverImage");
    String badge = request.getParameter("badge");
    if (badge == null) badge = "LEGNOSO";
    String badgeIconSvg = "";
    if (badge != null) {
        String b = badge.toLowerCase();
        if (b.contains("legnos")) {
            badgeIconSvg = "<svg viewBox=\"0 0 36 36\" class=\"badge-icon\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" role=\"img\" preserveAspectRatio=\"xMidYMid meet\" fill=\"#000000\"><g id=\"SVGRepo_bgCarrier\" stroke-width=\"0\"></g><g id=\"SVGRepo_tracerCarrier\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></g><g id=\"SVGRepo_iconCarrier\"><path fill=\"#662113\" d=\"M17.34 1.835C11.231 2.323 9 5.399 9 8.34c0 2.101-.348 17.904-.348 20.005s2.071 4.385 4.946 5.703c4.186 1.919 14.663 1.074 14.569-5.926c-.107-7.999.045-18.757.045-18.757c-.001-5.213-4.845-8.012-10.872-7.53z\"></path><path fill=\"#C1694F\" d=\"M10.948 10.993c3.768 3.14 9.956 2.961 13.601 1.026c3.5-1.858 3.796-4.882 1.488-7.288C24.07 2.68 19.365 1.6 15.311 2.524c-4.561 1.04-8.058 5.389-4.363 8.469z\"></path><path fill=\"#FFE8B6\" d=\"M11.949 10.568c3.271 2.726 8.37 2.407 11.807.891c3.147-1.389 3.52-4.01 1.292-6.327c-1.71-1.778-5.792-2.718-9.312-1.916c-3.959.902-6.995 4.678-3.787 7.352z\"></path><path fill=\"#662113\" d=\"M9.142 15.03c-1.223-.876-3.315-2.484-3.81-2.804c-.81-.525-2.583 1.725-1.219 3.512s4.088 4.296 4.746 7.729c.659 3.433.283-8.437.283-8.437z\"></path><ellipse transform=\"rotate(-75.345 4.875 13.817)\" fill=\"#C1694F\" cx=\"4.876\" cy=\"13.818\" rx=\"1.167\" ry=\".706\"></ellipse><path fill=\"#D99E82\" d=\"M18.666 11.588c-2.247 0-4.511-.762-5.608-1.658c-.808-.66-1.223-1.544-1.138-2.425c.068-.703.489-1.723 2.109-2.591c2.326-1.247 4.73-1.616 6.949-1.069c2.296.564 4.698 2.357 4.477 4.026c-.236 1.768-3.604 3.299-5.267 3.59a8.84 8.84 0 0 1-1.522.127zm.273-6.988c-1.451 0-2.958.403-4.438 1.196c-.973.521-1.521 1.146-1.585 1.806c-.053.542.23 1.109.775 1.554c1.183.966 4.009 1.728 6.326 1.32c1.747-.306 4.313-1.742 4.447-2.737c.128-.962-1.752-2.438-3.724-2.923a7.491 7.491 0 0 0-1.801-.216z\"></path><path fill=\"#D99E82\" d=\"M18.432 9.424c-.986 0-1.906-.24-2.423-.663c-.433-.354-.654-.835-.607-1.321c.037-.38.255-.926 1.084-1.371c.629-.337 2.067-.645 3.043-.544c1.105.111 2.625.869 2.589 1.853c-.059 1.524-1.646 1.789-2.697 1.964a6.026 6.026 0 0 1-.989.082zm.687-2.918c-.79 0-1.784.243-2.162.445c-.337.181-.542.394-.56.585c-.014.145.077.313.244.45c.402.329 1.489.556 2.615.37c1.406-.234 1.841-.472 1.861-1.016c-.039-.213-.846-.736-1.688-.82a3.4 3.4 0 0 0-.31-.014z\"></path><path fill=\"#292F33\" d=\"M14.213 34.188l.401-6.282l.49 6.594zm11.985-1.648l.178-7.352l.49 6.594z\"></path><path fill=\"#C1694F\" d=\"M15.639 22.827l.712-4.589l.09 4.99l.445 4.722zm5.257 11.138l-.178-9.98l.846 7.396zm2.762-13.812l.134-6.327l.511 3.574a.832.832 0 0 1-.019.333l-.626 2.42z\"></path></g></svg>";
        } else if (b.contains("floreal")) {
            badgeIconSvg = "<svg viewBox=\"0 0 36 36\" class=\"badge-icon\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" role=\"img\" preserveAspectRatio=\"xMidYMid meet\" fill=\"#000000\"><g id=\"SVGRepo_bgCarrier\" stroke-width=\"0\"></g><g id=\"SVGRepo_tracerCarrier\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></g><g id=\"SVGRepo_iconCarrier\"><path fill=\"#77B255\" d=\"M19.602 32.329c6.509 6.506 17.254-7.669 15.72-7.669c-7.669 0-22.227 1.161-15.72 7.669z\"></path><path fill=\"#77B255\" d=\"M15.644 33.372C9.612 39.404-.07 26.263 1.352 26.263c3.81 0 9.374-.348 12.79.867c2.958 1.052 4.304 3.442 1.502 6.242z\"></path><path fill=\"#F4ABBA\" d=\"M34.613 15.754c-.052-.901-.175-2.585-1.398-4.227c-1.16-1.549-3.805-3.371-5.534-2.585c.516-1.676-.264-4.125-1.191-5.49c-1.179-1.736-4.262-3.843-8.146-3.026c-1.754.369-4.18 2.036-4.632 3.864c-1.18-1.471-4.22-1.675-6.015-1.222c-2.026.511-3.154 1.777-3.739 2.461l.003-.005l-.03.034l-.027.033c-.583.689-1.656 1.994-1.847 4.074c-.193 2.146.75 5.832 3.026 6.042c.149.014.324.031.514.051c-2.271.098-3.572 3.654-3.595 5.8c-.022 2.102.926 3.506 1.443 4.243l-.003-.004a.23.23 0 0 1 .025.036c.007.011.02.023.026.036c.523.733 1.525 2.094 3.515 2.776c1.958.669 5.553.656 6.567-1.236c-.273 2.244 3.027 4.077 5.169 4.438c2.115.358 3.71-.358 4.55-.753l-.005.003a.398.398 0 0 1 .041-.021l.041-.02c.838-.4 2.398-1.178 3.462-3.04c.729-1.282 1.27-3.403.951-5.015l.192.127c1.826 1.224 4.63-1.119 5.705-2.938c1.044-1.761.932-4.424.932-4.436z\"></path><path fill=\"#EA596E\" d=\"M27.542 13.542c-1.786-.997-4.874-.434-6.792.308a3.878 3.878 0 0 0-1.051-1.196c1.393-1.607 3.526-4.593 1.468-6.362c-2.191-1.883-3.74 2.154-3.575 5.605c-.068-.003-.132-.02-.201-.02c-1.019 0-1.94.402-2.632 1.045c-1.401-2.277-3.942-4.244-5.314-2.392c-1.482 2.002 1.148 3.153 4.222 4.2c-.09.329-.154.668-.154 1.025c0 .456.093.887.238 1.293c-2.541.732-6.236 2.718-4.21 4.91c2.122 2.296 4.472-1.238 5.604-3.053a3.847 3.847 0 0 0 2.247.727c.225 0 .441-.029.655-.066c-.109 4.802 1.443 7.07 4.036 5.892c2.295-1.043-.137-5.299-1.781-7.165c.316-.362.564-.779.729-1.241c7.008 2.544 8.589-2.351 6.511-3.51z\"></path><path fill=\"#BE1931\" d=\"M17.707 17.459c-.679 0-.668-.562-.832-1.25c-.532-2.233-2.381-6.308-4.601-9.163a1.5 1.5 0 1 1 2.368-1.842c2.439 3.136 3.264 7.404 3.982 10.421c.191.806.237 1.601-.569 1.792a1.485 1.485 0 0 1-.348.042z\"></path><path fill=\"#FFCC4D\" d=\"M15.904 5.327c.498.684.079 1.838-.936 2.578l-.475.347c-1.016.739-2.243.785-2.741.101l-2.78-3.817c-.498-.684-.079-1.838.936-2.577l.475-.347c1.015-.739 2.242-.785 2.74-.101l2.781 3.816z\"></path></g></svg>";
        } else if (b.contains("agrumat")) {
            badgeIconSvg = "<svg class=\"badge-icon\" height=\"200px\" width=\"200px\" version=\"1.1\" id=\"Layer_1\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" viewBox=\"0 0 289.94 289.94\" xml:space=\"preserve\" fill=\"#000000\"><g id=\"SVGRepo_bgCarrier\" stroke-width=\"0\"></g><g id=\"SVGRepo_tracerCarrier\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></g><g id=\"SVGRepo_iconCarrier\"> <g> <path style=\"fill:#EFC75E;\" d=\"M144.97,0C64.919,0,0,64.919,0,144.97c0,80.078,64.91,144.97,144.97,144.97 c80.05,0,144.97-64.892,144.97-144.97C289.939,64.919,225.029,0,144.97,0z\"></path> <path style=\"fill:#FCF5E4;\" d=\"M144.97,18.121c-70.048,0-126.848,56.81-126.848,126.848c0,70.057,56.792,126.849,126.848,126.849 c70.038,0,126.849-56.792,126.849-126.849C271.818,74.931,215.008,18.121,144.97,18.121z M253.235,135.891h-90.244l62.672-63.533 C241.112,89.501,251.223,111.545,253.235,135.891z M153.976,36.46c23.739,0.96,40.972,9.514,58.414,23.358l-58.414,62.971V36.46z M126.269,135.891H36.677c1.839-22.054,10.266-42.241,23.322-58.604L126.269,135.891z M72.566,64.058 c16.064-14.388,40.909-24.074,63.37-26.892v85.722C135.936,122.889,72.566,64.058,72.566,64.058z M126.042,153.849l-66.206,58.559 c-13.002-16.373-21.356-36.523-23.159-58.559H126.042z M135.664,166.615v86.166c-22.57-2.827-47.206-12.603-63.306-27.091 L135.664,166.615z M153.695,166.715l58.948,63.216c-17.487,13.962-35.11,22.579-58.948,23.567V166.715z M225.863,217.364 l-62.636-63.515h90.035C251.269,178.168,241.257,200.203,225.863,217.364z\"></path> </g> </g></svg>";
        } else if (b.contains("aromatic")) {
            badgeIconSvg = "<svg class=\"badge-icon\" viewBox=\"0 0 64 64\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" role=\"img\" preserveAspectRatio=\"xMidYMid meet\" fill=\"#000000\"><g id=\"SVGRepo_bgCarrier\" stroke-width=\"0\"></g><g id=\"SVGRepo_tracerCarrier\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></g><g id=\"SVGRepo_iconCarrier\"><path d=\"M28.6 38.4c-15.4 2.8-6.9 10.5-6.4 13.2c.5 2.7-4.9 12.7 10.6 9.9C48.9 58.6 53.6 43 53.6 43s-19.7-5.6-25-4.6\" fill=\"#83bf4f\"></path><path fill=\"#699635\" d=\"M25.9 50.4l3.1-.6l.7-9.8l-.1 9.7l5.4-1.2l1-8l-.5 7.9l4.7-1.2l3.1-4.6l-2.4 4.5L53.6 43L41 47.6l5.3 3.1l-6-3l-4.7 1.3l4.5 7.2l-5-7l-5.4 1.4l3.5 9l-4-8.9l-3.1.7l-.6 6.6l.1-6.5l-8.2 1.8l-.3-1.4l8.3-1.5l-2.4-6z\"></path><path d=\"M20.5 49.8c-2.7-1-5.2-2.9-7-5.4c-1.8-2.5-2.8-5.6-3-8.7c-.1-1.6-.1-3.1.2-4.7c.3-1.6.7-3.1 1.3-4.6c1.2-3 3-5.7 5.3-7.9c.3-.3.6-.5.9-.8l.5-.4l.4-.3c.6-.5 1.3-1 1.9-1.4c1.3-.9 2.7-1.7 4.2-2.3c3-1.2 6.2-1.9 9.5-1.9c3.3.1 6.6.9 9.6 2.6c1.5.9 2.9 2.1 4 3.6s1.9 3.4 2 5.4c.1 2-.5 3.9-1.4 5.5c-.9 1.6-2.1 2.8-3.3 3.9c-2.5 2.2-5.6 3.7-8.9 4.2c-1.7.2-3.4.2-5.1-.2c-1.7-.4-3.4-1.2-4.7-2.7c-1.3-1.4-2-3.4-1.9-5.2c0-1.8.5-3.4 1.2-4.9c1.4-2.9 3.4-5.2 5.5-7.3c2.1-2.1 4.4-3.9 6.8-5.6c4.8-3.4 9.8-6.2 15.1-8.7c-4.8 3.2-9.6 6.5-13.9 10.2c-2.2 1.8-4.2 3.8-6.1 5.9c-1.8 2.1-3.5 4.4-4.4 6.8c-.5 1.2-.7 2.4-.7 3.5c.1 1.1.5 2 1.2 2.7c1.4 1.4 4 1.8 6.3 1.3c2.4-.5 4.7-1.7 6.4-3.4c1.8-1.8 2.9-3.9 2.6-5.6c-.2-1.8-1.6-3.5-3.6-4.6c-2-1.2-4.5-1.7-6.9-1.8c-5-.1-10.1 1.9-14 5.2c-1.9 1.7-3.6 3.7-4.8 6c-.6 1.2-1.1 2.4-1.4 3.6c-.4 1.3-.6 2.6-.7 3.9c-.1 2.6.3 5.3 1.4 7.8c1.2 2.4 3.1 4.6 5.5 6.3\" fill=\"#42ade2\"></path></g></svg>";
        } else if (b.contains("ambrat")) {
            badgeIconSvg = "<svg class=\"badge-icon\" xmlns=\"http://www.w3.org/2000/svg\" aria-label=\"Amber Framework\" role=\"img\" viewBox=\"0 0 512 512\" fill=\"#000000\"><g id=\"SVGRepo_bgCarrier\" stroke-width=\"0\"></g><g id=\"SVGRepo_tracerCarrier\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></g><g id=\"SVGRepo_iconCarrier\"> <rect width=\"512\" height=\"512\" rx=\"15%\" fill=\"#ffffff\"></rect> <path d=\"M87 161l169-95-125 206-44 79z\" fill=\"#f3c095\"></path> <path d=\"M256 446L87 351l44-79L256 66l169 95v190z\" fill=\"#fffefc\"></path> <path d=\"M87 351l44-79 125 174zM316 358l-185-86 240-69z\" fill=\"#e67e25\"></path> <g fill-opacity=\".9\"> <path d=\"M256 446L131 272l185 86z\" fill=\"#e57d25\"></path> <path d=\"M316 358l55-155 54 148z\" fill=\"#e67e26\"></path> </g> <g fill-opacity=\".8\"> <path d=\"M131 272L256 66l115 137z\" fill=\"#e68025\"></path> <path d=\"M87 351V161l44 111z\" fill=\"#e47e27\"></path> <path d=\"M256 446l60-88 109-7z\" fill=\"#e68025\"></path> </g> <path d=\"M425 351l-54-148 54-42z\" fill=\"#e67e25\"></path> <path d=\"M371 203L256 66l169 95z\" fill=\"#e67e24\"></path> </g></svg>";
        } else if (b.contains("acquatic")) {
            badgeIconSvg = "<svg class=\"badge-icon\" viewBox=\"0 0 340 340\" id=\"icons\" xmlns=\"http://www.w3.org/2000/svg\" fill=\"#000000\"><g id=\"SVGRepo_bgCarrier\" stroke-width=\"0\"></g><g id=\"SVGRepo_tracerCarrier\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></g><g id=\"SVGRepo_iconCarrier\"><title></title><path d=\"M58.908,100.04a163.2,163.2,0,0,1-43.934,35.6A9.573,9.573,0,0,0,10,144v32.02l1.822,8.9L41.484,164.3Z\" style=\"fill:#346b99\"></path><path d=\"M10,176.017s19.081-13.177,35.5-51.478c0,0,24.44-64.93,91.558-78.792,0,0,29.508-9.193,65.739.211A88.371,88.371,0,0,1,248.8,74.709a65.232,65.232,0,0,1,11.869,20.527,4.2,4.2,0,0,1-5.9,5.1c-5.277-2.849-12.855-4.7-22.093-.746l-54.034,21.3,1.11,144.674L10,278.838Z\" style=\"fill:#eefaff\"></path><path d=\"M126.841,212.359a17.28,17.28,0,0,0-18.475-5.211,15.733,15.733,0,0,0-7.731,4.573C73.27,243.81,35.779,257.719,10,261.13v11.057l2.184,6.48L126.841,269.7Z\" style=\"fill:#96c1d6\"></path><path d=\"M130.126,136.764s-28.273,2.953-43.9,26.507a8.225,8.225,0,0,0,6.875,12.746h40.676Z\" style=\"fill:#96c1d6\"></path><path d=\"M232.673,99.594s-31.976,12.5-44.9,55.3a60.782,60.782,0,0,0-.449,34.516c4.49,15.442,16.593,33.758,47.894,41.016l-55.465,35.142s-76.613-8.2-62.308-109.291c1.628-11.506,5.456-29.635,11.7-39.437C145.527,98.429,178.22,98.531,191,102.2c2.789.8,18-10.167,21.61-11.291,5.658-1.763,9.949-.729,14.3,3.3C228.677,95.837,231.823,96.619,232.673,99.594Z\" style=\"fill:#6295d3\"></path><path d=\"M204.122,103.95C211.7,98.929,218,101.059,222.76,105.2a55.672,55.672,0,0,1,9.913-5.6,14.683,14.683,0,0,0-4.223-6.824A16.577,16.577,0,0,0,212.2,89.439a42.66,42.66,0,0,0-9.458,4.483A16.066,16.066,0,0,1,180.96,89.49c-.273-.4-.508-.786-.709-1.134a1.741,1.741,0,0,0-2.622-.483L171.922,92.6a17.57,17.57,0,0,1-11.2,4.034h-2.914a24.042,24.042,0,0,0-14.311,4.642,57.938,57.938,0,0,0-14.413,15.653l0,0c6.209-4.429,13.786-7.954,22.086-7.789,0,0,13.023,5.619,23.126-5.188C174.3,103.95,186.183,115.838,204.122,103.95Z\" style=\"fill:#346b99\"></path><path d=\"M115.674,179.306c-.089,14.785-2.852,32.3.737,42.475l63.338,43.784,55.465-35.142a83.937,83.937,0,0,1-18.056-6.28c-8.485,9.151-29.572,9.143-29.572,9.143-54.038-16.233-42.707-69.315-42.707-69.315S127.564,172.674,115.674,179.306Z\" style=\"fill:#346b99\"></path><path d=\"M77.205,180.049s18.864-33.427,60.14-27.734a9.572,9.572,0,0,1,7.38,5.231c1.774,3.729,1.405,9.28-9.551,15.18,0,0,6.89,14.646-11.243,20.922,0,0,5.16,6.526.762,16.674,0,0-6.3,10.277-15.675,17.041l-10.2-13.556Z\" style=\"fill:#eefaff\"></path><path d=\"M108.239,228.519c9.376-6.765,14.184-12.963,16.452-18.2a17.183,17.183,0,0,0-16.325-3.173,18.969,18.969,0,0,0-7.731,4.573,20.408,20.408,0,0,0-1.815,2.086Z\" style=\"fill:#96c1d6\"></path><path d=\"M220.186,154.064h0a10.426,10.426,0,0,0-2.611,11.069,14.724,14.724,0,0,0,2.169,3.926c6.048,7.82,18.573,3.354,18.594-6.532,0-.117,0-.235,0-.355A10.613,10.613,0,0,0,237,157.089c-.127-.228-.265-.47-.413-.724A10.521,10.521,0,0,0,220.186,154.064Z\" style=\"fill:#6295d3\"></path><path d=\"M177.428,206.592c-.819-1.818-1.585-3.693-2.277-5.571a4,4,0,0,0-7.507,2.765c.756,2.053,1.594,4.1,2.49,6.091,5.705,12.666,19.39,28.433,37.823,37.815l8.012-5.076C195.856,234.031,182.1,216.969,177.428,206.592Z\" style=\"fill:#346b99\"></path><circle cx=\"295.232\" cy=\"152.387\" r=\"7.026\" style=\"fill:#6295d3\"></circle><path d=\"M268.551,211.309c11.724,6.359,32.559,16.857,47.277,22.744l11.1,4.854L330,253.432v44.845H315.828L158.92,291.363l.362-37.2s54.434-3,94.107-40.846A12.31,12.31,0,0,1,268.551,211.309Z\" style=\"fill:#346b99\"></path><path d=\"M316.5,232.381c-14.72-5.888-35.245-16.682-46.967-23.04a13.861,13.861,0,0,0-16.186,2.193c-39.673,37.855-94.062,39.746-94.062,39.746l-2.676,47H215.1a75.867,75.867,0,0,0,3.559-17.479,65.586,65.586,0,0,1,1.272-8.291,22.529,22.529,0,0,1,28.336-16.622l33.656,9.863a2.129,2.129,0,0,0,1.958-3.682c-5.853-4.827-12.86-10.264-18.262-14.388a8.588,8.588,0,0,1-.186-13.493l.169-.137a8.177,8.177,0,0,1,9.3-.754c14.822,8.677,42.455,16.719,55.106,20.138v-18.04C324.771,236.4,316.5,232.381,316.5,232.381Z\" style=\"fill:#eefaff\"></path><path d=\"M218.656,280.8a65.586,65.586,0,0,1,1.272-8.291,22.31,22.31,0,0,1,3.425-7.823,352.913,352.913,0,0,1-42.477-16.475,137.329,137.329,0,0,1-21.594,3.071l-2.676,47H215.1A75.867,75.867,0,0,0,218.656,280.8Z\" style=\"fill:#96c1d6\"></path><path d=\"M124.282,224.911c21.082,18.306,80.023,57.47,191.546,73.366-28.49-1.192-58.23-2.69-70.884,0H145c-11.493-2.291-22.269-2.779-31.747,0h-59.1l-41.082-1.9L10,274.636s53.272-7.039,96.889-49.056C112.005,220.651,118.918,220.253,124.282,224.911Z\" style=\"fill:#6295d3\"></path><path d=\"M107.013,252.085a74.235,74.235,0,0,1,6.325-4.259,13.86,13.86,0,0,1,15.742,1.063c36.662,28.922,89.9,43.591,115.864,49.388h70.884c-111.523-15.9-169.679-56.942-190.761-75.248a13.725,13.725,0,0,0-18.518.431C62.932,265.478,10,272.187,10,272.187v26.09H54.148c3.908-11.363,9.086-17.4,13.725-20.569a12.918,12.918,0,0,1,15.946,1.181c8.457,7.63,19.652,14.322,29.434,19.388H145a195.532,195.532,0,0,1-38.388-24.308A13.846,13.846,0,0,1,107.013,252.085Z\" style=\"fill:#eefaff\"></path><path d=\"M69.27,201.591a8.066,8.066,0,0,1-1.5-.152,7.54,7.54,0,0,1-1.445-.445,7.267,7.267,0,0,1-1.33-.713,6.966,6.966,0,0,1-2.119-2.118,7.813,7.813,0,0,1-1.157-2.776,7.454,7.454,0,0,1,0-3,7.425,7.425,0,0,1,.444-1.445,7.324,7.324,0,0,1,.713-1.33,7.869,7.869,0,0,1,.944-1.174,7.778,7.778,0,0,1,6.955-2.1,7.345,7.345,0,0,1,1.446.426,9.409,9.409,0,0,1,1.329.713,8.044,8.044,0,0,1,1.175.963,9.43,9.43,0,0,1,.963,1.174,7.3,7.3,0,0,1,.695,1.33,7.423,7.423,0,0,1,.443,1.445,7.407,7.407,0,0,1,0,3,7.465,7.465,0,0,1-.443,1.445,7.371,7.371,0,0,1-.695,1.331,9.43,9.43,0,0,1-.963,1.174A7.759,7.759,0,0,1,69.27,201.591Z\" style=\"fill:#5c91c4\"></path><path d=\"M251.79,128.256a4.151,4.151,0,0,1-.79-.08,4.028,4.028,0,0,1-.74-.229,3.753,3.753,0,0,1-.69-.361,4.148,4.148,0,0,1-.61-.5,3.963,3.963,0,1,1,5.05.5,4.529,4.529,0,0,1-.69.361,4.382,4.382,0,0,1-.75.229A4.049,4.049,0,0,1,251.79,128.256Z\" style=\"fill:#346b99\"></path><path d=\"M276.843,191.348a4.012,4.012,0,0,1-4-3.99,4.234,4.234,0,0,1,.08-.79,3.956,3.956,0,0,1,.23-.74,4.049,4.049,0,0,1,.87-1.3,4.025,4.025,0,0,1,4.35-.87,3.782,3.782,0,0,1,.69.37,4,4,0,0,1,1.11,1.11,3.782,3.782,0,0,1,.37.69,4.87,4.87,0,0,1,.23.74,4.219,4.219,0,0,1,.07.79,3.995,3.995,0,0,1-4,3.99Z\" style=\"fill:#346b99\"></path><path d=\"M166.612,187.353a4,4,0,0,1-3.955-3.437q-.137-.952-.253-1.91a4,4,0,0,1,7.941-.971q.108.878.232,1.752a4,4,0,0,1-3.4,4.525A4.091,4.091,0,0,1,166.612,187.353Z\" style=\"fill:#346b99\"></path><path d=\"M204.649,96.388c-2.122.953-11.526,2.808-15.3,2.193-10.967,12.154-23.285,30.308-26.8,57.117-.205,1.557-.377,3.138-.512,4.7a4,4,0,0,0,3.642,4.33q.175.015.348.015a4,4,0,0,0,3.981-3.656c.125-1.442.283-2.9.473-4.346C175.252,120.35,199.112,101.036,204.649,96.388Z\" style=\"fill:#346b99\"></path><path d=\"M144.519,135.44a4.056,4.056,0,0,0,.836.089,4,4,0,0,0,3.909-3.168c3.331-15.653,8.671-25.759,15.33-34.513l-9.936.308c-5.777,8.837-10.275,18.7-13.22,32.539A4,4,0,0,0,144.519,135.44Z\" style=\"fill:#346b99\"></path></g></svg>";
        } else if (b.contains("gourmand")) {
            badgeIconSvg = "<svg class=\"badge-icon\" viewBox=\"0 0 64 64\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" aria-hidden=\"true\" role=\"img\" preserveAspectRatio=\"xMidYMid meet\" fill=\"#000000\"><g id=\"SVGRepo_bgCarrier\" stroke-width=\"0\"></g><g id=\"SVGRepo_tracerCarrier\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></g><g id=\"SVGRepo_iconCarrier\"><path d=\"M62 9.3c0 10.9-13.4 20.2-30 20.2S2 20.2 2 9.3c0 0 14.3 3.2 30 3.2s30-3.2 30-3.2\" fill=\"#493b30\"></path><path d=\"M8 29.1C8 12 8 17.2 32 17.2S56 12 56 29c0 17.1-10.7 25.6-24 25.6c-13.3.1-24-8.5-24-25.5\" fill=\"#ff717f\"></path><path fill=\"#e2596c\" d=\"M33.5 17.2L32 46.5l-1.5-29.3z\"></path></g></svg>";
        } else if (b.contains("cuoiat")) {
            badgeIconSvg = "<svg class=\"badge-icon\" height=\"200px\" width=\"200px\" version=\"1.1\" id=\"Layer_1\" xmlns=\"http://www.w3.org/2000/svg\" xmlns:xlink=\"http://www.w3.org/1999/xlink\" viewBox=\"0 0 511.673 511.673\" xml:space=\"preserve\" fill=\"#000000\"><g id=\"SVGRepo_bgCarrier\" stroke-width=\"0\"></g><g id=\"SVGRepo_tracerCarrier\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></g><g id=\"SVGRepo_iconCarrier\"> <g> <path style=\"fill:#D98F7A;\" d=\"M467.699,149.742l-0.168-0.856c-5.579-27.869-21.23-52.71-43.97-69.764 C312.669,119.949,299.975,8.501,299.975,8.501c-28.337-11.335-59.939-11.335-88.276,0c0,0-12.685,111.448-123.586,70.621 c-22.74,17.055-38.391,41.896-43.97,69.764l-0.168,0.856c58.65,58.65,58.65,170.867,0,229.517l0.168,0.856 c5.579,27.869,21.23,52.71,43.97,69.764c0,0,123.039-43.034,167.724,61.793c44.694-104.828,167.724-61.793,167.724-61.793 c22.74-17.055,38.391-41.896,43.97-69.764l0.168-0.856C409.048,320.609,409.048,208.393,467.699,149.742\"></path> <path style=\"fill:#BA705D;\" d=\"M255.837,448.639c-27.683-27.93-65.695-42.823-111.148-42.823c-18.494,0-34.957,2.481-47.113,5.058 c-6.056-6.78-10.911-14.539-14.354-22.952c52.78-68.838,52.78-177.999,0-246.846c3.337-8.148,7.998-15.678,13.78-22.298 c12.482,3.081,24.488,4.643,35.858,4.643h0.018c65.342,0,96.971-48.287,108.782-86.908c4.652-0.803,9.393-1.201,14.177-1.201 c4.785,0,9.516,0.397,14.177,1.201c11.802,38.621,43.432,86.916,108.791,86.908c11.379,0,23.384-1.562,35.858-4.652 c5.791,6.63,10.452,14.159,13.789,22.307c-52.78,68.846-52.78,178.008,0,246.846c-3.443,8.413-8.298,16.172-14.354,22.952 c-12.156-2.578-28.61-5.058-47.113-5.058C321.532,405.816,283.52,420.709,255.837,448.639\"></path> <g> <path style=\"fill:#F0EDE0;\" d=\"M308.802,220.363H202.871c-4.873,0-8.828-3.955-8.828-8.828s3.955-8.828,8.828-8.828h105.931 c4.873,0,8.828,3.955,8.828,8.828S313.675,220.363,308.802,220.363\"></path> <path style=\"fill:#F0EDE0;\" d=\"M308.802,264.501H202.871c-4.873,0-8.828-3.955-8.828-8.828c0-4.873,3.955-8.828,8.828-8.828 h105.931c4.873,0,8.828,3.955,8.828,8.828C317.63,260.546,313.675,264.501,308.802,264.501\"></path> <path style=\"fill:#F0EDE0;\" d=\"M308.802,308.639H202.871c-4.873,0-8.828-3.955-8.828-8.828s3.955-8.828,8.828-8.828h105.931 c4.873,0,8.828,3.955,8.828,8.828S313.675,308.639,308.802,308.639\"></path> <path style=\"fill:#F0EDE0;\" d=\"M264.664,158.57c0,4.873-3.955,8.828-8.828,8.828s-8.828-3.955-8.828-8.828 s3.955-8.828,8.828-8.828S264.664,153.697,264.664,158.57\"></path> <path style=\"fill:#F0EDE0;\" d=\"M264.664,352.777c0,4.873-3.955,8.828-8.828,8.828s-8.828-3.955-8.828-8.828 s3.955-8.828,8.828-8.828S264.664,347.904,264.664,352.777\"></path> </g> </g> </g></svg>";
        } else {
            badgeIconSvg = "<svg class=\"badge-icon\" viewBox=\"0 0 16 16\" fill=\"none\" xmlns=\"http://www.w3.org/2000/svg\"><polygon points=\"8 1 10.16 5.52 15 6.13 11.5 9.68 12.32 14.5 8 12 3.68 14.5 4.5 9.68 1 6.13 5.84 5.52 8 1\" stroke=\"currentColor\" stroke-width=\"1.5\" stroke-linecap=\"round\" stroke-linejoin=\"round\"></polygon></svg>";
        }
    }
%>
<div class="product-card" 
   data-id="<%= id %>" 
   data-name="<%= name %>" 
   data-price="<%= price.replace(",", ".") %>" 
   data-format="<%= ml %> ML" 
   data-concentration="<%= format %>"
   data-ml="<%= ml %> ML"
   data-id-formato="${requestScope.currentProfumo != null && requestScope.currentProfumo.defaultFormato != null ? requestScope.currentProfumo.defaultFormato.id : (not empty param.idFormato ? param.idFormato : '')}"
   data-stock="${requestScope.currentProfumo != null && requestScope.currentProfumo.defaultFormato != null ? requestScope.currentProfumo.defaultFormato.quantitaMagazzino : (not empty param.stock ? param.stock : '99')}"
   data-brand="${requestScope.currentProfumo != null ? requestScope.currentProfumo.nomeBrand : param.brand}"
   data-collection="${requestScope.currentProfumo != null ? requestScope.currentProfumo.collezione : ''}"
   data-concentration="${requestScope.currentProfumo != null ? requestScope.currentProfumo.concentrazione : ''}"
   data-pricemax='<%= priceMax != null ? priceMax : "" %>'
   data-image="<%= image %>">
    <%-- Immagine e Azioni Hover --%>
    <div class="card-image-wrapper">
        <a href="${pageContext.request.contextPath}/prodotto?id=<%= id %>" class="card-image-link">
            <div class="product-image" <%= stock <= 0 ? "style=\"filter: grayscale(100%); opacity: 0.6;\"" : "" %>>
                <img src="<%= image %>" alt="<%= name %>" class="img-slide slide-active" data-index="0">
                <% if (hoverImage != null && !hoverImage.isEmpty() && !hoverImage.equals("null")) { %>
                <img src="${pageContext.request.contextPath}/<%= hoverImage %>" alt="<%= name %> Note" class="img-slide" data-index="1">
                <%-- Progress Bars per lo Slideshow Hover --%>
                <div class="card-progress-bars">
                    <div class="progress-bar" data-target="0"><div class="progress"></div></div>
                    <div class="progress-bar" data-target="1"><div class="progress"></div></div>
                </div>
                <% } %>
            </div>
        </a>
        <%-- Badges --%>
        <% if (stock <= 0) { %>
            <div class="card-ribbon esaurito"><span>Esaurito</span></div>
        <% } else if (oldPrice != null && !oldPrice.isEmpty() && !oldPrice.equals("null")) { %>
            <div class="card-ribbon"><span>Offerta</span></div>
        <% } %>
        <div class="card-badges-container">
            <div class="card-badge">
                <%= badgeIconSvg %>
                <span class="badge-text"><%= badge %></span>
            </div>
        </div>
        <%-- Azioni Hover --%>
        <div class="card-hover-actions">
            <button class="action-btn add-to-cart-btn" aria-label="Aggiungi al carrello" title="Aggiungi al carrello" <%= stock <= 0 ? "disabled style=\"cursor: not-allowed; opacity: 0.5;\"" : "" %>>
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" class="icon-action"><path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"></path><line x1="3" y1="6" x2="21" y2="6"></line><path d="M16 10a4 4 0 0 1-8 0"></path></svg>
            </button>
            <button class="action-btn add-to-wishlist-trigger" aria-label="Aggiungi alla Wishlist" title="Aggiungi alla Wishlist">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" class="icon-action"><path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"></path></svg>
            </button>
        </div>
    </div>
    <%-- Container Inferiore con Testi e Aggiunta Rapida --%>
    <div class="card-bottom-container">
        <%-- Informazioni Prodotto (Visibili di default) --%>
        <div class="card-info-wrapper">
            <p class="brand"><%= brand %></p>
            <a href="${pageContext.request.contextPath}/prodotto?id=<%= id %>" class="title-link">
                <h3 style="font-family: 'Philosopher', serif; display: flex; align-items: center; justify-content: center; gap: 6px; margin: 0; margin-bottom: 5px;">
                    <%= name %>
                    <%= iconHtml %>
                </h3>
            </a>
            <c:if test="${not empty requestScope.currentProfumo.collezione}">
                <div class="list-view-extra list-view-collezione" style="display: none; font-family: 'Philosopher', serif; font-style: italic; color: #666; font-size: 0.95rem; margin-top: 2px;">
                    ${requestScope.currentProfumo.collezione} Collection
                </div>
            </c:if>
            <div class="list-view-extra list-view-concentrazione" style="display: none; text-transform: uppercase; letter-spacing: 0.5px; color: #888; font-size: 0.85rem; margin-top: 4px; margin-bottom: 8px;">
                ${not empty requestScope.currentProfumo.concentrazione ? requestScope.currentProfumo.concentrazione : ''}<c:if test="${empty requestScope.currentProfumo.concentrazione}"><%= format %></c:if> &mdash; ${not empty requestScope.currentProfumo.annoUscita ? requestScope.currentProfumo.annoUscita : ''}
            </div>
            <div class="card-rating" style="display: flex; align-items: center; gap: 4px;">
                <span class="rating-value" style="font-weight: 600; font-size: 0.9rem; color: var(--color-onyx);"><%= String.format(java.util.Locale.US, "%.1f", rating) %></span>
                <div class="stars" style="display: flex; margin-left: 2px;">
                <span class="stars-outer" style="position: relative; display: inline-block; color: #e0e0e0; font-size: 1.1rem; line-height: 1;">
                  &#9733;&#9733;&#9733;&#9733;&#9733;
                  <span class="stars-inner" style="position: absolute; top: 0; left: 0; white-space: nowrap; overflow: hidden; color: var(--color-brown-red); width: <%= String.format(java.util.Locale.US, "%.1f", rating * 20) %>%;">
                    &#9733;&#9733;&#9733;&#9733;&#9733;
                  </span>
                </span>
                </div>
                <span class="rating-count" style="font-size: 0.75rem; color: #999; margin-left: 4px;">(<%= reviews %>)</span>
            </div>
            <p class="format"><%= format %> - <%= ml %> ML</p>
            <div class="price-container">
                <% if (stock > 0 && oldPrice != null && !oldPrice.isEmpty() && !oldPrice.equals("null")) { %>
                <span class="price-old">&euro; <%= oldPrice %></span>
                <% } %>
                <span class="price-new">&euro; <%= price %></span>
            </div>
        </div>

    </div>
</div>

