# Glucoma-Detection
This project presents a hybrid glaucoma detection system using fundus retinal images. It combines classical image processing based on Cup-to-Disc Ratio (CDR) with deep learning using Inception V3. CLAHE preprocessing and Grad-CAM visualization improve accuracy and provide explainable, clinically interpretable results

# 🩺 Glaucoma Detection Using Classical Image Processing and Deep Learning

This project implements a **hybrid glaucoma detection system** using **fundus retinal images**.  
It combines **classical medical image processing (Cup-to-Disc Ratio)** with **deep learning (Inception V3)** and **explainable AI (Grad-CAM)** to provide accurate and interpretable glaucoma detection.

---
## 📊 Dataset Used

This project uses the **ACRIMA (Aging, Chronic and Risk Investigation of Medical Images for Glaucoma)** dataset, which contains high-quality fundus retinal images labeled as **Glaucoma** and **Normal**.

🔗 **Dataset Link:**  
https://www.kaggle.com/datasets/andrewmvd/glaucoma-datasets

The dataset is organized into training and testing folders and is widely used in glaucoma detection research.


## 📌 Project Motivation

Glaucoma is a progressive eye disease that can cause **irreversible vision loss** if not detected early.  
One of the most important clinical indicators of glaucoma is the **Cup-to-Disc Ratio (CDR)** of the optic nerve head.

Manual diagnosis:
- Requires expert ophthalmologists  
- Is time-consuming  
- Can be subjective  

This project aims to **automate glaucoma detection** using image processing and deep learning techniques.

---
## 📄 Description

This project implements a hybrid glaucoma detection system using **MATLAB code** and fundus retinal images. It combines classical image processing based on the Cup-to-Disc Ratio (CDR) with deep learning using the Inception V3 network. CLAHE preprocessing and Grad-CAM visualization are used to improve accuracy and provide explainable, clinically interpretable results.

## 🧠 Approaches Used in This Project

This project uses **two complementary methods**:

1. **Classical Image Processing (CDR-based detection)**  
2. **Deep Learning using Inception V3 with Explainable AI**

---

## 🔬 Method 1: Classical Image Processing (CDR-Based Detection)

### What is CDR?
The **Cup-to-Disc Ratio (CDR)** is defined as:

CDR = Area of Optic Cup / Area of Optic Disc

- In healthy eyes → CDR is small  
- In glaucomatous eyes → optic cup enlarges → CDR increases  

### Steps Used
1. Load fundus image  
2. Convert RGB image to grayscale  
3. Remove noise using median filtering  
4. Apply binarization  
5. Detect optic disc using morphological operations  
6. Detect optic cup using erosion and closing  
7. Compute CDR value  
8. Compare with a threshold  
9. Classify as **Glaucoma / Normal**

### Advantages
- Clinically interpretable  
- Easy to explain  
- Lightweight  

### Limitations
- Sensitive to illumination  
- Uses bounding box approximation  
- Not robust for all images  

👉 Used as a **supporting clinical method**.

---

## 🤖 Method 2: Deep Learning Using Inception V3

### Why Deep Learning?
Fundus images contain:
- Vessel deformation  
- Texture changes  
- Subtle optic nerve damage  

These patterns are difficult to capture using rule-based methods but can be learned effectively by CNNs.

---

### Why Inception V3?
- Pretrained on ImageNet  
- Strong feature extraction capability  
- Suitable for medical imaging  
- Faster convergence using transfer learning  

---

### Model Pipeline
1. Load pretrained Inception V3  
2. Remove original classification layers  
3. Add new binary classification layers  
4. Apply data augmentation  
5. Train on fundus images  
6. Test on unseen images  

---

## 🎨 Image Enhancement using CLAHE

**CLAHE (Contrast Limited Adaptive Histogram Equalization)** is applied to improve image quality.

### Benefits
- Enhances optic disc visibility  
- Improves vessel contrast  
- Reduces illumination issues  
- Improves CNN performance  

---

## 🔁 Data Augmentation

Applied to training data:
- Random rotation  
- Horizontal flip  
- Vertical flip  

### Purpose
- Prevent overfitting  
- Increase data diversity  
- Improve generalization  

---

## 🔍 Explainable AI using Grad-CAM

### What is Grad-CAM?
Grad-CAM visualizes **important regions** in the image that influence the model’s decision.

### Why Grad-CAM?
- AI models are often black boxes  
- Medical applications require transparency  

Grad-CAM:
- Highlights optic disc and cup regions  
- Builds trust with clinicians  
- Improves interpretability  
- Strengthens research quality  

---

## 📂 Project Folder Structure

```

Glaucoma-Detection/
│
├── Train/
│   ├── Glaucoma/
│   └── Normal/
│
├── Test/
│   ├── Glaucoma/
│   └── Normal/
│
├── EnhancedTrain/
│
├── Results/
│
├── cdr_detection.m
├── inception_basic.m
├── inception_enhanced_gradcam.m
└── README.md

```

---

## ⚙️ Software Requirements

- MATLAB (R2021a or later recommended)
- Image Processing Toolbox
- Deep Learning Toolbox
- Computer Vision Toolbox
- Pretrained Inception V3 model

---

## 🚀 How to Run the Project

### Step 1: Prepare Dataset
Ensure the dataset is organized as:
```

Train/Glaucoma
Train/Normal
Test/Glaucoma
Test/Normal

````

---

### Step 2: Run CDR-Based Detection
```matlab
cdr_detection.m
````

Outputs:

* CDR value
* Glaucoma / Normal decision
* Optic disc and cup visualization

---

### Step 3: Run Enhanced Inception V3 Model

```matlab
inception_enhanced_gradcam.m
```

Outputs:

* Trained CNN model
* Test accuracy
* ROC curve and AUC
* Grad-CAM heatmaps
* Saved results in `/Results` folder

---

## 📊 Code Status Summary

| Implementation                       | Status                       |
| ------------------------------------ | ---------------------------- |
| Basic Disc Detection                 | ❌ Incomplete                 |
| Initial Inception V3                 | ❌ Incorrect                  |
| **Enhanced Inception V3 + Grad-CAM** | ✅ Fully Working              |
| Full CDR Detection                   | ⚠️ Works (Supporting Method) |

---

## 🧩 Final Method Used

The **Enhanced Inception V3 model with CLAHE preprocessing and Grad-CAM visualization** is used as the **primary glaucoma detection method**, while the **CDR-based approach** is used as a **supporting clinical indicator**.

---

## 🎓 Applications

* Final Year Engineering Project
* Medical Image Analysis
* Explainable AI in Healthcare
* IEEE Conference / Journal Paper

---

## 🔮 Future Enhancements

* Fusion of CNN probability and CDR value
* Multi-class glaucoma severity detection
* MATLAB App / Web interface
* Cross-dataset validation

---

## 👤 Author

**Pavan K**
Electronics & Communication Engineer
Medical Imaging | Deep Learning | Embedded Systems

---

## 📌 Conclusion

This project demonstrates a **hybrid, explainable, and accurate glaucoma detection system** that combines medical domain knowledge with modern deep learning techniques, making it suitable for academic, clinical, and research use.

```


