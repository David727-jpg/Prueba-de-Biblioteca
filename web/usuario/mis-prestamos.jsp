<%-- 
    Document   : mis-prestamos
    Created on : 11-28-2025, 12:41:50 AM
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
    <title>Mis Prestamos - Biblioteca</title>
    <link rel="stylesheet" href="../css/estilos.css">
    <style>
        .card-prestamo {
            background: white;
            padding: 1.5rem;
            border-radius: 8px;
            margin-bottom: 1rem;
            border-left: 4px solid #3498db;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .card-prestamo.vencido {
            border-left-color: #e74c3c;
            background: #fff5f5;
        }
        
        .card-prestamo.proximo {
            border-left-color: #f39c12;
            background: #fffef5;
        }
        
        .info-prestamo {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin: 1rem 0;
        }
        
        .badge {
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 0.85rem;
            font-weight: bold;
        }
        
        .badge-ok { background: #27ae60; color: white; }
        .badge-proximo { background: #f39c12; color: white; }
        .badge-vencido { background: #e74c3c; color: white; }
    </style>
</head>
<body>
    <header>
        <div class="container">
            <h1>Mis Prestamos</h1>
            <nav>
                <span><%= session.getAttribute("usuarioNombre") %></span>
                <a href="prestamos.jsp">Solicitar</a>
                <a href="<%= dashUrl %>">Mi Panel</a>
                <form action="../LogoutServlet" method="post" style="display: inline;">
                    <button type="submit" class="logout-btn">Salir</button>
                </form>
            </nav>
        </div>
    </header>

    <main class="container">
        <div style="padding: 2rem 0;">
            <div style="background: white; padding: 2rem; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1);">
                <h2>Prestamos Activos</h2>
                <p>Revisa tus prestamos actuales y fechas de devolucion</p>
                
                <div id="listaPrestamos" style="margin-top: 2rem;">
                    <!-- prestamos se cargan aca -->
                    <p>Cargando prestamos...</p>
                </div>
            </div>
        </div>
    </main>

    <footer>
        <div class="container">
            <p>&copy; 2024 Biblioteca UDB</p>
        </div>
    </footer>

    <script>
        // simular datos - despues conectar con servlet
        const prestamos = [
            {
                id: 1,
                titulo: "Introduccion a la Programacion",
                autor: "Juan Perez",
                fechaPrest: "2024-03-01",
                fechaLimite: "2024-03-16",
                diasRest: 2,
                mora: 0
            },
            {
                id: 2,
                titulo: "Base de Datos Avanzadas",
                autor: "Maria Gonzalez",
                fechaPrest: "2024-03-05",
                fechaLimite: "2024-04-04",
                diasRest: 25,
                mora: 0
            }
        ];
        
        document.addEventListener('DOMContentLoaded', function() {
            console.log('cargando prestamos del usuario...');
            mostrarPrestamos();
        });
        
        function mostrarPrestamos() {
            const lista = document.getElementById('listaPrestamos');
            
            if (prestamos.length === 0) {
                lista.innerHTML = '<p style="text-align: center; color: #7f8c8d; padding: 2rem;">No tienes prestamos activos</p>';
                return;
            }
            
            lista.innerHTML = '';
            
            prestamos.forEach(p => {
                // calcular clase
                let claseCard = 'card-prestamo';
                let badge = 'badge-ok';
                let textoBadge = 'Al dia';
                
                if (p.diasRest < 0) {
                    claseCard += ' vencido';
                    badge = 'badge-vencido';
                    textoBadge = 'VENCIDO';
                } else if (p.diasRest <= 3) {
                    claseCard += ' proximo';
                    badge = 'badge-proximo';
                    textoBadge = 'Proximo';
                }
                
                const textoDias = p.diasRest >= 0 ? 
                    `${p.diasRest} dias restantes` : 
                    `${Math.abs(p.diasRest)} dias de atraso`;
                
                const card = document.createElement('div');
                card.className = claseCard;
                card.innerHTML = `
                    <h3>${p.titulo}</h3>
                    <div class="info-prestamo">
                        <div><strong>Autor:</strong> ${p.autor}</div>
                        <div><strong>Fecha prestamo:</strong> ${p.fechaPrest}</div>
                        <div><strong>Fecha limite:</strong> ${p.fechaLimite}</div>
                        <div><strong>Estado:</strong> <span class="badge ${badge}">${textoBadge}</span></div>
                    </div>
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 1rem; padding-top: 1rem; border-top: 1px solid #eee;">
                        <div>
                            <strong>${textoDias}</strong>
                            ${p.mora > 0 ? `<span style="color: #e74c3c; margin-left: 1rem;">Mora: $${p.mora.toFixed(2)}</span>` : ''}
                        </div>
                        ${p.diasRest > 3 ? '<button onclick="renovarPrestamo(' + p.id + ')">Renovar</button>' : ''}
                    </div>
                `;
                lista.appendChild(card);
            });
        }
        
        function renovarPrestamo(id) {
            if (confirm('Renovar prestamo por 15 dias mas?')) {
                console.log('renovando prestamo:', id);
                alert('Prestamo renovado - conectar con servlet Java');
                // TODO: implementar servlet
            }
        }
    </script>
</body>
</html>