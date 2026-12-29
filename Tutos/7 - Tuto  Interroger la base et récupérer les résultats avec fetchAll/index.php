<?php

// 1. Connexion à la base de données
require_once 'db.php';

$sql = "SELECT * FROM articles";

$stmt = $pdo->query($sql);

$articles = $stmt->fetchAll();

var_dump($articles);

// 2. Récupération des articles
$sql = "
    SELECT a.*, c.libelle AS categorie_libelle, c.couleur AS categorie_couleur
    FROM articles a
    JOIN categories c ON a.categorie_id = c.id
    ORDER BY a.date_creation DESC
    LIMIT 6
";

// 3. Exécution de la requête
$stmt = $pdo->query($sql);

// 4. Récupération des résultats
$articles = $stmt->fetchAll();

// 5. Récupération des catégories
$stmtCategories = $pdo->query(
    "SELECT * FROM categories ORDER BY libelle ASC"
);

$categories = $stmtCategories->fetchAll();

?>