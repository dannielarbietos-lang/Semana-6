<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="modelo.Estudiante, modelo.Curso, java.util.List"%>
<%
    List<Estudiante> estudiantes = (List<Estudiante>) request.getAttribute("estudiantesDisponibles");
    List<Curso> cursos = (List<Curso>) request.getAttribute("cursosDisponibles");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrar Matrícula</title>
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
        .student-option, .course-option {
            padding: 8px 12px;
            border-bottom: 1px solid #eee;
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
                            <a class="nav-link active" href="matriculas?accion=listar">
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
                        <i class="fas fa-clipboard-check me-2"></i>Registrar Nueva Matrícula
                    </h1>
                    <a href="matriculas?accion=listar" class="btn btn-secondary">
                        <i class="fas fa-arrow-left me-2"></i>Volver a la lista
                    </a>
                </div>

                <!-- Formulario -->
                <div class="card card-custom">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0">
                            <i class="fas fa-plus me-2"></i>
                            Completar información de la matrícula
                        </h5>
                    </div>
                    <div class="card-body">
                        <form action="matriculas" method="post">
                            <input type="hidden" name="accion" value="registrar">
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="estudianteId" class="form-label">
                                        <i class="fas fa-user form-icon me-1"></i>Estudiante *
                                    </label>
                                    <select class="form-select" id="estudianteId" name="estudianteId" required>
                                        <option value="">Seleccionar estudiante...</option>
                                        <% if (estudiantes != null) { 
                                            for (Estudiante estudiante : estudiantes) { %>
                                                <option value="<%= estudiante.getId() %>">
                                                    <%= estudiante.getNombre() %> <%= estudiante.getApellido() %> 
                                                    (<%= estudiante.getCodigo() %>)
                                                </option>
                                        <% } } %>
                                    </select>
                                </div>
                                
                                <div class="col-md-6 mb-3">
                                    <label for="cursoId" class="form-label">
                                        <i class="fas fa-book form-icon me-1"></i>Curso *
                                    </label>
                                    <select class="form-select" id="cursoId" name="cursoId" required>
                                        <option value="">Seleccionar curso...</option>
                                        <% if (cursos != null) { 
                                            for (Curso curso : cursos) { %>
                                                <option value="<%= curso.getId() %>">
                                                    <%= curso.getNombre() %> 
                                                    (<%= curso.getCreditos() %> créditos - <%= curso.getDepartamento() %>)
                                                </option>
                                        <% } } %>
                                    </select>
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label for="estado" class="form-label">
                                    <i class="fas fa-check-circle form-icon me-1"></i>Estado de la Matrícula *
                                </label>
                                <select class="form-select" id="estado" name="estado" required>
                                    <option value="">Seleccionar estado...</option>
                                    <option value="Activa">Activa</option>
                                    <option value="Pendiente">Pendiente</option>
                                    <option value="Retirada">Retirada</option>
                                </select>
                            </div>
                            
                            <div class="alert alert-info">
                                <i class="fas fa-info-circle me-2"></i>
                                <strong>Información:</strong> La fecha de matrícula se asignará automáticamente con la fecha actual del sistema.
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="matriculas?accion=listar" class="btn btn-secondary me-md-2">
                                    <i class="fas fa-times me-2"></i>Cancelar
                                </a>
                                <button type="submit" class="btn btn-success">
                                    <i class="fas fa-clipboard-check me-2"></i>
                                    Registrar Matrícula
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