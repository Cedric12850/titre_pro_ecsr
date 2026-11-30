-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : db:3306
-- Généré le : mer. 25 nov. 2026 à 14:55
-- Version du serveur : 8.0.44
-- Version de PHP : 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `titre_pro_ecsr`
--
CREATE DATABASE IF NOT EXISTS `titre_pro_ecsr` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `titre_pro_ecsr`;

-- --------------------------------------------------------

--
-- Structure de la table `account_user`
--

CREATE TABLE `account_user` (
  `id` bigint NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `email` varchar(254) NOT NULL,
  `role` varchar(20) NOT NULL,
  `is_approved` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `account_user`
--

INSERT INTO `account_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `is_staff`, `is_active`, `date_joined`, `email`, `role`, `is_approved`) VALUES
(1, 'pbkdf2_sha256$1000000$T8CT1VXTnc5Z0ijlT8gvrq$jjPtqDWik7uhsQWca6mY5/qIiVmoYO4Qjkz6mSOOYCo=', '2026-11-24 10:16:00.024048', 1, 'CedricD', 'Cédric', 'Deswarte', 1, 1, '2026-01-12 14:37:56.000000', 'cedric.deswarte81@gmail.com', 'ADMIN', 1);

-- --------------------------------------------------------

--
-- Structure de la table `account_user_groups`
--

CREATE TABLE `account_user_groups` (
  `id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `group_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `account_user_user_permissions`
--

CREATE TABLE `account_user_user_permissions` (
  `id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `permission_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add Catégorie', 6, 'add_categorie'),
(22, 'Can change Catégorie', 6, 'change_categorie'),
(23, 'Can delete Catégorie', 6, 'delete_categorie'),
(24, 'Can view Catégorie', 6, 'view_categorie'),
(25, 'Can add sanction', 7, 'add_sanction'),
(26, 'Can change sanction', 7, 'change_sanction'),
(27, 'Can delete sanction', 7, 'delete_sanction'),
(28, 'Can view sanction', 7, 'view_sanction'),
(29, 'Can add theme', 8, 'add_theme'),
(30, 'Can change theme', 8, 'change_theme'),
(31, 'Can delete theme', 8, 'delete_theme'),
(32, 'Can view theme', 8, 'view_theme'),
(33, 'Can add reglementation', 9, 'add_reglementation'),
(34, 'Can change reglementation', 9, 'change_reglementation'),
(35, 'Can delete reglementation', 9, 'delete_reglementation'),
(36, 'Can view reglementation', 9, 'view_reglementation'),
(37, 'Can add content block', 10, 'add_contentblock'),
(38, 'Can change content block', 10, 'change_contentblock'),
(39, 'Can delete content block', 10, 'delete_contentblock'),
(40, 'Can view content block', 10, 'view_contentblock'),
(41, 'Can add eleve', 11, 'add_eleve'),
(42, 'Can change eleve', 11, 'change_eleve'),
(43, 'Can delete eleve', 11, 'delete_eleve'),
(44, 'Can view eleve', 11, 'view_eleve'),
(45, 'Can add progression', 12, 'add_progression'),
(46, 'Can change progression', 12, 'change_progression'),
(47, 'Can delete progression', 12, 'delete_progression'),
(48, 'Can view progression', 12, 'view_progression'),
(49, 'Can add mind map', 13, 'add_mindmap'),
(50, 'Can change mind map', 13, 'change_mindmap'),
(51, 'Can delete mind map', 13, 'delete_mindmap'),
(52, 'Can view mind map', 13, 'view_mindmap'),
(53, 'Can add user', 14, 'add_user'),
(54, 'Can change user', 14, 'change_user'),
(55, 'Can delete user', 14, 'delete_user'),
(56, 'Can view user', 14, 'view_user'),
(57, 'Can add sous competence', 15, 'add_souscompetence'),
(58, 'Can change sous competence', 15, 'change_souscompetence'),
(59, 'Can delete sous competence', 15, 'delete_souscompetence'),
(60, 'Can view sous competence', 15, 'view_souscompetence'),
(61, 'Can add objectif', 16, 'add_objectif'),
(62, 'Can change objectif', 16, 'change_objectif'),
(63, 'Can delete objectif', 16, 'delete_objectif'),
(64, 'Can view objectif', 16, 'view_objectif'),
(65, 'Can add competence', 17, 'add_competence'),
(66, 'Can change competence', 17, 'change_competence'),
(67, 'Can delete competence', 17, 'delete_competence'),
(68, 'Can view competence', 17, 'view_competence'),
(69, 'Can add competence', 18, 'add_competence'),
(70, 'Can change competence', 18, 'change_competence'),
(71, 'Can delete competence', 18, 'delete_competence'),
(72, 'Can view competence', 18, 'view_competence'),
(73, 'Can add progression objectif', 19, 'add_progressionobjectif'),
(74, 'Can change progression objectif', 19, 'change_progressionobjectif'),
(75, 'Can delete progression objectif', 19, 'delete_progressionobjectif'),
(76, 'Can view progression objectif', 19, 'view_progressionobjectif'),
(77, 'Can add sous competence', 20, 'add_souscompetence'),
(78, 'Can change sous competence', 20, 'change_souscompetence'),
(79, 'Can delete sous competence', 20, 'delete_souscompetence'),
(80, 'Can view sous competence', 20, 'view_souscompetence'),
(81, 'Can add objectif', 21, 'add_objectif'),
(82, 'Can change objectif', 21, 'change_objectif'),
(83, 'Can delete objectif', 21, 'delete_objectif'),
(84, 'Can view objectif', 21, 'view_objectif'),
(85, 'Can add chapitre', 22, 'add_chapitre'),
(86, 'Can change chapitre', 22, 'change_chapitre'),
(87, 'Can delete chapitre', 22, 'delete_chapitre'),
(88, 'Can view chapitre', 22, 'view_chapitre'),
(89, 'Can add titre', 23, 'add_titre'),
(90, 'Can change titre', 23, 'change_titre'),
(91, 'Can delete titre', 23, 'delete_titre'),
(92, 'Can view titre', 23, 'view_titre'),
(93, 'Can add livre', 24, 'add_livre'),
(94, 'Can change livre', 24, 'change_livre'),
(95, 'Can delete livre', 24, 'delete_livre'),
(96, 'Can view livre', 24, 'view_livre');

-- --------------------------------------------------------

--
-- Structure de la table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` bigint NOT NULL
) ;

--
-- Déchargement des données de la table `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-01-13 10:01:00.411534', '1', 'Cédric Deswarte (ADMIN)', 2, '[]', 14, 1),
(2, '2026-01-13 10:43:54.885577', '24', 'Thème 24 – Le permis de conduire catégorie B (définition, conditions d\'obtention, probatoire)', 2, '[{\"changed\": {\"fields\": [\"Categorie\"]}}]', 8, 1),
(3, '2026-01-13 10:44:14.383426', '36', 'Thème 36 – Les justifications des politiques de sécurité routière', 2, '[{\"changed\": {\"fields\": [\"Categorie\"]}}]', 8, 1),
(4, '2026-01-13 10:45:01.045243', '23', 'Thème 23 – le permis à points (rôle et fonctionnement)', 2, '[{\"changed\": {\"fields\": [\"Categorie\"]}}]', 8, 1),
(5, '2026-01-13 10:45:15.656064', '50', 'Thème 50 – Le permis de conduire : sanctions administratives et pénales', 2, '[{\"changed\": {\"fields\": [\"Categorie\"]}}]', 8, 1),
(6, '2026-01-13 10:45:35.506494', '10', 'Thème 10 – L\'attention du conducteur (vigilance, attention et fatigue', 2, '[{\"changed\": {\"fields\": [\"Categorie\"]}}]', 8, 1),
(7, '2026-01-13 10:46:26.428838', '17', 'Thème 17 – La vue du conducteur (fonctionnement de l\'oeil, tache de mariotte, champ visuel, réglementation', 2, '[{\"changed\": {\"fields\": [\"Categorie\"]}}]', 8, 1),
(8, '2026-01-13 10:54:57.717200', '39', 'Thème 39 – Les risques liés à la conduite par intempérie', 2, '[{\"changed\": {\"fields\": [\"Categorie\"]}}]', 8, 1),
(9, '2026-01-13 10:55:11.786784', '9', 'Thème 9 – Approche multifactorielle de l\'accident (système HVEO)', 2, '[{\"changed\": {\"fields\": [\"Categorie\"]}}]', 8, 1),
(10, '2026-01-13 10:57:43.335392', '29', 'Thème 29 – Les dispositifs de sécurité active (fonction à effet pervers)', 2, '[{\"changed\": {\"fields\": [\"Categorie\"]}}]', 8, 1),
(11, '2026-01-13 10:59:54.639605', '13', 'Thème 13 – L\'utilisation rationnelle du véhicule (aspect mécanique)', 2, '[{\"changed\": {\"fields\": [\"Categorie\"]}}]', 8, 1),
(12, '2026-01-29 08:15:46.087736', '52', 'Matos Pedro - 2026-01-29 08:15:39', 1, '[{\"added\": {}}]', 12, 1),
(13, '2026-01-29 09:43:59.418469', '53', 'Matos Pedro - 2026-01-29 09:42:59', 1, '[{\"added\": {}}]', 12, 1),
(14, '2026-02-02 12:26:37.954489', '1', 'C1 - Maîtriser le maniement du véhicule dasn un trafic faible ou nul', 1, '[{\"added\": {}}]', 17, 1),
(15, '2026-02-02 12:26:55.537567', '1', 'C1 - Maîtriser le maniement du véhicule dans un trafic faible ou nul', 2, '[{\"changed\": {\"fields\": [\"Titre\"]}}]', 17, 1),
(16, '2026-02-02 12:32:50.976937', '2', 'C2 - Appréhender la route et circuler dans des conditions normales', 1, '[{\"added\": {}}]', 17, 1),
(17, '2026-02-02 12:33:33.766384', '3', 'C3 - Circuler dans des conditions difficiles et partager la route avec les autres usagers', 1, '[{\"added\": {}}]', 17, 1),
(18, '2026-02-02 12:33:57.358566', '4', 'C4 - Pratiquer un conduite autonome, sûre et économique', 1, '[{\"added\": {}}]', 17, 1),
(19, '2026-02-02 12:35:21.736276', '1', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures', 1, '[{\"added\": {}}]', 15, 1),
(20, '2026-02-02 12:45:01.877797', '2', 'C1b - Entrer, s\'installer au poste de conduite et en sortir', 1, '[{\"added\": {}}]', 15, 1),
(21, '2026-02-02 12:46:53.817343', '3', 'C1c - Tenir, tourner le volant et maintenir la trajectoire', 1, '[{\"added\": {}}]', 15, 1),
(22, '2026-02-02 12:47:13.296000', '4', 'C1d - Démarrer et s\'arrêter', 1, '[{\"added\": {}}]', 15, 1),
(23, '2026-02-02 12:47:37.010863', '5', 'C1e - Doser l\'accélération et le freinage à diverses allures', 1, '[{\"added\": {}}]', 15, 1),
(24, '2026-02-02 12:47:51.331969', '6', 'C1f - Utiliser la boîte de vitesses', 1, '[{\"added\": {}}]', 15, 1),
(25, '2026-02-02 12:48:29.665737', '7', 'C1g - Diriger la voiture en avant en ligne droite et en courbe en adaptant allure et trajectoire', 1, '[{\"added\": {}}]', 15, 1),
(26, '2026-02-02 12:48:42.392479', '8', 'C1h - Regarder autour de soi et avertir', 1, '[{\"added\": {}}]', 15, 1),
(27, '2026-02-02 12:49:05.134543', '9', 'C1i - Effectuer une marche arrière et un demi-tour en sécurité', 1, '[{\"added\": {}}]', 15, 1),
(28, '2026-02-02 12:50:01.085331', '10', 'C2a - Rechercher la signalisation, les indices utiles et en tenir compte', 1, '[{\"added\": {}}]', 15, 1),
(29, '2026-02-02 12:50:26.043975', '11', 'C2b - Positionner le véhicule sur la chaussée et choisir la voie de circulation', 1, '[{\"added\": {}}]', 15, 1),
(30, '2026-02-02 12:50:44.258823', '12', 'C2c - Adapter l\'allure aux situations', 1, '[{\"added\": {}}]', 15, 1),
(31, '2026-02-02 12:51:11.151360', '13', 'C2d - Détecter, identifier et franchir les intersections suivant le régime de priorité', 1, '[{\"added\": {}}]', 15, 1),
(32, '2026-02-02 12:51:28.997942', '14', 'C2e - Tourner à droite et à gauche en agglomération', 1, '[{\"added\": {}}]', 15, 1),
(33, '2026-02-02 12:51:49.028774', '15', 'C2f - Franchir les ronds-points et les carrefour à sens giratoire', 1, '[{\"added\": {}}]', 15, 1),
(34, '2026-02-02 12:52:12.156603', '16', 'C2g - S\'arrêter et stationner en épi, en bataille et en créneau', 1, '[{\"added\": {}}]', 15, 1),
(35, '2026-02-02 12:52:53.545394', '17', 'C3a - Evaluer et maintenir les distances de sécurité', 1, '[{\"added\": {}}]', 15, 1),
(36, '2026-02-02 12:53:08.693028', '18', 'C3b - Croiser, dépasser et être dépasser', 1, '[{\"added\": {}}]', 15, 1),
(37, '2026-02-02 12:53:25.527310', '19', 'C3c - Passer des virages et conduire en déclivité', 1, '[{\"added\": {}}]', 15, 1),
(38, '2026-02-02 12:54:02.863321', '20', 'C3d - Connaître les caractérisitiques des autres usagers et savoir se comporter à leur égard avec respect et courtoisie', 1, '[{\"added\": {}}]', 15, 1),
(39, '2026-02-02 12:54:26.587508', '21', 'C3e - S\'insérer, circuler et sortir d\'une voir rapide', 1, '[{\"added\": {}}]', 15, 1),
(40, '2026-02-02 12:54:57.509835', '22', 'C3f - Conduire dans une file de véhicule et dans une circulation dense', 1, '[{\"added\": {}}]', 15, 1),
(41, '2026-02-02 12:55:27.581151', '23', 'C3g - Connaître les règles relative à la circulation inter-files des motocyclistes', 1, '[{\"added\": {}}]', 15, 1),
(42, '2026-02-02 12:55:48.796551', '24', 'C3h - Conduire quand l\'adhérence et la visibilité sont réduites', 1, '[{\"added\": {}}]', 15, 1),
(43, '2026-02-02 12:56:31.985598', '25', 'C3i - conduire à l\'abord et dans la traversée d\'ouvrages routiers tels que les tunnels, les ponts...', 1, '[{\"added\": {}}]', 15, 1),
(44, '2026-02-02 12:57:09.067546', '26', 'C4a - Suivre un itinéraire de manière autonome', 1, '[{\"added\": {}}]', 15, 1),
(45, '2026-02-02 12:57:33.714965', '27', 'C4b - Préparer et effectuer un voyage longue distance en autonomie', 1, '[{\"added\": {}}]', 15, 1),
(46, '2026-02-02 12:58:07.399410', '28', 'C4c - Connaître les principaux facteur de risques au volant et les recommandations à appliquer', 1, '[{\"added\": {}}]', 15, 1),
(47, '2026-02-02 12:59:04.405206', '29', 'C4e - Faire l\'expérience des aides à la conduite du véhicule (régulateur, limiteur de vitesse, ABS, aides à la navigation...)', 1, '[{\"added\": {}}]', 15, 1),
(48, '2026-02-02 12:59:28.999124', '30', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence', 1, '[{\"added\": {}}]', 15, 1),
(49, '2026-02-02 12:59:40.905504', '31', 'C4g - Pratiquer l\'écoconduite', 1, '[{\"added\": {}}]', 15, 1),
(50, '2026-02-02 13:00:25.855578', '25', 'C3i - Conduire à l\'abord et dans la traversée d\'ouvrages routiers tels que les tunnels, les ponts...', 2, '[{\"changed\": {\"fields\": [\"Titre\"]}}]', 15, 1),
(51, '2026-02-02 13:00:37.232459', '28', 'C4c - Connaître les principaux facteurs de risques au volant et les recommandations à appliquer', 2, '[{\"changed\": {\"fields\": [\"Titre\"]}}]', 15, 1),
(52, '2026-02-02 13:02:27.813200', '1', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures - Connaître les principaux organes du véhicules: moteur, transmission, freinage,', 1, '[{\"added\": {}}]', 16, 1),
(53, '2026-02-02 13:03:14.715313', '2', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures - Connaître les commandes du véhicule: volant, pédales, levier de vitesses, frei', 1, '[{\"added\": {}}]', 16, 1),
(54, '2026-02-02 13:03:51.717370', '3', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures - Connaître les différents témoins, indicateurs, et commandes (activer et désact', 1, '[{\"added\": {}}]', 16, 1),
(55, '2026-02-02 13:04:52.388896', '4', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures - Vérifier la propreté, le fonctionnement et l\'état des différents systèmes d\'éc', 1, '[{\"added\": {}}]', 16, 1),
(56, '2026-02-02 13:05:08.235955', '5', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures - Vérifier l\'état, l\'usure et la pression des pneumatiques (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(57, '2026-02-02 13:08:23.913615', '6', 'C1b - Entrer, s\'installer au poste de conduite et en sortir - Connaître les précautions pour monter dans le véhicule (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(58, '2026-02-02 13:09:15.425152', '7', 'C1b - Entrer, s\'installer au poste de conduite et en sortir - Effectuer le réglage du siège (hauteur, longueur, dossier) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(59, '2026-02-02 13:09:55.634595', '8', 'C1b - Entrer, s\'installer au poste de conduite et en sortir - effectuer le réglage du volant (hauteur, profondeur) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(60, '2026-02-02 13:10:55.834948', '9', 'C1b - Entrer, s\'installer au poste de conduite et en sortir - effectuer le réglage des rétroviseurs (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(61, '2026-02-02 13:11:11.741897', '10', 'C1b - Entrer, s\'installer au poste de conduite et en sortir - positionner la ceinture de sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(62, '2026-02-02 13:11:18.818525', '7', 'C1b - Entrer, s\'installer au poste de conduite et en sortir - effectuer le réglage du siège (hauteur, longueur, dossier) (Pas encore abordé)', 2, '[{\"changed\": {\"fields\": [\"Intitule\"]}}]', 16, 1),
(63, '2026-02-02 13:11:25.244961', '6', 'C1b - Entrer, s\'installer au poste de conduite et en sortir - connaître les précautions pour monter dans le véhicule (Pas encore abordé)', 2, '[{\"changed\": {\"fields\": [\"Intitule\"]}}]', 16, 1),
(64, '2026-02-02 13:11:34.465414', '5', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures - vérifier l\'état, l\'usure et la pression des pneumatiques (Pas encore abordé)', 2, '[{\"changed\": {\"fields\": [\"Intitule\"]}}]', 16, 1),
(65, '2026-02-02 13:11:49.724888', '4', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures - vérifier la propreté, le fonctionnement et l\'état des différents systèmes d\'éc', 2, '[{\"changed\": {\"fields\": [\"Intitule\"]}}]', 16, 1),
(66, '2026-02-02 13:11:55.497979', '3', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures - connaître les différents témoins, indicateurs, et commandes (activer et désact', 2, '[{\"changed\": {\"fields\": [\"Intitule\"]}}]', 16, 1),
(67, '2026-02-02 13:12:01.691314', '2', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures - connaître les commandes du véhicule: volant, pédales, levier de vitesses, frei', 2, '[{\"changed\": {\"fields\": [\"Intitule\"]}}]', 16, 1),
(68, '2026-02-02 13:12:09.639602', '1', 'C1a - Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures - connaître les principaux organes du véhicules: moteur, transmission, freinage,', 2, '[{\"changed\": {\"fields\": [\"Intitule\"]}}]', 16, 1),
(69, '2026-02-02 13:12:45.720120', '11', 'C1b - Entrer, s\'installer au poste de conduite et en sortir - connaître les précautions pour installer des passagers (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(70, '2026-02-02 13:13:10.888928', '12', 'C1b - Entrer, s\'installer au poste de conduite et en sortir - connaître les précautions pour transporter des bagages (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(71, '2026-02-02 13:13:27.948698', '13', 'C1b - Entrer, s\'installer au poste de conduite et en sortir - connaître les précautions pour sortir du véhicule (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(72, '2026-02-02 13:13:43.337226', '14', 'C1c - Tenir, tourner le volant et maintenir la trajectoire - savoir tenir le volant en ligne droite (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(73, '2026-02-02 13:14:02.359486', '15', 'C1c - Tenir, tourner le volant et maintenir la trajectoire - savoir le tourner sans déplacer les mains sur la couronne (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(74, '2026-02-02 13:14:22.515532', '16', 'C1c - Tenir, tourner le volant et maintenir la trajectoire - savoir le tourner avec un simple déplacement des mains (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(75, '2026-02-02 13:14:46.806564', '17', 'C1c - Tenir, tourner le volant et maintenir la trajectoire - savoir le tourner en chevauchant les mains (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(76, '2026-02-02 13:15:04.063714', '18', 'C1c - Tenir, tourner le volant et maintenir la trajectoire - savoir placer le regard pour maintenir la trajectoire (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(77, '2026-02-02 13:15:30.405891', '19', 'C1d - Démarrer et s\'arrêter - enlever et remettre l\'antivol de direction (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(78, '2026-02-02 13:15:48.944882', '20', 'C1d - Démarrer et s\'arrêter - mettre en route le moteur et l\'arrêter (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(79, '2026-02-02 13:16:01.086964', '21', 'C1d - Démarrer et s\'arrêter - démarrer sur terrain plat (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(80, '2026-02-02 13:16:11.162544', '22', 'C1d - Démarrer et s\'arrêter - démarrer en descente (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(81, '2026-02-02 13:16:21.057425', '23', 'C1d - Démarrer et s\'arrêter - démarrer en montée (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(82, '2026-02-02 13:16:37.579121', '24', 'C1d - Démarrer et s\'arrêter - arrêter la voiture à un endroit précis (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(83, '2026-02-02 13:17:16.844269', '25', 'C1d - Démarrer et s\'arrêter - identifier les cause d\'un calage et remettre en route rapidement le moteur (après un calage) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(84, '2026-02-02 13:27:20.239549', '26', 'C1e - Doser l\'accélération et le freinage à diverses allures - doser l\'accélération à diverses allures (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(85, '2026-02-02 14:00:29.683443', '27', 'C1e - Doser l\'accélération et le freinage à diverses allures - doser le freinage à diverse allures (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(86, '2026-02-02 14:00:42.455757', '28', 'C1e - Doser l\'accélération et le freinage à diverses allures - utiliser le frein moteur (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(87, '2026-02-02 14:01:02.623330', '29', 'C1f - Utiliser la boîte de vitesses - connaître le principe de fonctionnement de la boîte de vitesse (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(88, '2026-02-02 14:01:15.317270', '30', 'C1f - Utiliser la boîte de vitesses - manipuler le levier de vitesse (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(89, '2026-02-02 14:01:27.530664', '31', 'C1f - Utiliser la boîte de vitesses - monter les vitesses (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(90, '2026-02-02 14:01:43.394446', '32', 'C1f - Utiliser la boîte de vitesses - rétrograder les vitesse (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(91, '2026-02-02 14:02:18.903681', '33', 'C1g - Diriger la voiture en avant en ligne droite et en courbe en adaptant allure et trajectoire - savoir déplacer le regard afin de maintenir une trajectoire rectiligne (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(92, '2026-02-02 14:02:43.981527', '34', 'C1g - Diriger la voiture en avant en ligne droite et en courbe en adaptant allure et trajectoire - contrôler la direction en fonction de la rotation du volant (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(93, '2026-02-02 14:02:55.532940', '35', 'C1g - Diriger la voiture en avant en ligne droite et en courbe en adaptant allure et trajectoire - adapter l\'allure (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(94, '2026-02-02 14:03:03.946662', '36', 'C1g - Diriger la voiture en avant en ligne droite et en courbe en adaptant allure et trajectoire - adapter la trajectoire (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(95, '2026-02-02 14:03:17.317619', '37', 'C1h - Regarder autour de soi et avertir - connaître les angles mort (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(96, '2026-02-02 14:03:29.167273', '38', 'C1h - Regarder autour de soi et avertir - avoir une mobilité du regard (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(97, '2026-02-02 14:03:46.230439', '39', 'C1h - Regarder autour de soi et avertir - regarder dans les rétroviseurs (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(98, '2026-02-02 14:04:32.173705', '40', 'C1h - Regarder autour de soi et avertir - faire fonctionner les clignotants, le signal de détresse, les feux de stop par intermittence, les feux et l\'avertisseur sonore (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(99, '2026-02-02 14:04:48.732389', '41', 'C1h - Regarder autour de soi et avertir - choisir le moment et la façon d\'avertir (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(100, '2026-02-02 14:45:24.612719', '42', 'C1i - Effectuer une marche arrière et un demi-tour en sécurité - Se  positionner correctement: dos, bras, mains, jambes (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(101, '2026-02-02 14:45:38.104573', '43', 'C1i - Effectuer une marche arrière et un demi-tour en sécurité - observer autour de soi (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(102, '2026-02-02 14:45:57.002865', '44', 'C1i - Effectuer une marche arrière et un demi-tour en sécurité - communiquer avec les autres usagers (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(103, '2026-02-02 14:46:12.519596', '45', 'C1i - Effectuer une marche arrière et un demi-tour en sécurité - adapter l\'allure (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(104, '2026-02-02 14:47:10.891331', '46', 'C2a - Rechercher la signalisation, les indices utiles et en tenir compte - détecter la signalisation horizontale et verticale (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(105, '2026-02-02 14:47:33.520776', '47', 'C2a - Rechercher la signalisation, les indices utiles et en tenir compte - reconnaître et interpréter la signalisation horizontale et verticale (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(106, '2026-02-02 14:47:57.094922', '48', 'C2a - Rechercher la signalisation, les indices utiles et en tenir compte - découvrir les indices utiles permettant d\'anticiper (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(107, '2026-02-02 14:48:10.667033', '49', 'C2a - Rechercher la signalisation, les indices utiles et en tenir compte - tenir compte des indices utiles (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(108, '2026-02-02 14:48:44.573185', '50', 'C2b - Positionner le véhicule sur la chaussée et choisir la voie de circulation - tenir compte des marquages au sol (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(109, '2026-02-02 14:48:59.086164', '51', 'C2b - Positionner le véhicule sur la chaussée et choisir la voie de circulation - choisir la voie de circulation (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(110, '2026-02-02 14:49:18.663786', '52', 'C2b - Positionner le véhicule sur la chaussée et choisir la voie de circulation - positionner le véhicule en fonction des directions prises (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(111, '2026-02-02 14:49:47.675176', '53', 'C2b - Positionner le véhicule sur la chaussée et choisir la voie de circulation - connaître et respecter les affectations de voies réservées et spécialisées (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(112, '2026-02-02 14:50:05.933822', '54', 'C2c - Adapter l\'allure aux situations - adapter l\'allure en fonction de la signalisation et de la réglementation (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(113, '2026-02-02 14:50:35.381577', '55', 'C2c - Adapter l\'allure aux situations - adapter l\'allure en fonction de la visibilité et du relief (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(114, '2026-02-02 14:51:03.587354', '56', 'C2c - Adapter l\'allure aux situations - adapter l\'allure en fonction de la présence d\'autres usagers (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(115, '2026-02-02 14:51:24.268368', '57', 'C2c - Adapter l\'allure aux situations - adapter l\'allure en fonction des lieux (route, agglo) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(116, '2026-02-02 14:51:41.538216', '58', 'C2c - Adapter l\'allure aux situations - adapter l\'allure en fonction des conditions métérologiques (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(117, '2026-02-02 14:52:05.086050', '59', 'C2c - Adapter l\'allure aux situations - adapter l\'allure en fonction des possibilités du véhicule (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(118, '2026-02-02 14:52:26.804591', '60', 'C2c - Adapter l\'allure aux situations - adapter l\'allure en fonction de ses capacités (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(119, '2026-02-02 14:52:53.330318', '61', 'C2d - Détecter, identifier et franchir les intersections suivant le régime de priorité - détecter les intersections (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(120, '2026-02-02 14:53:06.763927', '62', 'C2d - Détecter, identifier et franchir les intersections suivant le régime de priorité - identifier le type d\'intersection (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(121, '2026-02-02 14:53:21.917954', '63', 'C2d - Détecter, identifier et franchir les intersections suivant le régime de priorité - évaluer la visibilité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(122, '2026-02-02 14:53:49.006921', '64', 'C2d - Détecter, identifier et franchir les intersections suivant le régime de priorité - tenir compte des autres usagers, visibles ou non (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(123, '2026-02-02 14:54:25.245819', '65', 'C2d - Détecter, identifier et franchir les intersections suivant le régime de priorité - adapter l\'allure en fonction du régime de priorité, de la visibilité, et de la présence éventuelle d\'usagers (P', 1, '[{\"added\": {}}]', 16, 1),
(124, '2026-02-02 14:54:46.063070', '66', 'C2d - Détecter, identifier et franchir les intersections suivant le régime de priorité - se décider au moment de l\'application des règles de sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(125, '2026-02-02 14:55:02.425408', '67', 'C2e - Tourner à droite et à gauche en agglomération - observer la signalisation et en tenir compte (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(126, '2026-02-02 14:55:27.596089', '68', 'C2e - Tourner à droite et à gauche en agglomération - observer les autres usagers pour ne pas les gêner ou les surprendre (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(127, '2026-02-02 14:55:46.481764', '69', 'C2e - Tourner à droite et à gauche en agglomération - signaler le changement de direction (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(128, '2026-02-02 14:56:09.694437', '70', 'C2e - Tourner à droite et à gauche en agglomération - positionner le véhicule en fonction de la direction souhaitée (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(129, '2026-02-02 14:56:24.028467', '71', 'C2e - Tourner à droite et à gauche en agglomération - adapter l\'allure et la trajectoire (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(130, '2026-02-02 14:56:37.503899', '72', 'C2e - Tourner à droite et à gauche en agglomération - respecter le régime de priorité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(131, '2026-02-02 14:57:00.218174', '73', 'C2f - Franchir les ronds-points et les carrefour à sens giratoire - connaître la signalisation spécifique (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(132, '2026-02-02 14:57:21.840239', '74', 'C2f - Franchir les ronds-points et les carrefour à sens giratoire - identifier les 2 types d\'infrastructures (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(133, '2026-02-02 14:57:43.959185', '75', 'C2f - Franchir les ronds-points et les carrefour à sens giratoire - observer les autres usagers pour ne pas les gêner ou les surprendre (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(134, '2026-02-02 14:58:02.610591', '76', 'C2f - Franchir les ronds-points et les carrefour à sens giratoire - signaler les changements de direction (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(135, '2026-02-02 14:58:20.861493', '77', 'C2g - S\'arrêter et stationner en épi, en bataille et en créneau - positionner le véhicule en fonction de la direction souhaitée (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(136, '2026-02-02 14:58:34.929570', '78', 'C2f - Franchir les ronds-points et les carrefour à sens giratoire - adapter l\'allure et la trajectoire (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(137, '2026-02-02 14:58:46.732363', '79', 'C2f - Franchir les ronds-points et les carrefour à sens giratoire - respecter le régime de priorité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(138, '2026-02-02 14:58:52.689961', '77', 'C2f - Franchir les ronds-points et les carrefour à sens giratoire - positionner le véhicule en fonction de la direction souhaitée (Pas encore abordé)', 2, '[{\"changed\": {\"fields\": [\"Sous competence\"]}}]', 16, 1),
(139, '2026-02-02 14:59:37.466900', '80', 'C2g - S\'arrêter et stationner en épi, en bataille et en créneau - comprendre la réglementation de l\'arrêt et du stationnement sur route et en agglomération (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(140, '2026-02-02 15:00:01.923424', '81', 'C2g - S\'arrêter et stationner en épi, en bataille et en créneau - observer les autres usagers pour ne pas les gêner ou les surprendre (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(141, '2026-02-02 15:00:15.275844', '82', 'C2g - S\'arrêter et stationner en épi, en bataille et en créneau - signaler son intention (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(142, '2026-02-02 15:00:30.475913', '83', 'C2g - S\'arrêter et stationner en épi, en bataille et en créneau - se ranger en épi en sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(143, '2026-02-02 15:00:42.774403', '84', 'C2g - S\'arrêter et stationner en épi, en bataille et en créneau - se ranger en bataille en sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(144, '2026-02-02 15:00:59.240446', '85', 'C2g - S\'arrêter et stationner en épi, en bataille et en créneau - se ranger en créneau en sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(145, '2026-02-02 15:01:13.303286', '86', 'C2g - S\'arrêter et stationner en épi, en bataille et en créneau - sortir d\'un stationnement en sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(146, '2026-02-02 15:01:45.876311', '87', 'C3a - Evaluer et maintenir les distances de sécurité - comprendre l\'importance des distances de sécurité latérales et longitudinales (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(147, '2026-02-02 15:02:18.556012', '88', 'C3a - Evaluer et maintenir les distances de sécurité - évaluer les distances longitudinales existant entre la voiture et celle que l\'on suit ou qu\'on précède (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(148, '2026-02-02 15:02:45.736948', '89', 'C3a - Evaluer et maintenir les distances de sécurité - évaluer les distances latérales en circulant, croisant ou dépassant (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(149, '2026-02-02 15:03:15.863574', '90', 'C3a - Evaluer et maintenir les distances de sécurité - calculer la distance minimale de sécurité en fonction de la vitesse (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(150, '2026-02-02 15:03:36.507584', '91', 'C3a - Evaluer et maintenir les distances de sécurité - respecter, de manière automatisée les distances de sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(151, '2026-02-02 15:03:55.481624', '92', 'C3b - Croiser, dépasser et être dépasser - évaluer le gabarit du véhicule en largeur et en longueur (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(152, '2026-02-02 15:04:39.251737', '93', 'C3b - Croiser, dépasser et être dépasser - comprendre la réglementation concernant le croisement (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(153, '2026-02-02 15:04:59.506251', '94', 'C3b - Croiser, dépasser et être dépasser - évaluer les difficultés d\'un croisement (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(154, '2026-02-02 15:05:21.157479', '95', 'C3b - Croiser, dépasser et être dépasser - croiser dans de bonnes conditions de sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(155, '2026-02-02 15:05:42.082297', '96', 'C3b - Croiser, dépasser et être dépasser - comprendre la réglementation concernant le dépassement (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(156, '2026-02-02 15:06:02.331191', '97', 'C3b - Croiser, dépasser et être dépasser - choisir le moment et l\'endroit pour dépasser (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(157, '2026-02-02 15:06:25.864899', '98', 'C3b - Croiser, dépasser et être dépasser - utiliser les capacités d\'accélération de la voiture pour dépasser (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(158, '2026-02-02 15:06:40.714875', '99', 'C3b - Croiser, dépasser et être dépasser - renoncer au dépassement (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(159, '2026-02-02 15:06:51.042606', '100', 'C3b - Croiser, dépasser et être dépasser - faciliter le dépassement (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(160, '2026-02-02 15:07:06.887582', '101', 'C3c - Passer des virages et conduire en déclivité - comprendre la signalisation des virages (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(161, '2026-02-02 15:07:41.458216', '102', 'C3c - Passer des virages et conduire en déclivité - évaluer les difficultés d\'un virage (rayon, profil, visibilité, état du revêtement) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(162, '2026-02-02 15:07:52.639703', '103', 'C3c - Passer des virages et conduire en déclivité - diriger le regard (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(163, '2026-02-02 15:08:19.692586', '104', 'C3c - Passer des virages et conduire en déclivité - adapter l\'allure et la trajectoire (avant, pendant et après le virage) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(164, '2026-02-02 15:08:48.495344', '105', 'C3c - Passer des virages et conduire en déclivité - connaître les risques liés au freinage en virage et à la force centrifuge (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(165, '2026-02-02 15:09:09.161118', '106', 'C3c - Passer des virages et conduire en déclivité - connaître les risques liés à l\'échauffement des freins (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(166, '2026-02-02 15:09:26.220356', '107', 'C3c - Passer des virages et conduire en déclivité - savoir utiliser le frein moteur (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(167, '2026-02-02 15:09:44.833229', '108', 'C3d - Connaître les caractérisitiques des autres usagers et savoir se comporter à leur égard avec respect et courtoisie - connaître les particularités des piétons (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(168, '2026-02-02 15:10:10.622779', '109', 'C3d - Connaître les caractérisitiques des autres usagers et savoir se comporter à leur égard avec respect et courtoisie - connaître les particularités des véhicules à 2 roues (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(169, '2026-02-02 15:10:47.961276', '110', 'C3d - Connaître les caractérisitiques des autres usagers et savoir se comporter à leur égard avec respect et courtoisie - connaître les particularités des véhicules lents et/ou encombrants (Pas encore', 1, '[{\"added\": {}}]', 16, 1),
(170, '2026-02-02 15:11:13.813017', '111', 'C3d - Connaître les caractérisitiques des autres usagers et savoir se comporter à leur égard avec respect et courtoisie - connaître les particularités des véhicules de transport en commun (Pas encore ', 1, '[{\"added\": {}}]', 16, 1),
(171, '2026-02-02 15:11:43.819538', '112', 'C3d - Connaître les caractérisitiques des autres usagers et savoir se comporter à leur égard avec respect et courtoisie - connaître les particularités des véhicules d\'intérêt général (Pas encore abord', 1, '[{\"added\": {}}]', 16, 1),
(172, '2026-02-02 15:12:13.024959', '113', 'C3d - Connaître les caractérisitiques des autres usagers et savoir se comporter à leur égard avec respect et courtoisie - savoir se comporter avec respect et courtoisie à l\'égard des diverses catégori', 1, '[{\"added\": {}}]', 16, 1),
(173, '2026-02-02 15:12:32.242214', '114', 'C3e - S\'insérer, circuler et sortir d\'une voir rapide - observer les autres usagers (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(174, '2026-02-02 15:12:52.969232', '115', 'C3e - S\'insérer, circuler et sortir d\'une voir rapide - évaluer les distances et les vitesses des autres (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(175, '2026-02-02 15:13:06.807446', '116', 'C3e - S\'insérer, circuler et sortir d\'une voir rapide - signaler au moment opportun (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(176, '2026-02-02 15:13:22.787641', '117', 'C3e - S\'insérer, circuler et sortir d\'une voir rapide - contrôler l\'allure (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(177, '2026-02-02 15:13:52.505327', '118', 'C3e - S\'insérer, circuler et sortir d\'une voir rapide - utiliser une voie d\'insertion et/ou une voie d\'entrecroisement en sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(178, '2026-02-02 15:14:07.057486', '119', 'C3e - S\'insérer, circuler et sortir d\'une voir rapide - sortir d\'une voie rapide en sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(179, '2026-02-02 15:14:37.116760', '120', 'C3f - Conduire dans une file de véhicule et dans une circulation dense - comprendre la réglementation concernant la circulation en file (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(180, '2026-02-02 15:14:55.828236', '121', 'C3f - Conduire dans une file de véhicule et dans une circulation dense - choisir sa file et rester à sa place (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(181, '2026-02-02 15:15:17.055214', '122', 'C3f - Conduire dans une file de véhicule et dans une circulation dense - maintenir les distances de sécurité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(182, '2026-02-02 15:15:45.026512', '123', 'C3f - Conduire dans une file de véhicule et dans une circulation dense - préparer un changement de direction vers la droite ou vers la gauche (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(183, '2026-02-02 15:16:12.510968', '124', 'C3f - Conduire dans une file de véhicule et dans une circulation dense - détecter les indices permettant de prévoir les mouvements des autres usagers (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(184, '2026-02-02 15:16:35.205811', '125', 'C3f - Conduire dans une file de véhicule et dans une circulation dense - anticiper pour éviter les changements d\'allure soudains (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(185, '2026-02-02 15:17:09.761433', '126', 'C3g - Connaître les règles relative à la circulation inter-files des motocyclistes - connaître et comprendre la réglementation de la circulation inter-files (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(186, '2026-02-02 15:17:34.547051', '127', 'C3g - Connaître les règles relative à la circulation inter-files des motocyclistes - savoir ce positionner pour faciliter cette circulation (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(187, '2026-02-02 15:18:00.225118', '128', 'C3g - Connaître les règles relative à la circulation inter-files des motocyclistes - savoir détecter les 2 ou 3 roues et assurer une surveillance continue (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(188, '2026-02-02 15:18:20.166562', '129', 'C3g - Connaître les règles relative à la circulation inter-files des motocyclistes - connaître les risques liés à cette pratique (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(189, '2026-02-02 15:18:51.257934', '130', 'C3h - Conduire quand l\'adhérence et la visibilité sont réduites - observer l\'état et la nature du revêtement (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(190, '2026-02-02 15:19:22.218689', '131', 'C3h - Conduire quand l\'adhérence et la visibilité sont réduites - prévoir l\'éventualité du verglas et en détecter la présence (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(191, '2026-02-02 15:19:51.598147', '132', 'C3h - Conduire quand l\'adhérence et la visibilité sont réduites - comprendre l\'importance des pneus et l\'utilité des équipements spéciaux (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(192, '2026-02-02 15:20:07.561417', '133', 'C3h - Conduire quand l\'adhérence et la visibilité sont réduites - adapter l\'allure en fonction de l\'adhérence (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(193, '2026-02-02 15:20:36.441097', '134', 'C3h - Conduire quand l\'adhérence et la visibilité sont réduites - comprendre la réglementation concernant l\'utilisation des feux du véhicule (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(194, '2026-02-02 15:21:01.679866', '135', 'C3h - Conduire quand l\'adhérence et la visibilité sont réduites - connaître les risques liés à la conduite de nuit (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(195, '2026-02-02 15:21:29.725647', '136', 'C3h - Conduire quand l\'adhérence et la visibilité sont réduites - adapter l\'allure à la distance de visibilité (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(196, '2026-02-02 15:21:38.838076', '137', 'C3h - Conduire quand l\'adhérence et la visibilité sont réduites - utiliser les feux (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(197, '2026-02-02 15:22:10.386058', '138', 'C3i - Conduire à l\'abord et dans la traversée d\'ouvrages routiers tels que les tunnels, les ponts... - connaître et comprendre la signalisation spécifique aux tunnels, ponts, et passages à niveau (Pas', 1, '[{\"added\": {}}]', 16, 1),
(198, '2026-02-02 15:23:05.849232', '139', 'C3i - Conduire à l\'abord et dans la traversée d\'ouvrages routiers tels que les tunnels, les ponts... - connaître les risques à la circulation dans un tunnel (entrée, pendant, sorite) et savoir comment', 1, '[{\"added\": {}}]', 16, 1),
(199, '2026-02-02 15:23:32.146721', '140', 'C3i - Conduire à l\'abord et dans la traversée d\'ouvrages routiers tels que les tunnels, les ponts... - connaître les risques liés à la circulation sur les ponts (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(200, '2026-02-02 15:24:02.315932', '141', 'C3i - Conduire à l\'abord et dans la traversée d\'ouvrages routiers tels que les tunnels, les ponts... - connaître les risques liés aux franchissement de passages à niveau (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(201, '2026-02-02 15:24:43.477442', '142', 'C4a - Suivre un itinéraire de manière autonome - connaître les différentes signalisation de direction (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(202, '2026-02-02 15:25:02.460867', '143', 'C4a - Suivre un itinéraire de manière autonome - lire et interpréter la signalisation de direction (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(203, '2026-02-02 15:25:17.380342', '144', 'C4a - Suivre un itinéraire de manière autonome - suivre l\'itinéraire de manière autonome (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(204, '2026-02-02 15:25:46.751310', '145', 'C4a - Suivre un itinéraire de manière autonome - savoir modifier son itinéraire de façon autonome suite à des bouchons, travaux, ect. (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(205, '2026-02-02 15:25:55.238420', '145', 'C4a - Suivre un itinéraire de manière autonome - savoir modifier son itinéraire de façon autonome suite à des bouchons, travaux, ect. (Pas encore abordé)', 2, '[]', 16, 1),
(206, '2026-02-02 15:26:37.710312', '146', 'C4b - Préparer et effectuer un voyage longue distance en autonomie - préparer l\'itinéraire (lecture d\'une carte, site internet ... (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(207, '2026-02-02 15:26:50.821168', '146', 'C4b - Préparer et effectuer un voyage longue distance en autonomie - préparer l\'itinéraire (lecture d\'une carte, site internet ...) (Pas encore abordé)', 2, '[{\"changed\": {\"fields\": [\"Intitule\"]}}]', 16, 1),
(208, '2026-02-02 15:27:20.875538', '147', 'C4b - Préparer et effectuer un voyage longue distance en autonomie - prévoir l\'heure de départ, les pauses, les étapes et partir reposer (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(209, '2026-02-02 15:28:00.703675', '148', 'C4b - Préparer et effectuer un voyage longue distance en autonomie - s\'informer sur les conditions de parcours (densité de circulation, conditions météorologiques) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(210, '2026-02-02 15:28:44.498966', '149', 'C4b - Préparer et effectuer un voyage longue distance en autonomie - vérifier les éléments de sécurité du véhicule (feux, pneus, freins ...) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(211, '2026-02-02 15:29:04.690752', '150', 'C4b - Préparer et effectuer un voyage longue distance en autonomie - paramétrer éventuellement un GPS avant de partir (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(212, '2026-02-02 15:29:17.513869', '151', 'C4b - Préparer et effectuer un voyage longue distance en autonomie - lire la signalisation de direction (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(213, '2026-02-02 15:29:42.122250', '152', 'C4b - Préparer et effectuer un voyage longue distance en autonomie - gérer les temps de conduite et les temps de pause lors du voyage (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(214, '2026-02-09 10:16:40.288556', '153', 'C4c - Connaître les principaux facteurs de risques au volant et les recommandations à appliquer - les risques liés à la fatigue (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(215, '2026-02-09 10:17:23.234521', '154', 'C4c - Connaître les principaux facteurs de risques au volant et les recommandations à appliquer - les risques liés à la consommation de produits psychoactifs (alcool, stupéfiants, médicaments) (Pas en', 1, '[{\"added\": {}}]', 16, 1),
(216, '2026-02-09 10:17:43.565621', '155', 'C4c - Connaître les principaux facteurs de risques au volant et les recommandations à appliquer - les risques liés à la vitesse (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(217, '2026-02-09 10:18:06.553581', '156', 'C4c - Connaître les principaux facteurs de risques au volant et les recommandations à appliquer - les risques liés à l\'utilisation du téléphone portable en roulant (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(218, '2026-02-09 10:18:44.363754', '157', 'C4c - Connaître les principaux facteurs de risques au volant et les recommandations à appliquer - les risques liés à l\'habitude (trajets connus) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(219, '2026-02-09 10:19:08.099977', '158', 'C4c - Connaître les principaux facteurs de risques au volant et les recommandations à appliquer - les précautions à prendre pour chacune des situations à risques (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(220, '2026-02-09 10:20:53.915077', '32', 'C4d - connaître le comportement à adapter en cas d\'accident: protéger, alerter, secourir', 1, '[{\"added\": {}}]', 15, 1),
(221, '2026-02-09 10:21:22.899939', '159', 'C4d - connaître le comportement à adapter en cas d\'accident: protéger, alerter, secourir - savoir protéger (baliser) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(222, '2026-02-09 10:22:00.407569', '31', 'C4g - Pratiquer l\'écoconduite', 3, '', 15, 1),
(223, '2026-02-09 10:22:00.407615', '30', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence', 3, '', 15, 1),
(224, '2026-02-09 10:22:00.407635', '29', 'C4e - Faire l\'expérience des aides à la conduite du véhicule (régulateur, limiteur de vitesse, ABS, aides à la navigation...)', 3, '', 15, 1),
(225, '2026-02-09 10:22:39.222455', '33', 'C4e - faire l\'expérience des aides à la conduite du véhicule (régulateur, limiteur de vitesse, ABS, aide à la navigation ...)', 1, '[{\"added\": {}}]', 15, 1),
(226, '2026-02-09 10:22:51.048866', '34', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence', 1, '[{\"added\": {}}]', 15, 1),
(227, '2026-02-09 10:23:05.399930', '35', 'C4g - Pratiquer l\'écoconduite', 1, '[{\"added\": {}}]', 15, 1),
(228, '2026-02-09 10:23:32.277134', '160', 'C4d - connaître le comportement à adapter en cas d\'accident: protéger, alerter, secourir - savoir alerter (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(229, '2026-02-09 10:23:50.074963', '161', 'C4d - connaître le comportement à adapter en cas d\'accident: protéger, alerter, secourir - avoir des notions de secourisme (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(230, '2026-02-09 10:24:35.512563', '162', 'C4d - connaître le comportement à adapter en cas d\'accident: protéger, alerter, secourir - connaître la réglementation relative au délit de fuite et à la non-assistance à personne en danger (Pas encor', 1, '[{\"added\": {}}]', 16, 1),
(231, '2026-02-09 10:24:50.117596', '163', 'C4d - connaître le comportement à adapter en cas d\'accident: protéger, alerter, secourir - savoir remplir un constat amiable (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(232, '2026-02-09 10:25:08.038566', '164', 'C4e - faire l\'expérience des aides à la conduite du véhicule (régulateur, limiteur de vitesse, ABS, aide à la navigation ...) - avoir des notions sur les principales aides à la conduite (Pas encore ab', 1, '[{\"added\": {}}]', 16, 1),
(233, '2026-02-09 10:25:29.970516', '165', 'C4e - faire l\'expérience des aides à la conduite du véhicule (régulateur, limiteur de vitesse, ABS, aide à la navigation ...) - comprendre l\'intérêt de l\'utilisation de ces dispositifs (Pas encore abo', 1, '[{\"added\": {}}]', 16, 1),
(234, '2026-02-09 10:25:50.752283', '166', 'C4e - faire l\'expérience des aides à la conduite du véhicule (régulateur, limiteur de vitesse, ABS, aide à la navigation ...) - comprendre les limites de ces dispositifs (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(235, '2026-02-09 10:26:09.000134', '167', 'C4e - faire l\'expérience des aides à la conduite du véhicule (régulateur, limiteur de vitesse, ABS, aide à la navigation ...) - faire l\'expérience des principales aides à la conduite (Pas encore abord', 1, '[{\"added\": {}}]', 16, 1),
(236, '2026-02-09 10:26:34.583606', '168', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence - savoir trouver les informations relatives à l\'entretien et/ou au dépannage du véhicule (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(237, '2026-02-09 10:27:03.180118', '169', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence - comprendre l\'importance d\'un entretien régulier du véhicule (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(238, '2026-02-09 10:27:25.444762', '170', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence - vérifier les différents niveaux et les compléter éventuellement (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(239, '2026-02-09 10:27:49.977533', '171', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence - savoir quand vérifier et comment ajuster la pressions des mneus (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(240, '2026-02-09 10:28:04.962813', '172', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence - prendre les précautions en cas de panne (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(241, '2026-02-09 10:28:39.163283', '173', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence - effectuer certains dépannages (changement d\'une roue, d\'un fusible, d\'une ampoule, ...) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(242, '2026-02-09 10:28:56.312841', '174', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence - freiner en situations d\'urgence (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(243, '2026-02-09 10:29:22.904595', '175', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence - dégager une intersections ou un passage à niveau en cas de problème moteur (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(244, '2026-02-09 10:29:43.185341', '176', 'C4f - Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence - savoir que faire en cas d\'incendie (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(245, '2026-02-09 10:30:13.541812', '177', 'C4g - Pratiquer l\'écoconduite - comprendre les effets des émissions polluantes (atmosphériques et sonores) (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1);
INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(246, '2026-02-09 10:30:32.197213', '178', 'C4g - Pratiquer l\'écoconduite - comprendre les avantages de l\'écocoduite (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(247, '2026-02-09 10:30:52.693488', '179', 'C4g - Pratiquer l\'écoconduite - connaître les principes de l\'écoconduite (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(248, '2026-02-09 10:31:04.058094', '180', 'C4g - Pratiquer l\'écoconduite - anticiper les situations de conduite (Pas encore abordé)', 1, '[{\"added\": {}}]', 16, 1),
(249, '2026-03-02 12:16:00.216742', '1', 'Article R 110-2', 1, '[{\"added\": {}}]', 9, 1),
(250, '2026-03-30 10:00:15.347124', '2', 'Article L 413-1', 2, '[{\"changed\": {\"fields\": [\"Sanctions\"]}}]', 9, 1),
(251, '2026-03-30 11:08:48.462552', '2', 'Article L 413-1', 2, '[]', 9, 1),
(252, '2026-03-30 11:09:59.861425', '15', 'Prison (2 ans)', 1, '[{\"added\": {}}]', 7, 1),
(253, '2026-03-30 11:10:04.870161', '3', 'Article L 413-2', 1, '[{\"added\": {}}]', 9, 1),
(254, '2026-03-30 11:11:00.173448', '16', 'Saisie appareil ou véhicule', 1, '[{\"added\": {}}]', 7, 1),
(255, '2026-03-30 11:11:02.534900', '3', 'Article L 413-2', 2, '[{\"changed\": {\"fields\": [\"Sanctions\"]}}]', 9, 1),
(256, '2026-03-30 11:20:47.985325', '2', 'Article L 413-1', 2, '[{\"changed\": {\"fields\": [\"Contenu\"]}}]', 9, 1),
(257, '2026-03-30 11:21:48.478334', '3', 'Article L 413-2', 2, '[{\"changed\": {\"fields\": [\"Contenu\"]}}]', 9, 1),
(258, '2026-03-30 11:33:55.184631', '4', 'Article L 413-3', 1, '[{\"added\": {}}]', 9, 1),
(259, '2026-03-30 11:34:59.781828', '5', 'Article L 413-4', 1, '[{\"added\": {}}]', 9, 1),
(260, '2026-03-30 11:38:09.516636', '6', 'Article L 413-5', 1, '[{\"added\": {}}]', 9, 1),
(261, '2026-03-30 11:39:47.679528', '7', 'Article R 413-1', 1, '[{\"added\": {}}]', 9, 1),
(262, '2026-03-30 11:41:44.853252', '8', 'Article R 413-2', 1, '[{\"added\": {}}]', 9, 1),
(263, '2026-03-30 11:50:15.693719', '9', 'Article L 234-1', 1, '[{\"added\": {}}]', 9, 1),
(264, '2026-03-30 11:50:38.785043', '3', 'Article L 413-2', 2, '[{\"changed\": {\"fields\": [\"Sanctions\"]}}]', 9, 1),
(265, '2026-03-30 11:51:22.614887', '15', 'Prison (2 ans)', 3, '', 7, 1),
(266, '2026-03-30 12:44:31.375072', '1', 'Article R 110-2', 2, '[{\"changed\": {\"fields\": [\"Contenu\"]}}]', 9, 1),
(267, '2026-03-30 12:44:56.848494', '1', 'Article R 110-2', 2, '[{\"changed\": {\"fields\": [\"Date version\"]}}]', 9, 1),
(268, '2026-03-30 13:47:00.757210', '1', 'Livre 1 - Dispositons générales', 1, '[{\"added\": {}}]', 24, 1),
(269, '2026-03-30 13:47:08.724350', '2', 'Livre 2 - Le conducteur', 1, '[{\"added\": {}}]', 24, 1),
(270, '2026-03-30 13:47:19.344414', '3', 'Livre 3 - Le véhicule', 1, '[{\"added\": {}}]', 24, 1),
(271, '2026-03-30 13:47:32.923655', '4', 'Livre 4 - L\'usage des voies', 1, '[{\"added\": {}}]', 24, 1),
(272, '2026-03-30 13:47:41.392644', '1', 'Livre 1 - Dispositions générales', 2, '[{\"changed\": {\"fields\": [\"Titre\"]}}]', 24, 1),
(273, '2026-03-30 14:03:04.556249', '1', '1.1 - Définitions', 1, '[{\"added\": {}}]', 23, 1),
(274, '2026-03-30 14:03:24.609593', '2', '1.2 - Responsabilités', 1, '[{\"added\": {}}]', 23, 1),
(275, '2026-03-30 14:03:48.245647', '3', '1.3 - Recherche et constatations des infractions', 1, '[{\"added\": {}}]', 23, 1),
(276, '2026-03-30 14:04:56.119777', '4', '1.4 - Dispositions relatives à l\'outre-mer', 1, '[{\"added\": {}}]', 23, 1),
(277, '2026-03-30 14:20:06.524778', '1', '1.2.1 - Responsabilités pénales', 1, '[{\"added\": {}}]', 22, 1),
(278, '2026-03-30 14:22:12.140515', '2', '1.1.1 - Définitons', 1, '[{\"added\": {}}]', 22, 1),
(279, '2026-03-30 14:22:33.346884', '1', 'Article R 110-2', 2, '[{\"changed\": {\"fields\": [\"Chapitre\"]}}]', 9, 1),
(280, '2026-03-30 14:26:01.437051', '5', '4.1 - Dispositons générales', 1, '[{\"added\": {}}]', 23, 1),
(281, '2026-03-30 14:26:20.072264', '6', '2.3 - Comportement du conducteur', 1, '[{\"added\": {}}]', 23, 1),
(282, '2026-03-30 14:27:28.962282', '3', '2.3.3 - Conduite sous l\'influence de l\'alcool', 1, '[{\"added\": {}}]', 22, 1),
(283, '2026-03-30 14:27:48.499810', '4', '4.1.3 - Vitesses', 1, '[{\"added\": {}}]', 22, 1),
(284, '2026-03-30 14:28:02.602475', '9', 'Article L 234-1', 2, '[{\"changed\": {\"fields\": [\"Chapitre\"]}}]', 9, 1),
(285, '2026-03-30 14:28:11.210439', '2', 'Article L 413-1', 2, '[{\"changed\": {\"fields\": [\"Chapitre\"]}}]', 9, 1),
(286, '2026-03-30 14:28:19.668510', '3', 'Article L 413-2', 2, '[{\"changed\": {\"fields\": [\"Chapitre\"]}}]', 9, 1),
(287, '2026-03-30 14:28:29.577499', '4', 'Article L 413-3', 2, '[{\"changed\": {\"fields\": [\"Chapitre\"]}}]', 9, 1),
(288, '2026-03-30 14:28:36.843907', '5', 'Article L 413-4', 2, '[{\"changed\": {\"fields\": [\"Chapitre\"]}}]', 9, 1),
(289, '2026-03-30 14:28:44.833971', '6', 'Article L 413-5', 2, '[{\"changed\": {\"fields\": [\"Chapitre\"]}}]', 9, 1),
(290, '2026-03-30 14:28:52.359419', '7', 'Article R 413-1', 2, '[{\"changed\": {\"fields\": [\"Chapitre\"]}}]', 9, 1),
(291, '2026-03-30 14:28:58.593280', '8', 'Article R 413-2', 2, '[{\"changed\": {\"fields\": [\"Chapitre\"]}}]', 9, 1),
(292, '2026-06-09 08:46:35.785964', '18', 'Adil Boinali', 2, '[{\"changed\": {\"fields\": [\"Prenom\"]}}]', 11, 1),
(293, '2026-07-01 13:09:18.094118', '22', 'Steward Penon', 2, '[{\"changed\": {\"fields\": [\"Nom\"]}}]', 11, 1),
(294, '2026-09-04 09:06:42.059221', '10', 'Article R 413-3', 1, '[{\"added\": {}}]', 9, 1),
(295, '2026-09-04 09:07:31.907814', '11', 'Article R 413-4', 1, '[{\"added\": {}}]', 9, 1),
(296, '2026-09-04 09:09:23.966336', '12', 'Article R 413-5', 1, '[{\"added\": {}}]', 9, 1),
(297, '2026-09-04 09:10:03.220403', '12', 'Article R 413-5', 2, '[{\"changed\": {\"fields\": [\"Contenu\"]}}]', 9, 1),
(298, '2026-09-04 09:11:32.325321', '13', 'Article R 413-6', 1, '[{\"added\": {}}]', 9, 1),
(299, '2026-09-04 09:12:35.352482', '14', 'Article R 413-7', 1, '[{\"added\": {}}]', 9, 1),
(300, '2026-09-04 09:13:24.011818', '15', 'Article R 413-8', 1, '[{\"added\": {}}]', 9, 1),
(301, '2026-09-04 09:14:06.550106', '16', 'Article R 413-8-1', 1, '[{\"added\": {}}]', 9, 1),
(302, '2026-09-04 09:17:28.363223', '12', 'Article R 413-5', 2, '[{\"changed\": {\"fields\": [\"Amende\"]}}]', 9, 1),
(303, '2026-09-04 09:18:07.620954', '14', 'Article R 413-7', 2, '[{\"changed\": {\"fields\": [\"Amende\"]}}]', 9, 1),
(304, '2026-09-08 08:12:29.141799', '27', 'Ambdoul oirthi Anrifou', 2, '[{\"changed\": {\"fields\": [\"Telephone\"]}}]', 11, 1),
(305, '2026-09-10 08:39:02.370125', '32', 'Thème 32 – Les ensembles de véhicules de la catégorie B réglementation, signalisation, comportement)', 2, '[{\"changed\": {\"fields\": [\"Title\"]}}]', 8, 1),
(306, '2026-09-10 08:39:26.620464', '32', 'Thème 32 – Les ensembles de véhicules de la catégorie B réglementation, signalisation, comportement', 2, '[{\"changed\": {\"fields\": [\"Title\"]}}]', 8, 1);

-- --------------------------------------------------------

--
-- Structure de la table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(14, 'account', 'user'),
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'contenttypes', 'contenttype'),
(18, 'eleves', 'competence'),
(11, 'eleves', 'eleve'),
(21, 'eleves', 'objectif'),
(12, 'eleves', 'progression'),
(19, 'eleves', 'progressionobjectif'),
(20, 'eleves', 'souscompetence'),
(13, 'mindmap', 'mindmap'),
(5, 'sessions', 'session'),
(6, 'themes', 'categorie'),
(22, 'themes', 'chapitre'),
(10, 'themes', 'contentblock'),
(24, 'themes', 'livre'),
(9, 'themes', 'reglementation'),
(7, 'themes', 'sanction'),
(8, 'themes', 'theme'),
(23, 'themes', 'titre'),
(17, 'trame_pedagogique', 'competence'),
(16, 'trame_pedagogique', 'objectif'),
(15, 'trame_pedagogique', 'souscompetence');

-- --------------------------------------------------------

--
-- Structure de la table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-01-12 14:36:37.320563'),
(2, 'contenttypes', '0002_remove_content_type_name', '2026-01-12 14:36:38.387448'),
(3, 'auth', '0001_initial', '2026-01-12 14:36:41.271488'),
(4, 'auth', '0002_alter_permission_name_max_length', '2026-01-12 14:36:41.973870'),
(5, 'auth', '0003_alter_user_email_max_length', '2026-01-12 14:36:42.022101'),
(6, 'auth', '0004_alter_user_username_opts', '2026-01-12 14:36:42.084864'),
(7, 'auth', '0005_alter_user_last_login_null', '2026-01-12 14:36:42.165414'),
(8, 'auth', '0006_require_contenttypes_0002', '2026-01-12 14:36:42.205110'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2026-01-12 14:36:42.272393'),
(10, 'auth', '0008_alter_user_username_max_length', '2026-01-12 14:36:42.330320'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2026-01-12 14:36:42.367373'),
(12, 'auth', '0010_alter_group_name_max_length', '2026-01-12 14:36:42.468535'),
(13, 'auth', '0011_update_proxy_permissions', '2026-01-12 14:36:42.519603'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2026-01-12 14:36:42.570299'),
(15, 'account', '0001_initial', '2026-01-12 14:36:46.646320'),
(16, 'account', '0002_alter_user_role', '2026-01-12 14:36:46.694373'),
(17, 'admin', '0001_initial', '2026-01-12 14:36:48.103423'),
(18, 'admin', '0002_logentry_remove_auto_add', '2026-01-12 14:36:48.146165'),
(19, 'admin', '0003_logentry_add_action_flag_choices', '2026-01-12 14:36:48.185029'),
(20, 'eleves', '0001_initial', '2026-01-12 14:36:49.315885'),
(21, 'mindmap', '0001_initial', '2026-01-12 14:36:49.575878'),
(22, 'sessions', '0001_initial', '2026-01-12 14:36:50.014621'),
(23, 'themes', '0001_initial', '2026-01-12 14:36:58.773616'),
(24, 'trame_pedagogique', '0001_initial', '2026-02-02 11:00:54.867265'),
(25, 'eleves', '0002_competence_objectif_progressionobjectif_and_more', '2026-02-09 13:28:13.178470'),
(26, 'eleves', '0003_alter_progressionobjectif_objectif_and_more', '2026-02-09 14:49:29.263209'),
(27, 'themes', '0002_livre_chapitre_reglementation_chapitre_titre', '2026-03-30 13:05:35.133522'),
(28, 'themes', '0003_alter_chapitre_unique_together_chapitre_titre_parent_and_more', '2026-03-30 14:15:57.691240');

-- --------------------------------------------------------

--
-- Structure de la table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('0rebkyipys3pglvhchifq7szusmchhvp', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1wKXpE:81Syt4k2XsWhy1fiwIcNjMTMzp1KT-sZn5yQB7Ro0nA', '2026-05-20 08:41:48.878821'),
('5519qcgum5dw919q31ad2mb9yc1eebmi', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1wypKB:rtgW19mnOML57kBAAIX9B2dF22fo7flFPnD8AH5AfCI', '2026-09-08 11:28:15.844578'),
('5jimcbdhmv3rfx4vsvxyeycwt4gmy9j4', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1xVnZA:dTC23DfK6KsrZXXUYXajzPQQBm0lsfEK0_L-ykO4hwo', '2026-12-08 10:16:00.119882'),
('8i4a95qvooip0gzeo4f0h825xhnxvtes', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1vfbCa:cTYIzgUKlEsc_2NFVRuFseVlwpeSTLh0Pprr5Bv1sc8', '2026-01-27 10:00:40.655535'),
('9dtmj84gl9ke1zhc4cf55snpl7mgrw8h', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1wI40j:d7knu5zTS2G1owmQLVVVs6LUVxbr3NEwPdwQAMD3PsQ', '2026-05-13 12:27:25.519276'),
('bnozslhi1r03cggu6dl0d50vdv7h9mfy', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1w78e0:3dJ3ZEKYOzxsvalw0J-7O9WxcKLxRCZyAlXzCOKCf8c', '2026-04-13 09:10:48.923204'),
('eoj7y5rw4670ea638cjkusygjd518p2n', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1wmmyD:ie7DocC9XWAHyqhBxU7He0nayA_8ljerj3mLJKudTI4', '2026-08-06 06:31:49.040298'),
('jozsyvvtr5subftc41g1wnrwpm09ddw0', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1wUfCH:M61oTWHYGBJRXk78pVYJoZ6EoEO_2vQ5ThLvRbMGb2E', '2026-06-17 06:35:25.848574'),
('jtnsf4jcfanwn9ajgo2l9l9dunalzm98', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1xGX8k:Fe6IuPJyjaGuKXU0EMAreZs0T0EWPDdo161jRYgDHhs', '2026-10-27 07:41:38.673826'),
('kus7uxvsutumknl1c5b0hn1gsxdsss8u', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1wbzbn:e5WQBLWcI5hrzOgKugMks30AHz8vQ93Ssfjx2dgR_Qk', '2026-07-07 11:48:03.653537'),
('lm0wv81k9d4nu8bff0wllvdooegrcd33', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1x9NS4:mq4OuG_favXTwdhlSFf4TCY1hdvC9v8z3-if9ziiOqo', '2026-10-07 13:56:00.699217'),
('mwg4yq4lw6z5u0rsb61pb7wvfl50hy49', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1wUfCH:M61oTWHYGBJRXk78pVYJoZ6EoEO_2vQ5ThLvRbMGb2E', '2026-06-17 06:35:25.760230'),
('nrvigalslnk8r1t971hgv3cdj0jb8iuy', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1wUfCH:M61oTWHYGBJRXk78pVYJoZ6EoEO_2vQ5ThLvRbMGb2E', '2026-06-17 06:35:25.785814'),
('onuh0bpxabuahm5nl1thmdg9d9nsauur', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1vkiSH:9EKXXCUU_V3lZW40WMm6yRe355rA8hXbADCD-yF_NRo', '2026-02-10 12:46:01.797628'),
('sndkiylnpygcnjzfmgbf0j1erkw4jvr1', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1wUfCM:VQd9wcfZpuHifTRUhhDdgzH6mT3m2Jmp3qU06AAS8R0', '2026-06-17 06:35:30.255153'),
('v3pklaklekct3hx1sv4iwkbzbgfipemb', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1x4HzD:86nyBIlaqcGYGzjSATFzwl3vgcbkfvqENMjunxmVzOs', '2026-09-23 13:05:11.865890'),
('wenmu1lehywe0ty9gfumdb5btc49fvn2', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1wbzbn:e5WQBLWcI5hrzOgKugMks30AHz8vQ93Ssfjx2dgR_Qk', '2026-07-07 11:48:03.711518'),
('yaoc21c1b6pglzmau29k1ds55tjwp0qt', '.eJxVjEEOwiAQRe_C2hAs7TDj0n3PQIYBpGpoUtqV8e7apAvd_vfefynP21r81tLip6gu6qxOv1tgeaS6g3jnepu1zHVdpqB3RR-06XGO6Xk93L-Dwq18a4s9ZHIkgSMxRxkym2zADMJGUKgXC4SddWgIGNk5BALobMpCktX7A-9MN_k:1vvUNO:6YE2mKPdwPq61QIXeHM7j75kSIJxSAS_sCzAUHssfrQ', '2026-03-12 05:57:30.595901');

-- --------------------------------------------------------

--
-- Structure de la table `eleves_competence`
--

CREATE TABLE `eleves_competence` (
  `id` bigint NOT NULL,
  `nom` varchar(255) NOT NULL,
  `statut` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `eleves_eleve`
--

CREATE TABLE `eleves_eleve` (
  `id` bigint NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `date_naissance` date DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `date_inscription` date NOT NULL,
  `neph` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `eleves_eleve`
--

INSERT INTO `eleves_eleve` (`id`, `prenom`, `nom`, `date_naissance`, `email`, `telephone`, `date_inscription`, `neph`) VALUES
(18, 'Adil', 'Boinali', '2008-05-23', NULL, NULL, '2026-06-09', '240712200319'),
(19, 'Lauriane', 'Boinali', '2009-07-28', NULL, NULL, '2026-06-09', '240712200328'),
(20, 'Noé', 'Mouysset', NULL, NULL, NULL, '2026-06-09', '240712200229'),
(21, 'Nina', 'Mouysset', NULL, NULL, NULL, '2026-06-09', '250312200148'),
(22, 'Steward', 'Penon', NULL, NULL, NULL, '2026-06-23', NULL),
(23, 'Lomane', 'Milleret', '2006-09-07', NULL, '06 15 18 97 02', '2026-06-26', NULL),
(24, 'Lamyat', 'Bacart', NULL, NULL, NULL, '2026-07-23', NULL),
(25, 'Siti', 'Haidar', NULL, NULL, '0749571236', '2026-07-24', NULL),
(26, 'Amina', 'Saïd', NULL, NULL, '07 84 88 71 04', '2026-08-31', NULL),
(27, 'Ambdoul oirthi', 'Anrifou', '2002-06-22', NULL, '0611013223', '2026-09-08', NULL),
(28, 'Charlotte', 'Laval', NULL, NULL, NULL, '2026-09-16', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `eleves_objectif`
--

CREATE TABLE `eleves_objectif` (
  `id` bigint NOT NULL,
  `nom` varchar(255) NOT NULL,
  `statut` varchar(20) NOT NULL,
  `sous_competence_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `eleves_progression`
--

CREATE TABLE `eleves_progression` (
  `id` bigint NOT NULL,
  `date_cours` date NOT NULL,
  `heure_cours` time(6) DEFAULT NULL,
  `commentaire` longtext NOT NULL,
  `valide` tinyint(1) NOT NULL,
  `eleve_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `eleves_progression`
--

INSERT INTO `eleves_progression` (`id`, `date_cours`, `heure_cours`, `commentaire`, `valide`, `eleve_id`) VALUES
(55, '2026-06-23', '13:45:00.000000', '<p>Verif ext&eacute;rieures et int&eacute;rieures . Vu les &eacute;l&eacute;ments sous le capot.</p>\r\n\r\n<p>Vu installation au poste de conduite + exercice sur cette installation : A &eacute;valuer a la PL</p>', 0, 22),
(56, '2026-06-23', '15:05:00.000000', '<p>Vu tenir,tourner le volant et maintenir la trajectoire(en cours),reste a travailler le positionnement des mains sur le volant selon steward..</p>', 0, 22),
(57, '2026-06-26', '09:11:00.000000', '<p>savoir faire les verification ecterieur et sous le capot et connaitre les commande int&eacute;rieur du v&eacute;hicule</p>\r\n\r\n<p>a renforcer, a travailler</p>', 0, 23),
(58, '2026-06-26', '10:35:00.000000', '<p>Savoir s&#39;installer au posete de conduite et en sortir&nbsp; et aprendre a tenir le volant&nbsp;</p>\r\n\r\n<p>S&#39;installe au pose c&#39;est a revoir&nbsp;</p>\r\n\r\n<p>Le volant justes th&eacute;orique et a border&nbsp;</p>\r\n\r\n<p>&nbsp;</p>', 0, 23),
(59, '2026-06-26', '13:22:00.000000', '<p>savoir tourner le volant et positionner tes mains dessus</p>\r\n\r\n<p>bonne comprehension de la position des mains</p>\r\n\r\n<p>quelques ecarts de trajectoire en ligne droite, continuer a travailler les trajectoires en virages pour pas se retrouver a contre sens.</p>\r\n\r\n<p>ne pas fixer quand on a peur, mais globalement bon placement du regard</p>', 0, 23),
(60, '2026-06-26', '16:00:00.000000', '<p>Savoir ma&icirc;triser le volant&nbsp; en ligne droite et en corne l&eacute;g&egrave;re&nbsp;</p>\r\n\r\n<p>Attention a ne pas &ecirc;tre brusque&nbsp;</p>\r\n\r\n<p>Vu sens aprofondissement le glisser de volant &agrave; revoir&nbsp;</p>', 1, 23),
(61, '2026-07-01', '09:05:00.000000', '<p>continuer le travail du volant , des progres visible a travailler ainsi que position sur la chausse</p>', 0, 22),
(62, '2026-07-01', '10:52:00.000000', '<p>Bonne tenue du volant bon comportement sur la trajectoire comp&eacute;tences&nbsp; c2c acquises&nbsp;</p>\r\n\r\n<p>&nbsp;</p>', 0, 22),
(63, '2026-07-01', '13:15:00.000000', '<p>Nous avons travailler le d&eacute;marre. S&#39;arr&ecirc;te , revoir au niveau du point de patinage au d&eacute;marrage du v&eacute;hicule, revoir au niveau de l&#39;arr&ecirc;t du v&eacute;hicule manque un peu de souplesse sur le freinages.</p>\r\n\r\n<p>&nbsp;</p>', 0, 22),
(64, '2026-07-01', '15:05:00.000000', '<p>Nous avons retravailller la marche avant et l&#39;arret en premi&egrave;res , plus le dosage de l&#39;accelerateur a l&#39;hurlante&nbsp; et du frein.</p>\r\n\r\n<p>Steward, a bien g&eacute;r&eacute; sur la seconde partie , mais manque d&#39;assurance sur l&#39;estimation de la distance.</p>', 0, 22),
(65, '2026-07-02', '09:00:00.000000', '<p>Plus d&#39;&agrave;-coup</p>\r\n\r\n<p>Revoir point de pivot. Renforcer regard</p>\r\n\r\n<p>Point de travail: Apprendre &agrave; diriger la voiture en courbe</p>', 0, 23),
(66, '2026-07-02', '10:30:00.000000', '<p>Trajectoir ligne droite ok</p>\r\n\r\n<p>vu: - trajectoire en virage</p>\r\n\r\n<p>&nbsp; &nbsp; &nbsp; - trajectoire en tournant serr&eacute;s avec chevauchement</p>\r\n\r\n<p>PL: Poursuivre et retravailler la visialisation de la trajcetoire. Rep&eacute;rer l&#39;endroit o&ugrave; je veux emmener ma voiture</p>', 0, 23),
(67, '2026-07-02', '13:50:00.000000', '<p>Vue le regard travail plus pr&egrave;s et loin les distances&nbsp;</p>\r\n\r\n<p>Le placement des main sur le volant a revoire&nbsp;</p>\r\n\r\n<p>&nbsp;</p>', 1, 23),
(68, '2026-07-03', '15:13:00.000000', '<p>Travailler regard et trajectoire suite aux virages.Reste a travailler le regard et la r&eacute;cup&eacute;ration du cote droit de la chaussee.</p>', 0, 23),
(69, '2026-07-23', '09:58:00.000000', '<p>Connaitre les verification ext&eacute;rieur</p>\r\n\r\n<p>connaitre les commandes int&eacute;rieur</p>\r\n\r\n<p>savoir s&#39;installer au poste de conduire</p>\r\n\r\n<p>savoir tenir et tourner le volant</p>\r\n\r\n<p>pr&eacute;conisation: renforcer le volant et poursuivre les comp&eacute;tences</p>', 0, 24),
(70, '2026-07-23', '11:00:00.000000', '<p>Revu positionnement poste de conduite&nbsp;</p>\r\n\r\n<p>Travail tenue du volant ligne droite et courbes</p>\r\n\r\n<p>A perfectionner les trajectoires en courbes et virages</p>\r\n\r\n<p>En ligne droite bien</p>\r\n\r\n<p>Attention en sortie de virages&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>', 0, 24),
(71, '2026-07-23', '13:30:00.000000', '<p>Vue le volant&nbsp; route plignotant&nbsp; a retravailler&nbsp;</p>\r\n\r\n<p>Vue demarage s&#39;arr&ecirc;te&nbsp; point de patinage a retravailler&nbsp;</p>\r\n\r\n<p>&nbsp;</p>', 0, 24),
(72, '2026-07-23', '15:08:00.000000', '<p>Evaluer le freinage de pressision&nbsp;</p>\r\n\r\n<p>Explication th&eacute;orique sur la boite de vitesse sur comment les passe mais pas a quel moment approfondir la dessu&nbsp;</p>\r\n\r\n<p>&nbsp;</p>', 0, 24),
(73, '2026-07-24', '08:56:00.000000', '<p>travailler la manipulation du volant la tra et la passage des vitesses</p>', 0, 25),
(74, '2026-07-24', '10:30:00.000000', '<p>Explication de la chaine cinematique</p>\r\n\r\n<p>W demarrages arrets : Mieux , a poursuivre&nbsp;</p>', 0, 25),
(75, '2026-07-24', '13:15:00.000000', '<p>on a travailler dosage acceleration et passage de vitesse,</p>\r\n\r\n<p>a continuer dosage acceleration, et voir dosage freinage..</p>', 0, 25),
(76, '2026-07-24', '15:07:00.000000', '<p>Nous avons vue la tenu du volant et travailler la trajectoires et vue le contr&ocirc;le des retros.</p>', 0, 25),
(77, '2026-07-29', '08:35:00.000000', '<p>vue dosage d&eacute;marrage/Arret avec allure,semble acquis et abordage du passage de vitesse de la premiere &agrave; la seconde.</p>', 0, 24),
(78, '2026-07-30', '09:55:00.000000', '<p>On a retravaille les freinages afin de corriger la roue libre&nbsp;</p>\r\n\r\n<p>Vu explication des diff&eacute;rents types de freinage&nbsp;</p>\r\n\r\n<p>Travaill&eacute; le freinage degressif&nbsp;</p>\r\n\r\n<p>PL : Poursuivre dosage du frein et autres types de freinage&nbsp;</p>', 0, 24),
(79, '2026-07-30', '11:34:00.000000', '<p>On a revu le freinage et on a refait d&eacute;marage a plat pour ameliorer.</p>\r\n\r\n<p>Freinage de pr&eacute;cision a evaluer.</p>\r\n\r\n<p>&nbsp;</p>', 0, 24),
(80, '2026-07-30', '15:35:00.000000', '<p>J&#39;ai travaille l&#39;avancer avec Lamya et le passage des&nbsp; 2 PRIMIERE VITESSES(1er et 2 eme)</p>', 0, 24),
(81, '2026-07-30', '15:35:00.000000', '<p>J&#39;ai travaille l&#39;avancer avec Lamya et le passage des&nbsp; 2 PRIMIERE VITESSES(1er et 2 eme)</p>', 0, 24),
(82, '2026-08-31', '08:40:00.000000', '<p>INSTALLATION faite</p>\r\n\r\n<p>REGLAGE DES RETRO fait&nbsp;</p>\r\n\r\n<p>COMMANDES DU TABLEAU DE BORD</p>\r\n\r\n<p>VERif complete installation et commande&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>', 0, 26),
(83, '2026-08-31', '09:56:00.000000', '<p>vu : tenue du volant en ligne droite</p>\r\n\r\n<p>les 3 types de virages (courbe, virage, tournant)</p>\r\n\r\n<p>travaill&eacute; les virages et le chevauchement, en lien avec le regard (exercice pour apprendre &agrave; positionner son regard) sur la piste</p>\r\n\r\n<p>slaloms entre cones</p>\r\n\r\n<p>PL : poursuite de la manipulation du volant sur piste + &eacute;ventuellement circu</p>', 0, 26),
(84, '2026-08-31', '12:15:00.000000', '<p>bien progresser sur lechquvochement reste aprofondire&nbsp;</p>\r\n\r\n<p>EVITER LA ROUTE!!</p>\r\n\r\n<p>TRAVAILER LES TRAGECTOIRE</p>', 0, 26),
(85, '2026-08-31', '15:20:00.000000', '<p>Vue d&eacute;marrage l&#39;ar&ecirc;te sur plat vue clignotant&nbsp;</p>', 0, 23),
(86, '2026-09-08', '09:15:00.000000', '<p>on a revu demarrer et sarreter;&nbsp;</p>\r\n\r\n<p>passage de vitesse premiere et seconde et sarreter;&nbsp;</p>', 0, 27),
(87, '2026-09-08', '10:40:00.000000', '<p>Travail 1 2 3</p>\r\n\r\n<p>Travail 1 a&nbsp; 5</p>\r\n\r\n<p>Retrogradage</p>', 0, 27),
(88, '2026-09-15', '13:20:00.000000', '<p>Vue passager de vitesses 12345 54321&nbsp;</p>\r\n\r\n<p>Vue angle de mort a revoir&nbsp;</p>\r\n\r\n<p>&nbsp;</p>', 0, 27),
(89, '2026-09-15', '10:38:00.000000', '<p>Doit travaille le demarage arr&ecirc;t et attention aux courbes virages et volant</p>', 0, 23),
(90, '2026-09-15', '14:14:00.000000', '<p>D&eacute;but difficile dififficulte</p>\r\n\r\n<p>Arr&ecirc;t a vitesse lente jusqu a 20km h</p>\r\n\r\n<p>Renforcer deta</p>\r\n\r\n<p>Ection du pont de partinage&nbsp;</p>', 0, 23),
(91, '2026-09-15', '14:14:00.000000', '<p>D&eacute;but difficile dififficulte</p>\r\n\r\n<p>Arr&ecirc;t a vitesse lente jusqu a 20km h</p>\r\n\r\n<p>Renforcer deta</p>\r\n\r\n<p>Ection du pont de partinage&nbsp;</p>', 0, 23),
(92, '2026-09-15', '15:12:00.000000', '<p>Arr&ecirc;t de pr&eacute;cision commencer&nbsp;</p>\r\n\r\n<p>Et am&eacute;liorer et continuer</p>\r\n\r\n<p>&nbsp;</p>', 0, 23),
(93, '2026-09-16', '08:52:00.000000', '<p>Revue le giratoire (contr&ocirc;le )</p>\r\n\r\n<p>Aprofondire sur la detec de priorit&eacute;s&nbsp;</p>', 0, 28),
(94, '2026-09-16', '13:23:00.000000', '<p>A bien le cr&eacute;neau apprrondir sur les detection des priote a droite</p>', 0, 28),
(95, '2026-09-15', '15:13:00.000000', '<p>Giratoire petit roue sinueuse rengement batailles arri&egrave;re droite&nbsp;</p>\r\n\r\n<p>Les contr&ocirc;les priorit&eacute; droit&nbsp;&nbsp;</p>', 0, 28),
(96, '2026-09-18', '13:31:00.000000', '<p>Vu passage vitesse de un 1/2</p>\r\n\r\n<p>A retravailler</p>\r\n\r\n<p>&nbsp;</p>', 0, 22),
(97, '2026-09-11', '15:19:00.000000', '<p>Travaille 12345 54321 a revoir&nbsp;</p>\r\n\r\n<p>Voir les clignotant&nbsp;</p>', 0, 22),
(98, '2026-09-11', '15:19:00.000000', '<p>Travaille 12345 54321 a revoir&nbsp;</p>\r\n\r\n<p>Voir les clignotant&nbsp;</p>', 0, 22),
(99, '2026-09-23', '08:57:00.000000', '<p>Travaill&eacute; aujourd&#39;hui les contr&ocirc;les : notamment giratoires et TG TD en agglo</p>\r\n\r\n<p>Mieux a la fin a la le&ccedil;on mais il reste a am&eacute;liorer l&#39;organisation en lien avec le CIPAD</p>\r\n\r\n<p>A voir aussi le glisser de premi&egrave;re&nbsp;</p>', 0, 28),
(100, '2026-09-23', '15:00:00.000000', '<p>On a revu les priorit&eacute;s a droite aux intersection.&nbsp;</p>\r\n\r\n<p>Et revu reconna&icirc;tre une intersection.</p>', 0, 28),
(101, '2026-10-06', '08:55:00.000000', '<p>PASSAGE DE RAPORT A L&#39;OREIL A APROFONDIR ATT AU VITESSE&nbsp;</p>\r\n\r\n<p>J&#39;AI PRIS MOI LA GESTION DES CLIGNO</p>', 0, 22),
(102, '2026-10-07', '10:29:00.000000', '<p>ON A RETRAVAILLE PASSAGE DES VITESSES DE 1 a 5 EN AGGLO ET PUIS UN PETIT PEU HORS AGGLO</p>\r\n\r\n<p>PLUS DE FLUIDUTE? , UN PEU D HESITATION AUX ABORD DES GIRATOIRES&nbsp;</p>\r\n\r\n<p>A CONSOLIDER POUR PLUS D AUTONOMIE</p>', 0, 22),
(103, '2026-10-06', '13:35:00.000000', '<p>ON A RETRAVAILLER LE RETROGRADAGE.&nbsp;</p>\r\n\r\n<p>CONTINUER POUR AMELIORER.</p>', 0, 22);

-- --------------------------------------------------------

--
-- Structure de la table `eleves_progressionobjectif`
--

CREATE TABLE `eleves_progressionobjectif` (
  `id` bigint NOT NULL,
  `statut` varchar(20) NOT NULL,
  `date` date NOT NULL,
  `eleve_id` bigint NOT NULL,
  `objectif_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `eleves_progressionobjectif`
--

INSERT INTO `eleves_progressionobjectif` (`id`, `statut`, `date`, `eleve_id`, `objectif_id`) VALUES
(2342, 'pas_aborde', '2026-06-09', 18, 1),
(2343, 'pas_aborde', '2026-06-09', 18, 2),
(2344, 'pas_aborde', '2026-06-09', 18, 3),
(2345, 'pas_aborde', '2026-06-09', 18, 4),
(2346, 'pas_aborde', '2026-06-09', 18, 5),
(2347, 'pas_aborde', '2026-06-09', 18, 6),
(2348, 'pas_aborde', '2026-06-09', 18, 7),
(2349, 'pas_aborde', '2026-06-09', 18, 8),
(2350, 'pas_aborde', '2026-06-09', 18, 9),
(2351, 'pas_aborde', '2026-06-09', 18, 10),
(2352, 'pas_aborde', '2026-06-09', 18, 11),
(2353, 'pas_aborde', '2026-06-09', 18, 12),
(2354, 'pas_aborde', '2026-06-09', 18, 13),
(2355, 'pas_aborde', '2026-06-09', 18, 14),
(2356, 'pas_aborde', '2026-06-09', 18, 15),
(2357, 'pas_aborde', '2026-06-09', 18, 16),
(2358, 'pas_aborde', '2026-06-09', 18, 17),
(2359, 'pas_aborde', '2026-06-09', 18, 18),
(2360, 'pas_aborde', '2026-06-09', 18, 19),
(2361, 'pas_aborde', '2026-06-09', 18, 20),
(2362, 'pas_aborde', '2026-06-09', 18, 21),
(2363, 'pas_aborde', '2026-06-09', 18, 22),
(2364, 'pas_aborde', '2026-06-09', 18, 23),
(2365, 'pas_aborde', '2026-06-09', 18, 24),
(2366, 'pas_aborde', '2026-06-09', 18, 25),
(2367, 'pas_aborde', '2026-06-09', 18, 26),
(2368, 'pas_aborde', '2026-06-09', 18, 27),
(2369, 'pas_aborde', '2026-06-09', 18, 28),
(2370, 'pas_aborde', '2026-06-09', 18, 29),
(2371, 'pas_aborde', '2026-06-09', 18, 30),
(2372, 'pas_aborde', '2026-06-09', 18, 31),
(2373, 'pas_aborde', '2026-06-09', 18, 32),
(2374, 'pas_aborde', '2026-06-09', 18, 33),
(2375, 'pas_aborde', '2026-06-09', 18, 34),
(2376, 'pas_aborde', '2026-06-09', 18, 35),
(2377, 'pas_aborde', '2026-06-09', 18, 36),
(2378, 'pas_aborde', '2026-06-09', 18, 37),
(2379, 'pas_aborde', '2026-06-09', 18, 38),
(2380, 'pas_aborde', '2026-06-09', 18, 39),
(2381, 'pas_aborde', '2026-06-09', 18, 40),
(2382, 'pas_aborde', '2026-06-09', 18, 41),
(2383, 'pas_aborde', '2026-06-09', 18, 42),
(2384, 'pas_aborde', '2026-06-09', 18, 43),
(2385, 'pas_aborde', '2026-06-09', 18, 44),
(2386, 'pas_aborde', '2026-06-09', 18, 45),
(2387, 'pas_aborde', '2026-06-09', 18, 46),
(2388, 'pas_aborde', '2026-06-09', 18, 47),
(2389, 'pas_aborde', '2026-06-09', 18, 48),
(2390, 'pas_aborde', '2026-06-09', 18, 49),
(2391, 'pas_aborde', '2026-06-09', 18, 50),
(2392, 'pas_aborde', '2026-06-09', 18, 51),
(2393, 'pas_aborde', '2026-06-09', 18, 52),
(2394, 'pas_aborde', '2026-06-09', 18, 53),
(2395, 'pas_aborde', '2026-06-09', 18, 54),
(2396, 'pas_aborde', '2026-06-09', 18, 55),
(2397, 'pas_aborde', '2026-06-09', 18, 56),
(2398, 'pas_aborde', '2026-06-09', 18, 57),
(2399, 'pas_aborde', '2026-06-09', 18, 58),
(2400, 'pas_aborde', '2026-06-09', 18, 59),
(2401, 'pas_aborde', '2026-06-09', 18, 60),
(2402, 'pas_aborde', '2026-06-09', 18, 61),
(2403, 'pas_aborde', '2026-06-09', 18, 62),
(2404, 'pas_aborde', '2026-06-09', 18, 63),
(2405, 'pas_aborde', '2026-06-09', 18, 64),
(2406, 'pas_aborde', '2026-06-09', 18, 65),
(2407, 'pas_aborde', '2026-06-09', 18, 66),
(2408, 'pas_aborde', '2026-06-09', 18, 67),
(2409, 'pas_aborde', '2026-06-09', 18, 68),
(2410, 'pas_aborde', '2026-06-09', 18, 69),
(2411, 'pas_aborde', '2026-06-09', 18, 70),
(2412, 'pas_aborde', '2026-06-09', 18, 71),
(2413, 'pas_aborde', '2026-06-09', 18, 72),
(2414, 'pas_aborde', '2026-06-09', 18, 73),
(2415, 'pas_aborde', '2026-06-09', 18, 74),
(2416, 'pas_aborde', '2026-06-09', 18, 75),
(2417, 'pas_aborde', '2026-06-09', 18, 76),
(2418, 'pas_aborde', '2026-06-09', 18, 77),
(2419, 'pas_aborde', '2026-06-09', 18, 78),
(2420, 'pas_aborde', '2026-06-09', 18, 79),
(2421, 'pas_aborde', '2026-06-09', 18, 80),
(2422, 'pas_aborde', '2026-06-09', 18, 81),
(2423, 'pas_aborde', '2026-06-09', 18, 82),
(2424, 'pas_aborde', '2026-06-09', 18, 83),
(2425, 'pas_aborde', '2026-06-09', 18, 84),
(2426, 'pas_aborde', '2026-06-09', 18, 85),
(2427, 'pas_aborde', '2026-06-09', 18, 86),
(2428, 'pas_aborde', '2026-06-09', 18, 87),
(2429, 'pas_aborde', '2026-06-09', 18, 88),
(2430, 'pas_aborde', '2026-06-09', 18, 89),
(2431, 'pas_aborde', '2026-06-09', 18, 90),
(2432, 'pas_aborde', '2026-06-09', 18, 91),
(2433, 'pas_aborde', '2026-06-09', 18, 92),
(2434, 'pas_aborde', '2026-06-09', 18, 93),
(2435, 'pas_aborde', '2026-06-09', 18, 94),
(2436, 'pas_aborde', '2026-06-09', 18, 95),
(2437, 'pas_aborde', '2026-06-09', 18, 96),
(2438, 'pas_aborde', '2026-06-09', 18, 97),
(2439, 'pas_aborde', '2026-06-09', 18, 98),
(2440, 'pas_aborde', '2026-06-09', 18, 99),
(2441, 'pas_aborde', '2026-06-09', 18, 100),
(2442, 'pas_aborde', '2026-06-09', 18, 101),
(2443, 'pas_aborde', '2026-06-09', 18, 102),
(2444, 'pas_aborde', '2026-06-09', 18, 103),
(2445, 'pas_aborde', '2026-06-09', 18, 104),
(2446, 'pas_aborde', '2026-06-09', 18, 105),
(2447, 'pas_aborde', '2026-06-09', 18, 106),
(2448, 'pas_aborde', '2026-06-09', 18, 107),
(2449, 'pas_aborde', '2026-06-09', 18, 108),
(2450, 'pas_aborde', '2026-06-09', 18, 109),
(2451, 'pas_aborde', '2026-06-09', 18, 110),
(2452, 'pas_aborde', '2026-06-09', 18, 111),
(2453, 'pas_aborde', '2026-06-09', 18, 112),
(2454, 'pas_aborde', '2026-06-09', 18, 113),
(2455, 'pas_aborde', '2026-06-09', 18, 114),
(2456, 'pas_aborde', '2026-06-09', 18, 115),
(2457, 'pas_aborde', '2026-06-09', 18, 116),
(2458, 'pas_aborde', '2026-06-09', 18, 117),
(2459, 'pas_aborde', '2026-06-09', 18, 118),
(2460, 'pas_aborde', '2026-06-09', 18, 119),
(2461, 'pas_aborde', '2026-06-09', 18, 120),
(2462, 'pas_aborde', '2026-06-09', 18, 121),
(2463, 'pas_aborde', '2026-06-09', 18, 122),
(2464, 'pas_aborde', '2026-06-09', 18, 123),
(2465, 'pas_aborde', '2026-06-09', 18, 124),
(2466, 'pas_aborde', '2026-06-09', 18, 125),
(2467, 'pas_aborde', '2026-06-09', 18, 126),
(2468, 'pas_aborde', '2026-06-09', 18, 127),
(2469, 'pas_aborde', '2026-06-09', 18, 128),
(2470, 'pas_aborde', '2026-06-09', 18, 129),
(2471, 'pas_aborde', '2026-06-09', 18, 130),
(2472, 'pas_aborde', '2026-06-09', 18, 131),
(2473, 'pas_aborde', '2026-06-09', 18, 132),
(2474, 'pas_aborde', '2026-06-09', 18, 133),
(2475, 'pas_aborde', '2026-06-09', 18, 134),
(2476, 'pas_aborde', '2026-06-09', 18, 135),
(2477, 'pas_aborde', '2026-06-09', 18, 136),
(2478, 'pas_aborde', '2026-06-09', 18, 137),
(2479, 'pas_aborde', '2026-06-09', 18, 138),
(2480, 'pas_aborde', '2026-06-09', 18, 139),
(2481, 'pas_aborde', '2026-06-09', 18, 140),
(2482, 'pas_aborde', '2026-06-09', 18, 141),
(2483, 'pas_aborde', '2026-06-09', 18, 142),
(2484, 'pas_aborde', '2026-06-09', 18, 143),
(2485, 'pas_aborde', '2026-06-09', 18, 144),
(2486, 'pas_aborde', '2026-06-09', 18, 145),
(2487, 'pas_aborde', '2026-06-09', 18, 146),
(2488, 'pas_aborde', '2026-06-09', 18, 147),
(2489, 'pas_aborde', '2026-06-09', 18, 148),
(2490, 'pas_aborde', '2026-06-09', 18, 149),
(2491, 'pas_aborde', '2026-06-09', 18, 150),
(2492, 'pas_aborde', '2026-06-09', 18, 151),
(2493, 'pas_aborde', '2026-06-09', 18, 152),
(2494, 'pas_aborde', '2026-06-09', 18, 153),
(2495, 'pas_aborde', '2026-06-09', 18, 154),
(2496, 'pas_aborde', '2026-06-09', 18, 155),
(2497, 'pas_aborde', '2026-06-09', 18, 156),
(2498, 'pas_aborde', '2026-06-09', 18, 157),
(2499, 'pas_aborde', '2026-06-09', 18, 158),
(2500, 'pas_aborde', '2026-06-09', 18, 159),
(2501, 'pas_aborde', '2026-06-09', 18, 160),
(2502, 'pas_aborde', '2026-06-09', 18, 161),
(2503, 'pas_aborde', '2026-06-09', 18, 162),
(2504, 'pas_aborde', '2026-06-09', 18, 163),
(2505, 'pas_aborde', '2026-06-09', 18, 164),
(2506, 'pas_aborde', '2026-06-09', 18, 165),
(2507, 'pas_aborde', '2026-06-09', 18, 166),
(2508, 'pas_aborde', '2026-06-09', 18, 167),
(2509, 'pas_aborde', '2026-06-09', 18, 168),
(2510, 'pas_aborde', '2026-06-09', 18, 169),
(2511, 'pas_aborde', '2026-06-09', 18, 170),
(2512, 'pas_aborde', '2026-06-09', 18, 171),
(2513, 'pas_aborde', '2026-06-09', 18, 172),
(2514, 'pas_aborde', '2026-06-09', 18, 173),
(2515, 'pas_aborde', '2026-06-09', 18, 174),
(2516, 'pas_aborde', '2026-06-09', 18, 175),
(2517, 'pas_aborde', '2026-06-09', 18, 176),
(2518, 'pas_aborde', '2026-06-09', 18, 177),
(2519, 'pas_aborde', '2026-06-09', 18, 178),
(2520, 'pas_aborde', '2026-06-09', 18, 179),
(2521, 'pas_aborde', '2026-06-09', 18, 180),
(2522, 'pas_aborde', '2026-06-09', 19, 1),
(2523, 'pas_aborde', '2026-06-09', 19, 2),
(2524, 'pas_aborde', '2026-06-09', 19, 3),
(2525, 'pas_aborde', '2026-06-09', 19, 4),
(2526, 'pas_aborde', '2026-06-09', 19, 5),
(2527, 'pas_aborde', '2026-06-09', 19, 6),
(2528, 'pas_aborde', '2026-06-09', 19, 7),
(2529, 'pas_aborde', '2026-06-09', 19, 8),
(2530, 'pas_aborde', '2026-06-09', 19, 9),
(2531, 'pas_aborde', '2026-06-09', 19, 10),
(2532, 'pas_aborde', '2026-06-09', 19, 11),
(2533, 'pas_aborde', '2026-06-09', 19, 12),
(2534, 'pas_aborde', '2026-06-09', 19, 13),
(2535, 'pas_aborde', '2026-06-09', 19, 14),
(2536, 'pas_aborde', '2026-06-09', 19, 15),
(2537, 'pas_aborde', '2026-06-09', 19, 16),
(2538, 'pas_aborde', '2026-06-09', 19, 17),
(2539, 'pas_aborde', '2026-06-09', 19, 18),
(2540, 'pas_aborde', '2026-06-09', 19, 19),
(2541, 'pas_aborde', '2026-06-09', 19, 20),
(2542, 'pas_aborde', '2026-06-09', 19, 21),
(2543, 'pas_aborde', '2026-06-09', 19, 22),
(2544, 'pas_aborde', '2026-06-09', 19, 23),
(2545, 'pas_aborde', '2026-06-09', 19, 24),
(2546, 'pas_aborde', '2026-06-09', 19, 25),
(2547, 'pas_aborde', '2026-06-09', 19, 26),
(2548, 'pas_aborde', '2026-06-09', 19, 27),
(2549, 'pas_aborde', '2026-06-09', 19, 28),
(2550, 'pas_aborde', '2026-06-09', 19, 29),
(2551, 'pas_aborde', '2026-06-09', 19, 30),
(2552, 'pas_aborde', '2026-06-09', 19, 31),
(2553, 'pas_aborde', '2026-06-09', 19, 32),
(2554, 'pas_aborde', '2026-06-09', 19, 33),
(2555, 'pas_aborde', '2026-06-09', 19, 34),
(2556, 'pas_aborde', '2026-06-09', 19, 35),
(2557, 'pas_aborde', '2026-06-09', 19, 36),
(2558, 'pas_aborde', '2026-06-09', 19, 37),
(2559, 'pas_aborde', '2026-06-09', 19, 38),
(2560, 'pas_aborde', '2026-06-09', 19, 39),
(2561, 'pas_aborde', '2026-06-09', 19, 40),
(2562, 'pas_aborde', '2026-06-09', 19, 41),
(2563, 'pas_aborde', '2026-06-09', 19, 42),
(2564, 'pas_aborde', '2026-06-09', 19, 43),
(2565, 'pas_aborde', '2026-06-09', 19, 44),
(2566, 'pas_aborde', '2026-06-09', 19, 45),
(2567, 'pas_aborde', '2026-06-09', 19, 46),
(2568, 'pas_aborde', '2026-06-09', 19, 47),
(2569, 'pas_aborde', '2026-06-09', 19, 48),
(2570, 'pas_aborde', '2026-06-09', 19, 49),
(2571, 'pas_aborde', '2026-06-09', 19, 50),
(2572, 'pas_aborde', '2026-06-09', 19, 51),
(2573, 'pas_aborde', '2026-06-09', 19, 52),
(2574, 'pas_aborde', '2026-06-09', 19, 53),
(2575, 'pas_aborde', '2026-06-09', 19, 54),
(2576, 'pas_aborde', '2026-06-09', 19, 55),
(2577, 'pas_aborde', '2026-06-09', 19, 56),
(2578, 'pas_aborde', '2026-06-09', 19, 57),
(2579, 'pas_aborde', '2026-06-09', 19, 58),
(2580, 'pas_aborde', '2026-06-09', 19, 59),
(2581, 'pas_aborde', '2026-06-09', 19, 60),
(2582, 'pas_aborde', '2026-06-09', 19, 61),
(2583, 'pas_aborde', '2026-06-09', 19, 62),
(2584, 'pas_aborde', '2026-06-09', 19, 63),
(2585, 'pas_aborde', '2026-06-09', 19, 64),
(2586, 'pas_aborde', '2026-06-09', 19, 65),
(2587, 'pas_aborde', '2026-06-09', 19, 66),
(2588, 'pas_aborde', '2026-06-09', 19, 67),
(2589, 'pas_aborde', '2026-06-09', 19, 68),
(2590, 'pas_aborde', '2026-06-09', 19, 69),
(2591, 'pas_aborde', '2026-06-09', 19, 70),
(2592, 'pas_aborde', '2026-06-09', 19, 71),
(2593, 'pas_aborde', '2026-06-09', 19, 72),
(2594, 'pas_aborde', '2026-06-09', 19, 73),
(2595, 'pas_aborde', '2026-06-09', 19, 74),
(2596, 'pas_aborde', '2026-06-09', 19, 75),
(2597, 'pas_aborde', '2026-06-09', 19, 76),
(2598, 'pas_aborde', '2026-06-09', 19, 77),
(2599, 'pas_aborde', '2026-06-09', 19, 78),
(2600, 'pas_aborde', '2026-06-09', 19, 79),
(2601, 'pas_aborde', '2026-06-09', 19, 80),
(2602, 'pas_aborde', '2026-06-09', 19, 81),
(2603, 'pas_aborde', '2026-06-09', 19, 82),
(2604, 'pas_aborde', '2026-06-09', 19, 83),
(2605, 'pas_aborde', '2026-06-09', 19, 84),
(2606, 'pas_aborde', '2026-06-09', 19, 85),
(2607, 'pas_aborde', '2026-06-09', 19, 86),
(2608, 'pas_aborde', '2026-06-09', 19, 87),
(2609, 'pas_aborde', '2026-06-09', 19, 88),
(2610, 'pas_aborde', '2026-06-09', 19, 89),
(2611, 'pas_aborde', '2026-06-09', 19, 90),
(2612, 'pas_aborde', '2026-06-09', 19, 91),
(2613, 'pas_aborde', '2026-06-09', 19, 92),
(2614, 'pas_aborde', '2026-06-09', 19, 93),
(2615, 'pas_aborde', '2026-06-09', 19, 94),
(2616, 'pas_aborde', '2026-06-09', 19, 95),
(2617, 'pas_aborde', '2026-06-09', 19, 96),
(2618, 'pas_aborde', '2026-06-09', 19, 97),
(2619, 'pas_aborde', '2026-06-09', 19, 98),
(2620, 'pas_aborde', '2026-06-09', 19, 99),
(2621, 'pas_aborde', '2026-06-09', 19, 100),
(2622, 'pas_aborde', '2026-06-09', 19, 101),
(2623, 'pas_aborde', '2026-06-09', 19, 102),
(2624, 'pas_aborde', '2026-06-09', 19, 103),
(2625, 'pas_aborde', '2026-06-09', 19, 104),
(2626, 'pas_aborde', '2026-06-09', 19, 105),
(2627, 'pas_aborde', '2026-06-09', 19, 106),
(2628, 'pas_aborde', '2026-06-09', 19, 107),
(2629, 'pas_aborde', '2026-06-09', 19, 108),
(2630, 'pas_aborde', '2026-06-09', 19, 109),
(2631, 'pas_aborde', '2026-06-09', 19, 110),
(2632, 'pas_aborde', '2026-06-09', 19, 111),
(2633, 'pas_aborde', '2026-06-09', 19, 112),
(2634, 'pas_aborde', '2026-06-09', 19, 113),
(2635, 'pas_aborde', '2026-06-09', 19, 114),
(2636, 'pas_aborde', '2026-06-09', 19, 115),
(2637, 'pas_aborde', '2026-06-09', 19, 116),
(2638, 'pas_aborde', '2026-06-09', 19, 117),
(2639, 'pas_aborde', '2026-06-09', 19, 118),
(2640, 'pas_aborde', '2026-06-09', 19, 119),
(2641, 'pas_aborde', '2026-06-09', 19, 120),
(2642, 'pas_aborde', '2026-06-09', 19, 121),
(2643, 'pas_aborde', '2026-06-09', 19, 122),
(2644, 'pas_aborde', '2026-06-09', 19, 123),
(2645, 'pas_aborde', '2026-06-09', 19, 124),
(2646, 'pas_aborde', '2026-06-09', 19, 125),
(2647, 'pas_aborde', '2026-06-09', 19, 126),
(2648, 'pas_aborde', '2026-06-09', 19, 127),
(2649, 'pas_aborde', '2026-06-09', 19, 128),
(2650, 'pas_aborde', '2026-06-09', 19, 129),
(2651, 'pas_aborde', '2026-06-09', 19, 130),
(2652, 'pas_aborde', '2026-06-09', 19, 131),
(2653, 'pas_aborde', '2026-06-09', 19, 132),
(2654, 'pas_aborde', '2026-06-09', 19, 133),
(2655, 'pas_aborde', '2026-06-09', 19, 134),
(2656, 'pas_aborde', '2026-06-09', 19, 135),
(2657, 'pas_aborde', '2026-06-09', 19, 136),
(2658, 'pas_aborde', '2026-06-09', 19, 137),
(2659, 'pas_aborde', '2026-06-09', 19, 138),
(2660, 'pas_aborde', '2026-06-09', 19, 139),
(2661, 'pas_aborde', '2026-06-09', 19, 140),
(2662, 'pas_aborde', '2026-06-09', 19, 141),
(2663, 'pas_aborde', '2026-06-09', 19, 142),
(2664, 'pas_aborde', '2026-06-09', 19, 143),
(2665, 'pas_aborde', '2026-06-09', 19, 144),
(2666, 'pas_aborde', '2026-06-09', 19, 145),
(2667, 'pas_aborde', '2026-06-09', 19, 146),
(2668, 'pas_aborde', '2026-06-09', 19, 147),
(2669, 'pas_aborde', '2026-06-09', 19, 148),
(2670, 'pas_aborde', '2026-06-09', 19, 149),
(2671, 'pas_aborde', '2026-06-09', 19, 150),
(2672, 'pas_aborde', '2026-06-09', 19, 151),
(2673, 'pas_aborde', '2026-06-09', 19, 152),
(2674, 'pas_aborde', '2026-06-09', 19, 153),
(2675, 'pas_aborde', '2026-06-09', 19, 154),
(2676, 'pas_aborde', '2026-06-09', 19, 155),
(2677, 'pas_aborde', '2026-06-09', 19, 156),
(2678, 'pas_aborde', '2026-06-09', 19, 157),
(2679, 'pas_aborde', '2026-06-09', 19, 158),
(2680, 'pas_aborde', '2026-06-09', 19, 159),
(2681, 'pas_aborde', '2026-06-09', 19, 160),
(2682, 'pas_aborde', '2026-06-09', 19, 161),
(2683, 'pas_aborde', '2026-06-09', 19, 162),
(2684, 'pas_aborde', '2026-06-09', 19, 163),
(2685, 'pas_aborde', '2026-06-09', 19, 164),
(2686, 'pas_aborde', '2026-06-09', 19, 165),
(2687, 'pas_aborde', '2026-06-09', 19, 166),
(2688, 'pas_aborde', '2026-06-09', 19, 167),
(2689, 'pas_aborde', '2026-06-09', 19, 168),
(2690, 'pas_aborde', '2026-06-09', 19, 169),
(2691, 'pas_aborde', '2026-06-09', 19, 170),
(2692, 'pas_aborde', '2026-06-09', 19, 171),
(2693, 'pas_aborde', '2026-06-09', 19, 172),
(2694, 'pas_aborde', '2026-06-09', 19, 173),
(2695, 'pas_aborde', '2026-06-09', 19, 174),
(2696, 'pas_aborde', '2026-06-09', 19, 175),
(2697, 'pas_aborde', '2026-06-09', 19, 176),
(2698, 'pas_aborde', '2026-06-09', 19, 177),
(2699, 'pas_aborde', '2026-06-09', 19, 178),
(2700, 'pas_aborde', '2026-06-09', 19, 179),
(2701, 'pas_aborde', '2026-06-09', 19, 180),
(2702, 'pas_aborde', '2026-06-09', 20, 1),
(2703, 'pas_aborde', '2026-06-09', 20, 2),
(2704, 'pas_aborde', '2026-06-09', 20, 3),
(2705, 'pas_aborde', '2026-06-09', 20, 4),
(2706, 'pas_aborde', '2026-06-09', 20, 5),
(2707, 'pas_aborde', '2026-06-09', 20, 6),
(2708, 'pas_aborde', '2026-06-09', 20, 7),
(2709, 'pas_aborde', '2026-06-09', 20, 8),
(2710, 'pas_aborde', '2026-06-09', 20, 9),
(2711, 'pas_aborde', '2026-06-09', 20, 10),
(2712, 'pas_aborde', '2026-06-09', 20, 11),
(2713, 'pas_aborde', '2026-06-09', 20, 12),
(2714, 'pas_aborde', '2026-06-09', 20, 13),
(2715, 'pas_aborde', '2026-06-09', 20, 14),
(2716, 'pas_aborde', '2026-06-09', 20, 15),
(2717, 'pas_aborde', '2026-06-09', 20, 16),
(2718, 'pas_aborde', '2026-06-09', 20, 17),
(2719, 'pas_aborde', '2026-06-09', 20, 18),
(2720, 'pas_aborde', '2026-06-09', 20, 19),
(2721, 'pas_aborde', '2026-06-09', 20, 20),
(2722, 'pas_aborde', '2026-06-09', 20, 21),
(2723, 'pas_aborde', '2026-06-09', 20, 22),
(2724, 'pas_aborde', '2026-06-09', 20, 23),
(2725, 'pas_aborde', '2026-06-09', 20, 24),
(2726, 'pas_aborde', '2026-06-09', 20, 25),
(2727, 'pas_aborde', '2026-06-09', 20, 26),
(2728, 'pas_aborde', '2026-06-09', 20, 27),
(2729, 'pas_aborde', '2026-06-09', 20, 28),
(2730, 'pas_aborde', '2026-06-09', 20, 29),
(2731, 'pas_aborde', '2026-06-09', 20, 30),
(2732, 'pas_aborde', '2026-06-09', 20, 31),
(2733, 'pas_aborde', '2026-06-09', 20, 32),
(2734, 'pas_aborde', '2026-06-09', 20, 33),
(2735, 'pas_aborde', '2026-06-09', 20, 34),
(2736, 'pas_aborde', '2026-06-09', 20, 35),
(2737, 'pas_aborde', '2026-06-09', 20, 36),
(2738, 'pas_aborde', '2026-06-09', 20, 37),
(2739, 'pas_aborde', '2026-06-09', 20, 38),
(2740, 'pas_aborde', '2026-06-09', 20, 39),
(2741, 'pas_aborde', '2026-06-09', 20, 40),
(2742, 'pas_aborde', '2026-06-09', 20, 41),
(2743, 'pas_aborde', '2026-06-09', 20, 42),
(2744, 'pas_aborde', '2026-06-09', 20, 43),
(2745, 'pas_aborde', '2026-06-09', 20, 44),
(2746, 'pas_aborde', '2026-06-09', 20, 45),
(2747, 'pas_aborde', '2026-06-09', 20, 46),
(2748, 'pas_aborde', '2026-06-09', 20, 47),
(2749, 'pas_aborde', '2026-06-09', 20, 48),
(2750, 'pas_aborde', '2026-06-09', 20, 49),
(2751, 'pas_aborde', '2026-06-09', 20, 50),
(2752, 'pas_aborde', '2026-06-09', 20, 51),
(2753, 'pas_aborde', '2026-06-09', 20, 52),
(2754, 'pas_aborde', '2026-06-09', 20, 53),
(2755, 'pas_aborde', '2026-06-09', 20, 54),
(2756, 'pas_aborde', '2026-06-09', 20, 55),
(2757, 'pas_aborde', '2026-06-09', 20, 56),
(2758, 'pas_aborde', '2026-06-09', 20, 57),
(2759, 'pas_aborde', '2026-06-09', 20, 58),
(2760, 'pas_aborde', '2026-06-09', 20, 59),
(2761, 'pas_aborde', '2026-06-09', 20, 60),
(2762, 'pas_aborde', '2026-06-09', 20, 61),
(2763, 'pas_aborde', '2026-06-09', 20, 62),
(2764, 'pas_aborde', '2026-06-09', 20, 63),
(2765, 'pas_aborde', '2026-06-09', 20, 64),
(2766, 'pas_aborde', '2026-06-09', 20, 65),
(2767, 'pas_aborde', '2026-06-09', 20, 66),
(2768, 'pas_aborde', '2026-06-09', 20, 67),
(2769, 'pas_aborde', '2026-06-09', 20, 68),
(2770, 'pas_aborde', '2026-06-09', 20, 69),
(2771, 'pas_aborde', '2026-06-09', 20, 70),
(2772, 'pas_aborde', '2026-06-09', 20, 71),
(2773, 'pas_aborde', '2026-06-09', 20, 72),
(2774, 'pas_aborde', '2026-06-09', 20, 73),
(2775, 'pas_aborde', '2026-06-09', 20, 74),
(2776, 'pas_aborde', '2026-06-09', 20, 75),
(2777, 'pas_aborde', '2026-06-09', 20, 76),
(2778, 'pas_aborde', '2026-06-09', 20, 77),
(2779, 'pas_aborde', '2026-06-09', 20, 78),
(2780, 'pas_aborde', '2026-06-09', 20, 79),
(2781, 'pas_aborde', '2026-06-09', 20, 80),
(2782, 'pas_aborde', '2026-06-09', 20, 81),
(2783, 'pas_aborde', '2026-06-09', 20, 82),
(2784, 'pas_aborde', '2026-06-09', 20, 83),
(2785, 'pas_aborde', '2026-06-09', 20, 84),
(2786, 'pas_aborde', '2026-06-09', 20, 85),
(2787, 'pas_aborde', '2026-06-09', 20, 86),
(2788, 'pas_aborde', '2026-06-09', 20, 87),
(2789, 'pas_aborde', '2026-06-09', 20, 88),
(2790, 'pas_aborde', '2026-06-09', 20, 89),
(2791, 'pas_aborde', '2026-06-09', 20, 90),
(2792, 'pas_aborde', '2026-06-09', 20, 91),
(2793, 'pas_aborde', '2026-06-09', 20, 92),
(2794, 'pas_aborde', '2026-06-09', 20, 93),
(2795, 'pas_aborde', '2026-06-09', 20, 94),
(2796, 'pas_aborde', '2026-06-09', 20, 95),
(2797, 'pas_aborde', '2026-06-09', 20, 96),
(2798, 'pas_aborde', '2026-06-09', 20, 97),
(2799, 'pas_aborde', '2026-06-09', 20, 98),
(2800, 'pas_aborde', '2026-06-09', 20, 99),
(2801, 'pas_aborde', '2026-06-09', 20, 100),
(2802, 'pas_aborde', '2026-06-09', 20, 101),
(2803, 'pas_aborde', '2026-06-09', 20, 102),
(2804, 'pas_aborde', '2026-06-09', 20, 103),
(2805, 'pas_aborde', '2026-06-09', 20, 104),
(2806, 'pas_aborde', '2026-06-09', 20, 105),
(2807, 'pas_aborde', '2026-06-09', 20, 106),
(2808, 'pas_aborde', '2026-06-09', 20, 107),
(2809, 'pas_aborde', '2026-06-09', 20, 108),
(2810, 'pas_aborde', '2026-06-09', 20, 109),
(2811, 'pas_aborde', '2026-06-09', 20, 110),
(2812, 'pas_aborde', '2026-06-09', 20, 111),
(2813, 'pas_aborde', '2026-06-09', 20, 112),
(2814, 'pas_aborde', '2026-06-09', 20, 113),
(2815, 'pas_aborde', '2026-06-09', 20, 114),
(2816, 'pas_aborde', '2026-06-09', 20, 115),
(2817, 'pas_aborde', '2026-06-09', 20, 116),
(2818, 'pas_aborde', '2026-06-09', 20, 117),
(2819, 'pas_aborde', '2026-06-09', 20, 118),
(2820, 'pas_aborde', '2026-06-09', 20, 119),
(2821, 'pas_aborde', '2026-06-09', 20, 120),
(2822, 'pas_aborde', '2026-06-09', 20, 121),
(2823, 'pas_aborde', '2026-06-09', 20, 122),
(2824, 'pas_aborde', '2026-06-09', 20, 123),
(2825, 'pas_aborde', '2026-06-09', 20, 124),
(2826, 'pas_aborde', '2026-06-09', 20, 125),
(2827, 'pas_aborde', '2026-06-09', 20, 126),
(2828, 'pas_aborde', '2026-06-09', 20, 127),
(2829, 'pas_aborde', '2026-06-09', 20, 128),
(2830, 'pas_aborde', '2026-06-09', 20, 129),
(2831, 'pas_aborde', '2026-06-09', 20, 130),
(2832, 'pas_aborde', '2026-06-09', 20, 131),
(2833, 'pas_aborde', '2026-06-09', 20, 132),
(2834, 'pas_aborde', '2026-06-09', 20, 133),
(2835, 'pas_aborde', '2026-06-09', 20, 134),
(2836, 'pas_aborde', '2026-06-09', 20, 135),
(2837, 'pas_aborde', '2026-06-09', 20, 136),
(2838, 'pas_aborde', '2026-06-09', 20, 137),
(2839, 'pas_aborde', '2026-06-09', 20, 138),
(2840, 'pas_aborde', '2026-06-09', 20, 139),
(2841, 'pas_aborde', '2026-06-09', 20, 140),
(2842, 'pas_aborde', '2026-06-09', 20, 141),
(2843, 'pas_aborde', '2026-06-09', 20, 142),
(2844, 'pas_aborde', '2026-06-09', 20, 143),
(2845, 'pas_aborde', '2026-06-09', 20, 144),
(2846, 'pas_aborde', '2026-06-09', 20, 145),
(2847, 'pas_aborde', '2026-06-09', 20, 146),
(2848, 'pas_aborde', '2026-06-09', 20, 147),
(2849, 'pas_aborde', '2026-06-09', 20, 148),
(2850, 'pas_aborde', '2026-06-09', 20, 149),
(2851, 'pas_aborde', '2026-06-09', 20, 150),
(2852, 'pas_aborde', '2026-06-09', 20, 151),
(2853, 'pas_aborde', '2026-06-09', 20, 152),
(2854, 'pas_aborde', '2026-06-09', 20, 153),
(2855, 'pas_aborde', '2026-06-09', 20, 154),
(2856, 'pas_aborde', '2026-06-09', 20, 155),
(2857, 'pas_aborde', '2026-06-09', 20, 156),
(2858, 'pas_aborde', '2026-06-09', 20, 157),
(2859, 'pas_aborde', '2026-06-09', 20, 158),
(2860, 'pas_aborde', '2026-06-09', 20, 159),
(2861, 'pas_aborde', '2026-06-09', 20, 160),
(2862, 'pas_aborde', '2026-06-09', 20, 161),
(2863, 'pas_aborde', '2026-06-09', 20, 162),
(2864, 'pas_aborde', '2026-06-09', 20, 163),
(2865, 'pas_aborde', '2026-06-09', 20, 164),
(2866, 'pas_aborde', '2026-06-09', 20, 165),
(2867, 'pas_aborde', '2026-06-09', 20, 166),
(2868, 'pas_aborde', '2026-06-09', 20, 167),
(2869, 'pas_aborde', '2026-06-09', 20, 168),
(2870, 'pas_aborde', '2026-06-09', 20, 169),
(2871, 'pas_aborde', '2026-06-09', 20, 170),
(2872, 'pas_aborde', '2026-06-09', 20, 171),
(2873, 'pas_aborde', '2026-06-09', 20, 172),
(2874, 'pas_aborde', '2026-06-09', 20, 173),
(2875, 'pas_aborde', '2026-06-09', 20, 174),
(2876, 'pas_aborde', '2026-06-09', 20, 175),
(2877, 'pas_aborde', '2026-06-09', 20, 176),
(2878, 'pas_aborde', '2026-06-09', 20, 177),
(2879, 'pas_aborde', '2026-06-09', 20, 178),
(2880, 'pas_aborde', '2026-06-09', 20, 179),
(2881, 'pas_aborde', '2026-06-09', 20, 180),
(2882, 'pas_aborde', '2026-06-09', 21, 1),
(2883, 'pas_aborde', '2026-06-09', 21, 2),
(2884, 'pas_aborde', '2026-06-09', 21, 3),
(2885, 'pas_aborde', '2026-06-09', 21, 4),
(2886, 'pas_aborde', '2026-06-09', 21, 5),
(2887, 'pas_aborde', '2026-06-09', 21, 6),
(2888, 'pas_aborde', '2026-06-09', 21, 7),
(2889, 'pas_aborde', '2026-06-09', 21, 8),
(2890, 'pas_aborde', '2026-06-09', 21, 9),
(2891, 'pas_aborde', '2026-06-09', 21, 10),
(2892, 'pas_aborde', '2026-06-09', 21, 11),
(2893, 'pas_aborde', '2026-06-09', 21, 12),
(2894, 'pas_aborde', '2026-06-09', 21, 13),
(2895, 'pas_aborde', '2026-06-09', 21, 14),
(2896, 'pas_aborde', '2026-06-09', 21, 15),
(2897, 'pas_aborde', '2026-06-09', 21, 16),
(2898, 'pas_aborde', '2026-06-09', 21, 17),
(2899, 'pas_aborde', '2026-06-09', 21, 18),
(2900, 'pas_aborde', '2026-06-09', 21, 19),
(2901, 'pas_aborde', '2026-06-09', 21, 20),
(2902, 'pas_aborde', '2026-06-09', 21, 21),
(2903, 'pas_aborde', '2026-06-09', 21, 22),
(2904, 'pas_aborde', '2026-06-09', 21, 23),
(2905, 'pas_aborde', '2026-06-09', 21, 24),
(2906, 'pas_aborde', '2026-06-09', 21, 25),
(2907, 'pas_aborde', '2026-06-09', 21, 26),
(2908, 'pas_aborde', '2026-06-09', 21, 27),
(2909, 'pas_aborde', '2026-06-09', 21, 28),
(2910, 'pas_aborde', '2026-06-09', 21, 29),
(2911, 'pas_aborde', '2026-06-09', 21, 30),
(2912, 'pas_aborde', '2026-06-09', 21, 31),
(2913, 'pas_aborde', '2026-06-09', 21, 32),
(2914, 'pas_aborde', '2026-06-09', 21, 33),
(2915, 'pas_aborde', '2026-06-09', 21, 34),
(2916, 'pas_aborde', '2026-06-09', 21, 35),
(2917, 'pas_aborde', '2026-06-09', 21, 36),
(2918, 'pas_aborde', '2026-06-09', 21, 37),
(2919, 'pas_aborde', '2026-06-09', 21, 38),
(2920, 'pas_aborde', '2026-06-09', 21, 39),
(2921, 'pas_aborde', '2026-06-09', 21, 40),
(2922, 'pas_aborde', '2026-06-09', 21, 41),
(2923, 'pas_aborde', '2026-06-09', 21, 42),
(2924, 'pas_aborde', '2026-06-09', 21, 43),
(2925, 'pas_aborde', '2026-06-09', 21, 44),
(2926, 'pas_aborde', '2026-06-09', 21, 45),
(2927, 'pas_aborde', '2026-06-09', 21, 46),
(2928, 'pas_aborde', '2026-06-09', 21, 47),
(2929, 'pas_aborde', '2026-06-09', 21, 48),
(2930, 'pas_aborde', '2026-06-09', 21, 49),
(2931, 'pas_aborde', '2026-06-09', 21, 50),
(2932, 'pas_aborde', '2026-06-09', 21, 51),
(2933, 'pas_aborde', '2026-06-09', 21, 52),
(2934, 'pas_aborde', '2026-06-09', 21, 53),
(2935, 'pas_aborde', '2026-06-09', 21, 54),
(2936, 'pas_aborde', '2026-06-09', 21, 55),
(2937, 'pas_aborde', '2026-06-09', 21, 56),
(2938, 'pas_aborde', '2026-06-09', 21, 57),
(2939, 'pas_aborde', '2026-06-09', 21, 58),
(2940, 'pas_aborde', '2026-06-09', 21, 59),
(2941, 'pas_aborde', '2026-06-09', 21, 60),
(2942, 'pas_aborde', '2026-06-09', 21, 61),
(2943, 'pas_aborde', '2026-06-09', 21, 62),
(2944, 'pas_aborde', '2026-06-09', 21, 63),
(2945, 'pas_aborde', '2026-06-09', 21, 64),
(2946, 'pas_aborde', '2026-06-09', 21, 65),
(2947, 'pas_aborde', '2026-06-09', 21, 66),
(2948, 'pas_aborde', '2026-06-09', 21, 67),
(2949, 'pas_aborde', '2026-06-09', 21, 68),
(2950, 'pas_aborde', '2026-06-09', 21, 69),
(2951, 'pas_aborde', '2026-06-09', 21, 70),
(2952, 'pas_aborde', '2026-06-09', 21, 71),
(2953, 'pas_aborde', '2026-06-09', 21, 72),
(2954, 'pas_aborde', '2026-06-09', 21, 73),
(2955, 'pas_aborde', '2026-06-09', 21, 74),
(2956, 'pas_aborde', '2026-06-09', 21, 75),
(2957, 'pas_aborde', '2026-06-09', 21, 76),
(2958, 'pas_aborde', '2026-06-09', 21, 77),
(2959, 'pas_aborde', '2026-06-09', 21, 78),
(2960, 'pas_aborde', '2026-06-09', 21, 79),
(2961, 'pas_aborde', '2026-06-09', 21, 80),
(2962, 'pas_aborde', '2026-06-09', 21, 81),
(2963, 'pas_aborde', '2026-06-09', 21, 82),
(2964, 'pas_aborde', '2026-06-09', 21, 83),
(2965, 'pas_aborde', '2026-06-09', 21, 84),
(2966, 'pas_aborde', '2026-06-09', 21, 85),
(2967, 'pas_aborde', '2026-06-09', 21, 86),
(2968, 'pas_aborde', '2026-06-09', 21, 87),
(2969, 'pas_aborde', '2026-06-09', 21, 88),
(2970, 'pas_aborde', '2026-06-09', 21, 89),
(2971, 'pas_aborde', '2026-06-09', 21, 90),
(2972, 'pas_aborde', '2026-06-09', 21, 91),
(2973, 'pas_aborde', '2026-06-09', 21, 92),
(2974, 'pas_aborde', '2026-06-09', 21, 93),
(2975, 'pas_aborde', '2026-06-09', 21, 94),
(2976, 'pas_aborde', '2026-06-09', 21, 95),
(2977, 'pas_aborde', '2026-06-09', 21, 96),
(2978, 'pas_aborde', '2026-06-09', 21, 97),
(2979, 'pas_aborde', '2026-06-09', 21, 98),
(2980, 'pas_aborde', '2026-06-09', 21, 99),
(2981, 'pas_aborde', '2026-06-09', 21, 100),
(2982, 'pas_aborde', '2026-06-09', 21, 101),
(2983, 'pas_aborde', '2026-06-09', 21, 102),
(2984, 'pas_aborde', '2026-06-09', 21, 103),
(2985, 'pas_aborde', '2026-06-09', 21, 104),
(2986, 'pas_aborde', '2026-06-09', 21, 105),
(2987, 'pas_aborde', '2026-06-09', 21, 106),
(2988, 'pas_aborde', '2026-06-09', 21, 107),
(2989, 'pas_aborde', '2026-06-09', 21, 108),
(2990, 'pas_aborde', '2026-06-09', 21, 109),
(2991, 'pas_aborde', '2026-06-09', 21, 110),
(2992, 'pas_aborde', '2026-06-09', 21, 111),
(2993, 'pas_aborde', '2026-06-09', 21, 112),
(2994, 'pas_aborde', '2026-06-09', 21, 113),
(2995, 'pas_aborde', '2026-06-09', 21, 114),
(2996, 'pas_aborde', '2026-06-09', 21, 115),
(2997, 'pas_aborde', '2026-06-09', 21, 116),
(2998, 'pas_aborde', '2026-06-09', 21, 117),
(2999, 'pas_aborde', '2026-06-09', 21, 118),
(3000, 'pas_aborde', '2026-06-09', 21, 119),
(3001, 'pas_aborde', '2026-06-09', 21, 120),
(3002, 'pas_aborde', '2026-06-09', 21, 121),
(3003, 'pas_aborde', '2026-06-09', 21, 122),
(3004, 'pas_aborde', '2026-06-09', 21, 123),
(3005, 'pas_aborde', '2026-06-09', 21, 124),
(3006, 'pas_aborde', '2026-06-09', 21, 125),
(3007, 'pas_aborde', '2026-06-09', 21, 126),
(3008, 'pas_aborde', '2026-06-09', 21, 127),
(3009, 'pas_aborde', '2026-06-09', 21, 128),
(3010, 'pas_aborde', '2026-06-09', 21, 129),
(3011, 'pas_aborde', '2026-06-09', 21, 130),
(3012, 'pas_aborde', '2026-06-09', 21, 131),
(3013, 'pas_aborde', '2026-06-09', 21, 132),
(3014, 'pas_aborde', '2026-06-09', 21, 133),
(3015, 'pas_aborde', '2026-06-09', 21, 134),
(3016, 'pas_aborde', '2026-06-09', 21, 135),
(3017, 'pas_aborde', '2026-06-09', 21, 136),
(3018, 'pas_aborde', '2026-06-09', 21, 137),
(3019, 'pas_aborde', '2026-06-09', 21, 138),
(3020, 'pas_aborde', '2026-06-09', 21, 139),
(3021, 'pas_aborde', '2026-06-09', 21, 140),
(3022, 'pas_aborde', '2026-06-09', 21, 141),
(3023, 'pas_aborde', '2026-06-09', 21, 142),
(3024, 'pas_aborde', '2026-06-09', 21, 143),
(3025, 'pas_aborde', '2026-06-09', 21, 144),
(3026, 'pas_aborde', '2026-06-09', 21, 145),
(3027, 'pas_aborde', '2026-06-09', 21, 146),
(3028, 'pas_aborde', '2026-06-09', 21, 147),
(3029, 'pas_aborde', '2026-06-09', 21, 148),
(3030, 'pas_aborde', '2026-06-09', 21, 149),
(3031, 'pas_aborde', '2026-06-09', 21, 150),
(3032, 'pas_aborde', '2026-06-09', 21, 151),
(3033, 'pas_aborde', '2026-06-09', 21, 152),
(3034, 'pas_aborde', '2026-06-09', 21, 153),
(3035, 'pas_aborde', '2026-06-09', 21, 154),
(3036, 'pas_aborde', '2026-06-09', 21, 155),
(3037, 'pas_aborde', '2026-06-09', 21, 156),
(3038, 'pas_aborde', '2026-06-09', 21, 157),
(3039, 'pas_aborde', '2026-06-09', 21, 158),
(3040, 'pas_aborde', '2026-06-09', 21, 159),
(3041, 'pas_aborde', '2026-06-09', 21, 160),
(3042, 'pas_aborde', '2026-06-09', 21, 161),
(3043, 'pas_aborde', '2026-06-09', 21, 162),
(3044, 'pas_aborde', '2026-06-09', 21, 163),
(3045, 'pas_aborde', '2026-06-09', 21, 164),
(3046, 'pas_aborde', '2026-06-09', 21, 165),
(3047, 'pas_aborde', '2026-06-09', 21, 166),
(3048, 'pas_aborde', '2026-06-09', 21, 167),
(3049, 'pas_aborde', '2026-06-09', 21, 168),
(3050, 'pas_aborde', '2026-06-09', 21, 169),
(3051, 'pas_aborde', '2026-06-09', 21, 170),
(3052, 'pas_aborde', '2026-06-09', 21, 171),
(3053, 'pas_aborde', '2026-06-09', 21, 172),
(3054, 'pas_aborde', '2026-06-09', 21, 173),
(3055, 'pas_aborde', '2026-06-09', 21, 174),
(3056, 'pas_aborde', '2026-06-09', 21, 175),
(3057, 'pas_aborde', '2026-06-09', 21, 176),
(3058, 'pas_aborde', '2026-06-09', 21, 177),
(3059, 'pas_aborde', '2026-06-09', 21, 178),
(3060, 'pas_aborde', '2026-06-09', 21, 179),
(3061, 'pas_aborde', '2026-06-09', 21, 180),
(3062, 'validee', '2026-06-23', 22, 1),
(3063, 'validee', '2026-06-23', 22, 2),
(3064, 'validee', '2026-06-23', 22, 3),
(3065, 'validee', '2026-06-23', 22, 4),
(3066, 'validee', '2026-06-23', 22, 5),
(3067, 'validee', '2026-06-23', 22, 6),
(3068, 'validee', '2026-06-23', 22, 7),
(3069, 'validee', '2026-06-23', 22, 8),
(3070, 'validee', '2026-06-23', 22, 9),
(3071, 'validee', '2026-06-23', 22, 10),
(3072, 'validee', '2026-06-23', 22, 11),
(3073, 'validee', '2026-06-23', 22, 12),
(3074, 'validee', '2026-06-23', 22, 13),
(3075, 'en_cours', '2026-07-01', 22, 14),
(3076, 'en_cours', '2026-07-01', 22, 15),
(3077, 'en_cours', '2026-07-01', 22, 16),
(3078, 'en_cours', '2026-07-01', 22, 17),
(3079, 'en_cours', '2026-07-01', 22, 18),
(3080, 'pas_aborde', '2026-06-23', 22, 19),
(3081, 'validee', '2026-09-18', 22, 20),
(3082, 'validee', '2026-09-18', 22, 21),
(3083, 'pas_aborde', '2026-06-23', 22, 22),
(3084, 'pas_aborde', '2026-06-23', 22, 23),
(3085, 'aborde', '2026-07-01', 22, 24),
(3086, 'pas_aborde', '2026-06-23', 22, 25),
(3087, 'pas_aborde', '2026-06-23', 22, 26),
(3088, 'pas_aborde', '2026-06-23', 22, 27),
(3089, 'pas_aborde', '2026-06-23', 22, 28),
(3090, 'pas_aborde', '2026-06-23', 22, 29),
(3091, 'pas_aborde', '2026-06-23', 22, 30),
(3092, 'pas_aborde', '2026-06-23', 22, 31),
(3093, 'pas_aborde', '2026-06-23', 22, 32),
(3094, 'pas_aborde', '2026-06-23', 22, 33),
(3095, 'pas_aborde', '2026-06-23', 22, 34),
(3096, 'pas_aborde', '2026-06-23', 22, 35),
(3097, 'pas_aborde', '2026-06-23', 22, 36),
(3098, 'pas_aborde', '2026-06-23', 22, 37),
(3099, 'pas_aborde', '2026-06-23', 22, 38),
(3100, 'pas_aborde', '2026-06-23', 22, 39),
(3101, 'pas_aborde', '2026-06-23', 22, 40),
(3102, 'pas_aborde', '2026-06-23', 22, 41),
(3103, 'pas_aborde', '2026-06-23', 22, 42),
(3104, 'pas_aborde', '2026-06-23', 22, 43),
(3105, 'pas_aborde', '2026-06-23', 22, 44),
(3106, 'pas_aborde', '2026-06-23', 22, 45),
(3107, 'pas_aborde', '2026-06-23', 22, 46),
(3108, 'pas_aborde', '2026-06-23', 22, 47),
(3109, 'pas_aborde', '2026-06-23', 22, 48),
(3110, 'pas_aborde', '2026-06-23', 22, 49),
(3111, 'pas_aborde', '2026-06-23', 22, 50),
(3112, 'pas_aborde', '2026-06-23', 22, 51),
(3113, 'pas_aborde', '2026-06-23', 22, 52),
(3114, 'pas_aborde', '2026-06-23', 22, 53),
(3115, 'pas_aborde', '2026-06-23', 22, 54),
(3116, 'pas_aborde', '2026-06-23', 22, 55),
(3117, 'pas_aborde', '2026-06-23', 22, 56),
(3118, 'pas_aborde', '2026-06-23', 22, 57),
(3119, 'pas_aborde', '2026-06-23', 22, 58),
(3120, 'pas_aborde', '2026-06-23', 22, 59),
(3121, 'pas_aborde', '2026-06-23', 22, 60),
(3122, 'pas_aborde', '2026-06-23', 22, 61),
(3123, 'pas_aborde', '2026-06-23', 22, 62),
(3124, 'pas_aborde', '2026-06-23', 22, 63),
(3125, 'pas_aborde', '2026-06-23', 22, 64),
(3126, 'pas_aborde', '2026-06-23', 22, 65),
(3127, 'pas_aborde', '2026-06-23', 22, 66),
(3128, 'pas_aborde', '2026-06-23', 22, 67),
(3129, 'pas_aborde', '2026-06-23', 22, 68),
(3130, 'pas_aborde', '2026-06-23', 22, 69),
(3131, 'pas_aborde', '2026-06-23', 22, 70),
(3132, 'pas_aborde', '2026-06-23', 22, 71),
(3133, 'pas_aborde', '2026-06-23', 22, 72),
(3134, 'pas_aborde', '2026-06-23', 22, 73),
(3135, 'pas_aborde', '2026-06-23', 22, 74),
(3136, 'pas_aborde', '2026-06-23', 22, 75),
(3137, 'pas_aborde', '2026-06-23', 22, 76),
(3138, 'pas_aborde', '2026-06-23', 22, 77),
(3139, 'pas_aborde', '2026-06-23', 22, 78),
(3140, 'pas_aborde', '2026-06-23', 22, 79),
(3141, 'pas_aborde', '2026-06-23', 22, 80),
(3142, 'pas_aborde', '2026-06-23', 22, 81),
(3143, 'pas_aborde', '2026-06-23', 22, 82),
(3144, 'pas_aborde', '2026-06-23', 22, 83),
(3145, 'pas_aborde', '2026-06-23', 22, 84),
(3146, 'pas_aborde', '2026-06-23', 22, 85),
(3147, 'pas_aborde', '2026-06-23', 22, 86),
(3148, 'pas_aborde', '2026-06-23', 22, 87),
(3149, 'pas_aborde', '2026-06-23', 22, 88),
(3150, 'pas_aborde', '2026-06-23', 22, 89),
(3151, 'pas_aborde', '2026-06-23', 22, 90),
(3152, 'pas_aborde', '2026-06-23', 22, 91),
(3153, 'pas_aborde', '2026-06-23', 22, 92),
(3154, 'pas_aborde', '2026-06-23', 22, 93),
(3155, 'pas_aborde', '2026-06-23', 22, 94),
(3156, 'pas_aborde', '2026-06-23', 22, 95),
(3157, 'pas_aborde', '2026-06-23', 22, 96),
(3158, 'pas_aborde', '2026-06-23', 22, 97),
(3159, 'pas_aborde', '2026-06-23', 22, 98),
(3160, 'pas_aborde', '2026-06-23', 22, 99),
(3161, 'pas_aborde', '2026-06-23', 22, 100),
(3162, 'pas_aborde', '2026-06-23', 22, 101),
(3163, 'pas_aborde', '2026-06-23', 22, 102),
(3164, 'pas_aborde', '2026-06-23', 22, 103),
(3165, 'pas_aborde', '2026-06-23', 22, 104),
(3166, 'pas_aborde', '2026-06-23', 22, 105),
(3167, 'pas_aborde', '2026-06-23', 22, 106),
(3168, 'pas_aborde', '2026-06-23', 22, 107),
(3169, 'pas_aborde', '2026-06-23', 22, 108),
(3170, 'pas_aborde', '2026-06-23', 22, 109),
(3171, 'pas_aborde', '2026-06-23', 22, 110),
(3172, 'pas_aborde', '2026-06-23', 22, 111),
(3173, 'pas_aborde', '2026-06-23', 22, 112),
(3174, 'pas_aborde', '2026-06-23', 22, 113),
(3175, 'pas_aborde', '2026-06-23', 22, 114),
(3176, 'pas_aborde', '2026-06-23', 22, 115),
(3177, 'pas_aborde', '2026-06-23', 22, 116),
(3178, 'pas_aborde', '2026-06-23', 22, 117),
(3179, 'pas_aborde', '2026-06-23', 22, 118),
(3180, 'pas_aborde', '2026-06-23', 22, 119),
(3181, 'pas_aborde', '2026-06-23', 22, 120),
(3182, 'pas_aborde', '2026-06-23', 22, 121),
(3183, 'pas_aborde', '2026-06-23', 22, 122),
(3184, 'pas_aborde', '2026-06-23', 22, 123),
(3185, 'pas_aborde', '2026-06-23', 22, 124),
(3186, 'pas_aborde', '2026-06-23', 22, 125),
(3187, 'pas_aborde', '2026-06-23', 22, 126),
(3188, 'pas_aborde', '2026-06-23', 22, 127),
(3189, 'pas_aborde', '2026-06-23', 22, 128),
(3190, 'pas_aborde', '2026-06-23', 22, 129),
(3191, 'pas_aborde', '2026-06-23', 22, 130),
(3192, 'pas_aborde', '2026-06-23', 22, 131),
(3193, 'pas_aborde', '2026-06-23', 22, 132),
(3194, 'pas_aborde', '2026-06-23', 22, 133),
(3195, 'pas_aborde', '2026-06-23', 22, 134),
(3196, 'pas_aborde', '2026-06-23', 22, 135),
(3197, 'pas_aborde', '2026-06-23', 22, 136),
(3198, 'pas_aborde', '2026-06-23', 22, 137),
(3199, 'pas_aborde', '2026-06-23', 22, 138),
(3200, 'pas_aborde', '2026-06-23', 22, 139),
(3201, 'pas_aborde', '2026-06-23', 22, 140),
(3202, 'pas_aborde', '2026-06-23', 22, 141),
(3203, 'pas_aborde', '2026-06-23', 22, 142),
(3204, 'pas_aborde', '2026-06-23', 22, 143),
(3205, 'pas_aborde', '2026-06-23', 22, 144),
(3206, 'pas_aborde', '2026-06-23', 22, 145),
(3207, 'pas_aborde', '2026-06-23', 22, 146),
(3208, 'pas_aborde', '2026-06-23', 22, 147),
(3209, 'pas_aborde', '2026-06-23', 22, 148),
(3210, 'pas_aborde', '2026-06-23', 22, 149),
(3211, 'pas_aborde', '2026-06-23', 22, 150),
(3212, 'pas_aborde', '2026-06-23', 22, 151),
(3213, 'pas_aborde', '2026-06-23', 22, 152),
(3214, 'pas_aborde', '2026-06-23', 22, 153),
(3215, 'pas_aborde', '2026-06-23', 22, 154),
(3216, 'pas_aborde', '2026-06-23', 22, 155),
(3217, 'pas_aborde', '2026-06-23', 22, 156),
(3218, 'pas_aborde', '2026-06-23', 22, 157),
(3219, 'pas_aborde', '2026-06-23', 22, 158),
(3220, 'pas_aborde', '2026-06-23', 22, 159),
(3221, 'pas_aborde', '2026-06-23', 22, 160),
(3222, 'pas_aborde', '2026-06-23', 22, 161),
(3223, 'pas_aborde', '2026-06-23', 22, 162),
(3224, 'pas_aborde', '2026-06-23', 22, 163),
(3225, 'pas_aborde', '2026-06-23', 22, 164),
(3226, 'pas_aborde', '2026-06-23', 22, 165),
(3227, 'pas_aborde', '2026-06-23', 22, 166),
(3228, 'pas_aborde', '2026-06-23', 22, 167),
(3229, 'pas_aborde', '2026-06-23', 22, 168),
(3230, 'pas_aborde', '2026-06-23', 22, 169),
(3231, 'pas_aborde', '2026-06-23', 22, 170),
(3232, 'pas_aborde', '2026-06-23', 22, 171),
(3233, 'pas_aborde', '2026-06-23', 22, 172),
(3234, 'pas_aborde', '2026-06-23', 22, 173),
(3235, 'pas_aborde', '2026-06-23', 22, 174),
(3236, 'pas_aborde', '2026-06-23', 22, 175),
(3237, 'pas_aborde', '2026-06-23', 22, 176),
(3238, 'pas_aborde', '2026-06-23', 22, 177),
(3239, 'pas_aborde', '2026-06-23', 22, 178),
(3240, 'pas_aborde', '2026-06-23', 22, 179),
(3241, 'pas_aborde', '2026-06-23', 22, 180),
(3242, 'aborde', '2026-06-26', 23, 1),
(3243, 'en_cours', '2026-06-26', 23, 2),
(3244, 'en_cours', '2026-06-26', 23, 3),
(3245, 'en_cours', '2026-06-26', 23, 4),
(3246, 'aborde', '2026-06-26', 23, 5),
(3247, 'aborde', '2026-06-26', 23, 6),
(3248, 'en_cours', '2026-06-26', 23, 7),
(3249, 'en_cours', '2026-06-26', 23, 8),
(3250, 'en_cours', '2026-06-26', 23, 9),
(3251, 'en_cours', '2026-06-26', 23, 10),
(3252, 'aborde', '2026-06-26', 23, 11),
(3253, 'aborde', '2026-06-26', 23, 12),
(3254, 'en_cours', '2026-06-26', 23, 13),
(3255, 'validee', '2026-09-01', 23, 14),
(3256, 'validee', '2026-09-01', 23, 15),
(3257, 'validee', '2026-09-01', 23, 16),
(3258, 'validee', '2026-09-01', 23, 17),
(3259, 'en_cours', '2026-06-26', 23, 18),
(3260, 'en_cours', '2026-09-01', 23, 19),
(3261, 'pas_aborde', '2026-06-26', 23, 20),
(3262, 'en_cours', '2026-09-01', 23, 21),
(3263, 'pas_aborde', '2026-06-26', 23, 22),
(3264, 'pas_aborde', '2026-06-26', 23, 23),
(3265, 'pas_aborde', '2026-06-26', 23, 24),
(3266, 'pas_aborde', '2026-06-26', 23, 25),
(3267, 'en_cours', '2026-09-01', 23, 26),
(3268, 'en_cours', '2026-09-01', 23, 27),
(3269, 'pas_aborde', '2026-06-26', 23, 28),
(3270, 'pas_aborde', '2026-06-26', 23, 29),
(3271, 'pas_aborde', '2026-06-26', 23, 30),
(3272, 'pas_aborde', '2026-06-26', 23, 31),
(3273, 'pas_aborde', '2026-06-26', 23, 32),
(3274, 'pas_aborde', '2026-06-26', 23, 33),
(3275, 'pas_aborde', '2026-06-26', 23, 34),
(3276, 'pas_aborde', '2026-06-26', 23, 35),
(3277, 'pas_aborde', '2026-06-26', 23, 36),
(3278, 'pas_aborde', '2026-06-26', 23, 37),
(3279, 'pas_aborde', '2026-06-26', 23, 38),
(3280, 'pas_aborde', '2026-06-26', 23, 39),
(3281, 'aborde', '2026-09-01', 23, 40),
(3282, 'pas_aborde', '2026-06-26', 23, 41),
(3283, 'pas_aborde', '2026-06-26', 23, 42),
(3284, 'pas_aborde', '2026-06-26', 23, 43),
(3285, 'pas_aborde', '2026-06-26', 23, 44),
(3286, 'pas_aborde', '2026-06-26', 23, 45),
(3287, 'pas_aborde', '2026-06-26', 23, 46),
(3288, 'pas_aborde', '2026-06-26', 23, 47),
(3289, 'pas_aborde', '2026-06-26', 23, 48),
(3290, 'pas_aborde', '2026-06-26', 23, 49),
(3291, 'pas_aborde', '2026-06-26', 23, 50),
(3292, 'pas_aborde', '2026-06-26', 23, 51),
(3293, 'pas_aborde', '2026-06-26', 23, 52),
(3294, 'pas_aborde', '2026-06-26', 23, 53),
(3295, 'pas_aborde', '2026-06-26', 23, 54),
(3296, 'pas_aborde', '2026-06-26', 23, 55),
(3297, 'pas_aborde', '2026-06-26', 23, 56),
(3298, 'pas_aborde', '2026-06-26', 23, 57),
(3299, 'pas_aborde', '2026-06-26', 23, 58),
(3300, 'pas_aborde', '2026-06-26', 23, 59),
(3301, 'pas_aborde', '2026-06-26', 23, 60),
(3302, 'pas_aborde', '2026-06-26', 23, 61),
(3303, 'pas_aborde', '2026-06-26', 23, 62),
(3304, 'pas_aborde', '2026-06-26', 23, 63),
(3305, 'pas_aborde', '2026-06-26', 23, 64),
(3306, 'pas_aborde', '2026-06-26', 23, 65),
(3307, 'pas_aborde', '2026-06-26', 23, 66),
(3308, 'pas_aborde', '2026-06-26', 23, 67),
(3309, 'pas_aborde', '2026-06-26', 23, 68),
(3310, 'pas_aborde', '2026-06-26', 23, 69),
(3311, 'pas_aborde', '2026-06-26', 23, 70),
(3312, 'pas_aborde', '2026-06-26', 23, 71),
(3313, 'pas_aborde', '2026-06-26', 23, 72),
(3314, 'pas_aborde', '2026-06-26', 23, 73),
(3315, 'pas_aborde', '2026-06-26', 23, 74),
(3316, 'pas_aborde', '2026-06-26', 23, 75),
(3317, 'pas_aborde', '2026-06-26', 23, 76),
(3318, 'pas_aborde', '2026-06-26', 23, 77),
(3319, 'pas_aborde', '2026-06-26', 23, 78),
(3320, 'pas_aborde', '2026-06-26', 23, 79),
(3321, 'pas_aborde', '2026-06-26', 23, 80),
(3322, 'pas_aborde', '2026-06-26', 23, 81),
(3323, 'pas_aborde', '2026-06-26', 23, 82),
(3324, 'pas_aborde', '2026-06-26', 23, 83),
(3325, 'pas_aborde', '2026-06-26', 23, 84),
(3326, 'pas_aborde', '2026-06-26', 23, 85),
(3327, 'pas_aborde', '2026-06-26', 23, 86),
(3328, 'pas_aborde', '2026-06-26', 23, 87),
(3329, 'pas_aborde', '2026-06-26', 23, 88),
(3330, 'pas_aborde', '2026-06-26', 23, 89),
(3331, 'pas_aborde', '2026-06-26', 23, 90),
(3332, 'pas_aborde', '2026-06-26', 23, 91),
(3333, 'pas_aborde', '2026-06-26', 23, 92),
(3334, 'pas_aborde', '2026-06-26', 23, 93),
(3335, 'pas_aborde', '2026-06-26', 23, 94),
(3336, 'pas_aborde', '2026-06-26', 23, 95),
(3337, 'pas_aborde', '2026-06-26', 23, 96),
(3338, 'pas_aborde', '2026-06-26', 23, 97),
(3339, 'pas_aborde', '2026-06-26', 23, 98),
(3340, 'pas_aborde', '2026-06-26', 23, 99),
(3341, 'pas_aborde', '2026-06-26', 23, 100),
(3342, 'pas_aborde', '2026-06-26', 23, 101),
(3343, 'pas_aborde', '2026-06-26', 23, 102),
(3344, 'pas_aborde', '2026-06-26', 23, 103),
(3345, 'pas_aborde', '2026-06-26', 23, 104),
(3346, 'pas_aborde', '2026-06-26', 23, 105),
(3347, 'pas_aborde', '2026-06-26', 23, 106),
(3348, 'pas_aborde', '2026-06-26', 23, 107),
(3349, 'pas_aborde', '2026-06-26', 23, 108),
(3350, 'pas_aborde', '2026-06-26', 23, 109),
(3351, 'pas_aborde', '2026-06-26', 23, 110),
(3352, 'pas_aborde', '2026-06-26', 23, 111),
(3353, 'pas_aborde', '2026-06-26', 23, 112),
(3354, 'pas_aborde', '2026-06-26', 23, 113),
(3355, 'pas_aborde', '2026-06-26', 23, 114),
(3356, 'pas_aborde', '2026-06-26', 23, 115),
(3357, 'pas_aborde', '2026-06-26', 23, 116),
(3358, 'pas_aborde', '2026-06-26', 23, 117),
(3359, 'pas_aborde', '2026-06-26', 23, 118),
(3360, 'pas_aborde', '2026-06-26', 23, 119),
(3361, 'pas_aborde', '2026-06-26', 23, 120),
(3362, 'pas_aborde', '2026-06-26', 23, 121),
(3363, 'pas_aborde', '2026-06-26', 23, 122),
(3364, 'pas_aborde', '2026-06-26', 23, 123),
(3365, 'pas_aborde', '2026-06-26', 23, 124),
(3366, 'pas_aborde', '2026-06-26', 23, 125),
(3367, 'pas_aborde', '2026-06-26', 23, 126),
(3368, 'pas_aborde', '2026-06-26', 23, 127),
(3369, 'pas_aborde', '2026-06-26', 23, 128),
(3370, 'pas_aborde', '2026-06-26', 23, 129),
(3371, 'pas_aborde', '2026-06-26', 23, 130),
(3372, 'pas_aborde', '2026-06-26', 23, 131),
(3373, 'pas_aborde', '2026-06-26', 23, 132),
(3374, 'pas_aborde', '2026-06-26', 23, 133),
(3375, 'pas_aborde', '2026-06-26', 23, 134),
(3376, 'pas_aborde', '2026-06-26', 23, 135),
(3377, 'pas_aborde', '2026-06-26', 23, 136),
(3378, 'pas_aborde', '2026-06-26', 23, 137),
(3379, 'pas_aborde', '2026-06-26', 23, 138),
(3380, 'pas_aborde', '2026-06-26', 23, 139),
(3381, 'pas_aborde', '2026-06-26', 23, 140),
(3382, 'pas_aborde', '2026-06-26', 23, 141),
(3383, 'pas_aborde', '2026-06-26', 23, 142),
(3384, 'pas_aborde', '2026-06-26', 23, 143),
(3385, 'pas_aborde', '2026-06-26', 23, 144),
(3386, 'pas_aborde', '2026-06-26', 23, 145),
(3387, 'pas_aborde', '2026-06-26', 23, 146),
(3388, 'pas_aborde', '2026-06-26', 23, 147),
(3389, 'pas_aborde', '2026-06-26', 23, 148),
(3390, 'pas_aborde', '2026-06-26', 23, 149),
(3391, 'pas_aborde', '2026-06-26', 23, 150),
(3392, 'pas_aborde', '2026-06-26', 23, 151),
(3393, 'pas_aborde', '2026-06-26', 23, 152),
(3394, 'pas_aborde', '2026-06-26', 23, 153),
(3395, 'pas_aborde', '2026-06-26', 23, 154),
(3396, 'pas_aborde', '2026-06-26', 23, 155),
(3397, 'pas_aborde', '2026-06-26', 23, 156),
(3398, 'pas_aborde', '2026-06-26', 23, 157),
(3399, 'pas_aborde', '2026-06-26', 23, 158),
(3400, 'pas_aborde', '2026-06-26', 23, 159),
(3401, 'pas_aborde', '2026-06-26', 23, 160),
(3402, 'pas_aborde', '2026-06-26', 23, 161),
(3403, 'pas_aborde', '2026-06-26', 23, 162),
(3404, 'pas_aborde', '2026-06-26', 23, 163),
(3405, 'pas_aborde', '2026-06-26', 23, 164),
(3406, 'pas_aborde', '2026-06-26', 23, 165),
(3407, 'pas_aborde', '2026-06-26', 23, 166),
(3408, 'pas_aborde', '2026-06-26', 23, 167),
(3409, 'pas_aborde', '2026-06-26', 23, 168),
(3410, 'pas_aborde', '2026-06-26', 23, 169),
(3411, 'pas_aborde', '2026-06-26', 23, 170),
(3412, 'pas_aborde', '2026-06-26', 23, 171),
(3413, 'pas_aborde', '2026-06-26', 23, 172),
(3414, 'pas_aborde', '2026-06-26', 23, 173),
(3415, 'pas_aborde', '2026-06-26', 23, 174),
(3416, 'pas_aborde', '2026-06-26', 23, 175),
(3417, 'pas_aborde', '2026-06-26', 23, 176),
(3418, 'pas_aborde', '2026-06-26', 23, 177),
(3419, 'pas_aborde', '2026-06-26', 23, 178),
(3420, 'pas_aborde', '2026-06-26', 23, 179),
(3421, 'pas_aborde', '2026-06-26', 23, 180),
(3422, 'aborde', '2026-07-23', 24, 1),
(3423, 'aborde', '2026-07-23', 24, 2),
(3424, 'aborde', '2026-07-23', 24, 3),
(3425, 'aborde', '2026-07-23', 24, 4),
(3426, 'aborde', '2026-07-23', 24, 5),
(3427, 'aborde', '2026-07-23', 24, 6),
(3428, 'en_cours', '2026-07-23', 24, 7),
(3429, 'en_cours', '2026-07-23', 24, 8),
(3430, 'aborde', '2026-07-23', 24, 9),
(3431, 'aborde', '2026-07-23', 24, 10),
(3432, 'aborde', '2026-07-23', 24, 11),
(3433, 'pas_aborde', '2026-07-23', 24, 12),
(3434, 'pas_aborde', '2026-07-23', 24, 13),
(3435, 'en_cours', '2026-07-23', 24, 14),
(3436, 'en_cours', '2026-07-23', 24, 15),
(3437, 'en_cours', '2026-07-23', 24, 16),
(3438, 'en_cours', '2026-07-23', 24, 17),
(3439, 'en_cours', '2026-07-23', 24, 18),
(3440, 'en_cours', '2026-07-23', 24, 19),
(3441, 'validee', '2026-07-23', 24, 20),
(3442, 'validee', '2026-07-23', 24, 21),
(3443, 'pas_aborde', '2026-07-23', 24, 22),
(3444, 'pas_aborde', '2026-07-23', 24, 23),
(3445, 'en_cours', '2026-07-23', 24, 24),
(3446, 'en_cours', '2026-07-30', 24, 25),
(3447, 'validee', '2026-07-30', 24, 26),
(3448, 'en_cours', '2026-07-30', 24, 27),
(3449, 'validee', '2026-07-30', 24, 28),
(3450, 'aborde', '2026-07-23', 24, 29),
(3451, 'aborde', '2026-07-23', 24, 30),
(3452, 'pas_aborde', '2026-07-23', 24, 31),
(3453, 'pas_aborde', '2026-07-23', 24, 32),
(3454, 'pas_aborde', '2026-07-23', 24, 33),
(3455, 'pas_aborde', '2026-07-23', 24, 34),
(3456, 'pas_aborde', '2026-07-23', 24, 35),
(3457, 'pas_aborde', '2026-07-23', 24, 36),
(3458, 'pas_aborde', '2026-07-23', 24, 37),
(3459, 'pas_aborde', '2026-07-23', 24, 38),
(3460, 'pas_aborde', '2026-07-23', 24, 39),
(3461, 'pas_aborde', '2026-07-23', 24, 40),
(3462, 'pas_aborde', '2026-07-23', 24, 41),
(3463, 'pas_aborde', '2026-07-23', 24, 42),
(3464, 'pas_aborde', '2026-07-23', 24, 43),
(3465, 'pas_aborde', '2026-07-23', 24, 44),
(3466, 'pas_aborde', '2026-07-23', 24, 45),
(3467, 'pas_aborde', '2026-07-23', 24, 46),
(3468, 'pas_aborde', '2026-07-23', 24, 47),
(3469, 'pas_aborde', '2026-07-23', 24, 48),
(3470, 'pas_aborde', '2026-07-23', 24, 49),
(3471, 'pas_aborde', '2026-07-23', 24, 50),
(3472, 'pas_aborde', '2026-07-23', 24, 51),
(3473, 'pas_aborde', '2026-07-23', 24, 52),
(3474, 'pas_aborde', '2026-07-23', 24, 53),
(3475, 'pas_aborde', '2026-07-23', 24, 54),
(3476, 'pas_aborde', '2026-07-23', 24, 55),
(3477, 'pas_aborde', '2026-07-23', 24, 56),
(3478, 'pas_aborde', '2026-07-23', 24, 57),
(3479, 'pas_aborde', '2026-07-23', 24, 58),
(3480, 'pas_aborde', '2026-07-23', 24, 59),
(3481, 'pas_aborde', '2026-07-23', 24, 60),
(3482, 'pas_aborde', '2026-07-23', 24, 61),
(3483, 'pas_aborde', '2026-07-23', 24, 62),
(3484, 'pas_aborde', '2026-07-23', 24, 63),
(3485, 'pas_aborde', '2026-07-23', 24, 64),
(3486, 'pas_aborde', '2026-07-23', 24, 65),
(3487, 'pas_aborde', '2026-07-23', 24, 66),
(3488, 'pas_aborde', '2026-07-23', 24, 67),
(3489, 'pas_aborde', '2026-07-23', 24, 68),
(3490, 'pas_aborde', '2026-07-23', 24, 69),
(3491, 'pas_aborde', '2026-07-23', 24, 70),
(3492, 'pas_aborde', '2026-07-23', 24, 71),
(3493, 'pas_aborde', '2026-07-23', 24, 72),
(3494, 'pas_aborde', '2026-07-23', 24, 73),
(3495, 'pas_aborde', '2026-07-23', 24, 74),
(3496, 'pas_aborde', '2026-07-23', 24, 75),
(3497, 'pas_aborde', '2026-07-23', 24, 76),
(3498, 'pas_aborde', '2026-07-23', 24, 77),
(3499, 'pas_aborde', '2026-07-23', 24, 78),
(3500, 'pas_aborde', '2026-07-23', 24, 79),
(3501, 'pas_aborde', '2026-07-23', 24, 80),
(3502, 'pas_aborde', '2026-07-23', 24, 81),
(3503, 'pas_aborde', '2026-07-23', 24, 82),
(3504, 'pas_aborde', '2026-07-23', 24, 83),
(3505, 'pas_aborde', '2026-07-23', 24, 84),
(3506, 'pas_aborde', '2026-07-23', 24, 85),
(3507, 'pas_aborde', '2026-07-23', 24, 86),
(3508, 'pas_aborde', '2026-07-23', 24, 87),
(3509, 'pas_aborde', '2026-07-23', 24, 88),
(3510, 'pas_aborde', '2026-07-23', 24, 89),
(3511, 'pas_aborde', '2026-07-23', 24, 90),
(3512, 'pas_aborde', '2026-07-23', 24, 91),
(3513, 'pas_aborde', '2026-07-23', 24, 92),
(3514, 'pas_aborde', '2026-07-23', 24, 93),
(3515, 'pas_aborde', '2026-07-23', 24, 94),
(3516, 'pas_aborde', '2026-07-23', 24, 95),
(3517, 'pas_aborde', '2026-07-23', 24, 96),
(3518, 'pas_aborde', '2026-07-23', 24, 97),
(3519, 'pas_aborde', '2026-07-23', 24, 98),
(3520, 'pas_aborde', '2026-07-23', 24, 99),
(3521, 'pas_aborde', '2026-07-23', 24, 100),
(3522, 'pas_aborde', '2026-07-23', 24, 101),
(3523, 'pas_aborde', '2026-07-23', 24, 102);
INSERT INTO `eleves_progressionobjectif` (`id`, `statut`, `date`, `eleve_id`, `objectif_id`) VALUES
(3524, 'pas_aborde', '2026-07-23', 24, 103),
(3525, 'pas_aborde', '2026-07-23', 24, 104),
(3526, 'pas_aborde', '2026-07-23', 24, 105),
(3527, 'pas_aborde', '2026-07-23', 24, 106),
(3528, 'pas_aborde', '2026-07-23', 24, 107),
(3529, 'pas_aborde', '2026-07-23', 24, 108),
(3530, 'pas_aborde', '2026-07-23', 24, 109),
(3531, 'pas_aborde', '2026-07-23', 24, 110),
(3532, 'pas_aborde', '2026-07-23', 24, 111),
(3533, 'pas_aborde', '2026-07-23', 24, 112),
(3534, 'pas_aborde', '2026-07-23', 24, 113),
(3535, 'pas_aborde', '2026-07-23', 24, 114),
(3536, 'pas_aborde', '2026-07-23', 24, 115),
(3537, 'pas_aborde', '2026-07-23', 24, 116),
(3538, 'pas_aborde', '2026-07-23', 24, 117),
(3539, 'pas_aborde', '2026-07-23', 24, 118),
(3540, 'pas_aborde', '2026-07-23', 24, 119),
(3541, 'pas_aborde', '2026-07-23', 24, 120),
(3542, 'pas_aborde', '2026-07-23', 24, 121),
(3543, 'pas_aborde', '2026-07-23', 24, 122),
(3544, 'pas_aborde', '2026-07-23', 24, 123),
(3545, 'pas_aborde', '2026-07-23', 24, 124),
(3546, 'pas_aborde', '2026-07-23', 24, 125),
(3547, 'pas_aborde', '2026-07-23', 24, 126),
(3548, 'pas_aborde', '2026-07-23', 24, 127),
(3549, 'pas_aborde', '2026-07-23', 24, 128),
(3550, 'pas_aborde', '2026-07-23', 24, 129),
(3551, 'pas_aborde', '2026-07-23', 24, 130),
(3552, 'pas_aborde', '2026-07-23', 24, 131),
(3553, 'pas_aborde', '2026-07-23', 24, 132),
(3554, 'pas_aborde', '2026-07-23', 24, 133),
(3555, 'pas_aborde', '2026-07-23', 24, 134),
(3556, 'pas_aborde', '2026-07-23', 24, 135),
(3557, 'pas_aborde', '2026-07-23', 24, 136),
(3558, 'pas_aborde', '2026-07-23', 24, 137),
(3559, 'pas_aborde', '2026-07-23', 24, 138),
(3560, 'pas_aborde', '2026-07-23', 24, 139),
(3561, 'pas_aborde', '2026-07-23', 24, 140),
(3562, 'pas_aborde', '2026-07-23', 24, 141),
(3563, 'pas_aborde', '2026-07-23', 24, 142),
(3564, 'pas_aborde', '2026-07-23', 24, 143),
(3565, 'pas_aborde', '2026-07-23', 24, 144),
(3566, 'pas_aborde', '2026-07-23', 24, 145),
(3567, 'pas_aborde', '2026-07-23', 24, 146),
(3568, 'pas_aborde', '2026-07-23', 24, 147),
(3569, 'pas_aborde', '2026-07-23', 24, 148),
(3570, 'pas_aborde', '2026-07-23', 24, 149),
(3571, 'pas_aborde', '2026-07-23', 24, 150),
(3572, 'pas_aborde', '2026-07-23', 24, 151),
(3573, 'pas_aborde', '2026-07-23', 24, 152),
(3574, 'pas_aborde', '2026-07-23', 24, 153),
(3575, 'pas_aborde', '2026-07-23', 24, 154),
(3576, 'pas_aborde', '2026-07-23', 24, 155),
(3577, 'pas_aborde', '2026-07-23', 24, 156),
(3578, 'pas_aborde', '2026-07-23', 24, 157),
(3579, 'pas_aborde', '2026-07-23', 24, 158),
(3580, 'pas_aborde', '2026-07-23', 24, 159),
(3581, 'pas_aborde', '2026-07-23', 24, 160),
(3582, 'pas_aborde', '2026-07-23', 24, 161),
(3583, 'pas_aborde', '2026-07-23', 24, 162),
(3584, 'pas_aborde', '2026-07-23', 24, 163),
(3585, 'pas_aborde', '2026-07-23', 24, 164),
(3586, 'pas_aborde', '2026-07-23', 24, 165),
(3587, 'pas_aborde', '2026-07-23', 24, 166),
(3588, 'pas_aborde', '2026-07-23', 24, 167),
(3589, 'pas_aborde', '2026-07-23', 24, 168),
(3590, 'pas_aborde', '2026-07-23', 24, 169),
(3591, 'pas_aborde', '2026-07-23', 24, 170),
(3592, 'pas_aborde', '2026-07-23', 24, 171),
(3593, 'pas_aborde', '2026-07-23', 24, 172),
(3594, 'pas_aborde', '2026-07-23', 24, 173),
(3595, 'pas_aborde', '2026-07-23', 24, 174),
(3596, 'pas_aborde', '2026-07-23', 24, 175),
(3597, 'pas_aborde', '2026-07-23', 24, 176),
(3598, 'pas_aborde', '2026-07-23', 24, 177),
(3599, 'pas_aborde', '2026-07-23', 24, 178),
(3600, 'pas_aborde', '2026-07-23', 24, 179),
(3601, 'pas_aborde', '2026-07-23', 24, 180),
(3602, 'pas_aborde', '2026-07-24', 25, 1),
(3603, 'pas_aborde', '2026-07-24', 25, 2),
(3604, 'pas_aborde', '2026-07-24', 25, 3),
(3605, 'pas_aborde', '2026-07-24', 25, 4),
(3606, 'pas_aborde', '2026-07-24', 25, 5),
(3607, 'pas_aborde', '2026-07-24', 25, 6),
(3608, 'pas_aborde', '2026-07-24', 25, 7),
(3609, 'pas_aborde', '2026-07-24', 25, 8),
(3610, 'pas_aborde', '2026-07-24', 25, 9),
(3611, 'pas_aborde', '2026-07-24', 25, 10),
(3612, 'pas_aborde', '2026-07-24', 25, 11),
(3613, 'pas_aborde', '2026-07-24', 25, 12),
(3614, 'pas_aborde', '2026-07-24', 25, 13),
(3615, 'pas_aborde', '2026-07-24', 25, 14),
(3616, 'pas_aborde', '2026-07-24', 25, 15),
(3617, 'pas_aborde', '2026-07-24', 25, 16),
(3618, 'pas_aborde', '2026-07-24', 25, 17),
(3619, 'pas_aborde', '2026-07-24', 25, 18),
(3620, 'pas_aborde', '2026-07-24', 25, 19),
(3621, 'pas_aborde', '2026-07-24', 25, 20),
(3622, 'pas_aborde', '2026-07-24', 25, 21),
(3623, 'pas_aborde', '2026-07-24', 25, 22),
(3624, 'pas_aborde', '2026-07-24', 25, 23),
(3625, 'pas_aborde', '2026-07-24', 25, 24),
(3626, 'pas_aborde', '2026-07-24', 25, 25),
(3627, 'pas_aborde', '2026-07-24', 25, 26),
(3628, 'pas_aborde', '2026-07-24', 25, 27),
(3629, 'pas_aborde', '2026-07-24', 25, 28),
(3630, 'pas_aborde', '2026-07-24', 25, 29),
(3631, 'pas_aborde', '2026-07-24', 25, 30),
(3632, 'pas_aborde', '2026-07-24', 25, 31),
(3633, 'pas_aborde', '2026-07-24', 25, 32),
(3634, 'pas_aborde', '2026-07-24', 25, 33),
(3635, 'pas_aborde', '2026-07-24', 25, 34),
(3636, 'pas_aborde', '2026-07-24', 25, 35),
(3637, 'pas_aborde', '2026-07-24', 25, 36),
(3638, 'pas_aborde', '2026-07-24', 25, 37),
(3639, 'pas_aborde', '2026-07-24', 25, 38),
(3640, 'pas_aborde', '2026-07-24', 25, 39),
(3641, 'pas_aborde', '2026-07-24', 25, 40),
(3642, 'pas_aborde', '2026-07-24', 25, 41),
(3643, 'pas_aborde', '2026-07-24', 25, 42),
(3644, 'pas_aborde', '2026-07-24', 25, 43),
(3645, 'pas_aborde', '2026-07-24', 25, 44),
(3646, 'pas_aborde', '2026-07-24', 25, 45),
(3647, 'pas_aborde', '2026-07-24', 25, 46),
(3648, 'pas_aborde', '2026-07-24', 25, 47),
(3649, 'pas_aborde', '2026-07-24', 25, 48),
(3650, 'pas_aborde', '2026-07-24', 25, 49),
(3651, 'pas_aborde', '2026-07-24', 25, 50),
(3652, 'pas_aborde', '2026-07-24', 25, 51),
(3653, 'pas_aborde', '2026-07-24', 25, 52),
(3654, 'pas_aborde', '2026-07-24', 25, 53),
(3655, 'pas_aborde', '2026-07-24', 25, 54),
(3656, 'pas_aborde', '2026-07-24', 25, 55),
(3657, 'pas_aborde', '2026-07-24', 25, 56),
(3658, 'pas_aborde', '2026-07-24', 25, 57),
(3659, 'pas_aborde', '2026-07-24', 25, 58),
(3660, 'pas_aborde', '2026-07-24', 25, 59),
(3661, 'pas_aborde', '2026-07-24', 25, 60),
(3662, 'pas_aborde', '2026-07-24', 25, 61),
(3663, 'pas_aborde', '2026-07-24', 25, 62),
(3664, 'pas_aborde', '2026-07-24', 25, 63),
(3665, 'pas_aborde', '2026-07-24', 25, 64),
(3666, 'pas_aborde', '2026-07-24', 25, 65),
(3667, 'pas_aborde', '2026-07-24', 25, 66),
(3668, 'pas_aborde', '2026-07-24', 25, 67),
(3669, 'pas_aborde', '2026-07-24', 25, 68),
(3670, 'pas_aborde', '2026-07-24', 25, 69),
(3671, 'pas_aborde', '2026-07-24', 25, 70),
(3672, 'pas_aborde', '2026-07-24', 25, 71),
(3673, 'pas_aborde', '2026-07-24', 25, 72),
(3674, 'pas_aborde', '2026-07-24', 25, 73),
(3675, 'pas_aborde', '2026-07-24', 25, 74),
(3676, 'pas_aborde', '2026-07-24', 25, 75),
(3677, 'pas_aborde', '2026-07-24', 25, 76),
(3678, 'pas_aborde', '2026-07-24', 25, 77),
(3679, 'pas_aborde', '2026-07-24', 25, 78),
(3680, 'pas_aborde', '2026-07-24', 25, 79),
(3681, 'pas_aborde', '2026-07-24', 25, 80),
(3682, 'pas_aborde', '2026-07-24', 25, 81),
(3683, 'pas_aborde', '2026-07-24', 25, 82),
(3684, 'pas_aborde', '2026-07-24', 25, 83),
(3685, 'pas_aborde', '2026-07-24', 25, 84),
(3686, 'pas_aborde', '2026-07-24', 25, 85),
(3687, 'pas_aborde', '2026-07-24', 25, 86),
(3688, 'pas_aborde', '2026-07-24', 25, 87),
(3689, 'pas_aborde', '2026-07-24', 25, 88),
(3690, 'pas_aborde', '2026-07-24', 25, 89),
(3691, 'pas_aborde', '2026-07-24', 25, 90),
(3692, 'pas_aborde', '2026-07-24', 25, 91),
(3693, 'pas_aborde', '2026-07-24', 25, 92),
(3694, 'pas_aborde', '2026-07-24', 25, 93),
(3695, 'pas_aborde', '2026-07-24', 25, 94),
(3696, 'pas_aborde', '2026-07-24', 25, 95),
(3697, 'pas_aborde', '2026-07-24', 25, 96),
(3698, 'pas_aborde', '2026-07-24', 25, 97),
(3699, 'pas_aborde', '2026-07-24', 25, 98),
(3700, 'pas_aborde', '2026-07-24', 25, 99),
(3701, 'pas_aborde', '2026-07-24', 25, 100),
(3702, 'pas_aborde', '2026-07-24', 25, 101),
(3703, 'pas_aborde', '2026-07-24', 25, 102),
(3704, 'pas_aborde', '2026-07-24', 25, 103),
(3705, 'pas_aborde', '2026-07-24', 25, 104),
(3706, 'pas_aborde', '2026-07-24', 25, 105),
(3707, 'pas_aborde', '2026-07-24', 25, 106),
(3708, 'pas_aborde', '2026-07-24', 25, 107),
(3709, 'pas_aborde', '2026-07-24', 25, 108),
(3710, 'pas_aborde', '2026-07-24', 25, 109),
(3711, 'pas_aborde', '2026-07-24', 25, 110),
(3712, 'pas_aborde', '2026-07-24', 25, 111),
(3713, 'pas_aborde', '2026-07-24', 25, 112),
(3714, 'pas_aborde', '2026-07-24', 25, 113),
(3715, 'pas_aborde', '2026-07-24', 25, 114),
(3716, 'pas_aborde', '2026-07-24', 25, 115),
(3717, 'pas_aborde', '2026-07-24', 25, 116),
(3718, 'pas_aborde', '2026-07-24', 25, 117),
(3719, 'pas_aborde', '2026-07-24', 25, 118),
(3720, 'pas_aborde', '2026-07-24', 25, 119),
(3721, 'pas_aborde', '2026-07-24', 25, 120),
(3722, 'pas_aborde', '2026-07-24', 25, 121),
(3723, 'pas_aborde', '2026-07-24', 25, 122),
(3724, 'pas_aborde', '2026-07-24', 25, 123),
(3725, 'pas_aborde', '2026-07-24', 25, 124),
(3726, 'pas_aborde', '2026-07-24', 25, 125),
(3727, 'pas_aborde', '2026-07-24', 25, 126),
(3728, 'pas_aborde', '2026-07-24', 25, 127),
(3729, 'pas_aborde', '2026-07-24', 25, 128),
(3730, 'pas_aborde', '2026-07-24', 25, 129),
(3731, 'pas_aborde', '2026-07-24', 25, 130),
(3732, 'pas_aborde', '2026-07-24', 25, 131),
(3733, 'pas_aborde', '2026-07-24', 25, 132),
(3734, 'pas_aborde', '2026-07-24', 25, 133),
(3735, 'pas_aborde', '2026-07-24', 25, 134),
(3736, 'pas_aborde', '2026-07-24', 25, 135),
(3737, 'pas_aborde', '2026-07-24', 25, 136),
(3738, 'pas_aborde', '2026-07-24', 25, 137),
(3739, 'pas_aborde', '2026-07-24', 25, 138),
(3740, 'pas_aborde', '2026-07-24', 25, 139),
(3741, 'pas_aborde', '2026-07-24', 25, 140),
(3742, 'pas_aborde', '2026-07-24', 25, 141),
(3743, 'pas_aborde', '2026-07-24', 25, 142),
(3744, 'pas_aborde', '2026-07-24', 25, 143),
(3745, 'pas_aborde', '2026-07-24', 25, 144),
(3746, 'pas_aborde', '2026-07-24', 25, 145),
(3747, 'pas_aborde', '2026-07-24', 25, 146),
(3748, 'pas_aborde', '2026-07-24', 25, 147),
(3749, 'pas_aborde', '2026-07-24', 25, 148),
(3750, 'pas_aborde', '2026-07-24', 25, 149),
(3751, 'pas_aborde', '2026-07-24', 25, 150),
(3752, 'pas_aborde', '2026-07-24', 25, 151),
(3753, 'pas_aborde', '2026-07-24', 25, 152),
(3754, 'pas_aborde', '2026-07-24', 25, 153),
(3755, 'pas_aborde', '2026-07-24', 25, 154),
(3756, 'pas_aborde', '2026-07-24', 25, 155),
(3757, 'pas_aborde', '2026-07-24', 25, 156),
(3758, 'pas_aborde', '2026-07-24', 25, 157),
(3759, 'pas_aborde', '2026-07-24', 25, 158),
(3760, 'pas_aborde', '2026-07-24', 25, 159),
(3761, 'pas_aborde', '2026-07-24', 25, 160),
(3762, 'pas_aborde', '2026-07-24', 25, 161),
(3763, 'pas_aborde', '2026-07-24', 25, 162),
(3764, 'pas_aborde', '2026-07-24', 25, 163),
(3765, 'pas_aborde', '2026-07-24', 25, 164),
(3766, 'pas_aborde', '2026-07-24', 25, 165),
(3767, 'pas_aborde', '2026-07-24', 25, 166),
(3768, 'pas_aborde', '2026-07-24', 25, 167),
(3769, 'pas_aborde', '2026-07-24', 25, 168),
(3770, 'pas_aborde', '2026-07-24', 25, 169),
(3771, 'pas_aborde', '2026-07-24', 25, 170),
(3772, 'pas_aborde', '2026-07-24', 25, 171),
(3773, 'pas_aborde', '2026-07-24', 25, 172),
(3774, 'pas_aborde', '2026-07-24', 25, 173),
(3775, 'pas_aborde', '2026-07-24', 25, 174),
(3776, 'pas_aborde', '2026-07-24', 25, 175),
(3777, 'pas_aborde', '2026-07-24', 25, 176),
(3778, 'pas_aborde', '2026-07-24', 25, 177),
(3779, 'pas_aborde', '2026-07-24', 25, 178),
(3780, 'pas_aborde', '2026-07-24', 25, 179),
(3781, 'pas_aborde', '2026-07-24', 25, 180),
(3782, 'pas_aborde', '2026-08-31', 26, 1),
(3783, 'pas_aborde', '2026-08-31', 26, 2),
(3784, 'pas_aborde', '2026-08-31', 26, 3),
(3785, 'pas_aborde', '2026-08-31', 26, 4),
(3786, 'pas_aborde', '2026-08-31', 26, 5),
(3787, 'en_cours', '2026-08-31', 26, 6),
(3788, 'en_cours', '2026-08-31', 26, 7),
(3789, 'en_cours', '2026-08-31', 26, 8),
(3790, 'en_cours', '2026-08-31', 26, 9),
(3791, 'en_cours', '2026-08-31', 26, 10),
(3792, 'en_cours', '2026-08-31', 26, 11),
(3793, 'pas_aborde', '2026-08-31', 26, 12),
(3794, 'pas_aborde', '2026-08-31', 26, 13),
(3795, 'en_cours', '2026-08-31', 26, 14),
(3796, 'en_cours', '2026-08-31', 26, 15),
(3797, 'en_cours', '2026-08-31', 26, 16),
(3798, 'en_cours', '2026-08-31', 26, 17),
(3799, 'en_cours', '2026-08-31', 26, 18),
(3800, 'pas_aborde', '2026-08-31', 26, 19),
(3801, 'pas_aborde', '2026-08-31', 26, 20),
(3802, 'pas_aborde', '2026-08-31', 26, 21),
(3803, 'pas_aborde', '2026-08-31', 26, 22),
(3804, 'pas_aborde', '2026-08-31', 26, 23),
(3805, 'pas_aborde', '2026-08-31', 26, 24),
(3806, 'pas_aborde', '2026-08-31', 26, 25),
(3807, 'pas_aborde', '2026-08-31', 26, 26),
(3808, 'pas_aborde', '2026-08-31', 26, 27),
(3809, 'pas_aborde', '2026-08-31', 26, 28),
(3810, 'pas_aborde', '2026-08-31', 26, 29),
(3811, 'pas_aborde', '2026-08-31', 26, 30),
(3812, 'pas_aborde', '2026-08-31', 26, 31),
(3813, 'pas_aborde', '2026-08-31', 26, 32),
(3814, 'pas_aborde', '2026-08-31', 26, 33),
(3815, 'pas_aborde', '2026-08-31', 26, 34),
(3816, 'pas_aborde', '2026-08-31', 26, 35),
(3817, 'pas_aborde', '2026-08-31', 26, 36),
(3818, 'pas_aborde', '2026-08-31', 26, 37),
(3819, 'pas_aborde', '2026-08-31', 26, 38),
(3820, 'pas_aborde', '2026-08-31', 26, 39),
(3821, 'pas_aborde', '2026-08-31', 26, 40),
(3822, 'pas_aborde', '2026-08-31', 26, 41),
(3823, 'pas_aborde', '2026-08-31', 26, 42),
(3824, 'pas_aborde', '2026-08-31', 26, 43),
(3825, 'pas_aborde', '2026-08-31', 26, 44),
(3826, 'pas_aborde', '2026-08-31', 26, 45),
(3827, 'pas_aborde', '2026-08-31', 26, 46),
(3828, 'pas_aborde', '2026-08-31', 26, 47),
(3829, 'pas_aborde', '2026-08-31', 26, 48),
(3830, 'pas_aborde', '2026-08-31', 26, 49),
(3831, 'pas_aborde', '2026-08-31', 26, 50),
(3832, 'pas_aborde', '2026-08-31', 26, 51),
(3833, 'pas_aborde', '2026-08-31', 26, 52),
(3834, 'pas_aborde', '2026-08-31', 26, 53),
(3835, 'pas_aborde', '2026-08-31', 26, 54),
(3836, 'pas_aborde', '2026-08-31', 26, 55),
(3837, 'pas_aborde', '2026-08-31', 26, 56),
(3838, 'pas_aborde', '2026-08-31', 26, 57),
(3839, 'pas_aborde', '2026-08-31', 26, 58),
(3840, 'pas_aborde', '2026-08-31', 26, 59),
(3841, 'pas_aborde', '2026-08-31', 26, 60),
(3842, 'pas_aborde', '2026-08-31', 26, 61),
(3843, 'pas_aborde', '2026-08-31', 26, 62),
(3844, 'pas_aborde', '2026-08-31', 26, 63),
(3845, 'pas_aborde', '2026-08-31', 26, 64),
(3846, 'pas_aborde', '2026-08-31', 26, 65),
(3847, 'pas_aborde', '2026-08-31', 26, 66),
(3848, 'pas_aborde', '2026-08-31', 26, 67),
(3849, 'pas_aborde', '2026-08-31', 26, 68),
(3850, 'pas_aborde', '2026-08-31', 26, 69),
(3851, 'pas_aborde', '2026-08-31', 26, 70),
(3852, 'pas_aborde', '2026-08-31', 26, 71),
(3853, 'pas_aborde', '2026-08-31', 26, 72),
(3854, 'pas_aborde', '2026-08-31', 26, 73),
(3855, 'pas_aborde', '2026-08-31', 26, 74),
(3856, 'pas_aborde', '2026-08-31', 26, 75),
(3857, 'pas_aborde', '2026-08-31', 26, 76),
(3858, 'pas_aborde', '2026-08-31', 26, 77),
(3859, 'pas_aborde', '2026-08-31', 26, 78),
(3860, 'pas_aborde', '2026-08-31', 26, 79),
(3861, 'pas_aborde', '2026-08-31', 26, 80),
(3862, 'pas_aborde', '2026-08-31', 26, 81),
(3863, 'pas_aborde', '2026-08-31', 26, 82),
(3864, 'pas_aborde', '2026-08-31', 26, 83),
(3865, 'pas_aborde', '2026-08-31', 26, 84),
(3866, 'pas_aborde', '2026-08-31', 26, 85),
(3867, 'pas_aborde', '2026-08-31', 26, 86),
(3868, 'pas_aborde', '2026-08-31', 26, 87),
(3869, 'pas_aborde', '2026-08-31', 26, 88),
(3870, 'pas_aborde', '2026-08-31', 26, 89),
(3871, 'pas_aborde', '2026-08-31', 26, 90),
(3872, 'pas_aborde', '2026-08-31', 26, 91),
(3873, 'pas_aborde', '2026-08-31', 26, 92),
(3874, 'pas_aborde', '2026-08-31', 26, 93),
(3875, 'pas_aborde', '2026-08-31', 26, 94),
(3876, 'pas_aborde', '2026-08-31', 26, 95),
(3877, 'pas_aborde', '2026-08-31', 26, 96),
(3878, 'pas_aborde', '2026-08-31', 26, 97),
(3879, 'pas_aborde', '2026-08-31', 26, 98),
(3880, 'pas_aborde', '2026-08-31', 26, 99),
(3881, 'pas_aborde', '2026-08-31', 26, 100),
(3882, 'pas_aborde', '2026-08-31', 26, 101),
(3883, 'pas_aborde', '2026-08-31', 26, 102),
(3884, 'pas_aborde', '2026-08-31', 26, 103),
(3885, 'pas_aborde', '2026-08-31', 26, 104),
(3886, 'pas_aborde', '2026-08-31', 26, 105),
(3887, 'pas_aborde', '2026-08-31', 26, 106),
(3888, 'pas_aborde', '2026-08-31', 26, 107),
(3889, 'pas_aborde', '2026-08-31', 26, 108),
(3890, 'pas_aborde', '2026-08-31', 26, 109),
(3891, 'pas_aborde', '2026-08-31', 26, 110),
(3892, 'pas_aborde', '2026-08-31', 26, 111),
(3893, 'pas_aborde', '2026-08-31', 26, 112),
(3894, 'pas_aborde', '2026-08-31', 26, 113),
(3895, 'pas_aborde', '2026-08-31', 26, 114),
(3896, 'pas_aborde', '2026-08-31', 26, 115),
(3897, 'pas_aborde', '2026-08-31', 26, 116),
(3898, 'pas_aborde', '2026-08-31', 26, 117),
(3899, 'pas_aborde', '2026-08-31', 26, 118),
(3900, 'pas_aborde', '2026-08-31', 26, 119),
(3901, 'pas_aborde', '2026-08-31', 26, 120),
(3902, 'pas_aborde', '2026-08-31', 26, 121),
(3903, 'pas_aborde', '2026-08-31', 26, 122),
(3904, 'pas_aborde', '2026-08-31', 26, 123),
(3905, 'pas_aborde', '2026-08-31', 26, 124),
(3906, 'pas_aborde', '2026-08-31', 26, 125),
(3907, 'pas_aborde', '2026-08-31', 26, 126),
(3908, 'pas_aborde', '2026-08-31', 26, 127),
(3909, 'pas_aborde', '2026-08-31', 26, 128),
(3910, 'pas_aborde', '2026-08-31', 26, 129),
(3911, 'pas_aborde', '2026-08-31', 26, 130),
(3912, 'pas_aborde', '2026-08-31', 26, 131),
(3913, 'pas_aborde', '2026-08-31', 26, 132),
(3914, 'pas_aborde', '2026-08-31', 26, 133),
(3915, 'pas_aborde', '2026-08-31', 26, 134),
(3916, 'pas_aborde', '2026-08-31', 26, 135),
(3917, 'pas_aborde', '2026-08-31', 26, 136),
(3918, 'pas_aborde', '2026-08-31', 26, 137),
(3919, 'pas_aborde', '2026-08-31', 26, 138),
(3920, 'pas_aborde', '2026-08-31', 26, 139),
(3921, 'pas_aborde', '2026-08-31', 26, 140),
(3922, 'pas_aborde', '2026-08-31', 26, 141),
(3923, 'pas_aborde', '2026-08-31', 26, 142),
(3924, 'pas_aborde', '2026-08-31', 26, 143),
(3925, 'pas_aborde', '2026-08-31', 26, 144),
(3926, 'pas_aborde', '2026-08-31', 26, 145),
(3927, 'pas_aborde', '2026-08-31', 26, 146),
(3928, 'pas_aborde', '2026-08-31', 26, 147),
(3929, 'pas_aborde', '2026-08-31', 26, 148),
(3930, 'pas_aborde', '2026-08-31', 26, 149),
(3931, 'pas_aborde', '2026-08-31', 26, 150),
(3932, 'pas_aborde', '2026-08-31', 26, 151),
(3933, 'pas_aborde', '2026-08-31', 26, 152),
(3934, 'pas_aborde', '2026-08-31', 26, 153),
(3935, 'pas_aborde', '2026-08-31', 26, 154),
(3936, 'pas_aborde', '2026-08-31', 26, 155),
(3937, 'pas_aborde', '2026-08-31', 26, 156),
(3938, 'pas_aborde', '2026-08-31', 26, 157),
(3939, 'pas_aborde', '2026-08-31', 26, 158),
(3940, 'pas_aborde', '2026-08-31', 26, 159),
(3941, 'pas_aborde', '2026-08-31', 26, 160),
(3942, 'pas_aborde', '2026-08-31', 26, 161),
(3943, 'pas_aborde', '2026-08-31', 26, 162),
(3944, 'pas_aborde', '2026-08-31', 26, 163),
(3945, 'pas_aborde', '2026-08-31', 26, 164),
(3946, 'pas_aborde', '2026-08-31', 26, 165),
(3947, 'pas_aborde', '2026-08-31', 26, 166),
(3948, 'pas_aborde', '2026-08-31', 26, 167),
(3949, 'pas_aborde', '2026-08-31', 26, 168),
(3950, 'pas_aborde', '2026-08-31', 26, 169),
(3951, 'pas_aborde', '2026-08-31', 26, 170),
(3952, 'pas_aborde', '2026-08-31', 26, 171),
(3953, 'pas_aborde', '2026-08-31', 26, 172),
(3954, 'pas_aborde', '2026-08-31', 26, 173),
(3955, 'pas_aborde', '2026-08-31', 26, 174),
(3956, 'pas_aborde', '2026-08-31', 26, 175),
(3957, 'pas_aborde', '2026-08-31', 26, 176),
(3958, 'pas_aborde', '2026-08-31', 26, 177),
(3959, 'pas_aborde', '2026-08-31', 26, 178),
(3960, 'pas_aborde', '2026-08-31', 26, 179),
(3961, 'pas_aborde', '2026-08-31', 26, 180),
(3962, 'pas_aborde', '2026-09-08', 27, 1),
(3963, 'pas_aborde', '2026-09-08', 27, 2),
(3964, 'pas_aborde', '2026-09-08', 27, 3),
(3965, 'pas_aborde', '2026-09-08', 27, 4),
(3966, 'pas_aborde', '2026-09-08', 27, 5),
(3967, 'pas_aborde', '2026-09-08', 27, 6),
(3968, 'pas_aborde', '2026-09-08', 27, 7),
(3969, 'pas_aborde', '2026-09-08', 27, 8),
(3970, 'pas_aborde', '2026-09-08', 27, 9),
(3971, 'pas_aborde', '2026-09-08', 27, 10),
(3972, 'pas_aborde', '2026-09-08', 27, 11),
(3973, 'pas_aborde', '2026-09-08', 27, 12),
(3974, 'pas_aborde', '2026-09-08', 27, 13),
(3975, 'pas_aborde', '2026-09-08', 27, 14),
(3976, 'pas_aborde', '2026-09-08', 27, 15),
(3977, 'pas_aborde', '2026-09-08', 27, 16),
(3978, 'pas_aborde', '2026-09-08', 27, 17),
(3979, 'pas_aborde', '2026-09-08', 27, 18),
(3980, 'en_cours', '2026-09-08', 27, 19),
(3981, 'pas_aborde', '2026-09-08', 27, 20),
(3982, 'pas_aborde', '2026-09-08', 27, 21),
(3983, 'pas_aborde', '2026-09-08', 27, 22),
(3984, 'pas_aborde', '2026-09-08', 27, 23),
(3985, 'pas_aborde', '2026-09-08', 27, 24),
(3986, 'pas_aborde', '2026-09-08', 27, 25),
(3987, 'pas_aborde', '2026-09-08', 27, 26),
(3988, 'pas_aborde', '2026-09-08', 27, 27),
(3989, 'pas_aborde', '2026-09-08', 27, 28),
(3990, 'pas_aborde', '2026-09-08', 27, 29),
(3991, 'pas_aborde', '2026-09-08', 27, 30),
(3992, 'pas_aborde', '2026-09-08', 27, 31),
(3993, 'pas_aborde', '2026-09-08', 27, 32),
(3994, 'pas_aborde', '2026-09-08', 27, 33),
(3995, 'pas_aborde', '2026-09-08', 27, 34),
(3996, 'pas_aborde', '2026-09-08', 27, 35),
(3997, 'pas_aborde', '2026-09-08', 27, 36),
(3998, 'pas_aborde', '2026-09-08', 27, 37),
(3999, 'pas_aborde', '2026-09-08', 27, 38),
(4000, 'pas_aborde', '2026-09-08', 27, 39),
(4001, 'pas_aborde', '2026-09-08', 27, 40),
(4002, 'pas_aborde', '2026-09-08', 27, 41),
(4003, 'pas_aborde', '2026-09-08', 27, 42),
(4004, 'pas_aborde', '2026-09-08', 27, 43),
(4005, 'pas_aborde', '2026-09-08', 27, 44),
(4006, 'pas_aborde', '2026-09-08', 27, 45),
(4007, 'pas_aborde', '2026-09-08', 27, 46),
(4008, 'pas_aborde', '2026-09-08', 27, 47),
(4009, 'pas_aborde', '2026-09-08', 27, 48),
(4010, 'pas_aborde', '2026-09-08', 27, 49),
(4011, 'pas_aborde', '2026-09-08', 27, 50),
(4012, 'pas_aborde', '2026-09-08', 27, 51),
(4013, 'pas_aborde', '2026-09-08', 27, 52),
(4014, 'pas_aborde', '2026-09-08', 27, 53),
(4015, 'pas_aborde', '2026-09-08', 27, 54),
(4016, 'pas_aborde', '2026-09-08', 27, 55),
(4017, 'pas_aborde', '2026-09-08', 27, 56),
(4018, 'pas_aborde', '2026-09-08', 27, 57),
(4019, 'pas_aborde', '2026-09-08', 27, 58),
(4020, 'pas_aborde', '2026-09-08', 27, 59),
(4021, 'pas_aborde', '2026-09-08', 27, 60),
(4022, 'pas_aborde', '2026-09-08', 27, 61),
(4023, 'pas_aborde', '2026-09-08', 27, 62),
(4024, 'pas_aborde', '2026-09-08', 27, 63),
(4025, 'pas_aborde', '2026-09-08', 27, 64),
(4026, 'pas_aborde', '2026-09-08', 27, 65),
(4027, 'pas_aborde', '2026-09-08', 27, 66),
(4028, 'pas_aborde', '2026-09-08', 27, 67),
(4029, 'pas_aborde', '2026-09-08', 27, 68),
(4030, 'pas_aborde', '2026-09-08', 27, 69),
(4031, 'pas_aborde', '2026-09-08', 27, 70),
(4032, 'pas_aborde', '2026-09-08', 27, 71),
(4033, 'pas_aborde', '2026-09-08', 27, 72),
(4034, 'pas_aborde', '2026-09-08', 27, 73),
(4035, 'pas_aborde', '2026-09-08', 27, 74),
(4036, 'pas_aborde', '2026-09-08', 27, 75),
(4037, 'pas_aborde', '2026-09-08', 27, 76),
(4038, 'pas_aborde', '2026-09-08', 27, 77),
(4039, 'pas_aborde', '2026-09-08', 27, 78),
(4040, 'pas_aborde', '2026-09-08', 27, 79),
(4041, 'pas_aborde', '2026-09-08', 27, 80),
(4042, 'pas_aborde', '2026-09-08', 27, 81),
(4043, 'pas_aborde', '2026-09-08', 27, 82),
(4044, 'pas_aborde', '2026-09-08', 27, 83),
(4045, 'pas_aborde', '2026-09-08', 27, 84),
(4046, 'pas_aborde', '2026-09-08', 27, 85),
(4047, 'pas_aborde', '2026-09-08', 27, 86),
(4048, 'pas_aborde', '2026-09-08', 27, 87),
(4049, 'pas_aborde', '2026-09-08', 27, 88),
(4050, 'pas_aborde', '2026-09-08', 27, 89),
(4051, 'pas_aborde', '2026-09-08', 27, 90),
(4052, 'pas_aborde', '2026-09-08', 27, 91),
(4053, 'pas_aborde', '2026-09-08', 27, 92),
(4054, 'pas_aborde', '2026-09-08', 27, 93),
(4055, 'pas_aborde', '2026-09-08', 27, 94),
(4056, 'pas_aborde', '2026-09-08', 27, 95),
(4057, 'pas_aborde', '2026-09-08', 27, 96),
(4058, 'pas_aborde', '2026-09-08', 27, 97),
(4059, 'pas_aborde', '2026-09-08', 27, 98),
(4060, 'pas_aborde', '2026-09-08', 27, 99),
(4061, 'pas_aborde', '2026-09-08', 27, 100),
(4062, 'pas_aborde', '2026-09-08', 27, 101),
(4063, 'pas_aborde', '2026-09-08', 27, 102),
(4064, 'pas_aborde', '2026-09-08', 27, 103),
(4065, 'pas_aborde', '2026-09-08', 27, 104),
(4066, 'pas_aborde', '2026-09-08', 27, 105),
(4067, 'pas_aborde', '2026-09-08', 27, 106),
(4068, 'pas_aborde', '2026-09-08', 27, 107),
(4069, 'pas_aborde', '2026-09-08', 27, 108),
(4070, 'pas_aborde', '2026-09-08', 27, 109),
(4071, 'pas_aborde', '2026-09-08', 27, 110),
(4072, 'pas_aborde', '2026-09-08', 27, 111),
(4073, 'pas_aborde', '2026-09-08', 27, 112),
(4074, 'pas_aborde', '2026-09-08', 27, 113),
(4075, 'pas_aborde', '2026-09-08', 27, 114),
(4076, 'pas_aborde', '2026-09-08', 27, 115),
(4077, 'pas_aborde', '2026-09-08', 27, 116),
(4078, 'pas_aborde', '2026-09-08', 27, 117),
(4079, 'pas_aborde', '2026-09-08', 27, 118),
(4080, 'pas_aborde', '2026-09-08', 27, 119),
(4081, 'pas_aborde', '2026-09-08', 27, 120),
(4082, 'pas_aborde', '2026-09-08', 27, 121),
(4083, 'pas_aborde', '2026-09-08', 27, 122),
(4084, 'pas_aborde', '2026-09-08', 27, 123),
(4085, 'pas_aborde', '2026-09-08', 27, 124),
(4086, 'pas_aborde', '2026-09-08', 27, 125),
(4087, 'pas_aborde', '2026-09-08', 27, 126),
(4088, 'pas_aborde', '2026-09-08', 27, 127),
(4089, 'pas_aborde', '2026-09-08', 27, 128),
(4090, 'pas_aborde', '2026-09-08', 27, 129),
(4091, 'pas_aborde', '2026-09-08', 27, 130),
(4092, 'pas_aborde', '2026-09-08', 27, 131),
(4093, 'pas_aborde', '2026-09-08', 27, 132),
(4094, 'pas_aborde', '2026-09-08', 27, 133),
(4095, 'pas_aborde', '2026-09-08', 27, 134),
(4096, 'pas_aborde', '2026-09-08', 27, 135),
(4097, 'pas_aborde', '2026-09-08', 27, 136),
(4098, 'pas_aborde', '2026-09-08', 27, 137),
(4099, 'pas_aborde', '2026-09-08', 27, 138),
(4100, 'pas_aborde', '2026-09-08', 27, 139),
(4101, 'pas_aborde', '2026-09-08', 27, 140),
(4102, 'pas_aborde', '2026-09-08', 27, 141),
(4103, 'pas_aborde', '2026-09-08', 27, 142),
(4104, 'pas_aborde', '2026-09-08', 27, 143),
(4105, 'pas_aborde', '2026-09-08', 27, 144),
(4106, 'pas_aborde', '2026-09-08', 27, 145),
(4107, 'pas_aborde', '2026-09-08', 27, 146),
(4108, 'pas_aborde', '2026-09-08', 27, 147),
(4109, 'pas_aborde', '2026-09-08', 27, 148),
(4110, 'pas_aborde', '2026-09-08', 27, 149),
(4111, 'pas_aborde', '2026-09-08', 27, 150),
(4112, 'pas_aborde', '2026-09-08', 27, 151),
(4113, 'pas_aborde', '2026-09-08', 27, 152),
(4114, 'pas_aborde', '2026-09-08', 27, 153),
(4115, 'pas_aborde', '2026-09-08', 27, 154),
(4116, 'pas_aborde', '2026-09-08', 27, 155),
(4117, 'pas_aborde', '2026-09-08', 27, 156),
(4118, 'pas_aborde', '2026-09-08', 27, 157),
(4119, 'pas_aborde', '2026-09-08', 27, 158),
(4120, 'pas_aborde', '2026-09-08', 27, 159),
(4121, 'pas_aborde', '2026-09-08', 27, 160),
(4122, 'pas_aborde', '2026-09-08', 27, 161),
(4123, 'pas_aborde', '2026-09-08', 27, 162),
(4124, 'pas_aborde', '2026-09-08', 27, 163),
(4125, 'pas_aborde', '2026-09-08', 27, 164),
(4126, 'pas_aborde', '2026-09-08', 27, 165),
(4127, 'pas_aborde', '2026-09-08', 27, 166),
(4128, 'pas_aborde', '2026-09-08', 27, 167),
(4129, 'pas_aborde', '2026-09-08', 27, 168),
(4130, 'pas_aborde', '2026-09-08', 27, 169),
(4131, 'pas_aborde', '2026-09-08', 27, 170),
(4132, 'pas_aborde', '2026-09-08', 27, 171),
(4133, 'pas_aborde', '2026-09-08', 27, 172),
(4134, 'pas_aborde', '2026-09-08', 27, 173),
(4135, 'pas_aborde', '2026-09-08', 27, 174),
(4136, 'pas_aborde', '2026-09-08', 27, 175),
(4137, 'pas_aborde', '2026-09-08', 27, 176),
(4138, 'pas_aborde', '2026-09-08', 27, 177),
(4139, 'pas_aborde', '2026-09-08', 27, 178),
(4140, 'pas_aborde', '2026-09-08', 27, 179),
(4141, 'pas_aborde', '2026-09-08', 27, 180),
(4142, 'pas_aborde', '2026-09-16', 28, 1),
(4143, 'pas_aborde', '2026-09-16', 28, 2),
(4144, 'pas_aborde', '2026-09-16', 28, 3),
(4145, 'pas_aborde', '2026-09-16', 28, 4),
(4146, 'pas_aborde', '2026-09-16', 28, 5),
(4147, 'pas_aborde', '2026-09-16', 28, 6),
(4148, 'pas_aborde', '2026-09-16', 28, 7),
(4149, 'pas_aborde', '2026-09-16', 28, 8),
(4150, 'pas_aborde', '2026-09-16', 28, 9),
(4151, 'pas_aborde', '2026-09-16', 28, 10),
(4152, 'pas_aborde', '2026-09-16', 28, 11),
(4153, 'pas_aborde', '2026-09-16', 28, 12),
(4154, 'pas_aborde', '2026-09-16', 28, 13),
(4155, 'pas_aborde', '2026-09-16', 28, 14),
(4156, 'pas_aborde', '2026-09-16', 28, 15),
(4157, 'pas_aborde', '2026-09-16', 28, 16),
(4158, 'pas_aborde', '2026-09-16', 28, 17),
(4159, 'pas_aborde', '2026-09-16', 28, 18),
(4160, 'pas_aborde', '2026-09-16', 28, 19),
(4161, 'pas_aborde', '2026-09-16', 28, 20),
(4162, 'pas_aborde', '2026-09-16', 28, 21),
(4163, 'pas_aborde', '2026-09-16', 28, 22),
(4164, 'pas_aborde', '2026-09-16', 28, 23),
(4165, 'pas_aborde', '2026-09-16', 28, 24),
(4166, 'pas_aborde', '2026-09-16', 28, 25),
(4167, 'pas_aborde', '2026-09-16', 28, 26),
(4168, 'pas_aborde', '2026-09-16', 28, 27),
(4169, 'pas_aborde', '2026-09-16', 28, 28),
(4170, 'pas_aborde', '2026-09-16', 28, 29),
(4171, 'pas_aborde', '2026-09-16', 28, 30),
(4172, 'pas_aborde', '2026-09-16', 28, 31),
(4173, 'pas_aborde', '2026-09-16', 28, 32),
(4174, 'pas_aborde', '2026-09-16', 28, 33),
(4175, 'pas_aborde', '2026-09-16', 28, 34),
(4176, 'pas_aborde', '2026-09-16', 28, 35),
(4177, 'pas_aborde', '2026-09-16', 28, 36),
(4178, 'pas_aborde', '2026-09-16', 28, 37),
(4179, 'pas_aborde', '2026-09-16', 28, 38),
(4180, 'pas_aborde', '2026-09-16', 28, 39),
(4181, 'pas_aborde', '2026-09-16', 28, 40),
(4182, 'pas_aborde', '2026-09-16', 28, 41),
(4183, 'pas_aborde', '2026-09-16', 28, 42),
(4184, 'pas_aborde', '2026-09-16', 28, 43),
(4185, 'pas_aborde', '2026-09-16', 28, 44),
(4186, 'pas_aborde', '2026-09-16', 28, 45),
(4187, 'pas_aborde', '2026-09-16', 28, 46),
(4188, 'pas_aborde', '2026-09-16', 28, 47),
(4189, 'pas_aborde', '2026-09-16', 28, 48),
(4190, 'pas_aborde', '2026-09-16', 28, 49),
(4191, 'pas_aborde', '2026-09-16', 28, 50),
(4192, 'pas_aborde', '2026-09-16', 28, 51),
(4193, 'pas_aborde', '2026-09-16', 28, 52),
(4194, 'pas_aborde', '2026-09-16', 28, 53),
(4195, 'pas_aborde', '2026-09-16', 28, 54),
(4196, 'pas_aborde', '2026-09-16', 28, 55),
(4197, 'pas_aborde', '2026-09-16', 28, 56),
(4198, 'pas_aborde', '2026-09-16', 28, 57),
(4199, 'pas_aborde', '2026-09-16', 28, 58),
(4200, 'pas_aborde', '2026-09-16', 28, 59),
(4201, 'pas_aborde', '2026-09-16', 28, 60),
(4202, 'pas_aborde', '2026-09-16', 28, 61),
(4203, 'pas_aborde', '2026-09-16', 28, 62),
(4204, 'pas_aborde', '2026-09-16', 28, 63),
(4205, 'pas_aborde', '2026-09-16', 28, 64),
(4206, 'pas_aborde', '2026-09-16', 28, 65),
(4207, 'pas_aborde', '2026-09-16', 28, 66),
(4208, 'pas_aborde', '2026-09-16', 28, 67),
(4209, 'pas_aborde', '2026-09-16', 28, 68),
(4210, 'pas_aborde', '2026-09-16', 28, 69),
(4211, 'pas_aborde', '2026-09-16', 28, 70),
(4212, 'pas_aborde', '2026-09-16', 28, 71),
(4213, 'pas_aborde', '2026-09-16', 28, 72),
(4214, 'pas_aborde', '2026-09-16', 28, 73),
(4215, 'pas_aborde', '2026-09-16', 28, 74),
(4216, 'pas_aborde', '2026-09-16', 28, 75),
(4217, 'pas_aborde', '2026-09-16', 28, 76),
(4218, 'pas_aborde', '2026-09-16', 28, 77),
(4219, 'pas_aborde', '2026-09-16', 28, 78),
(4220, 'pas_aborde', '2026-09-16', 28, 79),
(4221, 'pas_aborde', '2026-09-16', 28, 80),
(4222, 'pas_aborde', '2026-09-16', 28, 81),
(4223, 'pas_aborde', '2026-09-16', 28, 82),
(4224, 'pas_aborde', '2026-09-16', 28, 83),
(4225, 'pas_aborde', '2026-09-16', 28, 84),
(4226, 'pas_aborde', '2026-09-16', 28, 85),
(4227, 'pas_aborde', '2026-09-16', 28, 86),
(4228, 'pas_aborde', '2026-09-16', 28, 87),
(4229, 'pas_aborde', '2026-09-16', 28, 88),
(4230, 'pas_aborde', '2026-09-16', 28, 89),
(4231, 'pas_aborde', '2026-09-16', 28, 90),
(4232, 'pas_aborde', '2026-09-16', 28, 91),
(4233, 'pas_aborde', '2026-09-16', 28, 92),
(4234, 'pas_aborde', '2026-09-16', 28, 93),
(4235, 'pas_aborde', '2026-09-16', 28, 94),
(4236, 'pas_aborde', '2026-09-16', 28, 95),
(4237, 'pas_aborde', '2026-09-16', 28, 96),
(4238, 'pas_aborde', '2026-09-16', 28, 97),
(4239, 'pas_aborde', '2026-09-16', 28, 98),
(4240, 'pas_aborde', '2026-09-16', 28, 99),
(4241, 'pas_aborde', '2026-09-16', 28, 100),
(4242, 'pas_aborde', '2026-09-16', 28, 101),
(4243, 'pas_aborde', '2026-09-16', 28, 102),
(4244, 'pas_aborde', '2026-09-16', 28, 103),
(4245, 'pas_aborde', '2026-09-16', 28, 104),
(4246, 'pas_aborde', '2026-09-16', 28, 105),
(4247, 'pas_aborde', '2026-09-16', 28, 106),
(4248, 'pas_aborde', '2026-09-16', 28, 107),
(4249, 'pas_aborde', '2026-09-16', 28, 108),
(4250, 'pas_aborde', '2026-09-16', 28, 109),
(4251, 'pas_aborde', '2026-09-16', 28, 110),
(4252, 'pas_aborde', '2026-09-16', 28, 111),
(4253, 'pas_aborde', '2026-09-16', 28, 112),
(4254, 'pas_aborde', '2026-09-16', 28, 113),
(4255, 'pas_aborde', '2026-09-16', 28, 114),
(4256, 'pas_aborde', '2026-09-16', 28, 115),
(4257, 'pas_aborde', '2026-09-16', 28, 116),
(4258, 'pas_aborde', '2026-09-16', 28, 117),
(4259, 'pas_aborde', '2026-09-16', 28, 118),
(4260, 'pas_aborde', '2026-09-16', 28, 119),
(4261, 'pas_aborde', '2026-09-16', 28, 120),
(4262, 'pas_aborde', '2026-09-16', 28, 121),
(4263, 'pas_aborde', '2026-09-16', 28, 122),
(4264, 'pas_aborde', '2026-09-16', 28, 123),
(4265, 'pas_aborde', '2026-09-16', 28, 124),
(4266, 'pas_aborde', '2026-09-16', 28, 125),
(4267, 'pas_aborde', '2026-09-16', 28, 126),
(4268, 'pas_aborde', '2026-09-16', 28, 127),
(4269, 'pas_aborde', '2026-09-16', 28, 128),
(4270, 'pas_aborde', '2026-09-16', 28, 129),
(4271, 'pas_aborde', '2026-09-16', 28, 130),
(4272, 'pas_aborde', '2026-09-16', 28, 131),
(4273, 'pas_aborde', '2026-09-16', 28, 132),
(4274, 'pas_aborde', '2026-09-16', 28, 133),
(4275, 'pas_aborde', '2026-09-16', 28, 134),
(4276, 'pas_aborde', '2026-09-16', 28, 135),
(4277, 'pas_aborde', '2026-09-16', 28, 136),
(4278, 'pas_aborde', '2026-09-16', 28, 137),
(4279, 'pas_aborde', '2026-09-16', 28, 138),
(4280, 'pas_aborde', '2026-09-16', 28, 139),
(4281, 'pas_aborde', '2026-09-16', 28, 140),
(4282, 'pas_aborde', '2026-09-16', 28, 141),
(4283, 'pas_aborde', '2026-09-16', 28, 142),
(4284, 'pas_aborde', '2026-09-16', 28, 143),
(4285, 'pas_aborde', '2026-09-16', 28, 144),
(4286, 'pas_aborde', '2026-09-16', 28, 145),
(4287, 'pas_aborde', '2026-09-16', 28, 146),
(4288, 'pas_aborde', '2026-09-16', 28, 147),
(4289, 'pas_aborde', '2026-09-16', 28, 148),
(4290, 'pas_aborde', '2026-09-16', 28, 149),
(4291, 'pas_aborde', '2026-09-16', 28, 150),
(4292, 'pas_aborde', '2026-09-16', 28, 151),
(4293, 'pas_aborde', '2026-09-16', 28, 152),
(4294, 'pas_aborde', '2026-09-16', 28, 153),
(4295, 'pas_aborde', '2026-09-16', 28, 154),
(4296, 'pas_aborde', '2026-09-16', 28, 155),
(4297, 'pas_aborde', '2026-09-16', 28, 156),
(4298, 'pas_aborde', '2026-09-16', 28, 157),
(4299, 'pas_aborde', '2026-09-16', 28, 158),
(4300, 'pas_aborde', '2026-09-16', 28, 159),
(4301, 'pas_aborde', '2026-09-16', 28, 160),
(4302, 'pas_aborde', '2026-09-16', 28, 161),
(4303, 'pas_aborde', '2026-09-16', 28, 162),
(4304, 'pas_aborde', '2026-09-16', 28, 163),
(4305, 'pas_aborde', '2026-09-16', 28, 164),
(4306, 'pas_aborde', '2026-09-16', 28, 165),
(4307, 'pas_aborde', '2026-09-16', 28, 166),
(4308, 'pas_aborde', '2026-09-16', 28, 167),
(4309, 'pas_aborde', '2026-09-16', 28, 168),
(4310, 'pas_aborde', '2026-09-16', 28, 169),
(4311, 'pas_aborde', '2026-09-16', 28, 170),
(4312, 'pas_aborde', '2026-09-16', 28, 171),
(4313, 'pas_aborde', '2026-09-16', 28, 172),
(4314, 'pas_aborde', '2026-09-16', 28, 173),
(4315, 'pas_aborde', '2026-09-16', 28, 174),
(4316, 'pas_aborde', '2026-09-16', 28, 175),
(4317, 'pas_aborde', '2026-09-16', 28, 176),
(4318, 'pas_aborde', '2026-09-16', 28, 177),
(4319, 'pas_aborde', '2026-09-16', 28, 178),
(4320, 'pas_aborde', '2026-09-16', 28, 179),
(4321, 'pas_aborde', '2026-09-16', 28, 180);

-- --------------------------------------------------------

--
-- Structure de la table `eleves_souscompetence`
--

CREATE TABLE `eleves_souscompetence` (
  `id` bigint NOT NULL,
  `nom` varchar(255) NOT NULL,
  `statut` varchar(20) NOT NULL,
  `competence_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `mindmap_mindmap`
--

CREATE TABLE `mindmap_mindmap` (
  `id` bigint NOT NULL,
  `title` varchar(200) NOT NULL,
  `data` json NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `mindmap_mindmap`
--

INSERT INTO `mindmap_mindmap` (`id`, `title`, `data`, `created_at`, `updated_at`) VALUES
(2, 'Alcool: le cadre réglementaire', '{\"data\": {\"id\": \"root\", \"link\": \"\", \"note\": \"\", \"topic\": \"Alcool: le cadre réglementaire\", \"children\": [{\"id\": \"node-1788508938943-in8tcg\", \"link\": \"\", \"note\": \"\", \"topic\": \"Les taux\", \"children\": [{\"id\": \"node-1788508995011-ev6tfo\", \"topic\": \"Hors-probatoire\", \"children\": [{\"id\": \"node-1788509150031-hwprwe\", \"topic\": \"0,25 mg/l air\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#00ff2a\"}, {\"id\": \"node-1788509252423-dxwp2w\", \"topic\": \"0,5 g/l sang\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#00ff2a\"}], \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788509043903-aqtijq\", \"topic\": \"Probatoire\", \"children\": [{\"id\": \"node-1788509092299-csjmpe\", \"topic\": \"0,1 mg/l air\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#00ff2a\"}, {\"id\": \"node-1788509059793-c8rzna\", \"topic\": \"0,2 g/l sang\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#00ff2a\"}], \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}], \"expanded\": true, \"direction\": \"right\", \"font-size\": 20, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#f0a119\", \"foreground-color\": \"#fafafa\"}], \"expanded\": true, \"font-size\": 22, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#001a9e\", \"foreground-color\": \"#ffffff\"}, \"meta\": {\"name\": \"Conduct\'Art\", \"version\": \"2.0\"}, \"format\": \"node_tree\"}', '2026-09-04 08:08:03.423465', '2026-09-07 12:20:11.882875'),
(3, 'Alcool: diffusion et élimination', '{\"data\": {\"id\": \"root\", \"link\": \"\", \"note\": \"\", \"topic\": \"Alcool: diffusion et élimination\", \"children\": [{\"id\": \"node-1788784159722-h4os2r\", \"link\": \"\", \"note\": \"\", \"topic\": \"Diffusion\", \"children\": [{\"id\": \"node-1788789412239-7992g2\", \"link\": \"\", \"note\": \"\", \"topic\": \"Système digestif\", \"children\": [{\"id\": \"node-1788789446833-heziwp\", \"link\": \"\", \"note\": \"\", \"topic\": \"Bouche\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789519030-x41zuh\", \"link\": \"\", \"note\": \"\", \"topic\": \"Oesophage\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789537353-bbunha\", \"link\": \"\", \"note\": \"\", \"topic\": \"Estomac\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789563260-c9zhv0\", \"link\": \"\", \"note\": \"\", \"topic\": \"Intestin grêle\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}], \"expanded\": false, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#baf0f7\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789431349-cn341j\", \"link\": \"\", \"note\": \"\", \"topic\": \"Système sanguin\", \"children\": [{\"id\": \"node-1788789595360-a44475\", \"link\": \"\", \"note\": \"\", \"topic\": \"Intestin grêle\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789616015-ythr7w\", \"link\": \"\", \"note\": \"\", \"topic\": \"Foie (veine porte)\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789632116-hzu84z\", \"link\": \"\", \"note\": \"\", \"topic\": \"Coeur droit\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789645195-rmun3i\", \"link\": \"\", \"note\": \"\", \"topic\": \"Poumon\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789651990-mfgfmh\", \"link\": \"\", \"note\": \"\", \"topic\": \"Coeur gauche\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789659994-4oe04r\", \"link\": \"\", \"note\": \"\", \"topic\": \"Cerveau\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789672615-17eiro\", \"link\": \"\", \"note\": \"\", \"topic\": \"Tous les autres organes\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}], \"expanded\": false, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#baf0f7\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789714773-v8jckk\", \"link\": \"\", \"note\": \"\", \"topic\": \"Temps de diffusion\", \"children\": [{\"id\": \"node-1788789776560-ylc8oh\", \"link\": \"\", \"note\": \"\", \"topic\": \"Dès le premier verre\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}, {\"id\": \"node-1788789791314-3fje8l\", \"link\": \"\", \"note\": \"\", \"topic\": \"Une dizaine de minute pour arrivé dans le cerveau\", \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}], \"expanded\": true, \"font-size\": 14, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#ffffff\", \"foreground-color\": \"#1b2a4a\"}], \"expanded\": true, \"direction\": \"right\", \"font-size\": 20, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#d1e0ff\", \"foreground-color\": \"#00030a\"}, {\"id\": \"node-1788784227071-gm5shz\", \"link\": \"\", \"note\": \"\", \"topic\": \"Elimination\", \"expanded\": true, \"direction\": \"left\", \"font-size\": 20, \"font-style\": \"normal\", \"font-weight\": \"normal\", \"background-color\": \"#fbbcbc\", \"foreground-color\": \"#1b2a4a\"}], \"expanded\": true, \"font-size\": 24, \"font-style\": \"normal\", \"font-weight\": \"bold\", \"background-color\": \"#1b2a4a\", \"foreground-color\": \"#ffffff\"}, \"meta\": {\"name\": \"Conduct\'Art\", \"version\": \"2.0\"}, \"format\": \"node_tree\"}', '2026-09-07 12:30:56.279726', '2026-09-07 14:03:49.272871'),
(4, 'Utilisatiotionnelle du véhicule (aspect mécanique)', '{\"data\": {\"id\": \"root\", \"link\": \"\", \"note\": \"\", \"topic\": \"Utilisation rationnelle du véhicule\", \"expanded\": true, \"font-size\": 26, \"font-style\": \"normal\", \"font-weight\": \"bold\", \"background-color\": \"#1b2a4a\", \"foreground-color\": \"#ffffff\"}, \"meta\": {\"name\": \"Conduct\'Art\", \"version\": \"2.0\"}, \"format\": \"node_tree\"}', '2026-09-09 08:47:16.207260', '2026-09-09 08:47:16.215098');

-- --------------------------------------------------------

--
-- Structure de la table `themes_categorie`
--

CREATE TABLE `themes_categorie` (
  `id` bigint NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `themes_categorie`
--

INSERT INTO `themes_categorie` (`id`, `name`) VALUES
(4, 'Circulation'),
(17, 'Environnement'),
(7, 'Homme'),
(10, 'Partage social'),
(8, 'Psychoactif'),
(5, 'Reglementation'),
(6, 'Signalisation'),
(1, 'Véhicule'),
(9, 'Vitesse');

-- --------------------------------------------------------

--
-- Structure de la table `themes_chapitre`
--

CREATE TABLE `themes_chapitre` (
  `id` bigint NOT NULL,
  `numero` int UNSIGNED NOT NULL,
  `titre` varchar(255) NOT NULL,
  `titre_parent_id` bigint DEFAULT NULL
) ;

--
-- Déchargement des données de la table `themes_chapitre`
--

INSERT INTO `themes_chapitre` (`id`, `numero`, `titre`, `titre_parent_id`) VALUES
(1, 1, 'Responsabilités pénales', 2),
(2, 1, 'Définitons', 1),
(3, 3, 'Conduite sous l\'influence de l\'alcool', 6),
(4, 3, 'Vitesses', 5);

-- --------------------------------------------------------

--
-- Structure de la table `themes_contentblock`
--

CREATE TABLE `themes_contentblock` (
  `id` bigint NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `texte` longtext,
  `image` varchar(100) DEFAULT NULL,
  `ordre` int UNSIGNED NOT NULL,
  `theme_id` bigint NOT NULL
) ;

-- --------------------------------------------------------

--
-- Structure de la table `themes_livre`
--

CREATE TABLE `themes_livre` (
  `id` bigint NOT NULL,
  `numero` int UNSIGNED NOT NULL,
  `titre` varchar(255) NOT NULL
) ;

--
-- Déchargement des données de la table `themes_livre`
--

INSERT INTO `themes_livre` (`id`, `numero`, `titre`) VALUES
(1, 1, 'Dispositions générales'),
(2, 2, 'Le conducteur'),
(3, 3, 'Le véhicule'),
(4, 4, 'L\'usage des voies');

-- --------------------------------------------------------

--
-- Structure de la table `themes_reglementation`
--

CREATE TABLE `themes_reglementation` (
  `id` bigint NOT NULL,
  `lettre` varchar(1) NOT NULL,
  `numero_article` varchar(10) NOT NULL,
  `date_version` date NOT NULL,
  `contenu` longtext NOT NULL,
  `amende` longtext,
  `retrait_points` int UNSIGNED NOT NULL,
  `theme_id` bigint DEFAULT NULL,
  `chapitre_id` bigint DEFAULT NULL
) ;

--
-- Déchargement des données de la table `themes_reglementation`
--

INSERT INTO `themes_reglementation` (`id`, `lettre`, `numero_article`, `date_version`, `contenu`, `amende`, `retrait_points`, `theme_id`, `chapitre_id`) VALUES
(1, 'R', '110-2', '2026-03-30', 'Pour l\'application du présent code, les termes ci-après ont le sens qui leur est donné dans le présent article :\r\n\r\n- agglomération : espace sur lequel sont groupés des immeubles bâtis rapprochés et dont l\'entrée et la sortie sont signalées par des panneaux placés à cet effet le long de la route qui le traverse ou qui le borde ;\r\n\r\n- aire piétonne : section ou ensemble de sections de voies en agglomération, hors routes à grande circulation, constituant une zone affectée à la circulation des piétons de façon temporaire ou permanente. Dans cette zone, sous réserve des dispositions des articles R. 412-43-1 et R. 431-9, seuls les véhicules nécessaires à la desserte interne de la zone sont autorisés à circuler à l\'allure du pas et les piétons sont prioritaires sur ceux-ci. Les entrées et sorties de cette zone sont annoncées par une signalisation.\r\n\r\n- arrêt : immobilisation momentanée d\'un véhicule sur une route durant le temps nécessaire pour permettre la montée ou la descente de personnes, le chargement ou le déchargement du véhicule, le conducteur restant aux commandes de celui-ci ou à proximité pour pouvoir, le cas échéant, le déplacer ;\r\n\r\n- bande cyclable : voie exclusivement réservée aux cycles à deux ou trois roues, aux cyclomobiles légers et aux engins de déplacement personnel motorisés sur une chaussée à plusieurs voies ;\r\n\r\n-bande d\'arrêt d\'urgence : partie d\'un accotement située en bordure de la chaussée et spécialement réalisée pour permettre, en cas de nécessité absolue, l\'arrêt ou le stationnement des véhicules ;\r\n\r\n- bretelle de raccordement autoroutière : route reliant les autoroutes au reste du réseau routier ;\r\n\r\n- carrefour à sens giratoire : place ou carrefour comportant un terre-plein central matériellement infranchissable, ceinturé par une chaussée mise à sens unique par la droite sur laquelle débouchent différentes routes et annoncé par une signalisation spécifique. Toutefois,, les carrefours à sens giratoire peuvent comporter un terre-plein central matériellement franchissable, qui peut être chevauché par les conducteurs lorsque l\'encombrement de leur véhicule rend cette manoeuvre indispensable ;\r\n\r\n- chaussée : partie (s) de la route normalement utilisée (s) pour la circulation des véhicules ;\r\n\r\n- intersection : lieu de jonction ou de croisement à niveau de deux ou plusieurs chaussées, quels que soient le ou les angles des axes de ces chaussées ;\r\n\r\n- piste cyclable : chaussée exclusivement réservée aux cycles à deux ou trois roues, aux cyclomobiles légers et aux engins de déplacement personnel motorisés ;\r\n\r\n- stationnement : immobilisation d\'un véhicule sur la route hors les circonstances caractérisant l\'arrêt ;\r\n\r\n-voie de circulation : subdivision de la chaussée ayant une largeur suffisante pour permettre la circulation d\'une file de véhicules ;\r\n\r\n- voie verte : route exclusivement réservée à la circulation des véhicules non motorisés à l\'exception des engins de déplacement personnel motorisés, des cyclomobiles légers, des piétons et des cavaliers. Par dérogation, les véhicules motorisés mentionnés à l\'article R. 411-3-2 peuvent également être autorisés à y circuler dans les conditions prévues au même article ;\r\n\r\n- zone de rencontre : section ou ensemble de sections de voies en agglomération constituant une zone affectée à la circulation de tous les usagers. Dans cette zone, les piétons sont autorisés à circuler sur la chaussée sans y stationner et bénéficient de la priorité sur les véhicules. La vitesse des véhicules y est limitée à 20 km/ h. Toutes les chaussées sont à double sens pour les cyclistes, les conducteurs de cyclomobiles légers et les conducteurs d\'engins de déplacement personnel motorisés, sauf dispositions différentes prises par l\'autorité investie du pouvoir de police. Les entrées et sorties de cette zone sont annoncées par une signalisation et l\'ensemble de la zone est aménagé de façon cohérente avec la limitation de vitesse applicable.\r\n\r\n- zone 30 : section ou ensemble de sections de voies constituant une zone affectée à la circulation de tous les usagers. Dans cette zone, la vitesse des véhicules est limitée à 30 km/ h. Toutes les chaussées sont à double sens pour les cyclistes, les conducteurs de cyclomobiles légers et les conducteurs d\'engins de déplacement personnel motorisés, sauf dispositions différentes prises par l\'autorité investie du pouvoir de police. Les entrées et sorties de cette zone sont annoncées par une signalisation et l\'ensemble de la zone est aménagé de façon cohérente avec la limitation de vitesse applicable.', '', 0, NULL, 2),
(2, 'L', '413-1', '2026-03-30', 'I. Le fait, pour tout conducteur d\'un véhicule à moteur, de dépasser de 50 kilomètres à l\'heure ou plus la vitesse maximale autorisée est puni de trois mois d\'emprisonnement et de 3 750 euros d\'amende.\r\n\r\nII. Tout conducteur coupable de ce délit encourt également les peines complémentaires suivantes :\r\n1° La confiscation du véhicule dont il s\'est servi pour commettre l\'infraction, s\'il en est le propriétaire. La\r\nconfiscation est obligatoire en cas de récidive ; la juridiction peut toutefois ne pas prononcer cette peine, par une décision spécialement motivée ;\r\n2° La suspension, pour une durée de trois ans au plus, du permis de conduire, cette suspension ne pouvant pas être limitée à la conduite en dehors de l\'activité professionnelle ;\r\n3° L\'interdiction de conduire certains véhicules terrestres à moteur, pour une durée de cinq ans au plus ;\r\n4° L\'obligation d\'accomplir, à ses frais, un stage de sensibilisation à la sécurité routière ;\r\n5° L\'annulation du permis de conduire, avec l\'interdiction de solliciter la délivrance d\'un nouveau permis\r\npendant trois ans au plus.\r\n\r\nIII. Ce délit donne lieu de plein droit à la réduction de la moitié du nombre maximal de points du permis de conduire.\r\n\r\nIV. Dans les conditions prévues aux articles 495-17 à 495-25 du code de procédure pénale, l\'action publique peut être éteinte, y compris en cas de récidive, par le versement d\'une amende forfaitaire d\'un montant de 300 euros.\r\nLe montant de l\'amende forfaitaire minorée est de 250 euros et le montant de l\'amende forfaitaire\r\nmajorée est de 600 euros.', '3750', 6, 57, 4),
(3, 'L', '413-2', '2026-03-30', 'I. Le fait de fabriquer, d\'importer, d\'exporter, d\'exposer, d\'offrir, de mettre en vente, de vendre, de proposer à la location ou d\'inciter à acheter ou à utiliser un appareil, dispositif ou produit de nature ou présenté comme étant de nature à déceler la présence ou perturber le fonctionnement d\'appareils, instruments ou systèmes servant à la constatation des infractions à la législation ou la réglementation de la circulation routière ou de permettre de se soustraire à la constatation desdites infractions est puni de deux ans d\'emprisonnement et de 30 000 euros d\'amende.\r\nII. Cet appareil, ce dispositif ou ce produit est saisi. Lorsque l\'appareil, le dispositif ou le produit est placé,\r\nadapté ou appliqué sur un véhicule, ce véhicule peut également être saisi.', '30 000', 0, 57, 4),
(4, 'L', '413-3', '2026-03-30', 'La tentative des délits prévus par l\'article L. 413-2 est punie des mêmes peines.', '', 0, 57, 4),
(5, 'L', '413-4', '2026-03-30', 'Les personnes physiques coupables des infractions prévues par l\'article L. 413-2 encourent également les\r\npeines complémentaires suivantes :\r\n1° La suspension, pour une durée de trois ans au plus, du permis de conduire ;\r\n2° La confiscation du véhicule, lorsque le dispositif qui a servi ou était destiné à commettre l\'infraction est\r\nplacé, adapté ou appliqué sur un véhicule.\r\nToute condamnation pour le délit prévu à l\'article L. 413-2 donne lieu de plein droit à la confiscation du\r\ndispositif qui a servi ou était destiné à commettre l\'infraction.', '', 0, 57, 4),
(6, 'L', '413-5', '2026-03-30', 'Les personnes morales déclarées responsables pénalement, dans les conditions prévues par l\'article 121-2\r\ndu code pénal, des infractions définies à l\'article L. 413-2 encourent, outre l\'amende suivant les modalités\r\nprévues par l\'article 131-38 du code pénal, les peines prévues par les 4° à 6°, 8° et 9° de l\'article 131-39 du\r\nmême code.', '', 0, 57, 4),
(7, 'R', '413-1', '2026-03-30', 'Lorsqu\'elles sont plus restrictives, les vitesses maximales édictées par l\'autorité investie du pouvoir de police prévalent sur celles autorisées par le présent code.', '', 0, 57, 4),
(8, 'R', '413-2', '2026-03-30', 'I. Hors agglomération, la vitesse des véhicules est limitée à :\r\n1° 130 km/ h sur les autoroutes. Toutefois, lorsqu\'une voirie appartenant au réseau routier national a fait\r\nl\'objet d\'un classement dans la catégorie des autoroutes en application du sixième alinéa de l\'article R.\r\n122-1 du code de la voirie routière, la vitesse maximale autorisée demeure celle fixée antérieurement à ce classement ;\r\n2° 110 km/ h sur les routes à deux chaussées séparées par un terre-plein central ;\r\n3° 80 km/ h sur les autres routes. Toutefois, sur les sections de ces routes comportant au moins deux voies affectées à un même sens de circulation, la vitesse maximale est relevée à 90 km/ h sur ces seules voies. Ces sections font l\'objet d\'une signalisation routière dans les conditions prévues par l\'article R. 411-25.\r\n\r\nII. En cas de pluie ou d\'autres précipitations, ces vitesses maximales sont abaissées à :\r\n1° 110 km/ h sur les sections d\'autoroutes où la limite normale est de 130 km/ h ;\r\n2° 100 km/ h sur les sections d\'autoroutes où cette limite est plus basse ainsi que sur les routes à deux\r\nchaussées séparées par un terre-plein central ;\r\n3° 80 km/ h sur les sections des autres routes mentionnées au 3° du I.\r\n\r\nIII. Les autorités détentrices du pouvoir de police de la circulation compétentes communiquent au ministre chargé de la sécurité routière la liste des sections de routes relevant de leur compétence qui comportent au moins deux voies affectées à un même sens de circulation et sur lesquelles la vitesse maximale est relevée à 90 km/ h en application du 3° du I.', '', 0, 57, 4),
(9, 'L', '234-1', '2026-03-30', 'I. Même en l\'absence de tout signe d\'ivresse manifeste, le fait de conduire un véhicule sous l\'empire d\'un état alcoolique caractérisé par une concentration d\'alcool dans le sang égale ou supérieure à 0,80 gramme par litre ou par une concentration d\'alcool dans l\'air expiré égale ou supérieure à 0,40 milligramme par litre est puni de trois ans d\'emprisonnement et de 9 000 euros d\'amende.\r\n\r\nII. Le fait de conduire un véhicule en état d\'ivresse manifeste est puni des mêmes peines.\r\n\r\nIII. Dans les cas prévus au I et II du présent article, l\'immobilisation peut être prescrite dans les conditions prévues aux articles L. 325-1 à L. 325-3.\r\n\r\nIV. Ces délits donnent lieu de plein droit à la réduction de la moitié du nombre maximal de points du permis de conduire.\r\n\r\nV. Les dispositions du présent article sont applicables à l\'accompagnateur d\'un élève conducteur.', '9 000', 6, 5, 3),
(10, 'R', '413-3', '2026-09-04', 'En agglomération, la vitesse des véhicules est limitée à 50 km/ h.\r\n\r\nToutefois, cette limite peut être relevée à 70 km/ h sur les sections de route où les accès des riverains et les traversées des piétons sont en nombre limité et sont protégés par des dispositifs appropriés. La décision est prise par arrêté de l\'autorité détentrice du pouvoir de police de la circulation, après consultation des autorités gestionnaires de la voie et, s\'il s\'agit d\'une route à grande circulation, après avis conforme du préfet.\r\n\r\nSur le boulevard périphérique de Paris, cette limite est fixée à 70 km/h.', '', 0, 57, 4),
(11, 'R', '413-4', '2026-09-04', 'En cas de visibilité inférieure à 50 mètres, les vitesses maximales sont abaissées à 50 km/h sur l\'ensemble des réseaux routier et autoroutier.', '', 0, 57, 4),
(12, 'R', '413-5', '2026-09-04', 'I. Tout élève conducteur et, pendant le délai probatoire défini à l\'article L223-1, tout conducteur titulaire du permis de conduire est tenu de ne pas dépasser les vitesses maximales suivantes :\r\n\r\n1° 110 km/ h sur les sections d\'autoroutes où la limite normale est de 130 km/ h ;\r\n\r\n2° 100 km/ h sur les sections d\'autoroutes où cette limite est plus basse, ainsi que sur les routes à deux chaussées séparées par un terre-plein central ;\r\n\r\n3° 80 km/ h sur les autres routes.\r\n\r\nII. Tout conducteur mentionné au présent article doit, en circulation, apposer de façon visible, à l\'arrière de son véhicule, un signe distinctif dont les conditions d\'utilisation et le modèle sont fixés par arrêté conjoint du ministre de l\'intérieur et du ministre chargé des transports.\r\n\r\nIII. Le fait, pour tout conducteur, de ne pas respecter l\'obligation de signalisation imposée par le présent article et les dispositions prises pour son application est puni de l\'amende prévue pour les contraventions de la deuxième classe.', '68', 0, 57, 4),
(13, 'R', '413-6', '2026-09-04', 'Les dispositions de l\'article R. 413-5 ne sont pas applicables :\r\n\r\n1° Aux conducteurs qui ont obtenu, après annulation ou perte de validité, un nouveau permis de conduire sans subir l\'épreuve pratique ;\r\n\r\n2° Aux conducteurs des véhicules militaires ;\r\n\r\n3° Aux conducteurs des véhicules des services d\'incendie et de secours et des formations militaires de la sécurité civile.', '', 0, 57, 4),
(14, 'R', '413-7', '2026-09-04', 'La vitesse des véhicules d\'un poids total autorisé en charge inférieur ou égal à 3,5 tonnes et des véhicules de transport en commun, équipés de pneumatiques comportant des crampons antidérapants faisant saillie, est limitée à 90 km/h.\r\n\r\nEn circulation, les conducteurs de ces véhicules doivent apposer, de façon visible, à l\'arrière de leur véhicule, sur la partie inférieure gauche, un disque dont les conditions d\'utilisation et le modèle sont fixés par arrêté du ministre chargé des transports.\r\n\r\nLe fait, pour tout conducteur, de ne pas respecter l\'obligation de signalisation imposée par le présent article et les dispositions prises pour son application est puni de l\'amende prévue pour les contraventions de la deuxième classe.\r\n\r\nLe ministre chargé des transports fixe par arrêté les conditions d\'utilisation des crampons antidérapants des autres véhicules.', '68', 0, 57, 4),
(15, 'R', '413-8', '2026-09-04', 'La vitesse des véhicules dont le poids total autorisé en charge est supérieur à 3,5 tonnes ou des ensembles de véhicules dont le poids total roulant autorisé est supérieur à 3,5 tonnes, à l\'exception des véhicules de transport en commun, est limitée à :\r\n\r\n1° 90 km/h sur les autoroutes ;\r\n\r\n2° 80 km/h sur les routes à caractère prioritaire et signalées comme telles. Toutefois, cette vitesse maximale est relevée à 90 km/h pour les véhicules dont le poids total est inférieur ou égal à 12 tonnes sur les routes à deux chaussées séparées par un terre-plein central ;\r\n\r\n3° 80 km/h sur les autres routes. Toutefois, cette vitesse maximale est abaissée à 60 km/h pour les véhicules articulés ou avec remorque dont le poids total est supérieur à 12 tonnes.\r\n\r\n4° 50 km/h en agglomération. Toutefois, cette vitesse maximale est relevée à 70 km/h sur le boulevard périphérique de Paris.', '', 0, 57, 4),
(16, 'R', '413-8-1', '2026-09-04', 'Toutefois, la vitesse des véhicules visés à l\'article R. 413-8 qui sont destinés au transport de personnes et dont le poids total autorisé en charge est supérieur à 3,5 tonnes et inférieur ou égal à 12 tonnes est limitée à :\r\n\r\n1° 110 km / h sur les autoroutes ;\r\n\r\n2° 100 km / h sur les routes à deux chaussées séparées par un terre-plein central lorsqu\'elles sont à caractère prioritaire et signalées comme telles ;\r\n\r\n3° 80 km / h sur les autres routes.', '', 0, 57, 4);

-- --------------------------------------------------------

--
-- Structure de la table `themes_reglementation_sanctions`
--

CREATE TABLE `themes_reglementation_sanctions` (
  `id` bigint NOT NULL,
  `reglementation_id` bigint NOT NULL,
  `sanction_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `themes_reglementation_sanctions`
--

INSERT INTO `themes_reglementation_sanctions` (`id`, `reglementation_id`, `sanction_id`) VALUES
(1, 2, 8),
(2, 2, 9),
(3, 2, 11),
(4, 2, 13),
(5, 2, 14),
(13, 3, 12),
(7, 3, 16),
(9, 5, 11),
(10, 5, 13),
(8, 5, 16),
(11, 9, 1),
(12, 9, 3);

-- --------------------------------------------------------

--
-- Structure de la table `themes_sanction`
--

CREATE TABLE `themes_sanction` (
  `id` bigint NOT NULL,
  `libelle` varchar(255) NOT NULL,
  `duree` varchar(100) DEFAULT NULL,
  `complementaire` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `themes_sanction`
--

INSERT INTO `themes_sanction` (`id`, `libelle`, `duree`, `complementaire`) VALUES
(1, 'Emprisonnement', '3 ans', 0),
(3, 'Immobilisation', NULL, 0),
(4, 'Suspension du permis de conduire', '5 ans', 1),
(5, 'Annulation', '5 ans', 1),
(6, 'Peine de travail d\'intérêt général', NULL, 1),
(7, 'Peine de jours-amende', NULL, 1),
(8, 'Interdiction de conduire certains véhicules terrestres à moteur', '5 ans', 1),
(9, 'Obligation de stage de sensibilisation', NULL, 1),
(10, 'Interdiction de conduire un véhicule non-équipé d\'un EAD', '5 ans', 1),
(11, 'Confiscation du véhicule', NULL, 1),
(12, 'Emprisonnement', '2 ans', 0),
(13, 'Suspension du permis de conduire', '3 ans', 1),
(14, 'Annulation', '3 ans', 1),
(16, 'Saisie appareil ou véhicule', NULL, 1);

-- --------------------------------------------------------

--
-- Structure de la table `themes_theme`
--

CREATE TABLE `themes_theme` (
  `id` bigint NOT NULL,
  `number` bigint UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `categorie_id` bigint DEFAULT NULL
) ;

--
-- Déchargement des données de la table `themes_theme`
--

INSERT INTO `themes_theme` (`id`, `number`, `title`, `slug`, `categorie_id`) VALUES
(1, 1, 'Aide et assistance à la conduite: définition, rôle et homéostasie du risque', '1_aide-et-assistance', 1),
(2, 2, 'Alcool: diffusion et élimination', '2_alcool-diffusion-elimination', 8),
(3, 3, 'Alcool: effets et accidentologie', '3_alcool-effets-accidentologie', 8),
(4, 4, 'Alcool: évaluation du taux d\'alcool', '4_alcool_evaluation-taux', 8),
(5, 5, 'Alcool: le cadre réglementaire', '5_alcool-cadre-reglementaire', 8),
(6, 6, 'Assurance automobile (rôle, obligatoire et facultative)', '6_assurance-automobile', 5),
(7, 7, 'Circulation en hiver (conduite et préparation d\'un voyage)', '7_circulation-hiver', 4),
(8, 8, 'L\'âge et la conduite (classe d\'âge, sexe, risques)', '8_age-et-conduite', 7),
(9, 9, 'Approche multifactorielle de l\'accident (système HVEO)', '9_approche-multifactorielle-accident', 7),
(10, 10, 'L\'attention du conducteur (vigilance, attention et fatigue', '10_attention-conducteur', 7),
(11, 11, 'L\'autoroute', '11_autoroute', 4),
(12, 12, 'Eco-conduite', '12_eco-conduite', 17),
(13, 13, 'L\'utilisation rationnelle du véhicule (aspect mécanique)', '13_utilisation-rationnelle-vehicule', 17),
(14, 14, 'La communication entre les usagers de la route', '14_communication-usagers-route', 4),
(15, 15, 'La fonction sociale de la réglementation en matière de sécurité routière', '15_fonction-socilae-reglementation-sr', 5),
(16, 16, 'La physique appliquée au véhicule (identification et conséquences)', '16_physique-appliquee-vehicule', 1),
(17, 17, 'La vue du conducteur (fonctionnement de l\'oeil, tache de mariotte, champ visuel, réglementation', '17_vue-conduteur', 7),
(18, 18, 'Le comportement en cas d\'accident', '18_comportement-accident', 5),
(19, 19, 'Le constat amiable', '19_constat-amiable', 4),
(20, 20, 'Le continuum éducatif (formation obligatoire et facultative)', '20_continuum-educatif', 5),
(21, 21, 'Le partage social de la route avec les 2 roues et L5e', '21_partage-social-2-roues', 10),
(22, 22, 'Le partage sociale de la route avec les piétons', '22_partage-social-pietons', 10),
(23, 23, 'le permis à points (rôle et fonctionnement)', '23_pap', 5),
(24, 24, 'Le permis de conduire catégorie B (définition, conditions d\'obtention, probatoire)', '24_permis-B', 5),
(25, 25, 'Le risque routier chez les jeunes de 18 à 24 ans (probatoire, alcool, limitations)', '25_risque-routier-18-24', 7),
(26, 26, 'Le transport d\'une charge en sécurité à l\'aide d\'un véhicule', '25_transport-charge', 5),
(27, 27, 'Les croisements', '27_croisement', 4),
(28, 28, 'Les dépassements', '28_depassement', 4),
(29, 29, 'Les dispositifs de sécurité active (fonction à effet pervers)', '29_dispositif-securite-active', 1),
(30, 30, 'Les distances d\'arrêt', '30_distance_arret', 4),
(31, 31, 'Les documents et équipements obligatoires et facultatifs du véhicule', '31_doc_equipement_vehicule', 5),
(32, 32, 'Les ensembles de véhicules de la catégorie B réglementation, signalisation, comportement', '32_ensemble_vehicule', 1),
(33, 33, 'Les feux obligatoires et facultatifs du véhicule', '33_feux_obligatoires_facultatifs', 1),
(34, 34, 'Les intersections gérées par la signalisation lumineuse', '34_intersections-gerees-signalisation-lumineuse', 4),
(35, 35, 'Les intersections non gérées par la signalisation lumineuse', '35_intersections-non-gerees-signalisation-lumineuse', 4),
(36, 36, 'Les justifications des politiques de sécurité routière', '36_justification-politiques-SR', 5),
(37, 37, 'Les pneus: adhérence, entretien, réglementation', '37_pneus', 1),
(38, 38, 'Les risques liés à la conduite de nuit', '38_conduite-de-nuit', 4),
(39, 39, 'Les risques liés à la conduite par intempérie', '39_conduite-intemperies', 4),
(40, 40, 'Les ronds-points et carrefour à sens giratoire', '40_carrefour-giratoire', 4),
(41, 41, 'Les substances psychoactives (sauf alcool)', '41_substances-psychoactives', 8),
(42, 42, 'Les systèmes de retenue: rôle, réglementation, accidentologie, installation des passagers', '42_systemes-retenues', 1),
(43, 43, 'Les usagers vulnérables', '43_usagers-vulnerables', 10),
(44, 44, 'Les véhicules d\'intérêt général', '44_VIG', 5),
(45, 45, 'Les vérifications de sécurité du véhicule', '45_verifications-securite-vehicule', 1),
(46, 46, 'Les voies réservées', '46_voies-reservees', 4),
(47, 47, 'Le partage social de la route avec les véhicules du groupe lours', '47_partage-social-groupe-lourd', 10),
(48, 48, 'Les passages à niveaux', '48_passages_niveaux', 4),
(49, 49, 'Pressions et influences incitant à une vitesse inadaptée', '49_vitesse-inadaptee', 9),
(50, 50, 'Le permis de conduire : sanctions administratives et pénales', '50_sanctions-permis', 5),
(51, 51, 'La signalisation horizontale', '51_signalisation-horizontale', 6),
(52, 52, 'La signalisation verticale', '52_signalisation-verticale', 6),
(53, 53, 'Stationnement - Arrêt - Immobilisation', '53_arret-stationnement', 4),
(54, 54, 'Surfaces vitrées et rétroviseurs : usagers, description, entretien', '54_surfaces-vitrees-retro', 1),
(55, 55, 'Temps de réaction et distances de sécurité', '55_TR-DS', 4),
(56, 56, 'Vitesse : la signalisation et son rôle', '56_vitesse-signalisation-role', 9),
(57, 57, 'Vitesse: réglementation et sanctions', '57_vitesse-reglementation-sanction', 9);

-- --------------------------------------------------------

--
-- Structure de la table `themes_theme_tags`
--

CREATE TABLE `themes_theme_tags` (
  `id` bigint NOT NULL,
  `theme_id` bigint NOT NULL,
  `categorie_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `themes_titre`
--

CREATE TABLE `themes_titre` (
  `id` bigint NOT NULL,
  `numero` int UNSIGNED NOT NULL,
  `titre` varchar(255) NOT NULL,
  `livre_id` bigint NOT NULL
) ;

--
-- Déchargement des données de la table `themes_titre`
--

INSERT INTO `themes_titre` (`id`, `numero`, `titre`, `livre_id`) VALUES
(1, 1, 'Définitions', 1),
(2, 2, 'Responsabilités', 1),
(3, 3, 'Recherche et constatations des infractions', 1),
(4, 4, 'Dispositions relatives à l\'outre-mer', 1),
(5, 1, 'Dispositons générales', 4),
(6, 3, 'Comportement du conducteur', 2);

-- --------------------------------------------------------

--
-- Structure de la table `trame_pedagogique_competence`
--

CREATE TABLE `trame_pedagogique_competence` (
  `id` bigint NOT NULL,
  `numero` varchar(2) NOT NULL,
  `titre` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `trame_pedagogique_competence`
--

INSERT INTO `trame_pedagogique_competence` (`id`, `numero`, `titre`) VALUES
(1, 'C1', 'Maîtriser le maniement du véhicule dans un trafic faible ou nul'),
(2, 'C2', 'Appréhender la route et circuler dans des conditions normales'),
(3, 'C3', 'Circuler dans des conditions difficiles et partager la route avec les autres usagers'),
(4, 'C4', 'Pratiquer un conduite autonome, sûre et économique');

-- --------------------------------------------------------

--
-- Structure de la table `trame_pedagogique_objectif`
--

CREATE TABLE `trame_pedagogique_objectif` (
  `id` bigint NOT NULL,
  `intitule` varchar(255) NOT NULL,
  `statut` varchar(20) NOT NULL,
  `sous_competence_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `trame_pedagogique_objectif`
--

INSERT INTO `trame_pedagogique_objectif` (`id`, `intitule`, `statut`, `sous_competence_id`) VALUES
(1, 'connaître les principaux organes du véhicules: moteur, transmission, freinage, direction, suspension, fusible', 'pas_aborde', 1),
(2, 'connaître les commandes du véhicule: volant, pédales, levier de vitesses, frein à main', 'pas_aborde', 1),
(3, 'connaître les différents témoins, indicateurs, et commandes (activer et désactiver l\'airbag)', 'pas_aborde', 1),
(4, 'vérifier la propreté, le fonctionnement et l\'état des différents systèmes d\'éclairage ainsi que la propreté et l\'état des rétroviseurs', 'pas_aborde', 1),
(5, 'vérifier l\'état, l\'usure et la pression des pneumatiques', 'pas_aborde', 1),
(6, 'connaître les précautions pour monter dans le véhicule', 'pas_aborde', 2),
(7, 'effectuer le réglage du siège (hauteur, longueur, dossier)', 'pas_aborde', 2),
(8, 'effectuer le réglage du volant (hauteur, profondeur)', 'pas_aborde', 2),
(9, 'effectuer le réglage des rétroviseurs', 'pas_aborde', 2),
(10, 'positionner la ceinture de sécurité', 'pas_aborde', 2),
(11, 'connaître les précautions pour installer des passagers', 'pas_aborde', 2),
(12, 'connaître les précautions pour transporter des bagages', 'pas_aborde', 2),
(13, 'connaître les précautions pour sortir du véhicule', 'pas_aborde', 2),
(14, 'savoir tenir le volant en ligne droite', 'pas_aborde', 3),
(15, 'savoir le tourner sans déplacer les mains sur la couronne', 'pas_aborde', 3),
(16, 'savoir le tourner avec un simple déplacement des mains', 'pas_aborde', 3),
(17, 'savoir le tourner en chevauchant les mains', 'pas_aborde', 3),
(18, 'savoir placer le regard pour maintenir la trajectoire', 'pas_aborde', 3),
(19, 'enlever et remettre l\'antivol de direction', 'pas_aborde', 4),
(20, 'mettre en route le moteur et l\'arrêter', 'pas_aborde', 4),
(21, 'démarrer sur terrain plat', 'pas_aborde', 4),
(22, 'démarrer en descente', 'pas_aborde', 4),
(23, 'démarrer en montée', 'pas_aborde', 4),
(24, 'arrêter la voiture à un endroit précis', 'pas_aborde', 4),
(25, 'identifier les cause d\'un calage et remettre en route rapidement le moteur (après un calage)', 'pas_aborde', 4),
(26, 'doser l\'accélération à diverses allures', 'pas_aborde', 5),
(27, 'doser le freinage à diverse allures', 'pas_aborde', 5),
(28, 'utiliser le frein moteur', 'pas_aborde', 5),
(29, 'connaître le principe de fonctionnement de la boîte de vitesse', 'pas_aborde', 6),
(30, 'manipuler le levier de vitesse', 'pas_aborde', 6),
(31, 'monter les vitesses', 'pas_aborde', 6),
(32, 'rétrograder les vitesse', 'pas_aborde', 6),
(33, 'savoir déplacer le regard afin de maintenir une trajectoire rectiligne', 'pas_aborde', 7),
(34, 'contrôler la direction en fonction de la rotation du volant', 'pas_aborde', 7),
(35, 'adapter l\'allure', 'pas_aborde', 7),
(36, 'adapter la trajectoire', 'pas_aborde', 7),
(37, 'connaître les angles mort', 'pas_aborde', 8),
(38, 'avoir une mobilité du regard', 'pas_aborde', 8),
(39, 'regarder dans les rétroviseurs', 'pas_aborde', 8),
(40, 'faire fonctionner les clignotants, le signal de détresse, les feux de stop par intermittence, les feux et l\'avertisseur sonore', 'pas_aborde', 8),
(41, 'choisir le moment et la façon d\'avertir', 'pas_aborde', 8),
(42, 'Se  positionner correctement: dos, bras, mains, jambes', 'pas_aborde', 9),
(43, 'observer autour de soi', 'pas_aborde', 9),
(44, 'communiquer avec les autres usagers', 'pas_aborde', 9),
(45, 'adapter l\'allure', 'pas_aborde', 9),
(46, 'détecter la signalisation horizontale et verticale', 'pas_aborde', 10),
(47, 'reconnaître et interpréter la signalisation horizontale et verticale', 'pas_aborde', 10),
(48, 'découvrir les indices utiles permettant d\'anticiper', 'pas_aborde', 10),
(49, 'tenir compte des indices utiles', 'pas_aborde', 10),
(50, 'tenir compte des marquages au sol', 'pas_aborde', 11),
(51, 'choisir la voie de circulation', 'pas_aborde', 11),
(52, 'positionner le véhicule en fonction des directions prises', 'pas_aborde', 11),
(53, 'connaître et respecter les affectations de voies réservées et spécialisées', 'pas_aborde', 11),
(54, 'adapter l\'allure en fonction de la signalisation et de la réglementation', 'pas_aborde', 12),
(55, 'adapter l\'allure en fonction de la visibilité et du relief', 'pas_aborde', 12),
(56, 'adapter l\'allure en fonction de la présence d\'autres usagers', 'pas_aborde', 12),
(57, 'adapter l\'allure en fonction des lieux (route, agglo)', 'pas_aborde', 12),
(58, 'adapter l\'allure en fonction des conditions métérologiques', 'pas_aborde', 12),
(59, 'adapter l\'allure en fonction des possibilités du véhicule', 'pas_aborde', 12),
(60, 'adapter l\'allure en fonction de ses capacités', 'pas_aborde', 12),
(61, 'détecter les intersections', 'pas_aborde', 13),
(62, 'identifier le type d\'intersection', 'pas_aborde', 13),
(63, 'évaluer la visibilité', 'pas_aborde', 13),
(64, 'tenir compte des autres usagers, visibles ou non', 'pas_aborde', 13),
(65, 'adapter l\'allure en fonction du régime de priorité, de la visibilité, et de la présence éventuelle d\'usagers', 'pas_aborde', 13),
(66, 'se décider au moment de l\'application des règles de sécurité', 'pas_aborde', 13),
(67, 'observer la signalisation et en tenir compte', 'pas_aborde', 14),
(68, 'observer les autres usagers pour ne pas les gêner ou les surprendre', 'pas_aborde', 14),
(69, 'signaler le changement de direction', 'pas_aborde', 14),
(70, 'positionner le véhicule en fonction de la direction souhaitée', 'pas_aborde', 14),
(71, 'adapter l\'allure et la trajectoire', 'pas_aborde', 14),
(72, 'respecter le régime de priorité', 'pas_aborde', 14),
(73, 'connaître la signalisation spécifique', 'pas_aborde', 15),
(74, 'identifier les 2 types d\'infrastructures', 'pas_aborde', 15),
(75, 'observer les autres usagers pour ne pas les gêner ou les surprendre', 'pas_aborde', 15),
(76, 'signaler les changements de direction', 'pas_aborde', 15),
(77, 'positionner le véhicule en fonction de la direction souhaitée', 'pas_aborde', 15),
(78, 'adapter l\'allure et la trajectoire', 'pas_aborde', 15),
(79, 'respecter le régime de priorité', 'pas_aborde', 15),
(80, 'comprendre la réglementation de l\'arrêt et du stationnement sur route et en agglomération', 'pas_aborde', 16),
(81, 'observer les autres usagers pour ne pas les gêner ou les surprendre', 'pas_aborde', 16),
(82, 'signaler son intention', 'pas_aborde', 16),
(83, 'se ranger en épi en sécurité', 'pas_aborde', 16),
(84, 'se ranger en bataille en sécurité', 'pas_aborde', 16),
(85, 'se ranger en créneau en sécurité', 'pas_aborde', 16),
(86, 'sortir d\'un stationnement en sécurité', 'pas_aborde', 16),
(87, 'comprendre l\'importance des distances de sécurité latérales et longitudinales', 'pas_aborde', 17),
(88, 'évaluer les distances longitudinales existant entre la voiture et celle que l\'on suit ou qu\'on précède', 'pas_aborde', 17),
(89, 'évaluer les distances latérales en circulant, croisant ou dépassant', 'pas_aborde', 17),
(90, 'calculer la distance minimale de sécurité en fonction de la vitesse', 'pas_aborde', 17),
(91, 'respecter, de manière automatisée les distances de sécurité', 'pas_aborde', 17),
(92, 'évaluer le gabarit du véhicule en largeur et en longueur', 'pas_aborde', 18),
(93, 'comprendre la réglementation concernant le croisement', 'pas_aborde', 18),
(94, 'évaluer les difficultés d\'un croisement', 'pas_aborde', 18),
(95, 'croiser dans de bonnes conditions de sécurité', 'pas_aborde', 18),
(96, 'comprendre la réglementation concernant le dépassement', 'pas_aborde', 18),
(97, 'choisir le moment et l\'endroit pour dépasser', 'pas_aborde', 18),
(98, 'utiliser les capacités d\'accélération de la voiture pour dépasser', 'pas_aborde', 18),
(99, 'renoncer au dépassement', 'pas_aborde', 18),
(100, 'faciliter le dépassement', 'pas_aborde', 18),
(101, 'comprendre la signalisation des virages', 'pas_aborde', 19),
(102, 'évaluer les difficultés d\'un virage (rayon, profil, visibilité, état du revêtement)', 'pas_aborde', 19),
(103, 'diriger le regard', 'pas_aborde', 19),
(104, 'adapter l\'allure et la trajectoire (avant, pendant et après le virage)', 'pas_aborde', 19),
(105, 'connaître les risques liés au freinage en virage et à la force centrifuge', 'pas_aborde', 19),
(106, 'connaître les risques liés à l\'échauffement des freins', 'pas_aborde', 19),
(107, 'savoir utiliser le frein moteur', 'pas_aborde', 19),
(108, 'connaître les particularités des piétons', 'pas_aborde', 20),
(109, 'connaître les particularités des véhicules à 2 roues', 'pas_aborde', 20),
(110, 'connaître les particularités des véhicules lents et/ou encombrants', 'pas_aborde', 20),
(111, 'connaître les particularités des véhicules de transport en commun', 'pas_aborde', 20),
(112, 'connaître les particularités des véhicules d\'intérêt général', 'pas_aborde', 20),
(113, 'savoir se comporter avec respect et courtoisie à l\'égard des diverses catégories d\'usagers', 'pas_aborde', 20),
(114, 'observer les autres usagers', 'pas_aborde', 21),
(115, 'évaluer les distances et les vitesses des autres', 'pas_aborde', 21),
(116, 'signaler au moment opportun', 'pas_aborde', 21),
(117, 'contrôler l\'allure', 'pas_aborde', 21),
(118, 'utiliser une voie d\'insertion et/ou une voie d\'entrecroisement en sécurité', 'pas_aborde', 21),
(119, 'sortir d\'une voie rapide en sécurité', 'pas_aborde', 21),
(120, 'comprendre la réglementation concernant la circulation en file', 'pas_aborde', 22),
(121, 'choisir sa file et rester à sa place', 'pas_aborde', 22),
(122, 'maintenir les distances de sécurité', 'pas_aborde', 22),
(123, 'préparer un changement de direction vers la droite ou vers la gauche', 'pas_aborde', 22),
(124, 'détecter les indices permettant de prévoir les mouvements des autres usagers', 'pas_aborde', 22),
(125, 'anticiper pour éviter les changements d\'allure soudains', 'pas_aborde', 22),
(126, 'connaître et comprendre la réglementation de la circulation inter-files', 'pas_aborde', 23),
(127, 'savoir ce positionner pour faciliter cette circulation', 'pas_aborde', 23),
(128, 'savoir détecter les 2 ou 3 roues et assurer une surveillance continue', 'pas_aborde', 23),
(129, 'connaître les risques liés à cette pratique', 'pas_aborde', 23),
(130, 'observer l\'état et la nature du revêtement', 'pas_aborde', 24),
(131, 'prévoir l\'éventualité du verglas et en détecter la présence', 'pas_aborde', 24),
(132, 'comprendre l\'importance des pneus et l\'utilité des équipements spéciaux', 'pas_aborde', 24),
(133, 'adapter l\'allure en fonction de l\'adhérence', 'pas_aborde', 24),
(134, 'comprendre la réglementation concernant l\'utilisation des feux du véhicule', 'pas_aborde', 24),
(135, 'connaître les risques liés à la conduite de nuit', 'pas_aborde', 24),
(136, 'adapter l\'allure à la distance de visibilité', 'pas_aborde', 24),
(137, 'utiliser les feux', 'pas_aborde', 24),
(138, 'connaître et comprendre la signalisation spécifique aux tunnels, ponts, et passages à niveau', 'pas_aborde', 25),
(139, 'connaître les risques à la circulation dans un tunnel (entrée, pendant, sorite) et savoir comment réagir en cas de panne, d\'accident ou d\'incendie', 'pas_aborde', 25),
(140, 'connaître les risques liés à la circulation sur les ponts', 'pas_aborde', 25),
(141, 'connaître les risques liés aux franchissement de passages à niveau', 'pas_aborde', 25),
(142, 'connaître les différentes signalisation de direction', 'pas_aborde', 26),
(143, 'lire et interpréter la signalisation de direction', 'pas_aborde', 26),
(144, 'suivre l\'itinéraire de manière autonome', 'pas_aborde', 26),
(145, 'savoir modifier son itinéraire de façon autonome suite à des bouchons, travaux, ect.', 'pas_aborde', 26),
(146, 'préparer l\'itinéraire (lecture d\'une carte, site internet ...)', 'pas_aborde', 27),
(147, 'prévoir l\'heure de départ, les pauses, les étapes et partir reposer', 'pas_aborde', 27),
(148, 's\'informer sur les conditions de parcours (densité de circulation, conditions météorologiques)', 'pas_aborde', 27),
(149, 'vérifier les éléments de sécurité du véhicule (feux, pneus, freins ...)', 'pas_aborde', 27),
(150, 'paramétrer éventuellement un GPS avant de partir', 'pas_aborde', 27),
(151, 'lire la signalisation de direction', 'pas_aborde', 27),
(152, 'gérer les temps de conduite et les temps de pause lors du voyage', 'pas_aborde', 27),
(153, 'les risques liés à la fatigue', 'pas_aborde', 28),
(154, 'les risques liés à la consommation de produits psychoactifs (alcool, stupéfiants, médicaments)', 'pas_aborde', 28),
(155, 'les risques liés à la vitesse', 'pas_aborde', 28),
(156, 'les risques liés à l\'utilisation du téléphone portable en roulant', 'pas_aborde', 28),
(157, 'les risques liés à l\'habitude (trajets connus)', 'pas_aborde', 28),
(158, 'les précautions à prendre pour chacune des situations à risques', 'pas_aborde', 28),
(159, 'savoir protéger (baliser)', 'pas_aborde', 32),
(160, 'savoir alerter', 'pas_aborde', 32),
(161, 'avoir des notions de secourisme', 'pas_aborde', 32),
(162, 'connaître la réglementation relative au délit de fuite et à la non-assistance à personne en danger', 'pas_aborde', 32),
(163, 'savoir remplir un constat amiable', 'pas_aborde', 32),
(164, 'avoir des notions sur les principales aides à la conduite', 'pas_aborde', 33),
(165, 'comprendre l\'intérêt de l\'utilisation de ces dispositifs', 'pas_aborde', 33),
(166, 'comprendre les limites de ces dispositifs', 'pas_aborde', 33),
(167, 'faire l\'expérience des principales aides à la conduite', 'pas_aborde', 33),
(168, 'savoir trouver les informations relatives à l\'entretien et/ou au dépannage du véhicule', 'pas_aborde', 34),
(169, 'comprendre l\'importance d\'un entretien régulier du véhicule', 'pas_aborde', 34),
(170, 'vérifier les différents niveaux et les compléter éventuellement', 'pas_aborde', 34),
(171, 'savoir quand vérifier et comment ajuster la pressions des mneus', 'pas_aborde', 34),
(172, 'prendre les précautions en cas de panne', 'pas_aborde', 34),
(173, 'effectuer certains dépannages (changement d\'une roue, d\'un fusible, d\'une ampoule, ...)', 'pas_aborde', 34),
(174, 'freiner en situations d\'urgence', 'pas_aborde', 34),
(175, 'dégager une intersections ou un passage à niveau en cas de problème moteur', 'pas_aborde', 34),
(176, 'savoir que faire en cas d\'incendie', 'pas_aborde', 34),
(177, 'comprendre les effets des émissions polluantes (atmosphériques et sonores)', 'pas_aborde', 35),
(178, 'comprendre les avantages de l\'écocoduite', 'pas_aborde', 35),
(179, 'connaître les principes de l\'écoconduite', 'pas_aborde', 35),
(180, 'anticiper les situations de conduite', 'pas_aborde', 35);

-- --------------------------------------------------------

--
-- Structure de la table `trame_pedagogique_souscompetence`
--

CREATE TABLE `trame_pedagogique_souscompetence` (
  `id` bigint NOT NULL,
  `lettre` varchar(1) NOT NULL,
  `titre` varchar(255) NOT NULL,
  `competence_id` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `trame_pedagogique_souscompetence`
--

INSERT INTO `trame_pedagogique_souscompetence` (`id`, `lettre`, `titre`, `competence_id`) VALUES
(1, 'a', 'Connaître les principaux organes et commandes du véhicule, effectuer des vérifications intérieures et extérieures', 1),
(2, 'b', 'Entrer, s\'installer au poste de conduite et en sortir', 1),
(3, 'c', 'Tenir, tourner le volant et maintenir la trajectoire', 1),
(4, 'd', 'Démarrer et s\'arrêter', 1),
(5, 'e', 'Doser l\'accélération et le freinage à diverses allures', 1),
(6, 'f', 'Utiliser la boîte de vitesses', 1),
(7, 'g', 'Diriger la voiture en avant en ligne droite et en courbe en adaptant allure et trajectoire', 1),
(8, 'h', 'Regarder autour de soi et avertir', 1),
(9, 'i', 'Effectuer une marche arrière et un demi-tour en sécurité', 1),
(10, 'a', 'Rechercher la signalisation, les indices utiles et en tenir compte', 2),
(11, 'b', 'Positionner le véhicule sur la chaussée et choisir la voie de circulation', 2),
(12, 'c', 'Adapter l\'allure aux situations', 2),
(13, 'd', 'Détecter, identifier et franchir les intersections suivant le régime de priorité', 2),
(14, 'e', 'Tourner à droite et à gauche en agglomération', 2),
(15, 'f', 'Franchir les ronds-points et les carrefour à sens giratoire', 2),
(16, 'g', 'S\'arrêter et stationner en épi, en bataille et en créneau', 2),
(17, 'a', 'Evaluer et maintenir les distances de sécurité', 3),
(18, 'b', 'Croiser, dépasser et être dépasser', 3),
(19, 'c', 'Passer des virages et conduire en déclivité', 3),
(20, 'd', 'Connaître les caractérisitiques des autres usagers et savoir se comporter à leur égard avec respect et courtoisie', 3),
(21, 'e', 'S\'insérer, circuler et sortir d\'une voir rapide', 3),
(22, 'f', 'Conduire dans une file de véhicule et dans une circulation dense', 3),
(23, 'g', 'Connaître les règles relative à la circulation inter-files des motocyclistes', 3),
(24, 'h', 'Conduire quand l\'adhérence et la visibilité sont réduites', 3),
(25, 'i', 'Conduire à l\'abord et dans la traversée d\'ouvrages routiers tels que les tunnels, les ponts...', 3),
(26, 'a', 'Suivre un itinéraire de manière autonome', 4),
(27, 'b', 'Préparer et effectuer un voyage longue distance en autonomie', 4),
(28, 'c', 'Connaître les principaux facteurs de risques au volant et les recommandations à appliquer', 4),
(32, 'd', 'connaître le comportement à adapter en cas d\'accident: protéger, alerter, secourir', 4),
(33, 'e', 'faire l\'expérience des aides à la conduite du véhicule (régulateur, limiteur de vitesse, ABS, aide à la navigation ...)', 4),
(34, 'f', 'Avoir des notions sur l\'entretien, le dépannage et les situations d\'urgence', 4),
(35, 'g', 'Pratiquer l\'écoconduite', 4);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `account_user`
--
ALTER TABLE `account_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `account_user_groups`
--
ALTER TABLE `account_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `account_user_groups_user_id_group_id_4d09af3e_uniq` (`user_id`,`group_id`),
  ADD KEY `account_user_groups_group_id_6c71f749_fk_auth_group_id` (`group_id`);

--
-- Index pour la table `account_user_user_permissions`
--
ALTER TABLE `account_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `account_user_user_permis_user_id_permission_id_48bdd28b_uniq` (`user_id`,`permission_id`),
  ADD KEY `account_user_user_pe_permission_id_66c44191_fk_auth_perm` (`permission_id`);

--
-- Index pour la table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Index pour la table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Index pour la table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_account_user_id` (`user_id`);

--
-- Index pour la table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Index pour la table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Index pour la table `eleves_competence`
--
ALTER TABLE `eleves_competence`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `eleves_eleve`
--
ALTER TABLE `eleves_eleve`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `eleves_objectif`
--
ALTER TABLE `eleves_objectif`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eleves_objectif_sous_competence_id_8045ab17_fk_eleves_so` (`sous_competence_id`);

--
-- Index pour la table `eleves_progression`
--
ALTER TABLE `eleves_progression`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eleves_progression_eleve_id_936361a7_fk_eleves_eleve_id` (`eleve_id`);

--
-- Index pour la table `eleves_progressionobjectif`
--
ALTER TABLE `eleves_progressionobjectif`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eleves_progressionobjectif_eleve_id_5f93c3d0_fk_eleves_eleve_id` (`eleve_id`),
  ADD KEY `eleves_progressionob_objectif_id_a601f2b0_fk_trame_ped` (`objectif_id`);

--
-- Index pour la table `eleves_souscompetence`
--
ALTER TABLE `eleves_souscompetence`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eleves_souscompetenc_competence_id_50cf8492_fk_eleves_co` (`competence_id`);

--
-- Index pour la table `mindmap_mindmap`
--
ALTER TABLE `mindmap_mindmap`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `themes_categorie`
--
ALTER TABLE `themes_categorie`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `themes_chapitre`
--
ALTER TABLE `themes_chapitre`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `themes_chapitre_titre_parent_id_numero_b63d1bdb_uniq` (`titre_parent_id`,`numero`);

--
-- Index pour la table `themes_contentblock`
--
ALTER TABLE `themes_contentblock`
  ADD PRIMARY KEY (`id`),
  ADD KEY `themes_contentblock_theme_id_850bb4bf_fk_themes_theme_id` (`theme_id`);

--
-- Index pour la table `themes_livre`
--
ALTER TABLE `themes_livre`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`);

--
-- Index pour la table `themes_reglementation`
--
ALTER TABLE `themes_reglementation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `themes_reglementation_theme_id_3ec9002e_fk_themes_theme_id` (`theme_id`),
  ADD KEY `themes_reglementation_chapitre_id_b24e1734_fk_themes_chapitre_id` (`chapitre_id`);

--
-- Index pour la table `themes_reglementation_sanctions`
--
ALTER TABLE `themes_reglementation_sanctions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `themes_reglementation_sa_reglementation_id_sancti_0f0b9839_uniq` (`reglementation_id`,`sanction_id`),
  ADD KEY `themes_reglementatio_sanction_id_5b2beecd_fk_themes_sa` (`sanction_id`);

--
-- Index pour la table `themes_sanction`
--
ALTER TABLE `themes_sanction`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `themes_theme`
--
ALTER TABLE `themes_theme`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `number` (`number`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `themes_theme_categorie_id_faa49949_fk_themes_categorie_id` (`categorie_id`);

--
-- Index pour la table `themes_theme_tags`
--
ALTER TABLE `themes_theme_tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `themes_theme_tags_theme_id_categorie_id_6a48180b_uniq` (`theme_id`,`categorie_id`),
  ADD KEY `themes_theme_tags_categorie_id_6e13bbf4_fk_themes_categorie_id` (`categorie_id`);

--
-- Index pour la table `themes_titre`
--
ALTER TABLE `themes_titre`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `themes_titre_livre_id_numero_8583b3a0_uniq` (`livre_id`,`numero`);

--
-- Index pour la table `trame_pedagogique_competence`
--
ALTER TABLE `trame_pedagogique_competence`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `numero` (`numero`);

--
-- Index pour la table `trame_pedagogique_objectif`
--
ALTER TABLE `trame_pedagogique_objectif`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trame_pedagogique_ob_sous_competence_id_be8dc45c_fk_trame_ped` (`sous_competence_id`);

--
-- Index pour la table `trame_pedagogique_souscompetence`
--
ALTER TABLE `trame_pedagogique_souscompetence`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trame_pedagogique_so_competence_id_23430f84_fk_trame_ped` (`competence_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `account_user`
--
ALTER TABLE `account_user`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `account_user_groups`
--
ALTER TABLE `account_user_groups`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `account_user_user_permissions`
--
ALTER TABLE `account_user_user_permissions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=97;

--
-- AUTO_INCREMENT pour la table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT pour la table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT pour la table `eleves_competence`
--
ALTER TABLE `eleves_competence`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `eleves_eleve`
--
ALTER TABLE `eleves_eleve`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT pour la table `eleves_objectif`
--
ALTER TABLE `eleves_objectif`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `eleves_progression`
--
ALTER TABLE `eleves_progression`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT pour la table `eleves_progressionobjectif`
--
ALTER TABLE `eleves_progressionobjectif`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4322;

--
-- AUTO_INCREMENT pour la table `eleves_souscompetence`
--
ALTER TABLE `eleves_souscompetence`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `mindmap_mindmap`
--
ALTER TABLE `mindmap_mindmap`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `themes_categorie`
--
ALTER TABLE `themes_categorie`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT pour la table `themes_chapitre`
--
ALTER TABLE `themes_chapitre`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `themes_contentblock`
--
ALTER TABLE `themes_contentblock`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `themes_livre`
--
ALTER TABLE `themes_livre`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `themes_reglementation`
--
ALTER TABLE `themes_reglementation`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `themes_reglementation_sanctions`
--
ALTER TABLE `themes_reglementation_sanctions`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `themes_sanction`
--
ALTER TABLE `themes_sanction`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `themes_theme`
--
ALTER TABLE `themes_theme`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `themes_theme_tags`
--
ALTER TABLE `themes_theme_tags`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `themes_titre`
--
ALTER TABLE `themes_titre`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `trame_pedagogique_competence`
--
ALTER TABLE `trame_pedagogique_competence`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `trame_pedagogique_objectif`
--
ALTER TABLE `trame_pedagogique_objectif`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=181;

--
-- AUTO_INCREMENT pour la table `trame_pedagogique_souscompetence`
--
ALTER TABLE `trame_pedagogique_souscompetence`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `account_user_groups`
--
ALTER TABLE `account_user_groups`
  ADD CONSTRAINT `account_user_groups_group_id_6c71f749_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `account_user_groups_user_id_14345e7b_fk_account_user_id` FOREIGN KEY (`user_id`) REFERENCES `account_user` (`id`);

--
-- Contraintes pour la table `account_user_user_permissions`
--
ALTER TABLE `account_user_user_permissions`
  ADD CONSTRAINT `account_user_user_pe_permission_id_66c44191_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `account_user_user_pe_user_id_cc42d270_fk_account_u` FOREIGN KEY (`user_id`) REFERENCES `account_user` (`id`);

--
-- Contraintes pour la table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Contraintes pour la table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Contraintes pour la table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_account_user_id` FOREIGN KEY (`user_id`) REFERENCES `account_user` (`id`);

--
-- Contraintes pour la table `eleves_objectif`
--
ALTER TABLE `eleves_objectif`
  ADD CONSTRAINT `eleves_objectif_sous_competence_id_8045ab17_fk_eleves_so` FOREIGN KEY (`sous_competence_id`) REFERENCES `eleves_souscompetence` (`id`);

--
-- Contraintes pour la table `eleves_progression`
--
ALTER TABLE `eleves_progression`
  ADD CONSTRAINT `eleves_progression_eleve_id_936361a7_fk_eleves_eleve_id` FOREIGN KEY (`eleve_id`) REFERENCES `eleves_eleve` (`id`);

--
-- Contraintes pour la table `eleves_progressionobjectif`
--
ALTER TABLE `eleves_progressionobjectif`
  ADD CONSTRAINT `eleves_progressionob_objectif_id_a601f2b0_fk_trame_ped` FOREIGN KEY (`objectif_id`) REFERENCES `trame_pedagogique_objectif` (`id`),
  ADD CONSTRAINT `eleves_progressionobjectif_eleve_id_5f93c3d0_fk_eleves_eleve_id` FOREIGN KEY (`eleve_id`) REFERENCES `eleves_eleve` (`id`);

--
-- Contraintes pour la table `eleves_souscompetence`
--
ALTER TABLE `eleves_souscompetence`
  ADD CONSTRAINT `eleves_souscompetenc_competence_id_50cf8492_fk_eleves_co` FOREIGN KEY (`competence_id`) REFERENCES `eleves_competence` (`id`);

--
-- Contraintes pour la table `themes_chapitre`
--
ALTER TABLE `themes_chapitre`
  ADD CONSTRAINT `themes_chapitre_titre_parent_id_26b2f63b_fk_themes_titre_id` FOREIGN KEY (`titre_parent_id`) REFERENCES `themes_titre` (`id`);

--
-- Contraintes pour la table `themes_contentblock`
--
ALTER TABLE `themes_contentblock`
  ADD CONSTRAINT `themes_contentblock_theme_id_850bb4bf_fk_themes_theme_id` FOREIGN KEY (`theme_id`) REFERENCES `themes_theme` (`id`);

--
-- Contraintes pour la table `themes_reglementation`
--
ALTER TABLE `themes_reglementation`
  ADD CONSTRAINT `themes_reglementation_chapitre_id_b24e1734_fk_themes_chapitre_id` FOREIGN KEY (`chapitre_id`) REFERENCES `themes_chapitre` (`id`),
  ADD CONSTRAINT `themes_reglementation_theme_id_3ec9002e_fk_themes_theme_id` FOREIGN KEY (`theme_id`) REFERENCES `themes_theme` (`id`);

--
-- Contraintes pour la table `themes_reglementation_sanctions`
--
ALTER TABLE `themes_reglementation_sanctions`
  ADD CONSTRAINT `themes_reglementatio_reglementation_id_486fdbf0_fk_themes_re` FOREIGN KEY (`reglementation_id`) REFERENCES `themes_reglementation` (`id`),
  ADD CONSTRAINT `themes_reglementatio_sanction_id_5b2beecd_fk_themes_sa` FOREIGN KEY (`sanction_id`) REFERENCES `themes_sanction` (`id`);

--
-- Contraintes pour la table `themes_theme`
--
ALTER TABLE `themes_theme`
  ADD CONSTRAINT `themes_theme_categorie_id_faa49949_fk_themes_categorie_id` FOREIGN KEY (`categorie_id`) REFERENCES `themes_categorie` (`id`);

--
-- Contraintes pour la table `themes_theme_tags`
--
ALTER TABLE `themes_theme_tags`
  ADD CONSTRAINT `themes_theme_tags_categorie_id_6e13bbf4_fk_themes_categorie_id` FOREIGN KEY (`categorie_id`) REFERENCES `themes_categorie` (`id`),
  ADD CONSTRAINT `themes_theme_tags_theme_id_9bf3b86f_fk_themes_theme_id` FOREIGN KEY (`theme_id`) REFERENCES `themes_theme` (`id`);

--
-- Contraintes pour la table `themes_titre`
--
ALTER TABLE `themes_titre`
  ADD CONSTRAINT `themes_titre_livre_id_e961aba2_fk_themes_livre_id` FOREIGN KEY (`livre_id`) REFERENCES `themes_livre` (`id`);

--
-- Contraintes pour la table `trame_pedagogique_objectif`
--
ALTER TABLE `trame_pedagogique_objectif`
  ADD CONSTRAINT `trame_pedagogique_ob_sous_competence_id_be8dc45c_fk_trame_ped` FOREIGN KEY (`sous_competence_id`) REFERENCES `trame_pedagogique_souscompetence` (`id`);

--
-- Contraintes pour la table `trame_pedagogique_souscompetence`
--
ALTER TABLE `trame_pedagogique_souscompetence`
  ADD CONSTRAINT `trame_pedagogique_so_competence_id_23430f84_fk_trame_ped` FOREIGN KEY (`competence_id`) REFERENCES `trame_pedagogique_competence` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
