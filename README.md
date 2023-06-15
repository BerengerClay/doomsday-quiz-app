# 🗓️ Doomsday Quiz App : Entraînement à l'Algorithme du Jugement Dernier

## 🚀 Démo en Ligne & Défi

Découvrez l'application en direct, déployée via Firebase Hosting :

➡️ **Accéder au site web :** [https://doomsdayquiz.web.app/\#/](https://doomsdayquiz.web.app/#/)

> **🎯 Objectif du jeu :** Ce quiz est conçu pour l'entraînement mental à l'**Algorithme du Jugement Dernier** de John Horton Conway. L'objectif est de faire le meilleur score possible en répondant correctement au **plus grand nombre de questions d'affilée** \!
>
> **Record personnel à battre : 39 bonnes réponses d'affilée.** 🏆

-----

## 🌟 Présentation Technique

Ce projet est une application de quiz multiplateforme construite avec **Flutter (Dart)**.

L'**Algorithme du Jugement Dernier (Doomsday Rule)** est une méthode mathématique permettant de calculer mentalement le jour de la semaine pour n'importe quelle date du calendrier grégorien.

  * **En savoir plus sur l'Algorithme du Jugement Dernier :** [Lien vers l'article Wikipédia](https://fr.wikipedia.org/wiki/Algorithme_du_jour_du_Jugement_dernier)

| Technologie | Rôle dans le Projet |
| :--- | :--- |
| **Flutter (Dart)** | Framework de développement Multiplateforme (Code base unique). |
| **Firebase Hosting** | Déploiement et hébergement de l'application Web. |

-----

## ✨ Fonctionnalités Clés

  * **Entraînement Cible :** Interface dédiée à l'application rapide et de tête de l'algorithme de Conway.
  * **Score et Suivi :** Gestion du suivi des réponses et du calcul de la séquence de bonnes réponses (score d'affilée).
  * **Interface Utilisateur Réactive :** Conception d'une UI/UX fluide s'adaptant parfaitement aux environnements Web et Mobile.

-----

## 🛠️ Installation et Lancement Local

Pour cloner et exécuter ce projet en local, vous devez avoir Flutter installé sur votre machine.

### Prérequis

  * **Flutter SDK** (Version stable)
  * Un éditeur de code (VS Code, Android Studio)

### Instructions

1.  **Cloner le dépôt :**

    ```bash
    git clone https://github.com/BerengerClay/doomsday-quiz-app.git
    cd doomsday-quiz-app
    ```

2.  **Installer les dépendances :**

    ```bash
    flutter pub get
    ```

3.  **Lancer l'application :**

      * **Pour le Web :**
        ```bash
        flutter run -d chrome
        ```
      * **Pour un appareil mobile (émulateur ou physique) :**
        ```bash
        flutter run
        ```