/**
 * =============================================
 *  FICHIER DE CONFIGURATION — LA GLACITA 🍦
 * =============================================
 *
 * Ce fichier contient TOUTES les données du site.
 * Modifiez-le pour mettre à jour le contenu sans
 * toucher aux fichiers HTML.
 *
 * Après modification → lancez deploy.ps1 pour
 * vérifier visuellement en local, puis publier sur GitHub.
 *
 * ⚠️  IMPORTANT : respectez bien les virgules et guillemets !
 */

const CONFIG = {

  // ==========================================
  // HORAIRES ET EMPLACEMENTS
  //
  // Pour masquer un jour temporairement : active: false
  // Pour modifier un lieu ou un horaire, changez les champs
  // ==========================================
  schedule: [
    {
      day: "Lundi",
      location: "Skate Parc de Lambesc",
      hours: "15h – 18h",
      emoji: "🛹",
      active: true
    },
    {
      day: "Mardi",
      location: "École Jeanne d'Arc",
      hours: "16h15 – 18h",
      emoji: "🏫",
      active: true
    },
    {
      day: "Vendredi",
      location: "Square centre-ville",
      hours: "15h – 18h",
      emoji: "🌳",
      active: true
    },
    {
      day: "Dimanche",
      location: "Place des Héros et Martyrs",
      hours: "15h – 18h",
      emoji: "⭐",
      active: true
    }
  ],

  // ==========================================
  // TARIFS
  // highlight: true → met ce tarif en valeur (encadré)
  // ==========================================
  prices: [
    { label: "1 boule",            price: "3 €",      highlight: false },
    { label: "2 boules",           price: "5 €",      highlight: true  },
    { label: "3 boules",           price: "6,50 €",   highlight: false },
    { label: "Cornet sans gluten", price: "+ 0,50 €", highlight: false, note: "supplément" }
  ],

  // ==========================================
  // MOYENS DE PAIEMENT
  // ==========================================
  payments: [
    { label: "Espèces",        icon: "💵" },
    { label: "Carte bancaire", icon: "💳" }
  ],

  // ==========================================
  // ACTUALITÉS
  //
  // ⚠️  Ajoutez les nouvelles actualités EN HAUT de la liste.
  // Les 3 premières apparaissent sur la page d'accueil.
  // Toutes sont accessibles via "Voir toutes les actualités".
  //
  // Structure d'une actualité :
  // {
  //   date: "AAAA-MM-JJ",             ← date de publication (obligatoire)
  //   title: "Titre...",               ← titre (obligatoire)
  //   text: `Texte sur                 ← texte multiligne entre backticks `
  //          plusieurs lignes`,
  //   image: "Sources/photo.jpg",      ← optionnel, "" si pas d'image
  //   link: "https://...",             ← optionnel, lien vers Facebook etc.
  //   linkLabel: "Voir sur Facebook"   ← texte du bouton lien
  // }
  // ==========================================
  news: [
    {
      date: "2025-05-03",
      title: "La Glacita débarque enfin à Lambesc ! 🍦",
      text: `Bonne nouvelle : La Glacita débarque enfin à Lambesc !

Un large choix de crèmes glacées et de sorbets fabriqués par le maître artisan glacier ANTOLIN. Cornets standards, sans gluten ou encore des pots pourront les accompagner.

RDV ce DIMANCHE 3 mai pour une pause gourmande et rafraîchissante… si la pluie nous épargne 😄

🕒 Retrouvez-moi de 15h à 18h :
• Lundi → Skate Park
• Mardi → École Jeanne d'Arc
• Vendredi → Entrée du petit parc du centre-ville
• Dimanche → Place des Héros et Martyrs

💰 Tarifs :
• 1 boule : 3€
• 2 boules : 5€
• 3 boules : 6,50€
• Cornet sans gluten : +0,50€

💵 Paiement espèce ou carte accepté

À très vite ! Alice`,
      image: "Sources/image_velo.jpg",
      link: "https://www.facebook.com/profile.php?id=61588989376956",
      linkLabel: "Voir sur Facebook"
    }
  ]

};
