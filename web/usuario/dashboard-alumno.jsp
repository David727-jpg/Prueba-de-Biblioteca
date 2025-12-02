<%-- 
    Document   : dashboard-alumno
    Created on : 11-27-2025, 08:09:07 PM
    Author     : josed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String usuarioTipo = (String) session.getAttribute("usuarioTipo");
    if (usuarioTipo == null || !"ALUMNO".equals(usuarioTipo)) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Panel del Alumno - Biblioteca UDB</title>
    <link rel="stylesheet" href="../css/estilos.css">
    <style>
        .privilege-badge {
            background: #e67e22;
            color: white;
            padding: 0.3rem 0.8rem;
            border-radius: 20px;
            font-size: 0.8rem;
            margin-left: 1rem;
        }
        .dashboard {
            padding: 2rem 0;
        }
        .welcome-banner {
            background: linear-gradient(135deg, #d35400, #e67e22);
            color: white;
            padding: 2rem;
            border-radius: 10px;
            margin-bottom: 2rem;
        }
        .modules-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
        }
        .module-card {
            background: white;
            padding: 2rem;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            transition: transform 0.3s;
            text-decoration: none;
            color: inherit;
        }
        .module-card:hover {
            transform: translateY(-5px);
            text-decoration: none;
            color: inherit;
        }
        .module-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
        }
        .logout-btn {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 4px;
            cursor: pointer;
            margin-left: 1rem;
        }
    </style>
</head>
<body>
    <header>
        <div class="container">
            <h1>Panel del Alumno <span class="privilege-badge">3 prestamos simultaneos</span></h1>
            <nav>
                <span>Bienvenido, <%= session.getAttribute("usuarioNombre") %></span>
                <a href="../publico/index.html">Catalogo Publico</a>
                <form action="../LogoutServlet" method="post" style="display: inline;">
                    <button type="submit" class="logout-btn">Cerrar Sesion</button>
                </form>
            </nav>
        </div>
    </header>

    <main class="container">
        <div class="dashboard">
            <div class="welcome-banner">
                <h2>Bienvenido Alumno</h2>
                <p>Consulte materiales y realice prestamos segun los limites establecidos.</p>
            </div>
            
            <div class="modules-grid">
                <a href="prestamos.jsp" class="module-card">
                    <div class="module-icon"></div>
                    <h3>Solicitar Prestamo</h3>
                    <p>Realizar prestamos de materiales bibliograficos</p>
                    <small><strong>Limite: 3 prestamos simultaneos</strong></small>
                </a>
                
                <a href="mis-prestamos.jsp" class="module-card">
                    <div class="module-icon"></div>
                    <h3>Mis Prestamos Activos</h3>
                    <p>Consultar y gestionar sus prestamos actuales</p>
                </a>
                
                <a href="historial.jsp" class="module-card">
                    <div class="module-icon"></div>
                    <h3>Historial de Prestamos</h3>
                    <p>Ver su historial completo de prestamos</p>
                </a>
                
                <a href="estado-mora.jsp" class="module-card">
                    <div class="module-icon"></div>
                    <h3>Estado de Mora</h3>
                    <p>Consultar moras pendientes de pago</p>
                </a>
            </div>
        </div>
    </main>
    
    <footer>
        <div class="container">
            <p>&copy; 2024 Biblioteca Universidad Don Bosco</p>
        </div>
    </footer>
</body>
</html>