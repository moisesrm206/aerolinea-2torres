"""Script para poblar la colección 'vuelos' en Firestore.

Requisitos:
- Tener credenciales del servicio (serviceAccountKey.json) de tu proyecto Firebase.
- Instalar: pip install firebase-admin

Uso:
  python tool/seed_vuelos.py
"""

import firebase_admin
from firebase_admin import credentials, firestore
from datetime import datetime

cred = credentials.Certificate("ruta/al/serviceAccountKey.json")
firebase_admin.initialize_app(
    options={"credential": cred, "projectId": "aero-bitorres"}
)
db = firestore.client()

VUELOS = [
    {
        "id_vuelo": "TT115",
        "numero_vuelo": "TT115",
        "id_aeronave": "A320-001",
        "origen": {
            "ciudad": "Ciudad de México",
            "aeropuerto": "Aeropuerto Internacional Benito Juárez",
            "codigo": "MEX",
            "pais": "México",
        },
        "destino": {
            "ciudad": "Cancún",
            "aeropuerto": "Aeropuerto Internacional Cancún",
            "codigo": "CUN",
            "pais": "México",
        },
        "fecha_salida": datetime(2026, 12, 5, 8, 30),
        "fecha_llegada": datetime(2026, 12, 5, 11, 45),
        "duracion_min": 155,
        "distancia_km": 2150.0,
        "puerta": "08:30",
        "cierre_puerta": "08:30",
        "estado": "programado",
        "tarifas": {
            "economica": 1850.0,
            "premium": 2650.0,
        },
        "tripulacion_ids": ["pilot_001", "copilot_001"],
        "asientos_ocupados": ["1A", "2B"],
    },
    {
        "id_vuelo": "TT208",
        "numero_vuelo": "TT208",
        "id_aeronave": "B738-002",
        "origen": {
            "ciudad": "Guadalajara",
            "aeropuerto": "Aeropuerto Internacional de Guadalajara",
            "codigo": "GDL",
            "pais": "México",
        },
        "destino": {
            "ciudad": "Tijuana",
            "aeropuerto": "Aeropuerto Internacional de Tijuana",
            "codigo": "TIJ",
            "pais": "México",
        },
        "fecha_salida": datetime(2026, 12, 6, 14, 0),
        "fecha_llegada": datetime(2026, 12, 6, 16, 30),
        "duracion_min": 150,
        "distancia_km": 1770.0,
        "puerta": "14:00",
        "cierre_puerta": "14:00",
        "estado": "programado",
        "tarifas": {
            "economica": 2100.0,
            "premium": 2950.0,
        },
        "tripulacion_ids": ["pilot_002"],
        "asientos_ocupados": ["3C"],
    },
    {
        "id_vuelo": "TT315",
        "numero_vuelo": "TT315",
        "id_aeronave": "E190-003",
        "origen": {
            "ciudad": "Monterrey",
            "aeropuerto": "Aeropuerto Internacional de Montérrey",
            "codigo": "MTY",
            "pais": "México",
        },
        "destino": {
            "ciudad": "Ciudad de México",
            "aeropuerto": "Aeropuerto Internacional Benito Juárez",
            "codigo": "MEX",
            "pais": "México",
        },
        "fecha_salida": datetime(2026, 12, 7, 6, 0),
        "fecha_llegada": datetime(2026, 12, 7, 7, 40),
        "duracion_min": 100,
        "distancia_km": 1050.0,
        "puerta": "06:00",
        "cierre_puerta": "06:00",
        "estado": "programado",
        "tarifas": {
            "economica": 1490.0,
            "premium": 2150.0,
        },
        "tripulacion_ids": ["pilot_003"],
        "asientos_ocupados": ["4D"],
    },
]


def main():
    for vuelo in VUELOS:
        db.collection("vuelos").document(vuelo["id_vuelo"]).set(vuelo)
    print("Vuelos sembrados correctamente en la colección 'vuelos'.")


if __name__ == "__main__":
    main()
