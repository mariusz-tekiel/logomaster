<?php ob_start(); ?>
<header>
    <nav class="container">
        <a href="#" class="logo">LogoMaster</a>
        <ul class="nav-links">
            <li><a href="index.php#home">Strona główna</a></li>
            <li><a href="uslugi.html">Usługi</a></li>
            <li><a href="index.php#portfolio">Portfolio</a></li>
            <li><a href="index.php#contact">Kontakt</a></li>
        </ul>
    </nav>
</header>
<section id="contact" class="contact-form">
    <div class="container">
        <h2 class="section-title">Skontaktuj się z nami</h2>


        <?php if (!empty($_GET['sent'])): ?>
            <div class="success" style="display:block;">Dziękujemy za zgłoszenie! Skontaktujemy się w ciągu 24 godzin.</div>
        <?php endif; ?>


        <?php if (!empty($errors)): ?>
            <div class="error" style="display:block;background:#ff6b6b;color:#fff;padding:15px;margin-bottom:20px;border-radius:5px;">
                <strong>Popraw wskazane pola:</strong>
                <ul style="margin:8px 0 0 18px;">
                    <?php foreach ($errors as $k => $msg): ?>
                        <li><?= V::e(is_string($msg) ? $msg : json_encode($msg, JSON_UNESCAPED_UNICODE)) ?></li>
                    <?php endforeach; ?>
                </ul>
            </div>
        <?php endif; ?>


        <div class="form-container">
            <form id="contact-form" method="POST" action="/contact#contact" novalidate>
                <input type="hidden" name="_token" value="<?= V::e($csrf) ?>" />
                <!-- Pola jak w Twoim formularzu -->
                <div class="form-group">
                    <label for="company_name">Nazwa firmy *</label>
                    <input type="text" id="company_name" name="company_name" value="<?= V::e($old['company_name'] ?? '') ?>" required>
                </div>
                <!-- ...pozostałe pola... -->
                <button type="submit" class="btn">Wyślij zgłoszenie</button>
            </form>
        </div>
    </div>
</section>
<?php $content = ob_get_clean();
$title = 'LogoMaster';
require __DIR__ . '/layout.php';
