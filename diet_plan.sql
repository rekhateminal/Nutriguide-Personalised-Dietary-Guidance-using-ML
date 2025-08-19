-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 09, 2024 at 11:24 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `diet_plan`
--

-- --------------------------------------------------------

--
-- Table structure for table `bmidata`
--

CREATE TABLE `bmidata` (
  `id` int(255) NOT NULL,
  `user_id` int(255) NOT NULL,
  `age` int(200) NOT NULL,
  `gender` int(6) NOT NULL,
  `height` float NOT NULL,
  `weight` float NOT NULL,
  `goal` varchar(50) NOT NULL,
  `health` varchar(255) NOT NULL,
  `bmi` float NOT NULL,
  `predict` varchar(200) NOT NULL,
  `date` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `calories_needed` varchar(200) NOT NULL,
  `protein_needed` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bmidata`
--

INSERT INTO `bmidata` (`id`, `user_id`, `age`, `gender`, `height`, `weight`, `goal`, `health`, `bmi`, `predict`, `date`, `calories_needed`, `protein_needed`) VALUES
(4, 11, 24, 0, 5.4, 62, '0', 'none', 22.8862, 'Maintain Weight', '2024-08-28 13:03:54.126884', '', ''),
(5, 11, 21, 1, 6, 45, '0', 'none', 13.4549, 'Gain Weight', '2024-08-28 15:15:24.423085', '', ''),
(6, 11, 40, 1, 5.5, 45, '0', 'none', 16.0124, 'Gain Weight', '2024-08-30 11:52:53.548295', '', ''),
(7, 11, 30, 1, 5.5, 120, '0', 'bp', 42.6998, 'Lose Weight', '2024-09-02 18:54:06.153485', '', ''),
(8, 11, 25, 1, 5.5, 110, '0', 'none', 39.1415, 'Lose Weight', '2024-09-04 10:36:17.447090', '', ''),
(9, 11, 30, 1, 5.5, 46, '1', 'none', 16.3683, 'Gain Weight', '2024-09-05 13:50:42.183866', '', ''),
(10, 11, 29, 1, 5.5, 45, '1', 'none', 16.0124, 'Gain Weight', '2024-09-05 13:55:18.277613', '', ''),
(11, 11, 25, 1, 6, 50, '0', 'none', 14.9499, 'Gain Weight', '2024-09-06 10:41:00.381621', '', ''),
(12, 11, 40, 1, 5, 90, '0', 'none', 38.7501, 'Lose Weight', '2024-09-06 11:07:15.884573', '1350', '72'),
(13, 11, 50, 1, 5, 80, '0', 'sugar', 34.4445, 'Lose Weight', '2024-09-06 11:36:12.099088', '1200', '64'),
(14, 11, 60, 1, 6, 40, '0', 'none', 11.9599, 'Gain Weight', '2024-09-06 13:12:33.087393', '600', '32'),
(15, 11, 31, 0, 5.3, 40, '0', 'none', 15.3277, 'Gain Weight', '2024-09-06 14:22:10.400084', '600', '32'),
(16, 11, 45, 1, 5, 99, '0', 'none', 42.6251, 'Lose Weight', '2024-09-09 10:59:44.408852', '1485', '79.2');

-- --------------------------------------------------------

--
-- Table structure for table `dietplan`
--

CREATE TABLE `dietplan` (
  `Food Item` varchar(200) NOT NULL,
  `Food Type` varchar(200) NOT NULL,
  `Category` varchar(200) NOT NULL,
  `Meal Time` varchar(200) NOT NULL,
  `Calories` int(200) NOT NULL,
  `Sugar` varchar(200) NOT NULL,
  `BP` varchar(200) NOT NULL,
  `Heart Disease` varchar(200) NOT NULL,
  `Asthma` varchar(200) NOT NULL,
  `Allergy` varchar(200) NOT NULL,
  `Cholesterol` varchar(200) NOT NULL,
  `Thyroid` varchar(200) NOT NULL,
  `All` varchar(200) NOT NULL,
  `None` varchar(200) NOT NULL,
  `id` int(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dietplan`
--

INSERT INTO `dietplan` (`Food Item`, `Food Type`, `Category`, `Meal Time`, `Calories`, `Sugar`, `BP`, `Heart Disease`, `Asthma`, `Allergy`, `Cholesterol`, `Thyroid`, `All`, `None`, `id`) VALUES
('Apple', 'Fruit', 'Vegetarian', 'Snack', 52, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 1),
('Banana', 'Fruit', 'Vegetarian', 'Snack', 89, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 2),
('Broccoli', 'Vegetable', 'Vegetarian', 'Lunch', 55, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 3),
('Chicken Breast', 'Meat', 'Non-Vegetarian', 'Lunch', 165, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 4),
('Almonds', 'Nuts', 'Vegetarian', 'Snack', 579, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 5),
('Salmon', 'Fish', 'Non-Vegetarian', 'Dinner', 208, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 6),
('Oats', 'Grain', 'Vegetarian', 'Breakfast', 389, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 7),
('Avocado', 'Fruit', 'Vegetarian', 'Snack', 160, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 8),
('Chocolate Cake', 'Dessert', 'Vegetarian', 'Dessert', 300, 'No', 'No', 'No', 'Yes', 'No', 'No', 'No', 'No', 'Yes', 9),
('Tofu', 'Protein', 'Vegan', 'Lunch', 76, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 10),
('Apple', 'Fruit', 'Vegetarian', 'Snack', 52, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 11),
('Banana', 'Fruit', 'Vegetarian', 'Snack', 89, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 12),
('Broccoli', 'Vegetable', 'Vegetarian', 'Lunch', 55, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 13),
('Chicken Breast', 'Meat', 'Non-Vegetarian', 'Lunch', 165, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 14),
('Almonds', 'Nuts', 'Vegetarian', 'Snack', 579, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 15),
('Salmon', 'Fish', 'Non-Vegetarian', 'Dinner', 208, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 16),
('Oats', 'Grain', 'Vegetarian', 'Breakfast', 389, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 17),
('Avocado', 'Fruit', 'Vegetarian', 'Snack', 160, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 18),
('Chocolate Cake', 'Dessert', 'Vegetarian', 'Dessert', 300, 'No', 'No', 'No', 'Yes', 'No', 'No', 'No', 'No', 'Yes', 19),
('Tofu', 'Protein', 'Vegan', 'Lunch', 76, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 20),
('Apple', 'Fruit', 'Vegetarian', 'Snack', 52, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 21),
('Banana', 'Fruit', 'Vegetarian', 'Snack', 89, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 22),
('Broccoli', 'Vegetable', 'Vegetarian', 'Lunch', 55, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 23),
('Chicken Breast', 'Meat', 'Non-Vegetarian', 'Lunch', 165, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 24),
('Almonds', 'Nuts', 'Vegetarian', 'Snack', 579, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 25),
('Salmon', 'Fish', 'Non-Vegetarian', 'Dinner', 208, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 26),
('Oats', 'Grain', 'Vegetarian', 'Breakfast', 389, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 27),
('Avocado', 'Fruit', 'Vegetarian', 'Snack', 160, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 28),
('Chocolate Cake', 'Dessert', 'Vegetarian', 'Dessert', 300, 'No', 'No', 'No', 'Yes', 'No', 'No', 'No', 'No', 'Yes', 29),
('Tofu', 'Protein', 'Vegan', 'Lunch', 76, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 30),
('Apple', 'Fruit', 'Vegetarian', 'Snack', 52, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 31),
('Banana', 'Fruit', 'Vegetarian', 'Snack', 89, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 32),
('Broccoli', 'Vegetable', 'Vegetarian', 'Lunch', 55, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 33),
('Chicken Breast', 'Meat', 'Non-Vegetarian', 'Lunch', 165, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 34),
('Almonds', 'Nuts', 'Vegetarian', 'Snack', 579, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 35),
('Salmon', 'Fish', 'Non-Vegetarian', 'Dinner', 208, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 36),
('Oats', 'Grain', 'Vegetarian', 'Breakfast', 389, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 37),
('Avocado', 'Fruit', 'Vegetarian', 'Snack', 160, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 38),
('Chocolate Cake', 'Dessert', 'Vegetarian', 'Dessert', 300, 'No', 'No', 'No', 'Yes', 'No', 'No', 'No', 'No', 'Yes', 39),
('Tofu', 'Protein', 'Vegan', 'Lunch', 76, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 40),
('Apple', 'Fruit', 'Vegetarian', 'Snack', 52, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 41),
('Banana', 'Fruit', 'Vegetarian', 'Snack', 89, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 42),
('Broccoli', 'Vegetable', 'Vegetarian', 'Lunch', 55, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 43),
('Chicken Breast', 'Meat', 'Non-Vegetarian', 'Lunch', 165, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 44),
('Almonds', 'Nuts', 'Vegetarian', 'Snack', 579, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 45),
('Salmon', 'Fish', 'Non-Vegetarian', 'Dinner', 208, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 46),
('Oats', 'Grain', 'Vegetarian', 'Breakfast', 389, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 47),
('Avocado', 'Fruit', 'Vegetarian', 'Snack', 160, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 48),
('Chocolate Cake', 'Dessert', 'Vegetarian', 'Dessert', 300, 'No', 'No', 'No', 'Yes', 'No', 'No', 'No', 'No', 'Yes', 49),
('Tofu', 'Protein', 'Vegan', 'Lunch', 76, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 50),
('Apple', 'Fruit', 'Vegetarian', 'Snack', 52, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 51),
('Banana', 'Fruit', 'Vegetarian', 'Snack', 89, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 52),
('Broccoli', 'Vegetable', 'Vegetarian', 'Lunch', 55, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 53),
('Chicken Breast', 'Meat', 'Non-Vegetarian', 'Lunch', 165, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 54),
('Almonds', 'Nuts', 'Vegetarian', 'Snack', 579, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 55),
('Salmon', 'Fish', 'Non-Vegetarian', 'Dinner', 208, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 56),
('Oats', 'Grain', 'Vegetarian', 'Breakfast', 389, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 57),
('Avocado', 'Fruit', 'Vegetarian', 'Snack', 160, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 58),
('Chocolate Cake', 'Dessert', 'Vegetarian', 'Dessert', 300, 'No', 'No', 'No', 'Yes', 'No', 'No', 'No', 'No', 'Yes', 59),
('Tofu', 'Protein', 'Vegan', 'Lunch', 76, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 60),
('Apple', 'Fruit', 'Vegetarian', 'Snack', 52, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 61),
('Banana', 'Fruit', 'Vegetarian', 'Snack', 89, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 62),
('Broccoli', 'Vegetable', 'Vegetarian', 'Lunch', 55, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 63),
('Chicken Breast', 'Meat', 'Non-Vegetarian', 'Lunch', 165, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 64),
('Almonds', 'Nuts', 'Vegetarian', 'Snack', 579, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 65),
('Salmon', 'Fish', 'Non-Vegetarian', 'Dinner', 208, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 66),
('Oats', 'Grain', 'Vegetarian', 'Breakfast', 389, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 67),
('Avocado', 'Fruit', 'Vegetarian', 'Snack', 160, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 68),
('Chocolate Cake', 'Dessert', 'Vegetarian', 'Dessert', 300, 'No', 'No', 'No', 'Yes', 'No', 'No', 'No', 'No', 'Yes', 69),
('Tofu', 'Protein', 'Vegan', 'Lunch', 76, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 70),
('Apple', 'Fruit', 'Vegetarian', 'Snack', 52, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 71),
('Banana', 'Fruit', 'Vegetarian', 'Snack', 89, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 72),
('Broccoli', 'Vegetable', 'Vegetarian', 'Lunch', 55, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 73),
('Chicken Breast', 'Meat', 'Non-Vegetarian', 'Lunch', 165, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 74),
('Almonds', 'Nuts', 'Vegetarian', 'Snack', 579, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 75),
('Salmon', 'Fish', 'Non-Vegetarian', 'Dinner', 208, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 76),
('Oats', 'Grain', 'Vegetarian', 'Breakfast', 389, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 77),
('Avocado', 'Fruit', 'Vegetarian', 'Snack', 160, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 78),
('Chocolate Cake', 'Dessert', 'Vegetarian', 'Dessert', 300, 'No', 'No', 'No', 'Yes', 'No', 'No', 'No', 'No', 'Yes', 79),
('Tofu', 'Protein', 'Vegan', 'Lunch', 76, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 80),
('Apple', 'Fruit', 'Vegetarian', 'Snack', 52, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 81),
('Banana', 'Fruit', 'Vegetarian', 'Snack', 89, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 82),
('Broccoli', 'Vegetable', 'Vegetarian', 'Lunch', 55, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 83),
('Chicken Breast', 'Meat', 'Non-Vegetarian', 'Lunch', 165, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 84),
('Almonds', 'Nuts', 'Vegetarian', 'Snack', 579, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 85),
('Salmon', 'Fish', 'Non-Vegetarian', 'Dinner', 208, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 86),
('Oats', 'Grain', 'Vegetarian', 'Breakfast', 389, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 87),
('Avocado', 'Fruit', 'Vegetarian', 'Snack', 160, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 88),
('Chocolate Cake', 'Dessert', 'Vegetarian', 'Dessert', 300, 'No', 'No', 'No', 'Yes', 'No', 'No', 'No', 'No', 'Yes', 89),
('Tofu', 'Protein', 'Vegan', 'Lunch', 76, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 90),
('Apple', 'Fruit', 'Vegetarian', 'Snack', 52, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 91),
('Banana', 'Fruit', 'Vegetarian', 'Snack', 89, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 92),
('Broccoli', 'Vegetable', 'Vegetarian', 'Lunch', 55, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 93),
('Chicken Breast', 'Meat', 'Non-Vegetarian', 'Lunch', 165, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 94),
('Almonds', 'Nuts', 'Vegetarian', 'Snack', 579, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 95),
('Salmon', 'Fish', 'Non-Vegetarian', 'Dinner', 208, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 96),
('Oats', 'Grain', 'Vegetarian', 'Breakfast', 389, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 97),
('Avocado', 'Fruit', 'Vegetarian', 'Snack', 160, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 98),
('Chocolate Cake', 'Dessert', 'Vegetarian', 'Dessert', 300, 'No', 'No', 'No', 'Yes', 'No', 'No', 'No', 'No', 'Yes', 99),
('Tofu', 'Protein', 'Vegan', 'Lunch', 76, 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'Yes', 'No', 100);

-- --------------------------------------------------------

--
-- Table structure for table `dietplan_new`
--

CREATE TABLE `dietplan_new` (
  `category` varchar(200) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `food_type` varchar(200) NOT NULL,
  `meal_time` varchar(200) NOT NULL,
  `calories` int(11) NOT NULL,
  `protein` varchar(100) NOT NULL,
  `sugar` varchar(100) NOT NULL,
  `bp` varchar(100) NOT NULL,
  `heart_disease` varchar(100) NOT NULL,
  `asthma` varchar(100) NOT NULL,
  `allergy` varchar(100) NOT NULL,
  `cholesterol` varchar(100) NOT NULL,
  `thyroid` varchar(100) NOT NULL,
  `notes` varchar(200) DEFAULT NULL,
  `id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dietplan_new`
--

INSERT INTO `dietplan_new` (`category`, `item_name`, `food_type`, `meal_time`, `calories`, `protein`, `sugar`, `bp`, `heart_disease`, `asthma`, `allergy`, `cholesterol`, `thyroid`, `notes`, `id`) VALUES
('Gain', 'Avocado', 'Fruit', 'Breakfast', 160, '2', '0', 'No', 'Yes', 'No', 'No', 'Low', 'No', 'Good for weight gain; low in sugar', 1),
('Loss', 'Greek Yogurt', 'Dairy', 'Breakfast', 100, '10', '6', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in protein; moderate in sugar', 2),
('Gain', 'Almonds', 'Nut', 'Snack', 575, '21', '2', 'No', 'No', 'No', 'No', 'Moderate', 'No', 'High in calories; low in sugar', 3),
('Loss', 'Carrot Sticks', 'Vegetable', 'Snack', 40, '1', '4', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 4),
('Gain', 'Oatmeal', 'Cereal', 'Breakfast', 150, '5', '1', 'No', 'No', 'No', 'No', 'Low', 'No', 'Good for sustained energy; low in sugar', 5),
('Loss', 'Apple', 'Fruit', 'Snack', 95, '0.5', '19', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in sugar; avoid if sugar-sensitive', 6),
('Gain', 'Chicken Breast', 'Meat', 'Dinner', 165, '31', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in protein; no sugar', 7),
('Loss', 'Spinach', 'Vegetable', 'Salad', 23, '2.9', '0.4', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 8),
('Gain', 'Sweet Potatoes', 'Vegetable', 'Dinner', 103, '2', '7', 'No', 'No', 'No', 'No', 'Low', 'No', 'Moderate in sugar; high in vitamins', 9),
('Loss', 'White Bread', 'Grain', 'Breakfast', 80, '2', '1', 'No', 'No', 'No', 'No', 'Moderate', 'No', 'Low in calories; moderate in sugar', 10),
('Gain', 'Peanut Butter', 'Spread', 'Snack', 190, '8', '3', 'No', 'No', 'No', 'No', 'High', 'No', 'High in calories and protein; moderate sugar', 11),
('Loss', 'Celery Sticks', 'Vegetable', 'Snack', 16, '0.7', '1.2', 'No', 'No', 'No', 'No', 'Low', 'No', 'Very low in calories and sugar', 12),
('Gain', 'Salmon', 'Fish', 'Dinner', 206, '22', '0', 'No', 'No', 'No', 'No', 'Moderate', 'No', 'High in protein; no sugar', 13),
('Loss', 'Grapes', 'Fruit', 'Snack', 70, '0.6', '18', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in sugar; avoid if sugar-sensitive', 14),
('Gain', 'Quinoa', 'Grain', 'Dinner', 222, '8', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'Good protein source; very low in sugar', 15),
('Loss', 'Broccoli', 'Vegetable', 'Dinner', 55, '4', '1.7', 'Yes', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 16),
('Gain', 'Cottage Cheese', 'Dairy', 'Snack', 206, '28', '6', 'Yes', 'No', 'No', 'No', 'Low', 'No', 'High in protein; moderate sugar', 17),
('Loss', 'Zucchini', 'Vegetable', 'Dinner', 33, '1', '2.5', 'No', 'No', 'No', 'No', 'Low', 'No', 'Very low in calories and sugar', 18),
('Gain', 'Beef Steak', 'Meat', 'Dinner', 242, '26', '0', 'No', 'No', 'No', 'No', 'High', 'No', 'High in protein; no sugar', 19),
('Loss', 'Cauliflower', 'Vegetable', 'Dinner', 25, '2', '1.9', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 20),
('Gain', 'Mixed Nuts', 'Nut', 'Snack', 200, '5', '2', 'No', 'No', 'No', 'No', 'High', 'No', 'High in calories; low in sugar', 21),
('Loss', 'Banana', 'Fruit', 'Snack', 105, '1.3', '14', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in sugar; avoid if sugar-sensitive', 22),
('Gain', 'Turkey Breast', 'Meat', 'Dinner', 135, '30', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in protein; no sugar', 23),
('Loss', 'Chickpeas', 'Legume', 'Dinner', 164, '9', '2.6', 'No', 'No', 'No', 'No', 'Low', 'No', 'Moderate in calories and sugar', 24),
('Gain', 'Flaxseeds', 'Seed', 'Snack', 150, '5', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in healthy fats; no sugar', 25),
('Loss', 'Mango', 'Fruit', 'Snack', 99, '0.8', '23', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in sugar; avoid if sugar-sensitive', 26),
('Gain', 'Tofu', 'Legume', 'Meal', 76, '8', '0.3', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in protein; low in sugar', 27),
('Loss', 'Peppers', 'Vegetable', 'Snack', 31, '1', '2.4', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 28),
('Gain', 'Chia Seeds', 'Seed', 'Snack', 138, '4.7', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in fiber and omega-3; no sugar', 29),
('Loss', 'Pineapple', 'Fruit', 'Snack', 82, '0.9', '16', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in sugar; avoid if sugar-sensitive', 30),
('Gain', 'Eggs', 'Dairy', 'Meal', 155, '13', '1.1', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in protein; low in sugar', 31),
('Loss', 'Asparagus', 'Vegetable', 'Dinner', 20, '2.2', '1.2', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 32),
('Gain', 'Edamame', 'Legume', 'Snack', 121, '11', '2', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in protein; low in sugar', 33),
('Loss', 'Orange', 'Fruit', 'Snack', 62, '1.2', '12', 'No', 'No', 'No', 'No', 'Low', 'No', 'Moderate in sugar; avoid if sugar-sensitive', 34),
('Gain', 'Hemp Seeds', 'Seed', 'Snack', 166, '10', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in protein and healthy fats; no sugar', 35),
('Loss', 'Beets', 'Vegetable', 'Dinner', 43, '1.6', '9.2', 'No', 'No', 'No', 'No', 'Low', 'No', 'Moderate in sugar; avoid if sugar-sensitive', 36),
('Gain', 'Seafood Mix', 'Seafood', 'Dinner', 150, '20', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in protein; no sugar', 37),
('Loss', 'Kiwifruit', 'Fruit', 'Snack', 42, '0.8', '8', 'No', 'No', 'No', 'No', 'Low', 'No', 'Moderate in sugar; avoid if sugar-sensitive', 38),
('Gain', 'Walnuts', 'Nut', 'Snack', 185, '4', '1', 'No', 'No', 'No', 'No', 'High', 'No', 'High in calories and healthy fats; low in sugar', 39),
('Loss', 'Tomatoes', 'Vegetable', 'Snack', 18, '0.9', '2.6', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 40),
('Gain', 'Cashews', 'Nut', 'Snack', 155, '5', '9', 'No', 'No', 'No', 'No', 'Moderate', 'No', 'High in calories; moderate in sugar', 41),
('Loss', 'Plums', 'Fruit', 'Snack', 46, '0.7', '10', 'No', 'No', 'No', 'No', 'Low', 'No', 'Moderate in sugar; avoid if sugar-sensitive', 42),
('Gain', 'Sardines', 'Seafood', 'Dinner', 208, '25', '0', 'No', 'No', 'No', 'No', 'Moderate', 'No', 'High in protein and omega-3; no sugar', 43),
('Loss', 'Green Beans', 'Vegetable', 'Dinner', 31, '2', '1.6', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 44),
('Gain', 'Sunflower Seeds', 'Seed', 'Snack', 164, '6', '2', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in healthy fats; low in sugar', 45),
('Loss', 'Pears', 'Fruit', 'Snack', 102, '0.6', '17', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in sugar; avoid if sugar-sensitive', 46),
('Gain', 'Red Meat', 'Meat', 'Dinner', 250, '26', '0', 'No', 'No', 'No', 'No', 'High', 'No', 'High in protein; no sugar', 47),
('Loss', 'Radishes', 'Vegetable', 'Snack', 16, '0.7', '1.9', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 48),
('Gain', 'Olive Oil', 'Oil', 'Meal', 119, '0', '0', 'No', 'No', 'No', 'No', 'Yes', 'No', 'High in healthy fats; no sugar', 49),
('Loss', 'Avocado Oil', 'Oil', 'Meal', 124, '0', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in healthy fats; no sugar', 50),
('Gain', 'Wild Rice', 'Grain', 'Dinner', 101, '4', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'Good source of fiber; no sugar', 51),
('Loss', 'Apricots', 'Fruit', 'Snack', 48, '0.5', '9', 'No', 'No', 'No', 'No', 'Low', 'No', 'Moderate in sugar; avoid if sugar-sensitive', 52),
('Gain', 'Mussels', 'Seafood', 'Dinner', 172, '24', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in protein; no sugar', 53),
('Loss', 'Cucumber', 'Vegetable', 'Snack', 16, '0.7', '1.7', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 54),
('Gain', 'Turkey Bacon', 'Meat', 'Snack', 58, '5', '0', 'No', 'No', 'No', 'No', 'Moderate', 'No', 'Low in sugar; moderate in protein', 55),
('Loss', 'Figs', 'Fruit', 'Snack', 74, '0.8', '16', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in sugar; avoid if sugar-sensitive', 56),
('Gain', 'Chickpea Salad', 'Legume', 'Meal', 150, '6', '3', 'No', 'No', 'No', 'No', 'Low', 'No', 'Moderate in calories and protein; low in sugar', 57),
('Loss', 'Strawberries', 'Fruit', 'Snack', 32, '0.7', '5', 'No', 'No', 'No', 'No', 'Low', 'No', 'Moderate in sugar; avoid if sugar-sensitive', 58),
('Gain', 'Basil', 'Herb', 'Meal', 22, '1', '0.6', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories; no sugar', 59),
('Loss', 'Beef Jerky', 'Meat', 'Snack', 116, '10', '4', 'No', 'No', 'No', 'No', 'Moderate', 'No', 'High in protein; moderate in sugar', 60),
('Gain', 'Pumpkin Seeds', 'Seed', 'Snack', 151, '7', '0', 'No', 'No', 'No', 'No', 'Low', 'No', 'High in protein and healthy fats; no sugar', 61),
('Loss', 'Mushrooms', 'Vegetable', 'Snack', 22, '3', '1', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 62),
('Gain', 'Lentils', 'Legume', 'Meal', 116, '9', '1.8', 'No', 'No', 'No', 'No', 'Low', 'No', 'Good source of protein and fiber; low in sugar', 63),
('Loss', 'Kale', 'Vegetable', 'Salad', 33, '2.9', '0.9', 'No', 'No', 'No', 'No', 'Low', 'No', 'Low in calories and sugar', 64),
('Category', 'Item Name', 'Food Type', 'Meal Time', 0, 'Protein', 'Sugar', 'BP', 'Heart Disease', 'Asthma', 'Allergy', 'Cholesterol', 'Thyroid', 'Notes', 66);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(20) NOT NULL,
  `email` varchar(120) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(120) NOT NULL,
  `password` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `phone`, `address`, `password`) VALUES
(10, 'Ravi Patil', 'ravi@gmail.com', '7897898965', 'rathi nagar', 'scrypt:32768:8:1$AqziqQCdG7ZWsU1p$323b8d5fbc830e3bce26aed6ce'),
(11, 'prashik', 'prashik@gmail.com', '7897898965', 'amravati', 'prashik');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bmidata`
--
ALTER TABLE `bmidata`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dietplan`
--
ALTER TABLE `dietplan`
  ADD PRIMARY KEY (`id`,`Food Type`);

--
-- Indexes for table `dietplan_new`
--
ALTER TABLE `dietplan_new`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bmidata`
--
ALTER TABLE `bmidata`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `dietplan`
--
ALTER TABLE `dietplan`
  MODIFY `id` int(200) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `dietplan_new`
--
ALTER TABLE `dietplan_new`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
