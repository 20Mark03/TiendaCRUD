<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="Modelo.Producto" %>

<%
    Producto p = (Producto) request.getAttribute("producto");
    boolean editar = (p != null);
%>


<head>
    <title><%= editar ? "Editar Producto" : "Nuevo Producto" %></title>
</head>
<body>

<h2><%= editar ? "Editar Producto" : "Nuevo Producto" %></h2>

<form action="ProductoServlet" method="post">

    <input type="hidden" name="action" value="<%= editar ? "actualizar" : "insertar" %>">

    <% if (editar) { %>
        <input type="hidden" name="id" value="<%= p.getId() %>">
    <% } %>

    Nombre: <input type="text" name="nombre" value="<%= editar ? p.getNombre() : "" %>" required>
    <br><br>

    Precio: <input type="number" step="0.01" name="precio" value="<%= editar ? p.getPrecio() : "" %>" required>
    <br><br>

    Stock: <input type="number" name="stock" value="<%= editar ? p.getStock() : "" %>" required>
    <br><br>

    <button type="submit">Guardar</button>
</form>

<br>
<a href="ProductoServlet?action=listar">Volver</a>

</body>
