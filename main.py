import pandas as pd
import pickle

from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import accuracy_score, classification_report


def load_data(path):
    df = pd.read_csv(path)
    return df


def clean_data(df):
    df["TotalCharges"] = df["TotalCharges"].replace(" ", pd.NA)
    df["TotalCharges"] = pd.to_numeric(df["TotalCharges"])
    df = df.dropna()

    return df


def prepare_features(df):
    df["Churn"] = df["Churn"].map({"Yes": 1, "No": 0})

    selected_features = [
        "tenure",
        "MonthlyCharges",
        "TotalCharges",
        "Contract",
        "InternetService",
        "PaymentMethod",
        "SeniorCitizen",
        "Partner",
        "Dependents",
        "PhoneService"
    ]

    df = df[selected_features + ["Churn"]]
    df = pd.get_dummies(df, drop_first=True)

    X = df.drop("Churn", axis=1)
    y = df["Churn"]

    return X, y


def train_model(X, y):
    X_train, X_test, y_train, y_test = train_test_split(
        X,
        y,
        test_size=0.2,
        random_state=42
    )

    model = LogisticRegression(max_iter=1000)
    model.fit(X_train, y_train)

    y_pred = model.predict(X_test)

    print("Model Accuracy:", accuracy_score(y_test, y_pred))
    print("\nClassification Report:\n")
    print(classification_report(y_test, y_pred))

    return model


def save_model(model, path):
    with open(path, "wb") as file:
        pickle.dump(model, file)


if __name__ == "__main__":
    raw_data_path = "data/raw/WA_Fn-UseC_-Telco-Customer-Churn.csv"
    model_path = "models/churn_model.pkl"

    df = load_data(raw_data_path)
    df = clean_data(df)

    df.to_csv("data/cleaned/cleaned_telco_churn.csv", index=False)

    X, y = prepare_features(df)
    model = train_model(X, y)

    save_model(model, model_path)

    print("\nModel saved successfully!")