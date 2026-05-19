<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Estudiante"%>
<%
    Estudiante estudiante = (Estudiante) request.getAttribute("estudiante");
    boolean esEdicion = estudiante != null && estudiante.getId() > 0;
    String titulo = esEdicion ? "Editar Estudiante" : "Nuevo Estudiante";
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= titulo %></title>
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
        .form-icon {
            color: #667eea;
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
                            <a class="nav-link active" href="estudiantes?accion=listar">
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
                        <i class="fas fa-user<%= esEdicion ? "-edit" : "-plus" %> me-2"></i><%= titulo %>
                    </h1>
                    <a href="estudiantes?accion=listar" class="btn btn-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Volver a la lista
                    </a>
                </div>

                <!-- Formulario -->
                <div class="card card-custom">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-<%= esEdicion ? "edit" : "user-plus" %> me-2"></i>
                            <%= esEdicion ? "Editar información del estudiante" : "Completar información del nuevo estudiante" %>
                        </h5>
                    </div>
                    <div class="card-body">
                        <form action="estudiantes" method="post">
                            <% if (esEdicion) { %>
                                <input type="hidden" name="id" value="<%= estudiante.getId() %>">
                            <% } %>
                            <input type="hidden" name="accion" value="<%= esEdicion ? "actualizar" : "insertar" %>">
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="nombre" class="form-label">
                                        <i class="fas fa-user form-icon me-1"></i>Nombre *
                                    </label>
                                    <input type="text" class="form-control" id="nombre" name="nombre" 
                                           value="<%= esEdicion ? estudiante.getNombre() : "" %>" required>
                                </div>
                                
                                <div class="col-md-6 mb-3">
                                    <label for="apellido" class="form-label">
                                        <i class="fas fa-user form-icon me-1"></i>Apellido *
                                    </label>
                                    <input type="text" class="form-control" id="apellido" name="apellido" 
                                           value="<%= esEdicion ? estudiante.getApellido() : "" %>" required>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="email" class="form-label">
                                        <i class="fas fa-envelope form-icon me-1"></i>Email *
                                    </label>
                                    <input type="email" class="form-control" id="email" name="email" 
                                           value="<%= esEdicion ? estudiante.getEmail() : "" %>" required>
                                </div>
                                
                                <div class="col-md-6 mb-3">
                                    <label for="codigo" class="form-label">
                                        <i class="fas fa-id-card form-icon me-1"></i>Código de Estudiante *
                                    </label>
                                    <input type="text" class="form-control" id="codigo" name="codigo" 
                                           value="<%= esEdicion ? estudiante.getCodigo() : "" %>" required>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label for="fechaNacimiento" class="form-label">
                                    <i class="fas fa-calendar form-icon me-1"></i>Fecha de Nacimiento *
                                </label>
                                <input type="date" class="form-control" id="fechaNacimiento" name="fechaNacimiento" 
                                       value="<%= esEdicion ? estudiante.getFechaNacimiento() : "" %>" required>
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="estudiantes?accion=listar" class="btn btn-secondary me-md-2">
                                    <i class="fas fa-times me-2"></i>Cancelar
                                </a>
                                <button type="submit" class="btn btn-success">
                                    <i class="fas fa-<%= esEdicion ? "save" : "user-plus" %> me-2"></i>
                                    <%= esEdicion ? "Actualizar Estudiante" : "Registrar Estudiante" %>
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>