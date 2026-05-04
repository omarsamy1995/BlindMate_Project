@echo off
setlocal enabledelayedexpansion

REM =========================================================
REM Blind Mate Project Architecture Generator
REM Creates folders and starter files for:
REM - YOLOv11 Object Detection
REM - OpenCV Classical Image Processing
REM - Indoor Objects Dataset
REM - Egyptian Money Dataset
REM =========================================================

echo Creating Blind Mate project structure...

set PROJECT=BlindMate_Project

mkdir %PROJECT%
cd %PROJECT%

REM Main folders
mkdir data
mkdir data\indoor_objects
mkdir data\indoor_objects\train
mkdir data\indoor_objects\valid
mkdir data\indoor_objects\test
mkdir data\egyptian_money
mkdir data\egyptian_money\train
mkdir data\egyptian_money\valid
mkdir data\egyptian_money\test

mkdir notebooks
mkdir src
mkdir src\opencv_model
mkdir src\yolo_model
mkdir src\utils
mkdir models
mkdir models\opencv
mkdir models\yolo
mkdir runs
mkdir outputs
mkdir outputs\images
mkdir outputs\videos
mkdir reports
mkdir presentation
mkdir app
mkdir app\static
mkdir app\templates

REM Python files
copy nul src\opencv_model\opencv_detection.py >nul
copy nul src\opencv_model\feature_matching.py >nul
copy nul src\yolo_model\train_yolo.py >nul
copy nul src\yolo_model\detect_yolo.py >nul
copy nul src\utils\preprocessing.py >nul
copy nul src\utils\metrics.py >nul
copy nul app\app.py >nul
copy nul notebooks\01_data_exploration.ipynb >nul
copy nul notebooks\02_opencv_experiment.ipynb >nul
copy nul notebooks\03_yolo_training.ipynb >nul
copy nul reports\comparison_results.md >nul
copy nul presentation\presentation_notes.md >nul
copy nul README.md >nul
copy nul requirements.txt >nul

REM Write README
(
echo # Blind Mate Project
echo.
echo Blind Mate is an image processing and object detection project designed to help visually impaired users understand their surrounding environment.
echo.
echo ## Main Features
echo - Indoor object detection: door, chair, table, person, stairs, etc.
echo - Egyptian money recognition.
echo - Comparison between OpenCV Classical Image Processing and YOLOv11.
echo.
echo ## Project Structure
echo - data: datasets from Roboflow.
echo - src/opencv_model: classical image processing approach.
echo - src/yolo_model: YOLOv11 training and detection.
echo - models: saved trained models.
echo - outputs: prediction results.
echo - reports: final comparison and analysis.
echo - app: simple demo application.
echo.
echo ## Models Compared
echo 1. OpenCV Classical Image Processing: no neural network.
echo 2. YOLOv11: deep learning neural network model.
) > README.md

REM Write requirements
(
echo ultralytics
echo opencv-python
echo numpy
echo pandas
echo matplotlib
echo scikit-learn
echo flask
) > requirements.txt

REM Write YOLO training starter
(
echo from ultralytics import YOLO
echo.
echo # Load YOLO model
echo model = YOLO("yolo11n.pt")
echo.
echo # Train model - change data path to your data.yaml
echo model.train(
echo     data="data/indoor_objects/data.yaml",
echo     epochs=50,
echo     imgsz=640,
echo     batch=16
echo ^)
) > src\yolo_model\train_yolo.py

REM Write YOLO detection starter
(
echo from ultralytics import YOLO
echo.
echo model = YOLO("models/yolo/best.pt")
echo.
echo results = model.predict(
echo     source="test.jpg",
echo     save=True,
echo     conf=0.5
echo ^)
) > src\yolo_model\detect_yolo.py

REM Write OpenCV starter
(
echo import cv2
echo.
echo image = cv2.imread("test.jpg")
echo gray = cv2.cvtColor(image, cv2.COLOR_BGR2GRAY)
echo blur = cv2.GaussianBlur(gray, ^(5, 5^), 0)
echo edges = cv2.Canny(blur, 50, 150)
echo.
echo contours, _ = cv2.findContours(edges, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
echo.
echo for contour in contours:
echo     area = cv2.contourArea(contour)
echo     if area ^> 1000:
echo         x, y, w, h = cv2.boundingRect(contour)
echo         cv2.rectangle(image, ^(x, y^), ^(x+w, y+h^), ^(0, 255, 0^), 2)
echo.
echo cv2.imwrite("outputs/images/opencv_result.jpg", image)
) > src\opencv_model\opencv_detection.py

REM Write comparison report template
(
echo # Model Comparison Results
echo.
echo ## OpenCV Classical Image Processing
echo - Does not use neural networks.
echo - Fast and simple.
echo - Works better in simple scenes.
echo - Weak in complex environments.
echo.
echo ## YOLOv11
echo - Uses deep learning and neural networks.
echo - More accurate for real-world object detection.
echo - Works well with complex indoor scenes.
echo - Needs labeled dataset and training.
echo.
echo ## Metrics
echo ^| Metric ^| OpenCV ^| YOLOv11 ^|
echo ^|---^|---^|---^|
echo ^| Accuracy ^| Medium ^| High ^|
echo ^| Speed ^| Very Fast ^| Fast ^|
echo ^| Complex Scenes ^| Weak ^| Strong ^|
echo ^| Training Needed ^| No ^| Yes ^|
) > reports\comparison_results.md

echo.
echo Done! Project structure created successfully.
echo Folder name: %PROJECT%
echo.
pause
