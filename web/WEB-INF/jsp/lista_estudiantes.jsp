<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Estudiante, java.util.List"%>
<%
    List<Estudiante> estudiantes = (List<Estudiante>) request.getAttribute("listaEstudiantes");
    String mensaje = (String) request.getAttribute("mensaje");
    String tipoMensaje = (String) request.getAttribute("tipoMensaje");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Estudiantes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        .sidebar {
            min-height: 100vh;
            background-color: #f8f9fa;
        }
        .main-content {
            padding: 20px;
        }
        .card-custom {
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .table-actions {
            white-space: nowrap;
        }
        .student-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <nav class="col-md-3 col-lg-2 d-md-block sidebar bg-light">
                <div class="position-sticky pt-3">
                    <h5 class="text-center mb-4">
                        <i class="fas fa-graduation-cap me-2"></i>Sistema Académico
                    </h5>
                    <ul class="nav flex-column">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/inicio">
                                <i class="fas fa-home me-2"></i>Inicio
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="#">
                                <i class="fas fa-users me-2"></i>Estudiantes
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="cursos?accion=listar">
                                <i class="fas fa-book me-2"></i>Cursos
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="matriculas?accion=listar">
                                <i class="fas fa-clipboard-list me-2"></i>Matrículas
                            </a>
                        </li>
                    </ul>
                </div>
            </nav>

            <!-- Main content -->
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 main-content">
                <!-- Header -->
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                    <h1 class="h2">
                        <i class="fas fa-users me-2"></i>Gestión de Estudiantes
                    </h1>
                    <a href="${pageContext.request.contextPath}/estudiantes?accion=nuevo" 
                        <i class="fas fa-user-plus me-2"></i>Nuevo Estudiante
                    </a>
                </div>

                <!-- Mensajes -->
                <% if (mensaje != null) { %>
                    <div class="alert alert-<%= "success".equals(tipoMensaje) ? "success" : "danger" %> alert-dismissible fade show" role="alert">
                        <%= mensaje %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <!-- Tabla de Estudiantes -->
                <div class="card card-custom">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-list me-2"></i>Lista de Estudiantes
                        </h5>
                    </div>
                    <div class="card-body">
                        <% if (estudiantes != null && !estudiantes.isEmpty()) { %>
                            <div class="table-responsive">
                                <table class="table table-striped table-hover">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>Avatar</th>
                                            <th>Código</th>
                                            <th>Nombre Completo</th>
                                            <th>Email</th>
                                            <th>Fecha Nacimiento</th>
                                            <th>Acciones</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Estudiante estudiante : estudiantes) { %>
                                            <tr>
                                                <td>
                                                    <div class="student-avatar">
                                                        <%= estudiante.getNombre().substring(0, 1).toUpperCase() %>
                                                    </div>
                                                </td>
                                                <td>
                                                    <span class="badge bg-info"><%= estudiante.getCodigo() %></span>
                                                </td>
                                                <td>
                                                    <strong><%= estudiante.getNombre() %> <%= estudiante.getApellido() %></strong>
                                                </td>
                                                <td>
                                                    <i class="fas fa-envelope me-1 text-muted"></i>
                                                    <%= estudiante.getEmail() %>
                                                </td>
                                                <td>
                                                    <i class="fas fa-calendar me-1 text-muted"></i>
                                                    <%= estudiante.getFechaNacimiento() %>
                                                </td>
                                                <td class="table-actions">
                                                    <a href="estudiantes?accion=mostrar_form_editar&id=<%= estudiante.getId() %>" 
                                                       class="btn btn-sm btn-warning" title="Editar">
                                                        <i class="fas fa-edit"></i>
                                                    </a>
                                                    <form action="estudiantes" method="post" style="display: inline;">
                                                        <input type="hidden" name="accion" value="eliminar">
                                                        <input type="hidden" name="id" value="<%= estudiante.getId() %>">
                                                        <button type="submit" class="btn btn-sm btn-danger" 
                                                                onclick="return confirm('¿Está seguro de eliminar al estudiante <%= estudiante.getNombre() %> <%= estudiante.getApellido() %>?')"
                                                                title="Eliminar">
                                                            <i class="fas fa-trash"></i>
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        <% } else { %>
                            <div class="text-center py-4">
                                <i class="fas fa-users fa-3x text-muted mb-3"></i>
                                <h4 class="text-muted">No hay estudiantes registrados</h4>
                                <p class="text-muted">Comienza agregando un nuevo estudiante al sistema.</p>
                                <a href="${pageContext.request.contextPath}/estudiantes?accion=nuevo" 
                                     class="btn btn-primary">Registrar nuevo estudiante</a>
                                </a>
                            </div>
                        <% } %>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>