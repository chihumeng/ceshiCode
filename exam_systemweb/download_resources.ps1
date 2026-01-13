# 下载Bootstrap CSS
Invoke-WebRequest -Uri "https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" -OutFile "e:\ceshiAIcode\ceshi\exam_systemweb\src\main\webapp\static\css\bootstrap.min.css"

# 下载Font Awesome CSS
Invoke-WebRequest -Uri "https://cdn.jsdelivr.net/npm/font-awesome@4.7.0/css/font-awesome.min.css" -OutFile "e:\ceshiAIcode\ceshi\exam_systemweb\src\main\webapp\static\css\font-awesome.min.css"

# 下载Bootstrap JS
Invoke-WebRequest -Uri "https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js" -OutFile "e:\ceshiAIcode\ceshi\exam_systemweb\src\main\webapp\static\js\bootstrap.bundle.min.js"

Write-Host "所有资源下载完成！"