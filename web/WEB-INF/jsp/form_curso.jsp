<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Curso"%>
<%
    Curso curso = (Curso) request.getAttribute("curso");
    boolean esEdicion = curso != null && curso.getId() > 0;
    String titulo = esEdicion ? "Editar Curso" : "Nuevo Curso";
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
                            <a class="nav-link active" href="cursos?accion=listar">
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
                        <i class="fas fa-book me-2"></i><%= titulo %>
                    </h1>
                    <a href="cursos?accion=listar" class="btn btn-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Volver a la lista
                    </a>
                </div>

                <!-- Formulario -->
                <div class="card card-custom">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-<%= esEdicion ? "edit" : "plus" %> me-2"></i>
                            <%= esEdicion ? "Editar información del curso" : "Completar información del nuevo curso" %>
                        </h5>
                    </div>
                    <div class="card-body">
                        <form action="cursos" method="post">
                            <% if (esEdicion) { %>
                                <input type="hidden" name="id" value="<%= curso.getId() %>">
                            <% } %>
                            <input type="hidden" name="accion" value="<%= esEdicion ? "actualizar" : "insertar" %>">
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="nombre" class="form-label">Nombre del Curso *</label>
                                    <input type="text" class="form-control" id="nombre" name="nombre" 
                                           value="<%= esEdicion ? curso.getNombre() : "" %>" required>
                                </div>
                                
                                <div class="col-md-6 mb-3">
                                    <label for="creditos" class="form-label">Créditos *</label>
                                    <input type="number" class="form-control" id="creditos" name="creditos" 
                                           value="<%= esEdicion ? curso.getCreditos() : "" %>" min="1" max="10" required>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label for="descripcion" class="form-label">Descripción</label>
                                <textarea class="form-control" id="descripcion" name="descripcion" 
                                          rows="3"><%= esEdicion ? curso.getDescripcion() : "" %></textarea>
                            </div>
                            
                            <div class="mb-3">
                                <label for="departamento" class="form-label">Departamento *</label>
                                <select class="form-select" id="departamento" name="departamento" required>
                                    <option value="">Seleccionar departamento...</option>
                                    <option value="Ingeniería" <%= esEdicion && "Ingeniería".equals(curso.getDepartamento()) ? "selected" : "" %>>Ingeniería</option>
                                    <option value="Humanidades" <%= esEdicion && "Humanidades".equals(curso.getDepartamento()) ? "selected" : "" %>>Humanidades</option>
                                    <option value="Ciencias" <%= esEdicion && "Ciencias".equals(curso.getDepartamento()) ? "selected" : "" %>>Ciencias</option>
                                    <option value="Artes" <%= esEdicion && "Artes".equals(curso.getDepartamento()) ? "selected" : "" %>>Artes</option>
                                    <option value="Medicina" <%= esEdicion && "Medicina".equals(curso.getDepartamento()) ? "selected" : "" %>>Medicina</option>
                                    <option value="Administración" <%= esEdicion && "Administración".equals(curso.getDepartamento()) ? "selected" : "" %>>Administración</option>
                                </select>
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="cursos?accion=listar" class="btn btn-secondary me-md-2">
                                    <i class="fas fa-times me-2"></i>Cancelar
                                </a>
                                <button type="submit" class="btn btn-success">
                                    <i class="fas fa-<%= esEdicion ? "save" : "plus" %> me-2"></i>
                                    <%= esEdicion ? "Actualizar Curso" : "Crear Curso" %>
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