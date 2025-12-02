<%-- 
    Document   : historial
    Created on : 11-28-2025, 12:42:31 AM
    Author     : josed
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String usuarioTipo = (String) session.getAttribute("usuarioTipo");
    if (usuarioTipo == null || (!"ALUMNO".equals(usuarioTipo) && !"PROFESOR".equals(usuarioTipo))) {
        response.sendRedirect("../login.jsp");
        return;
    }
    String dashUrl = "PROFESOR".equals(usuarioTipo) ? "dashboard-profesor.jsp" : "dashboard-alumno.jsp";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Historial - Biblioteca</title>
    <link rel="stylesheet" href="../css/estilos.css">
</head>
<body>
    <header>
        <div class="container">
            <h1>Historial</h1>
            <nav>
                <span><%= session.getAttribute("usuarioNombre") %></span>
                <a href="mis-prestamos.jsp">Activos</a>
                <a href="<%= dashUrl %>">Panel</a>
                <form action="../LogoutServlet" method="post" style="display: inline;">
                    <button type="submit" class="logout-btn">Salir</button>
                </form>
            </nav>
        </div>
    </header>

    <main class="container">
        <div style="background: white; padding: 2rem; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); margin: 2rem 0;">
            <h2>Historial de Prestamos</h2>
            <p>Revisa tu historial completo en la biblioteca</p>
            
            <div style="margin-top: 2rem; padding: 1rem; background: #f8f9fa; border-radius: 6px;">
                <p><strong>Funcionalidad pendiente</strong></p>
                <p>Este modulo va a mostrar:</p>
                <ul style="margin-top: 0.5rem;">
                    <li>Historial completo de prestamos</li>
                    <li>Stats de uso</li>
                    <li>Materiales que mas has pedido</li>
                    <li>Opcion para exportar</li>
                </ul>
                <p style="margin-top: 1rem; color: #7f8c8d; font-size: 0.9rem;">
                    <em>- Por implementar con servlet Java -</em>
                </p>
            </div>
        </div>
    </main>

    <footer>
        <div class="container">
            <p>&copy; 2024 Biblioteca UDB</p>
        </div>
    </footer>
</body>
</html>