@import com.jsrom.modern_spring_fullstack_archetype.HomeService
@param HomeService homeService
<!DOCTYPE HTML>
<html
        lang="en"
        xmlns:th="http://www.thymeleaf.org">
<head>
    <title>Home</title>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
    <link rel="stylesheet" href="/main.css">
    <script src="/js/flowbite.min.js"></script>
    <script src="/js/htmx.min.js"></script>
</head>
<body class="bg-gray-100 p-10">

<h1 class="text-3xl font-bold mb-5">Spring + JTE + Tailwindcss + Flowbite + Htmx</h1>

<!-- Botón que abre modal -->
<button data-modal-target="defaultModal" data-modal-toggle="defaultModal"
    class="block text-white bg-blue-700 hover:bg-blue-800 font-medium rounded-lg text-sm px-5 py-2.5">
    Abrir modal
</button>

<!-- Modal -->
<div id="defaultModal" tabindex="-1" aria-hidden="true"
    class="hidden fixed top-0 left-0 right-0 z-50 p-4 w-full h-full bg-black/50 flex items-center justify-center">
    <div class="bg-white rounded-lg shadow p-6">
        <h3 class="text-lg font-bold mb-4">Título del Modal</h3>
        <p class="mb-4">Este modal está funcionando con Flowbite</p>
        <button data-modal-hide="defaultModal" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded">
            Cerrar
        </button>
    </div>
</div>

@template.current-Time(homeService = homeService)

<button 
hx-get="/current-time" 
hx-target="#current-time"
hx-swap="outerHTML"
class="mt-5 bg-green-500 hover:bg-green-600 text-white px-4 py-2 rounded">
    Obtener hora actual
</button>

</body>
</html>