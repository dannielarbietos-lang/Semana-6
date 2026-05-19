<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Matricula, java.util.List"%>
<%
    List<Matricula> matriculas = (List<Matricula>) request.getAttribute("listaMatriculas");
    String mensaje = (String) request.getAttribute("mensaje");
    String tipoMensaje = (String) request.getAttribute("tipoMensaje");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Matrículas</title>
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
        .status-active {
            background-color: #28a745;
        }
        .status-inactive {
            background-color: #dc3545;
        }
        .status-pending {
            background-color: #ffc107;
            color: #000;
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
                            <a class="nav-link" href="estudiantes?accion=listar">
                                <i class="fas fa-users me-2"></i>Estudiantes
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="cursos?accion=listar">
                                <i class="fas fa-book me-2"></i>Cursos
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="#">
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
                        <i class="fas fa-clipboard-list me-2"></i>Gestión de Matrículas
                    </h1>
                    <a href="${pageContext.request.contextPath}/matriculas?accion=nuevo" 
                         class="btn btn-primary">Registrar nueva matrícula</a>
                    </a>
                </div>

                <!-- Mensajes -->
                <% if (mensaje != null) { %>
                    <div class="alert alert-<%= "success".equals(tipoMensaje) ? "success" : "danger" %> alert-dismissible fade show" role="alert">
                        <%= mensaje %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <% } %>

                <!-- Tabla de Matrículas -->
                <div class="card card-custom">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-list me-2"></i>Lista de Matrículas
                        </h5>
                    </div>
                    <div class="card-body">
                        <% if (matriculas != null && !matriculas.isEmpty()) { %>
                            <div class="table-responsive">
                                <table class="table table-striped table-hover">
                                    <thead class="table-dark">
                                        <tr>
                                            <th>ID</th>
                                            <th>Estudiante</th>
                                            <th>Curso</th>
                                            <th>Fecha Matrícula</th>
                                            <th>Estado</th>
                                            <th>Acciones</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Matricula matricula : matriculas) { 
                                            String badgeClass = "status-active";
                                            if ("Retirada".equals(matricula.getEstado())) {
                                                badgeClass = "status-inactive";
                                            } else if ("Pendiente".equals(matricula.getEstado())) {
                                                badgeClass = "status-pending";
                                            }
                                        %>
                                            <tr>
                                                <td><%= matricula.getId() %></td>
                                                <td>
                                                    <strong><%= matricula.getNombreEstudiante() %></strong>
                                                </td>
                                                <td>
                                                    <i class="fas fa-book me-1 text-muted"></i>
                                                    <%= matricula.getNombreCurso() %>
                                                </td>
                                                <td>
                                                    <i class="fas fa-calendar me-1 text-muted"></i>
                                                    <%= matricula.getFechaMatricula() %>
                                                </td>
                                                <td>
                                                    <span class="badge <%= badgeClass %>"><%= matricula.getEstado() %></span>
                                                </td>
                                                <td class="table-actions">
                                                    <form action="matriculas" method="post" style="display: inline;">
                                                        <input type="hidden" name="accion" value="eliminar">
                                                        <input type="hidden" name="id" value="<%= matricula.getId() %>">
                                                        <button type="submit" class="btn btn-sm btn-danger" 
                                                                onclick="return confirm('¿Está seguro de eliminar esta matrícula?')"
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
                                <i class="fas fa-clipboard-list fa-3x text-muted mb-3"></i>
                                <h4 class="text-muted">No hay matrículas registradas</h4>
                                <p class="text-muted">Comienza registrando una nueva matrícula.</p>
                                <a href="${pageContext.request.contextPath}/matriculas?accion=nuevo" 
                                  class="btn btn-primary">Registrar nueva matrícula</a>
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