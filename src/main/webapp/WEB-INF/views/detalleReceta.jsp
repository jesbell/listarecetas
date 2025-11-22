<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalle de receta</title>
    <link rel="stylesheet" href="/css/estilos.css">
</head>
<body>
    <h1>Detalle de Receta</h1>

    <!-- si no existe receta -->
    <c:if test="${not empty noEncontrada}">
        <p style="color:red;">${noEncontrada}</p>
        <a href="/recetas">Volver</a>
    </c:if>

    <!-- Si receta existe -->
     <c:if test="${empty noEncontrada}">
        <h2>${nombreReceta}</h2>

        <h3>Ingredientes:</h3>
        <ul>
            <c:forEach var="ingrediente" items="${ingredientes}">
                <li>${ingrediente}</li>
            </c:forEach>
        </ul>

        <a href="/recetas">Volver</a>
    </c:if>

</body>
</html>