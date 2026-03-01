package servlet;

import Modelo.Producto;
import Dao.ProductoDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/ProductoServlet")
public class Productoservlet extends HttpServlet {

    ProductoDao dao = new ProductoDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "listar";
        }

        switch (action) {

            case "listar" -> {
                List<Producto> lista = dao.listar();
                request.setAttribute("listaProductos", lista);
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }

            case "nuevo" -> request.getRequestDispatcher("formulario.jsp").forward(request, response);

            case "editar" -> {
                int id = Integer.parseInt(request.getParameter("id"));
                Producto p = dao.obtenerPorId(id);
                request.setAttribute("producto", p);
                request.getRequestDispatcher("formulario.jsp").forward(request, response);
            }

            case "eliminar" -> {
                int idEliminar = Integer.parseInt(request.getParameter("id"));
                dao.eliminar(idEliminar);
                response.sendRedirect("ProductoServlet?action=listar");
            }

            default -> response.sendRedirect("ProductoServlet?action=listar");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action.equals("insertar")) {

            String nombre = request.getParameter("nombre");
            double precio = Double.parseDouble(request.getParameter("precio"));
            int stock = Integer.parseInt(request.getParameter("stock"));

            Producto p = new Producto(nombre, precio, stock);
            dao.insertar(p);

            response.sendRedirect("ProductoServlet?action=listar");

        } else if (action.equals("actualizar")) {

            int id = Integer.parseInt(request.getParameter("id"));
            String nombre = request.getParameter("nombre");
            double precio = Double.parseDouble(request.getParameter("precio"));
            int stock = Integer.parseInt(request.getParameter("stock"));

            Producto p = new Producto(id, nombre, precio, stock);
            dao.actualizar(p);

            response.sendRedirect("ProductoServlet?action=listar");
        }
    }
}