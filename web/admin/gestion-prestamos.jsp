<%-- 
    Document   : gestion-prestamos
    Created on : 11-29-2025, 12:26:19 AM
    Author     : josed
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // revisar que sea admin
    String usuarioTipo = (String) session.getAttribute("usuarioTipo");
    if (usuarioTipo == null || !"ADMINISTRADOR".equals(usuarioTipo)) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Prestamos - Admin</title>
    <link rel="stylesheet" href="../css/estilos.css">
    <style>
        .contenedor-prestamos { padding: 2rem 0; }
        
        .pestanas {
            display: flex;
            border-bottom: 2px solid #ddd;
            margin-bottom: 2rem;
        }
        
        .pestana {
            padding: 1rem 2rem;
            background: #f5f5f5;
            border: none;
            cursor: pointer;
            border-bottom: 3px solid transparent;
        }
        
        .pestana.activa {
            background: white;
            border-bottom: 3px solid #3498db;
            font-weight: bold;
        }
        
        .contenido-pestana { display: none; }
        .contenido-pestana.activa { display: block; }
        
        .tarjetas-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 2rem;
        }
        
        .tarjeta-stat {
            background: white;
            padding: 1.5rem;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .numero-stat {
            font-size: 2rem;
            font-weight: bold;
            color: #2c3e50;
        }
        
        .tabla-container {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        table { width: 100%; border-collapse: collapse; }
        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }
        th {
            background: #34495e;
            color: white;
        }
        tr:hover { background: #f8f9fa; }
        
        .badge {
            padding: 4px 8px;
            border-radius: 12px;
            font-size: 0.8rem;
            font-weight: bold;
        }
        .badge-activo { background: #3498db; color: white; }
        .badge-devuelto { background: #27ae60; color: white; }
        .badge-vencido { background: #e74c3c; color: white; }
        
        .btn-success {
            background: #27ae60;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
        }
        
        .btn-info {
            background: #17a2b8;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
        }
        
        .alerta-amarilla {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            color: #856404;
            padding: 1rem;
            border-radius: 6px;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
    <header>
        <div class="container">
            <h1>Gestion de Prestamos</h1>
            <nav>
                <span><%= session.getAttribute("usuarioNombre") %></span>
                <a href="dashboard.jsp">Panel</a>
                <a href="gestion-ejemplares.jsp">Ejemplares</a>
                <a href="gestion-usuarios.jsp">Usuarios</a>
                <a href="configuracion.jsp">Config</a>
                <a href="reportes.jsp">Reportes</a>
                <form action="../LogoutServlet" method="post" style="display: inline;">
                    <button type="submit" class="logout-btn">Salir</button>
                </form>
            </nav>
        </div>
    </header>

    <main class="container">
        <div class="contenedor-prestamos">
            <!-- stats rapidas -->
            <div class="tarjetas-stats">
                <div class="tarjeta-stat">
                    <div class="numero-stat" id="totalPrest">--</div>
                    <div>Total Prestamos</div>
                </div>
                <div class="tarjeta-stat">
                    <div class="numero-stat" id="prestActivos">--</div>
                    <div>Activos</div>
                </div>
                <div class="tarjeta-stat">
                    <div class="numero-stat" id="prestVencidos">--</div>
                    <div>Vencidos</div>
                </div>
                <div class="tarjeta-stat">
                    <div class="numero-stat" id="moraTotal">--</div>
                    <div>Mora Total</div>
                </div>
            </div>

            <!-- pestañas -->
            <div class="pestanas">
                <button class="pestana activa" onclick="cambiarPestana('activos')">Activos</button>
                <button class="pestana" onclick="cambiarPestana('vencidos')">Vencidos</button>
                <button class="pestana" onclick="cambiarPestana('historial')">Historial</button>
                <button class="pestana" onclick="cambiarPestana('devolver')">Devolver</button>
            </div>

            <!-- pestaña activos -->
            <div id="pest-activos" class="contenido-pestana activa">
                <div class="tabla-container">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Usuario</th>
                                <th>Material</th>
                                <th>Fecha Prestamo</th>
                                <th>Fecha Limite</th>
                                <th>Dias Rest.</th>
                                <th>Estado</th>
                                <th>Mora</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyActivos">
                            <tr>
                                <td colspan="9" style="text-align: center; padding: 2rem;">
                                    Cargando...
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- pestaña vencidos -->
            <div id="pest-vencidos" class="contenido-pestana">
                <div class="alerta-amarilla">
                    ⚠️ Prestamos vencidos - contactar usuarios
                </div>
                <div class="tabla-container">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Usuario</th>
                                <th>Material</th>
                                <th>Fecha Prest.</th>
                                <th>Fecha Limite</th>
                                <th>Dias Atraso</th>
                                <th>Mora</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyVencidos">
                            <tr>
                                <td colspan="8" style="text-align: center; padding: 2rem;">
                                    Cargando...
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- pestaña historial -->
            <div id="pest-historial" class="contenido-pestana">
                <div style="margin-bottom: 1rem;">
                    <input type="text" id="buscarHist" placeholder="Buscar..." style="padding: 8px; width: 300px;">
                    <button onclick="buscarEnHistorial()">Buscar</button>
                </div>
                <div class="tabla-container">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Usuario</th>
                                <th>Material</th>
                                <th>Fecha Prest.</th>
                                <th>Fecha Dev.</th>
                                <th>Estado</th>
                                <th>Mora</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyHistorial">
                            <tr>
                                <td colspan="7" style="text-align: center; padding: 2rem;">
                                    Cargando historial...
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- pestaña devolver -->
            <div id="pest-devolver" class="contenido-pestana">
                <div style="background: white; padding: 2rem; border-radius: 8px;">
                    <h3>Registrar Devolucion</h3>
                    <p>Busca un prestamo activo para marcar como devuelto</p>
                    
                    <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 1rem; margin-top: 1rem;">
                        <input type="text" id="buscarDev" placeholder="ID prestamo, usuario o material...">
                        <button onclick="buscarParaDevolver()">Buscar</button>
                    </div>
                    
                    <div id="resultadoDev" style="margin-top: 2rem; display: none;">
                        <!-- aca se muestra el resultado -->
                    </div>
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
        // datos de prueba
        let prestActivos = [];
        let prestVencidos = [];
        let historial = [];
        
        document.addEventListener('DOMContentLoaded', function() {
            console.log('cargando datos de prestamos...');
            cargarDatos();
        });
        
        function cargarDatos() {
            // simular datos - despues conectar con Java
            prestActivos = [
                {
                    id: 1,
                    usuario: "Ana Garcia (Alumno)",
                    material: "Intro Programacion",
                    fechaPrest: "2024-03-01",
                    fechaLimite: "2024-03-16",
                    diasRest: 2,
                    estado: "proximo",
                    mora: 0
                },
                {
                    id: 2,
                    usuario: "Prof. Carlos",
                    material: "Base Datos Avanzadas",
                    fechaPrest: "2024-03-05",
                    fechaLimite: "2024-04-04",
                    diasRest: 25,
                    estado: "normal",
                    mora: 0
                }
            ];
            
            prestVencidos = [
                {
                    id: 3,
                    usuario: "Luis Martinez",
                    material: "Quimica Organica",
                    fechaPrest: "2024-02-15",
                    fechaLimite: "2024-03-01",
                    diasAtraso: 10,
                    mora: 10.00
                }
            ];
            
            mostrarActivos();
            mostrarVencidos();
            actualizarStats();
        }
        
        function cambiarPestana(nombre) {
            // ocultar todas
            document.querySelectorAll('.pestana').forEach(p => p.classList.remove('activa'));
            document.querySelectorAll('.contenido-pestana').forEach(c => c.classList.remove('activa'));
            
            // mostrar la seleccionada
            document.querySelector(`[onclick="cambiarPestana('${nombre}')"]`).classList.add('activa');
            document.getElementById(`pest-${nombre}`).classList.add('activa');
            
            console.log('cambiado a pestana:', nombre);
        }
        
        function mostrarActivos() {
            const tbody = document.getElementById('tbodyActivos');
            tbody.innerHTML = '';
            
            if (prestActivos.length === 0) {
                tbody.innerHTML = '<tr><td colspan="9" style="text-align: center;">No hay prestamos activos</td></tr>';
                return;
            }
            
            prestActivos.forEach(p => {
                const tr = document.createElement('tr');
                
                // calcular color dias restantes
                let colorDias = p.diasRest < 0 ? '#e74c3c' : (p.diasRest <= 2 ? '#f39c12' : '#27ae60');
                let textoDias = p.diasRest >= 0 ? `${p.diasRest} dias` : `${Math.abs(p.diasRest)} dias atraso`;
                
                tr.innerHTML = `
                    <td>${p.id}</td>
                    <td>${p.usuario}</td>
                    <td>${p.material}</td>
                    <td>${p.fechaPrest}</td>
                    <td>${p.fechaLimite}</td>
                    <td style="color: ${colorDias}; font-weight: bold;">${textoDias}</td>
                    <td><span class="badge ${p.mora > 0 ? 'badge-vencido' : 'badge-activo'}">${p.mora > 0 ? 'MORA' : 'OK'}</span></td>
                    <td>$${p.mora.toFixed(2)}</td>
                    <td>
                        <button class="btn-success" onclick="marcarDevuelto(${p.id})">Devolver</button>
                        <button class="btn-info" onclick="renovar(${p.id})">Renovar</button>
                    </td>
                `;
                tbody.appendChild(tr);
            });
        }
        
        function mostrarVencidos() {
            const tbody = document.getElementById('tbodyVencidos');
            tbody.innerHTML = '';
            
            if (prestVencidos.length === 0) {
                tbody.innerHTML = '<tr><td colspan="8" style="text-align: center;">No hay prestamos vencidos</td></tr>';
                return;
            }
            
            prestVencidos.forEach(p => {
                const tr = document.createElement('tr');
                tr.innerHTML = `
                    <td>${p.id}</td>
                    <td>${p.usuario}</td>
                    <td>${p.material}</td>
                    <td>${p.fechaPrest}</td>
                    <td>${p.fechaLimite}</td>
                    <td style="color: #e74c3c; font-weight: bold;">${p.diasAtraso} dias</td>
                    <td style="color: #e74c3c; font-weight: bold;">$${p.mora.toFixed(2)}</td>
                    <td>
                        <button class="btn-success" onclick="marcarDevuelto(${p.id})">Devolver</button>
                    </td>
                `;
                tbody.appendChild(tr);
            });
        }
        
        function actualizarStats() {
            const total = prestActivos.length + prestVencidos.length;
            const moraT = [...prestActivos, ...prestVencidos].reduce((sum, p) => sum + (p.mora || 0), 0);
            
            document.getElementById('totalPrest').textContent = total;
            document.getElementById('prestActivos').textContent = prestActivos.length;
            document.getElementById('prestVencidos').textContent = prestVencidos.length;
            document.getElementById('moraTotal').textContent = '$' + moraT.toFixed(2);
        }
        
        function marcarDevuelto(id) {
            if (confirm('Registrar devolucion del prestamo ' + id + '?')) {
                alert('Devolucion registrada - conectar con servlet Java');
                // TODO: llamar servlet
            }
        }
        
        function renovar(id) {
            if (confirm('Renovar prestamo ' + id + ' por 15 dias mas?')) {
                alert('Prestamo renovado - conectar con servlet');
                // TODO: llamar servlet
            }
        }
        
        function buscarEnHistorial() {
            const termino = document.getElementById('buscarHist').value;
            console.log('buscando en historial:', termino);
            alert('Busqueda: ' + termino + ' - implementar con servlet');
        }
        
        function buscarParaDevolver() {
            const termino = document.getElementById('buscarDev').value;
            if (!termino) {
                alert('Ingresa algo para buscar');
                return;
            }
            console.log('buscando para devolver:', termino);
            alert('Busqueda: ' + termino + ' - implementar con servlet');
        }
    </script>
</body>
</html>