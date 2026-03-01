<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, Modelo.Producto" %>

<html>
<head>
    <title>Lista de Productos</title>
</head>
<body>

<h2>Lista de Productos</h2>

<a href="ProductoServlet?action=nuevo">Nuevo Producto</a>

<br><br>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Nombre</th>
        <th>Precio</th>
        <th>Stock</th>
        <th>Acciones</th>
    </tr>

<%
    List<Producto> lista = (List<Producto>) request.getAttribute("listaProductos");
    if (lista != null) {
        for (Producto p : lista) {
%>
<tr>
    <td><%= p.getId() %></td>
    <td><%= p.getNombre() %></td>
    <td><%= p.getPrecio() %></td>
    <td><%= p.getStock() %></td>
    <td>
        <a href="ProductoServlet?action=editar&id=<%=p.getId()%>">Editar</a>
        |
        <a href="ProductoServlet?action=eliminar&id=<%=p.getId()%>">Eliminar</a>
    </td>
</tr>
<%
        }
    }
%>

</table>

</body>
</html>
