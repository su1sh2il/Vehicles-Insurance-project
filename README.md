# 🚗 Vehicle Insurance Prediction – End-to-End MLOps Project

An end-to-end Machine Learning Operations (MLOps) project that demonstrates the complete lifecycle of a machine learning application — from data ingestion and validation to model training, evaluation, deployment, and automated CI/CD.

The project integrates **MongoDB Atlas, AWS S3, Docker, Amazon ECR, AWS EC2, and GitHub Actions** to build a scalable and deployment-ready machine learning pipeline.

---

## 📌 Project Overview

The objective of this project is to develop an automated and modular ML pipeline for vehicle insurance prediction while implementing industry-oriented MLOps practices.

Unlike traditional machine learning projects that focus primarily on model development, this project emphasizes the complete production workflow, including:

- Automated data ingestion from MongoDB Atlas.
- Data validation using predefined schema configurations.
- Data transformation and feature engineering.
- Model training and performance evaluation.
- Model versioning and storage using AWS S3.
- Prediction pipeline for real-time inference.
- Containerization using Docker.
- Automated CI/CD deployment using GitHub Actions and AWS services.

## 🏗️ System Architecture

The project follows a modular architecture that separates data processing, model development, evaluation, and deployment into independent components.

### End-to-End Workflow

```mermaid
flowchart TD
    A[Dataset] --> B[MongoDB Atlas]
    B --> C[Data Ingestion]
    C --> D[Data Validation]
    D --> E[Data Transformation]
    E --> F[Model Training]
    F --> G[Model Evaluation]
    G --> H{Model Performance}
    H -->|Accepted| I[Model Pusher]
    H -->|Rejected| J[Existing Model]
    I --> K[AWS S3 Model Registry]
    K --> L[Prediction Pipeline]
    L --> M[Flask Web Application]

    M --> N[Docker Image]
    N --> O[Amazon ECR]
    O --> P[AWS EC2 Deployment]

    Q[GitHub Repository] --> R[GitHub Actions]
    R --> S[Self-Hosted Runner]
    S --> O
    S --> P
```

## ⚙️ Project Workflow

### 1. Project Setup and Environment Configuration

- Created a modular project structure using `template.py`.
- Configured `setup.py` and `pyproject.toml` for local package installation.
- Created an isolated Conda environment using Python 3.10.
- Managed project dependencies through `requirements.txt`.
- Configured logging and custom exception handling for debugging and error tracking.

### 2. Database Integration – MongoDB Atlas

- Created and configured a MongoDB Atlas cluster.
- Established a secure database connection using environment variables.
- Stored the vehicle insurance dataset in MongoDB.
- Implemented database connectivity using PyMongo.
- Retrieved data from MongoDB and converted it into Pandas DataFrames for further processing.

### 3. Data Ingestion

- Implemented a modular data ingestion component.
- Connected the application to MongoDB Atlas.
- Retrieved raw data from the database.
- Converted the retrieved records into a structured DataFrame.
- Generated data ingestion artifacts for downstream pipeline components.

### 4. Data Validation

- Implemented schema-based data validation.
- Defined dataset specifications in `config.schema.yaml`.
- Validated dataset columns, data types, and expected structure.
- Used reusable utility functions for data validation.
- Generated validation reports and artifacts.

### 5. Data Transformation

- Implemented the data transformation component.
- Performed preprocessing and feature engineering.
- Prepared numerical and categorical features for model training.
- Built reusable transformation pipelines using Scikit-learn.
- Saved transformation objects for consistent inference.

### 6. Model Training

- Developed a modular model training component.
- Trained machine learning models using the transformed dataset.
- Used reusable estimator configurations.
- Evaluated model performance using appropriate evaluation metrics.
- Saved trained model artifacts for further evaluation.

### 7. Model Evaluation

- Implemented model evaluation using performance-based comparison.
- Compared the newly trained model against the existing production model.
- Configured a model acceptance threshold:

  `MODEL_EVALUATION_CHANGED_THRESHOLD_SCORE = 0.02`

- Accepted or rejected the newly trained model based on the evaluation criteria.

### 8. Model Pusher – AWS S3

- Integrated AWS S3 for centralized model storage.
- Implemented reusable AWS connection utilities.
- Developed S3 estimator functionality to upload and download model artifacts.
- Configured an S3-based model registry.
- Managed model artifacts for prediction and deployment.

### 9. Prediction Pipeline and Web Application

- Developed a separate prediction pipeline.
- Loaded the approved model and preprocessing artifacts.
- Implemented a web application using Flask.
- Created frontend components using HTML, CSS, and templates.
- Implemented prediction functionality through the application.
- Added a training endpoint to trigger the model training pipeline.

### 10. Docker and CI/CD Pipeline

- Created a Dockerfile to containerize the ML application.
- Configured `.dockerignore` to exclude unnecessary files.
- Integrated GitHub Actions for automated deployment workflows.
- Configured a self-hosted GitHub Actions runner on AWS EC2.
- Created an Amazon Elastic Container Registry (ECR) repository.
- Configured GitHub repository secrets for AWS credentials and deployment settings.
- Automated Docker image building and pushing to Amazon ECR.
- Deployed the containerized application on an AWS EC2 Ubuntu instance.

**Deployment workflow:**

`Git Push → GitHub Actions → Self-Hosted Runner → Docker Build → Amazon ECR → AWS EC2 → Running Application`

---

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Programming Language | Python 3.10 |
| Data Manipulation | Pandas, NumPy |
| Machine Learning | Scikit-learn |
| Database | MongoDB Atlas |
| Data Processing | Pandas, Scikit-learn |
| Experiment / Model Artifacts | AWS S3 |
| Cloud Infrastructure | AWS EC2, IAM |
| Containerization | Docker |
| Container Registry | Amazon ECR |
| CI/CD | GitHub Actions |
| Package Management | pip, Conda |
| Backend | Flask |
| Frontend | HTML, CSS |
| Development | VS Code, Jupyter Notebook |
| Version Control | Git, GitHub |

## 📂 Project Structure

```text
Vehicle-Insurance-project/
│
├── .github/
│   └── workflows/
│       └── aws.yaml
│
├── config/
│   └── schema.yaml
│
├── notebook/
│   └── mongoDB_demo.ipynb
│
├── src/
│   ├── components/
│   │   ├── data_ingestion.py
│   │   ├── data_validation.py
│   │   ├── data_transformation.py
│   │   ├── model_trainer.py
│   │   ├── model_evaluation.py
│   │   └── model_pusher.py
│   │
│   ├── configuration/
│   │   ├── mongo_db_connection.py
│   │   └── aws_connection.py
│   │
│   ├── constants/
│   │   └── __init__.py
│   │
│   ├── data_access/
│   │   └── proj1_data.py
│   │
│   ├── entity/
│   │   ├── config_entity.py
│   │   ├── artifact_entity.py
│   │   ├── estimator.py
│   │   └── s3_estimator.py
│   │
│   ├── pipeline/
│   │   ├── training_pipeline.py
│   │   └── prediction_pipeline.py
│   │
│   ├── aws_storage/
│   │
│   ├── exception/
│   │
│   ├── logger/
│   │
│   └── utils/
│       └── main_utils.py
│
├── static/
├── templates/
│
├── Dockerfile
├── .dockerignore
├── .gitignore
├── requirements.txt
├── setup.py
├── pyproject.toml
├── template.py
├── demo.py
└── app.py
```

## 🚀 Installation and Execution

### 1. Clone the Repository

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
cd Vehicle-Insurance-project
```

### 2. Create and Activate Conda Environment

```bash
conda create -n vehicle python=3.10 -y
conda activate vehicle
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
pip install -e .
```

### 4. Configure Environment Variables

Configure the following environment variables before running the project:

```bash
MONGODB_URL=<your_mongodb_connection_string>

AWS_ACCESS_KEY_ID=<your_aws_access_key>
AWS_SECRET_ACCESS_KEY=<your_aws_secret_key>
AWS_DEFAULT_REGION=us-east-1
```

**Important:** Never commit credentials, API keys, or secret environment variables to GitHub. Use environment variables locally and GitHub Actions Secrets for deployment.

### 5. Run the Training Pipeline

```bash
python demo.py
```

### 6. Launch the Web Application

```bash
python app.py
```

Open the application in your browser:

```text
http://localhost:5080
```

---

## ☁️ Cloud Deployment Architecture

The project uses AWS services to support model storage and application deployment.

| AWS Service | Purpose |
|---|---|
| AWS IAM | Identity and access management |
| AWS S3 | Model artifact storage and registry |
| Amazon ECR | Docker image repository |
| AWS EC2 | Application hosting |
| GitHub Actions | Automated CI/CD workflow |
| Self-Hosted Runner | Executes deployment workflow on EC2 |

## 🔄 CI/CD Automation

The CI/CD workflow automates the application deployment process whenever changes are pushed to the configured GitHub branch.

1. Developer pushes code to GitHub.
2. GitHub Actions triggers the workflow.
3. Self-hosted runner executes the deployment jobs.
4. Docker image is built.
5. Image is pushed to Amazon ECR.
6. EC2 deployment process pulls and runs the updated image.
7. Application becomes accessible through the EC2 public IP and configured port.

---

## 🔐 Security and Configuration

- Sensitive credentials are maintained through environment variables.
- GitHub Actions Secrets are used for CI/CD credentials.
- `.gitignore` excludes local environment files and generated artifacts.
- AWS IAM permissions control access to cloud resources.

For production deployments, use least-privilege IAM policies, restrict MongoDB network access, and keep S3 public access blocked.

## 🎯 Key Learning Outcomes

Through this project, I gained practical experience in:

- Designing modular and reusable ML pipelines.
- Implementing an end-to-end ML lifecycle.
- Integrating MongoDB Atlas with Python applications.
- Building data ingestion, validation, and transformation components.
- Implementing model training and evaluation workflows.
- Managing model artifacts using AWS S3.
- Developing prediction pipelines and web applications.
- Containerizing ML applications using Docker.
- Automating deployment using GitHub Actions.
- Deploying ML applications on AWS EC2 using Amazon ECR.

## 👨‍💻 Author

**Sushil Kumar**

M.Tech – Operations Research & Data Analytics  
Indian Institute of Technology (IIT) Kharagpur

**Areas of Interest:** Artificial Intelligence | Machine Learning | Data Science | MLOps | LLMs

[GitHub Profile](https://github.com/su1sh2il)

---

⭐ If you find this project useful, consider giving the repository a star!
