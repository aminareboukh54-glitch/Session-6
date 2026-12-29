<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mon Blog</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

    <header>
        <h1>Mon Blog</h1>
    </header>

    <main>

        <section>
            <h2>Catégories</h2>

            <div class="categories">
                <?php foreach ($categories as $categorie): ?>

                    <div class="category">
                        <?= htmlspecialchars($categorie['libelle']) ?>
                    </div>

                <?php endforeach; ?>
            </div>
        </section>


        <section>
            <h2>Derniers articles</h2>

            <div class="articles">

                <?php foreach ($articles as $article): ?>

                    <article class="article">

                

                        <h3>
                            <?= htmlspecialchars($article['titre']) ?>
                        </h3>

                        <p>
                            <?= htmlspecialchars($article['contenu']) ?>
                        </p>

                        <span class="badge <?= htmlspecialchars($article['categorie_couleur']) ?>">
                            <?= htmlspecialchars($article['categorie_libelle']) ?>
                        </span>

                        <p>
                            <?= htmlspecialchars($article['date_CREATION']) ?>
                        </p>

                    </article>

                <?php endforeach; ?>

            </div>
        </section>

    </main>

</body>
</html>
