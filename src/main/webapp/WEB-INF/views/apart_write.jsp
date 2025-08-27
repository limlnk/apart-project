<!-- 1. src/main/webapp/WEB-INF/views/index.jsp (메인 업로드 페이지) -->
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>아파트 실거래가 데이터 업로드</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .upload-area {
            border: 2px dashed #dee2e6;
            border-radius: 10px;
            padding: 40px;
            text-align: center;
            transition: all 0.3s ease;
        }
        .upload-area:hover {
            border-color: #007bff;
            background-color: #f8f9ff;
        }
        .upload-area.dragover {
            border-color: #007bff;
            background-color: #e7f3ff;
        }
        .stats-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
        }
        .processing-spinner {
            display: none;
        }
        .alert {
            border-radius: 10px;
        }
        .btn-custom {
            border-radius: 25px;
            padding: 10px 30px;
            font-weight: 600;
        }
    </style>
</head>
<body class="bg-light">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="text-center mb-5">
                    <h1 class="display-4 text-primary mb-3">
                        <i class="fas fa-building"></i> 아파트 실거래가 데이터 업로드
                    </h1>
                    <p class="lead text-muted">국토교통부 아파트 실거래가 CSV 파일을 업로드하여 데이터베이스에 저장하세요</p>
                </div>

                <!-- 현재 데이터 통계 -->
                <div class="stats-card">
                    <div class="row text-center">
                        <div class="col-md-4">
                            <i class="fas fa-map-marker-alt fa-2x mb-2"></i>
                            <h3 class="mb-0" id="totalLocations">${totalLocations}</h3>
                            <small>지역</small>
                        </div>
                        <div class="col-md-4">
                            <i class="fas fa-building fa-2x mb-2"></i>
                            <h3 class="mb-0" id="totalApartments">${totalApartments}</h3>
                            <small>아파트</small>
                        </div>
                        <div class="col-md-4">
                            <i class="fas fa-handshake fa-2x mb-2"></i>
                            <h3 class="mb-0" id="totalTrades">${totalTrades}</h3>
                            <small>거래내역</small>
                        </div>
                    </div>
                </div>

                <!-- 알림 메시지 -->
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="fas fa-exclamation-triangle"></i> ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                
                <c:if test="${not empty success}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="fas fa-check-circle"></i> ${success}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>
                
                <c:if test="${not empty info}">
                    <div class="alert alert-info alert-dismissible fade show" role="alert">
                        <i class="fas fa-info-circle"></i> ${info}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- 처리 중 상태 표시 -->
                <div id="processing-alert" class="alert alert-warning processing-spinner" role="alert">
                    <div class="d-flex align-items-center">
                        <div class="spinner-border spinner-border-sm me-3" role="status">
                            <span class="visually-hidden">처리 중...</span>
                        </div>
                        <div>
                            <strong>데이터 처리 중...</strong><br>
                            <small id="processing-info">파일을 처리하고 있습니다. 잠시만 기다려주세요.</small>
                        </div>
                    </div>
                </div>

                <!-- 파일 업로드 영역 -->
                <div class="card shadow-sm">
                    <div class="card-body">
                        <form id="uploadForm" action="/upload" method="post" enctype="multipart/form-data">
                            <div class="upload-area" id="uploadArea">
                                <i class="fas fa-cloud-upload-alt fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted mb-3">CSV 파일을 드래그하여 놓거나 클릭하여 선택하세요</h5>
                                <input type="file" class="form-control" id="csvFile" name="csvFile" 
                                       accept=".csv" required style="display: none;">
                                <button type="button" class="btn btn-outline-primary btn-custom" 
                                        onclick="document.getElementById('csvFile').click();">
                                    <i class="fas fa-folder-open"></i> 파일 선택
                                </button>
                                <div class="mt-3">
                                    <small class="text-muted">
                                        지원 형식: CSV 파일 (최대 100MB)<br>
                                        국토교통부 아파트 실거래가 CSV 형식만 지원됩니다.
                                    </small>
                                </div>
                            </div>
                            
                            <div id="fileInfo" class="mt-3" style="display: none;">
                                <div class="alert alert-light">
                                    <i class="fas fa-file-csv text-success"></i>
                                    <strong id="fileName"></strong>
                                    <span class="badge bg-secondary ms-2" id="fileSize"></span>
                                </div>
                            </div>
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end mt-4">
                                <button type="submit" class="btn btn-primary btn-custom" id="uploadBtn" disabled>
                                    <i class="fas fa-upload"></i> 업로드 및 처리 시작
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- 추가 기능 버튼 -->
                <div class="row mt-4">
                    <div class="col-md-6">
                        <a href="/stats" class="btn btn-info btn-custom w-100">
                            <i class="fas fa-chart-bar"></i> 데이터 통계 보기
                        </a>
                    </div>
                    <div class="col-md-6">
                        <button type="button" class="btn btn-danger btn-custom w-100" 
                                onclick="confirmReset()">
                            <i class="fas fa-trash"></i> 모든 데이터 초기화
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 데이터 초기화 확인 모달 -->
    <div class="modal fade" id="resetModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">데이터 초기화 확인</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="alert alert-warning">
                        <i class="fas fa-exclamation-triangle"></i>
                        <strong>주의:</strong> 모든 데이터가 삭제됩니다. 이 작업은 되돌릴 수 없습니다.
                    </div>
                    <p>정말로 모든 데이터를 삭제하시겠습니까?</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">취소</button>
                    <form method="post" action="/reset" style="display: inline;">
                        <button type="submit" class="btn btn-danger">삭제</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // 파일 선택 처리
        document.getElementById('csvFile').addEventListener('change', function(e) {
            const file = e.target.files[0];
            if (file) {
                document.getElementById('fileName').textContent = file.name;
                document.getElementById('fileSize').textContent = formatFileSize(file.size);
                document.getElementById('fileInfo').style.display = 'block';
                document.getElementById('uploadBtn').disabled = false;
            }
        });

        // 드래그 앤 드롭 처리
        const uploadArea = document.getElementById('uploadArea');
        
        ['dragenter', 'dragover', 'dragleave', 'drop'].forEach(eventName => {
            uploadArea.addEventListener(eventName, preventDefaults, false);
        });
        
        ['dragenter', 'dragover'].forEach(eventName => {
            uploadArea.addEventListener(eventName, highlight, false);
        });
        
        ['dragleave', 'drop'].forEach(eventName => {
            uploadArea.addEventListener(eventName, unhighlight, false);
        });
        
        uploadArea.addEventListener('drop', handleDrop, false);
        
        function preventDefaults(e) {
            e.preventDefault();
            e.stopPropagation();
        }
        
        function highlight(e) {
            uploadArea.classList.add('dragover');
        }
        
        function unhighlight(e) {
            uploadArea.classList.remove('dragover');
        }
        
        function handleDrop(e) {
            const dt = e.dataTransfer;
            const files = dt.files;
            
            if (files.length > 0) {
                document.getElementById('csvFile').files = files;
                document.getElementById('csvFile').dispatchEvent(new Event('change', { bubbles: true }));
            }
        }

        // 파일 크기 포맷팅
        function formatFileSize(bytes) {
            if (bytes === 0) return '0 Bytes';
            const k = 1024;
            const sizes = ['Bytes', 'KB', 'MB', 'GB'];
            const i = Math.floor(Math.log(bytes) / Math.log(k));
            return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
        }

        // 처리 상태 확인
        function checkProcessingStatus() {
            fetch('/status')
                .then(response => response.json())
                .then(data => {
                    if (data.processing === true) {
                        document.getElementById('processing-alert').style.display = 'block';
                        document.getElementById('processing-info').innerHTML = 
                            `파일명: ${data.fileName}<br>파일크기: ${formatFileSize(data.fileSize)}`;
                        
                        // 통계 업데이트
                        document.getElementById('totalLocations').textContent = data.totalLocations || 0;
                        document.getElementById('totalApartments').textContent = data.totalApartments || 0;
                        document.getElementById('totalTrades').textContent = data.totalTrades || 0;
                        
                        // 3초 후 다시 확인
                        setTimeout(checkProcessingStatus, 3000);
                    } else {
                        document.getElementById('processing-alert').style.display = 'none';
                        
                        // 최종 통계 업데이트
                        document.getElementById('totalLocations').textContent = data.totalLocations || 0;
                        document.getElementById('totalApartments').textContent = data.totalApartments || 0;
                        document.getElementById('totalTrades').textContent = data.totalTrades || 0;
                        
                        if (data.success === true) {
                            location.reload(); // 성공 메시지 표시를 위해 새로고침
                        }
                    }
                })
                .catch(error => {
                    console.error('상태 확인 실패:', error);
                });
        }

        // 데이터 초기화 확인
        function confirmReset() {
            const modal = new bootstrap.Modal(document.getElementById('resetModal'));
            modal.show();
        }

        // 페이지 로드 시 처리 상태 확인
        window.addEventListener('load', function() {
            checkProcessingStatus();
        });

        // 폼 제출 시 처리 중 표시
        document.getElementById('uploadForm').addEventListener('submit', function() {
            setTimeout(checkProcessingStatus, 1000);
        });
    </script>
</body>
</html>