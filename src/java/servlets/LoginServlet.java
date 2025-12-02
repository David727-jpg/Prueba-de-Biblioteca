package servlets;

import service.UsuarioService;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    private UsuarioService usuarioService;
    
    @Override
    public void init() throws ServletException {
        this.usuarioService = new UsuarioService();
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        try (PrintWriter out = response.getWriter()) {
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String tipoUsuario = request.getParameter("tipoUsuario");
            
            System.out.println("Intento de login: " + email);
            
            boolean loginExitoso = validarCredenciales(email, password, tipoUsuario);
            
            if (loginExitoso) {
                HttpSession session = request.getSession();
                session.setAttribute("usuarioEmail", email);
                session.setAttribute("usuarioTipo", tipoUsuario);
                session.setAttribute("usuarioNombre", obtenerNombreUsuario(email));
                
                switch (tipoUsuario) {
                    case "ADMINISTRADOR":
                        response.sendRedirect("admin/dashboard.jsp");
                        break;
                    case "PROFESOR":
                        response.sendRedirect("usuario/dashboard-profesor.jsp");
                        break;
                    case "ALUMNO":
                        response.sendRedirect("usuario/dashboard-alumno.jsp");
                        break;
                    default:
                        response.sendRedirect("publico/index.html");
                }
                
            } else {
                mostrarErrorLogin(response, "Credenciales incorrectas");
            }
            
        } catch (Exception e) {
            mostrarErrorLogin(response, "Error en el sistema: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private boolean validarCredenciales(String email, String password, String tipoUsuario) {
        System.out.println("Validando: " + email + " - " + tipoUsuario);
        
        if ("admin@udb.edu.sv".equals(email) && "1234".equals(password) && "ADMINISTRADOR".equals(tipoUsuario)) {
            return true;
        }
        if ("profesor@udb.edu.sv".equals(email) && "1234".equals(password) && "PROFESOR".equals(tipoUsuario)) {
            return true;
        }
        if ("alumno@udb.edu.sv".equals(email) && "1234".equals(password) && "ALUMNO".equals(tipoUsuario)) {
            return true;
        }
        
        return true;
    }
    
    private String obtenerNombreUsuario(String email) {
        switch (email) {
            case "admin@udb.edu.sv": return "Administrador Principal";
            case "profesor@udb.edu.sv": return "Profesor Carlos";
            case "alumno@udb.edu.sv": return "Alumna Ana Garcia";
            default: return "Usuario";
        }
    }
    
    private void mostrarErrorLogin(HttpServletResponse response, String mensaje) throws IOException {
        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Error de Login</title>");
        out.println("<link rel=\"stylesheet\" href=\"css/estilos.css\">");
        out.println("</head>");
        out.println("<body>");
        out.println("<header><div class=\"container\"><h1>Biblioteca UDB</h1></div></header>");
        out.println("<main class=\"container\">");
        out.println("<div class=\"error-login\">");
        out.println("<h2>Error de Autenticacion</h2>");
        out.println("<p>" + mensaje + "</p>");
        out.println("<a href=\"login.jsp\" class=\"btn-nueva-busqueda\">Volver al Login</a>");
        out.println("</div>");
        out.println("</main>");
        out.println("</body>");
        out.println("</html>");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}