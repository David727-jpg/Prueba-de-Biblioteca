<%-- 
    Document   : estado-mora
    Created on : 11-28-2025, 12:43:05 AM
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
    <title>Estado Mora - Biblioteca</title>
    <link rel="stylesheet" href="../css/estilos.css">
</head>
<body>
    <header>
        <div class="container">
            <h1>Estado de Mora</h1>
            <nav>
                <span><%= session.getAttribute("usuarioNombre") %></span>
                <a href="mis-prestamos.jsp">Prestamos</a>
                <a href="<%= dashUrl %>">Panel</a>
                <form action="../LogoutServlet" method="post" style="display: inline;">
                    <button type="submit" class="logout-btn">Salir</button>
                </form>
            </nav>
        </div>
    </header>

    <main class="container">
        <div style="background: white; padding: 2rem; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); margin: 2rem 0;">
            <h2>Consultar Mora</h2>
            
            <div style="margin: 2rem 0; padding: 1.5rem; background: #d4edda; border: 1px solid #c3e6cb; border-radius: 6px;">
                <h3 style="color: #155724; margin-top: 0;">Estado Actual</h3>
                <p><strong>Mora pendiente:</strong> <span style="color: #27ae60; font-size: 1.2rem;">$0.00</span></p>
                <p><strong>Prestamos con retraso:</strong> 0</p>
                <p><strong>Estado:</strong> <span style="color: #27ae60; font-weight: bold;">✓ Al dia</span></p>
            </div>
            
            <div style="background: #e8f4fd; padding: 1rem; border-radius: 6px; border-left: 4px solid #3498db;">
                <p><strong>Info importante:</strong></p>
                <ul style="margin: 0.5rem 0;">
                    <li>La mora es de $1.00 por dia de atraso</li>
                    <li>No puedes hacer nuevos prestamos si tienes mora</li>
                    <li>El pago se hace en la biblioteca</li>
                </ul>
            </div>
            
            <div style="margin-top: 2rem; text-align: center;">
                <button onclick="verDetalleMora()">Ver Detalle</button>
            </div>
        </div>
    </main>

    <footer>
        <div class="container">
            <p>&copy; 2024 Biblioteca UDB</p>
        </div>
    </footer>

    <script>
        function verDetalleMora() {
            console.log('mostrando detalle de mora');
            alert('Ver detalle - conectar con servlet Java para info completa');
        }
    </script>
</body>
</html>