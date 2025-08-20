-- ====================================
-- BAZA DANYCH LOGOMASTER
-- Plik: wizytowka.sql
-- Data utworzenia: 2025-07-25
-- ====================================

-- Tworzenie bazy danych
CREATE DATABASE IF NOT EXISTS logomaster_db 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE logomaster_db;

-- ====================================
-- TABELA: inquiries (zgłoszenia)
-- ====================================
CREATE TABLE inquiries (
    id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(255) NOT NULL COMMENT 'Nazwa firmy',
    contact_person VARCHAR(255) NOT NULL COMMENT 'Osoba kontaktowa',
    email VARCHAR(255) NOT NULL COMMENT 'Adres email',
    phone VARCHAR(20) NULL COMMENT 'Numer telefonu',
    industry ENUM('IT', 'Handel', 'Gastronomia', 'Uroda', 'Medycyna', 'Edukacja', 'Finanse', 'Inne') NOT NULL COMMENT 'Branża',
    budget ENUM('500-1000', '1000-2500', '2500-5000', '5000+') NOT NULL COMMENT 'Zakres budżetu',
    description TEXT NOT NULL COMMENT 'Opis projektu',
    deadline DATE NULL COMMENT 'Preferowany termin realizacji',
    status ENUM('nowe', 'w_trakcie', 'zakonczone', 'anulowane') DEFAULT 'nowe' COMMENT 'Status zgłoszenia',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT 'Data utworzenia',
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT 'Data ostatniej aktualizacji',
    
    INDEX idx_email (email),
    INDEX idx_status (status),
    INDEX idx_industry (industry),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB COMMENT='Tabela przechowująca zgłoszenia klientów';

-- ====================================
-- TABELA: projects (projekty)
-- ====================================
CREATE TABLE projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    inquiry_id INT NOT NULL COMMENT 'ID zgłoszenia',
    project_name VARCHAR(255) NOT NULL COMMENT 'Nazwa projektu',
    start_date DATE NOT NULL COMMENT 'Data rozpoczęcia',
    deadline DATE NULL COMMENT 'Termin zakończenia',
    actual_completion_date DATE NULL COMMENT 'Rzeczywista data zakończenia',
    price DECIMAL(10,2) NOT NULL COMMENT 'Cena projektu',
    status ENUM('planowany', 'w_realizacji', 'oczekuje_akceptacji', 'zakończony', 'anulowany') DEFAULT 'planowany',
    notes TEXT NULL COMMENT 'Notatki dotyczące projektu',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (inquiry_id) REFERENCES inquiries(id) ON DELETE CASCADE,
    INDEX idx_status (status),
    INDEX idx_start_date (start_date)
) ENGINE=InnoDB COMMENT='Tabela projektów realizowanych dla klientów';

-- ====================================
-- TABELA: portfolio (portfolio prac)
-- ====================================
CREATE TABLE portfolio (
    id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT NULL COMMENT 'ID projektu (jeśli dotyczy)',
    title VARCHAR(255) NOT NULL COMMENT 'Tytuł pracy',
    description TEXT NULL COMMENT 'Opis pracy',
    industry VARCHAR(100) NOT NULL COMMENT 'Branża',
    image_path VARCHAR(500) NULL COMMENT 'Ścieżka do obrazu',
    is_featured BOOLEAN DEFAULT FALSE COMMENT 'Czy wyróżnione',
    display_order INT DEFAULT 0 COMMENT 'Kolejność wyświetlania',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE SET NULL,
    INDEX idx_industry (industry),
    INDEX idx_featured (is_featured),
    INDEX idx_display_order (display_order)
) ENGINE=InnoDB COMMENT='Portfolio wykonanych prac';

-- ====================================
-- TABELA: contact_messages (wiadomości kontaktowe)
-- ====================================
CREATE TABLE contact_messages (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL COMMENT 'Imię i nazwisko',
    email VARCHAR(255) NOT NULL COMMENT 'Adres email',
    subject VARCHAR(255) NOT NULL COMMENT 'Temat wiadomości',
    message TEXT NOT NULL COMMENT 'Treść wiadomości',
    is_read BOOLEAN DEFAULT FALSE COMMENT 'Czy przeczytane',
    replied_at TIMESTAMP NULL COMMENT 'Data odpowiedzi',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    INDEX idx_email (email),
    INDEX idx_is_read (is_read),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB COMMENT='Wiadomości z formularza kontaktowego';

-- ====================================
-- DANE TESTOWE - INQUIRIES
-- ====================================
INSERT INTO inquiries (company_name, contact_person, email, phone, industry, budget, description, deadline, status) VALUES
('TechStart Solutions', 'Jan Kowalski', 'jan.kowalski@techstart.pl', '+48 123 456 789', 'IT', '2500-5000', 'Potrzebujemy nowoczesnego logo dla naszej firmy IT specjalizującej się w rozwiązaniach chmurowych. Preferujemy kolory niebieskie i szare, styl minimalistyczny.', '2025-08-15', 'w_trakcie'),

('Restauracja Smakosze', 'Anna Nowak', 'anna@smakosze.pl', '+48 987 654 321', 'Gastronomia', '1000-2500', 'Logo dla restauracji serwującej kuchnię polską. Chcielibyśmy ciepłe kolory i elementy nawiązujące do tradycji.', '2025-08-01', 'nowe'),

('Beauty Salon Luna', 'Katarzyna Wiśniewska', 'kontakt@salon-luna.pl', '+48 555 777 999', 'Uroda', '1000-2500', 'Eleganckie logo dla salonu urody. Preferujemy kolory fioletowe, różowe lub złote. Styl powinien być kobiecy i luksusowy.', '2025-09-01', 'nowe'),

('EduTech Pro', 'Michał Zieliński', 'm.zielinski@edutech.pl', '+48 444 333 222', 'Edukacja', '2500-5000', 'Logo dla platformy edukacyjnej online. Potrzebujemy czegoś nowoczesnego, co będzie dobrze wyglądać w aplikacjach mobilnych.', '2025-08-20', 'w_trakcie'),

('Green Market', 'Piotr Dąbrowski', 'piotr@greenmarket.pl', NULL, 'Handel', '500-1000', 'Ekologiczny sklep spożywczy potrzebuje logo podkreślającego nasz ekologiczny charakter. Zielone kolory mile widziane.', '2025-07-30', 'zakonczone'),

('FinanceConsult', 'Agnieszka Krawczyk', 'a.krawczyk@financeconsult.pl', '+48 666 888 111', 'Finanse', '5000+', 'Prestiżowa firma doradztwa finansowego. Logo powinno być profesjonalne, budować zaufanie. Kolory: granat, szary, złoty.', '2025-09-15', 'nowe'),

('MedCenter Plus', 'Dr. Tomasz Lewandowski', 'biuro@medcenter.pl', '+48 222 111 333', 'Medycyna', '2500-5000', 'Prywatna klinika medyczna. Logo powinno być czytelne, profesjonalne i budować zaufanie pacjentów.', '2025-08-10', 'w_trakcie'),

('AutoService Kowalski', 'Marek Kowalski', 'warsztat@autoservice.pl', '+48 777 555 444', 'Inne', '500-1000', 'Warsztat samochodowy działający od 20 lat. Chcemy odświeżyć nasz wizerunek z zachowaniem elementów tradycji.', NULL, 'nowe');

-- ====================================
-- DANE TESTOWE - PROJECTS
-- ====================================
INSERT INTO projects (inquiry_id, project_name, start_date, deadline, actual_completion_date, price, status, notes) VALUES
(1, 'Logo TechStart Solutions', '2025-07-20', '2025-08-15', NULL, 3500.00, 'w_realizacji', 'Klient zaakceptował pierwszą koncepcję, pracujemy nad finalizacją'),

(4, 'Logo EduTech Pro', '2025-07-18', '2025-08-20', NULL, 4200.00, 'w_realizacji', 'Przygotowywamy 3 warianty kolorystyczne'),

(5, 'Logo Green Market', '2025-07-01', '2025-07-30', '2025-07-28', 800.00, 'zakończony', 'Projekt zakończony przed terminem, klient bardzo zadowolony'),

(7, 'Logo MedCenter Plus', '2025-07-22', '2025-08-10', NULL, 3800.00, 'planowany', 'Projekt w fazie planowania, spotkanie z klientem 25.07');

-- ====================================
-- DANE TESTOWE - PORTFOLIO
-- ====================================
INSERT INTO portfolio (project_id, title, description, industry, image_path, is_featured, display_order) VALUES
(3, 'Green Market - Ekologiczny sklep', 'Nowoczesne logo dla sklepu z ekologiczną żywnością. Wykorzystano naturalne kolory i symbole liści.', 'Handel', '/images/portfolio/green-market-logo.jpg', TRUE, 1),

(NULL, 'Restaurant Bella Vista', 'Eleganckie logo dla restauracji włoskiej. Klasyczna typografia z elementami kultury włoskiej.', 'Gastronomia', '/images/portfolio/bella-vista-logo.jpg', TRUE, 2),

(NULL, 'TechFlow Software', 'Minimalistyczne logo dla firmy softwarowej. Geometryczne kształty symbolizujące przepływ danych.', 'IT', '/images/portfolio/techflow-logo.jpg', TRUE, 3),

(NULL, 'Beauty Studio Glamour', 'Luksusowe logo dla studia urody. Złote akcenty i elegancka typografia.', 'Uroda', '/images/portfolio/glamour-logo.jpg', FALSE, 4),

(NULL, 'Dr. Smith Clinic', 'Profesjonalne logo dla prywatnej kliniki. Krzyż medyczny w nowoczesnej interpretacji.', 'Medycyna', '/images/portfolio/smith-clinic-logo.jpg', FALSE, 5),

(NULL, 'EcoFinance Solutions', 'Logo dla firmy finansowej specjalizującej się w zielonych inwestycjach.', 'Finanse', '/images/portfolio/ecofinance-logo.jpg', FALSE, 6);

-- ====================================
-- DANE TESTOWE - CONTACT_MESSAGES
-- ====================================
INSERT INTO contact_messages (name, email, subject, message, is_read, replied_at) VALUES
('Magdalena Kowalczyk', 'magdalena@example.com', 'Pytanie o cennik', 'Dzień dobry, chciałabym poznać Państwa cennik za logo dla małej firmy kosmetycznej. Dziękuję.', TRUE, '2025-07-24 10:30:00'),

('Robert Nowak', 'robert.nowak@firma.pl', 'Termin realizacji', 'Witam, czy mogliby Państwo zrealizować logo w terminie 2 tygodni? Projekt pilny.', TRUE, '2025-07-23 14:15:00'),

('Karolina Zielińska', 'karolina@startup.pl', 'Portfolio - więcej prac IT', 'Czy mogę zobaczyć więcej Państwa prac dla firm IT? Interesuje mnie podobny styl jak TechFlow.', FALSE, NULL),

('Andrzej Dąbrowski', 'andrzej@sklep.pl', 'Rebranding sklepu', 'Mam sklep działający od 15 lat. Czy zajmują się Państwo rebrandingiem? Jakie to koszty?', FALSE, NULL),

('Natalia Lewandowska', 'natalia@kancelaria.pl', 'Logo dla kancelarii prawnej', 'Potrzebujemy profesjonalnego logo dla kancelarii prawnej. Czy specjalizują się Państwo w tej branży?', FALSE, NULL);

-- ====================================
-- ZAPYTANIA UŻYTECZNE DLA ADMINISTRATORA
-- ====================================

-- 1. Pobranie wszystkich aktywnych zgłoszeń
-- SELECT * FROM inquiries WHERE status IN ('nowe', 'w_trakcie') ORDER BY created_at DESC;

-- 2. Statystyki zgłoszeń według branży
-- SELECT industry, COUNT(*) as liczba_zgloszen FROM inquiries GROUP BY industry ORDER BY liczba_zgloszen DESC;

-- 3. Średnia wartość projektów według statusu
-- SELECT status, AVG(price) as srednia_cena, COUNT(*) as liczba_projektow FROM projects GROUP BY status;

-- 4. Zgłoszenia z terminami w najbliższych 30 dniach
-- SELECT * FROM inquiries WHERE deadline BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY) ORDER BY deadline;

-- 5. Nieprzeczytane wiadomości kontaktowe
-- SELECT * FROM contact_messages WHERE is_read = FALSE ORDER BY created_at DESC;

-- 6. Portfolio - prace wyróżnione
-- SELECT * FROM portfolio WHERE is_featured = TRUE ORDER BY display_order;

-- 7. Raporty miesięczne - zgłoszenia
-- SELECT 
--     YEAR(created_at) as rok,
--     MONTH(created_at) as miesiac,
--     COUNT(*) as liczba_zgloszen,
--     GROUP_CONCAT(DISTINCT industry) as branze
-- FROM inquiries 
-- WHERE created_at >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
-- GROUP BY YEAR(created_at), MONTH(created_at)
-- ORDER BY rok DESC, miesiac DESC;

-- ====================================
-- INDEKSY DODATKOWE DLA OPTYMALIZACJI
-- ====================================
CREATE INDEX idx_inquiries_deadline ON inquiries(deadline);
CREATE INDEX idx_projects_price ON projects(price);
CREATE INDEX idx_portfolio_featured_order ON portfolio(is_featured, display_order);

-- ====================================
-- PROCEDURY SKŁADOWANE
-- ====================================

-- Procedura do oznaczania zgłoszenia jako zakończone
DELIMITER //
CREATE PROCEDURE MarkInquiryAsCompleted(
    IN inquiry_id_param INT,
    IN completion_date_param DATE
)
BEGIN
    UPDATE inquiries 
    SET status = 'zakonczone', updated_at = NOW() 
    WHERE id = inquiry_id_param;
    
    UPDATE projects 
    SET status = 'zakończony', actual_completion_date = completion_date_param 
    WHERE inquiry_id = inquiry_id_param;
END //
DELIMITER ;

-- Procedura do generowania raportu miesięcznego
DELIMITER //
CREATE PROCEDURE GetMonthlyReport(
    IN year_param INT,
    IN month_param INT
)
BEGIN
    SELECT 
        i.industry,
        COUNT(i.id) as liczba_zgloszen,
        COUNT(p.id) as liczba_projektow,
        COALESCE(SUM(p.price), 0) as laczna_wartosc,
        COALESCE(AVG(p.price), 0) as srednia_wartosc
    FROM inquiries i
    LEFT JOIN projects p ON i.id = p.inquiry_id
    WHERE YEAR(i.created_at) = year_param 
    AND MONTH(i.created_at) = month_param
    GROUP BY i.industry
    ORDER BY liczba_zgloszen DESC;
END //
DELIMITER ;

-- ====================================
-- TRIGGERY
-- ====================================

-- Trigger automatycznie aktualizujący status zgłoszenia przy tworzeniu projektu
DELIMITER //
CREATE TRIGGER update_inquiry_status_on_project_creation
    AFTER INSERT ON projects
    FOR EACH ROW
BEGIN
    UPDATE inquiries 
    SET status = 'w_trakcie' 
    WHERE id = NEW.inquiry_id AND status = 'nowe';
END //
DELIMITER ;

-- ====================================
-- WIDOKI
-- ====================================

-- Widok z kompletnymi danymi zgłoszeń i projektów
CREATE VIEW v_inquiries_with_projects AS
SELECT 
    i.id as inquiry_id,
    i.company_name,
    i.contact_person,
    i.email,
    i.phone,
    i.industry,
    i.budget,
    i.description,
    i.deadline,
    i.status as inquiry_status,
    i.created_at as inquiry_date,
    p.id as project_id,
    p.project_name,
    p.price,
    p.status as project_status,
    p.start_date,
    p.actual_completion_date
FROM inquiries i
LEFT JOIN projects p ON i.id = p.inquiry_id;

-- Widok aktywnych projektów
CREATE VIEW v_active_projects AS
SELECT 
    p.*,
    i.company_name,
    i.contact_person,
    i.email,
    i.industry
FROM projects p
JOIN inquiries i ON p.inquiry_id = i.id
WHERE p.status IN ('planowany', 'w_realizacji', 'oczekuje_akceptacji');

-- ====================================
-- KOŃCOWE USTAWIENIA
-- ====================================

-- Ustawienie AUTO_INCREMENT dla tabel
ALTER TABLE inquiries AUTO_INCREMENT = 1001;
ALTER TABLE projects AUTO_INCREMENT = 2001;
ALTER TABLE portfolio AUTO_INCREMENT = 3001;
ALTER TABLE contact_messages AUTO_INCREMENT = 4001;

-- Komentarz końcowy
-- Ten plik SQL zawiera kompletną strukturę bazy danych dla strony wizytówki
-- LogoMaster wraz z danymi testowymi i przydatnymi procedurami.