<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Miniflix - Home</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        .scrollbar-hide::-webkit-scrollbar { display: none; }
        .scrollbar-hide { -ms-overflow-style: none; scrollbar-width: none; }

        /* Slider de Recomendadas */
        #slideRecomendadas {
            position: relative;
            width: 100%;
            max-width: 800px; /* ancho máximo de la imagen */
            height: 450px; /* altura fija */
            margin: 0 auto;
            overflow: hidden;
            border-radius: 12px;
        }

        .slide-item {
            position: absolute;
            width: 100%;
            height: 100%;
            top: 0;
            left: 100%;
            opacity: 0;
            transition: all 0.5s ease;
        }

        .slide-item.active {
            left: 0;
            opacity: 1;
        }

        .slide-item img {
            width: 100%;
            height: 100%;
            object-fit: cover; /* ajusta imagen sin deformar */
            border-radius: 12px;
        }
    </style>
</head>
<body class="bg-gray-900 text-white">

    <!-- Header y Navbar -->
    <jsp:include page="../shared/header.jsp" />
    <jsp:include page="../shared/navbar.jsp" />

    <!-- Slide Recomendadas -->
    <section class="mt-20 max-w-7xl mx-auto px-4">
        <h2 class="text-xl font-semibold mb-4 text-center">Recomendadas para ti</h2>
        <div id="slideRecomendadas">
            <div class="slide-item active">
                <img src="https://images.squarespace-cdn.com/content/v1/51b3dc8ee4b051b96ceb10de/1600041290961-QV53ZKSZMYB9IEIVJRMT/image-asset.jpeg" alt="The Batman">
            </div>
            <div class="slide-item">
                <img src="https://lumiere-a.akamaihd.net/v1/images/avatar-twow-videobg02_fae5d62e.jpeg?region=0,0,1920,1080&width=768" alt="Avatar 2">
            </div>
            <div class="slide-item">
                <img src="https://wallpapers.com/images/hd/spider-man-no-way-home-background-mcg8r3eg84os1zue.jpg" alt="Spiderman">
            </div>
            <div class="slide-item">
                <img src="https://dx35vtwkllhj9.cloudfront.net/universalstudios/jurassic-world-dominion/images/regions/us/share.png" alt="Jurassic World">
            </div>
            <div class="slide-item">
                <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT8BXFfFytTzv-2m-nyrEap1YqxzP5bxBBFTw&s" alt="Matrix 4">
            </div>
        </div>

        <!-- Botones -->
        <div class="flex justify-center gap-2 py-4">
            <button class="btn btn-xs bg-gray-700 hover:bg-gray-600" onclick="goToSlide(0)">1</button>
            <button class="btn btn-xs bg-gray-700 hover:bg-gray-600" onclick="goToSlide(1)">2</button>
            <button class="btn btn-xs bg-gray-700 hover:bg-gray-600" onclick="goToSlide(2)">3</button>
            <button class="btn btn-xs bg-gray-700 hover:bg-gray-600" onclick="goToSlide(3)">4</button>
            <button class="btn btn-xs bg-gray-700 hover:bg-gray-600" onclick="goToSlide(4)">5</button>
        </div>
    </section>
<!-- Populares -->
<section class="mt-10 max-w-7xl mx-auto px-4">
    <h2 class="text-xl font-semibold mb-4">Populares</h2>
    <div class="flex overflow-x-scroll space-x-4 pb-4 scrollbar-hide">

        <!-- 1. Inception -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/populares/pelicula1.jpg" alt="Inception" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Inception</p>
            </div>
        </div>

        <!-- 2. The Dark Knight -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/populares/pelicula2.jpg" alt="The Dark Knight" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">The Dark Knight</p>
            </div>
        </div>

        <!-- 3. Interstellar -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/populares/pelicula3.jpg" alt="Interstellar" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Interstellar</p>
            </div>
        </div>

        <!-- 4. The Shawshank Redemption -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/populares/pelicula4.jpg" alt="The Shawshank Redemption" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">The Shawshank Redemption</p>
            </div>
        </div>

        <!-- 5. The Godfather -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/populares/pelicula5.jpg" alt="The Godfather" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">The Godfather</p>
            </div>
        </div>

        <!-- 6. Fight Club -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/populares/pelicula6.jpg" alt="Fight Club" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Fight Club</p>
            </div>
        </div>

        <!-- 7. Parasite -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/populares/pelicula7.jpg" alt="Parasite" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Parasite</p>
            </div>
        </div>

        <!-- 8. The Matrix -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/populares/pelicula8.jpg" alt="The Matrix" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">The Matrix</p>
            </div>
        </div>

        <!-- 9. Gladiator -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/populares/pelicula9.jpg" alt="Gladiator" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Gladiator</p>
            </div>
        </div>

        <!-- 10. The Lion King -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/populares/pelicula10.jpg" alt="The Lion King" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">The Lion King</p>
            </div>
        </div>

    </div>
</section>


<!-- Nuevos Lanzamientos -->
<section class="mt-10 max-w-7xl mx-auto px-4">
    <h2 class="text-xl font-semibold mb-4">Nuevos Lanzamientos</h2>
    <div class="flex overflow-x-scroll space-x-4 pb-4 scrollbar-hide">

        <!-- 1. Oppenheimer (2024) -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/lanzamientos/pelicula1.jpg" alt="Oppenheimer" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Oppenheimer</p>
            </div>
        </div>

        <!-- 2. Barbie (2024) -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/lanzamientos/pelicula2.jpg" alt="Barbie" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Barbie</p>
            </div>
        </div>

        <!-- 3. Mission: Impossible – Dead Reckoning (2024) -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/lanzamientos/pelicula3.jpg" alt="Mission: Impossible – Dead Reckoning" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Mission: Impossible – Dead Reckoning</p>
            </div>
        </div>

        <!-- 4. Dune: Part Two (2024) -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/lanzamientos/pelicula4.jpg" alt="Dune: Part Two" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Dune: Part Two</p>
            </div>
        </div>

        <!-- 5. Spider-Man: Beyond the Spider-Verse (2024) -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/lanzamientos/pelicula5.jpg" alt="Spider-Man: Beyond the Spider-Verse" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Spider-Man: Beyond the Spider-Verse</p>
            </div>
        </div>

        <!-- 6. Guardians of the Galaxy Vol. 3 (2025) -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/lanzamientos/pelicula6.jpg" alt="Guardians of the Galaxy Vol. 3" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Guardians of the Galaxy Vol. 3</p>
            </div>
        </div>

        <!-- 7. Transformers: Rise of the Beasts (2024) -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/lanzamientos/pelicula7.jpg" alt="Transformers: Rise of the Beasts" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Transformers: Rise of the Beasts</p>
            </div>
        </div>

        <!-- 8. Aquaman (2024) -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/lanzamientos/pelicula8.jpg" alt="Aquaman" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Aquaman</p>
            </div>
        </div>

        <!-- 9. Wonka (2024) -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/lanzamientos/pelicula9.jpg" alt="Wonka" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">Wonka</p>
            </div>
        </div>

        <!-- 10. The Hunger Games: The Ballad of Songbirds & Snakes (2025) -->
        <div class="min-w-[150px] relative group">
            <img src="${pageContext.request.contextPath}/assets/img/lanzamientos/pelicula10.jpg" alt="The Hunger Games: The Ballad of Songbirds & Snakes" class="rounded-lg shadow-lg w-full h-[225px] object-cover">
            <div class="absolute inset-0 bg-black bg-opacity-50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center rounded-lg">
                <p class="text-center text-sm font-semibold">The Hunger Games: The Ballad of Songbirds & Snakes</p>
            </div>
        </div>

    </div>
</section>

    <!-- Footer -->
    <jsp:include page="../shared/footer.jsp" />

    <!-- JS Slider -->
    <script>
        const slides = document.querySelectorAll("#slideRecomendadas .slide-item");
        let currentSlide = 0;

        function goToSlide(index) {
            slides[currentSlide].classList.remove("active");
            currentSlide = index;po
            slides[currentSlide].classList.add("active");
        }
    </script>

</body>
</html>
