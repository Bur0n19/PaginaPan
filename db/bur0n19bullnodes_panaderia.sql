-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost:3306
-- Tiempo de generación: 04-11-2025 a las 19:28:01
-- Versión del servidor: 10.11.14-MariaDB
-- Versión de PHP: 8.4.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `bur0n19bullnodes_panaderia`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito_items`
--

CREATE TABLE `carrito_items` (
  `id_carrito` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(450) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `nombre`, `descripcion`) VALUES
(1, 'Pan Blanco', NULL),
(2, 'Pan de Dulce', NULL),
(3, 'Repostería', NULL),
(4, 'Especiales', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedidos`
--

CREATE TABLE `detalle_pedidos` (
  `id_detalle` int(11) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `detalle_pedidos`
--

INSERT INTO `detalle_pedidos` (`id_detalle`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
(1, 1, 13, 4, 3.50, 14.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha` timestamp NULL DEFAULT current_timestamp(),
  `total` decimal(10,2) NOT NULL,
  `estado` varchar(50) DEFAULT 'pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id_pedido`, `id_usuario`, `fecha`, `total`, `estado`) VALUES
(1, 3, '2025-11-04 23:30:35', 14.00, 'completado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `img` varchar(200) DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre`, `descripcion`, `precio`, `stock`, `img`, `id_categoria`) VALUES
(13, 'Bolillo', 'Clásico pan blanco mexicano, crujiente por fuera y suave por dentro.', 3.50, 196, '/images/1762296989745-788163336.webp', 1),
(14, 'Telera', 'Pan blanco de forma redonda, ideal para tortas.', 4.00, 150, '/images/1762297798051-95571209.webp', 1),
(15, 'Baguette', 'Pan alargado y dorado, perfecto para sandwiches gourmet.', 12.00, 50, '/images/1762297805795-788922937.jpg', 1),
(16, 'Concha', 'Pan dulce tradicional con cubierta de azúcar en forma de concha.', 8.00, 100, '/images/1762297830379-533006114.jpg', 2),
(17, 'Cuernito', 'Pan dulce en forma de cuerno con textura suave y sabor mantecoso.', 9.00, 80, '/images/1762297839195-618561968.jpg', 3),
(18, 'OReja', 'Crujiente pan de hojaldre en forma de oreja con azúcar caramelizada.', 32.00, 23, '/images/1762297847531-393139058.jpg', 3),
(19, 'Pastel de Chocolate', 'Pastel esponjoso cubierto con betún de cacao.', 120.00, 10, '/images/1762297856201-536182934.jpg', 3),
(20, 'Pay de Queso', 'Delicioso pay con base de galleta y relleno cremoso de queso.', 95.00, 8, '/images/1762297864445-450470521.jpg', 3),
(21, 'Cupcake de Vainilla', 'Pequeño pastel con betún de vainilla y chispas de colores.', 20.00, 40, '/images/1762298075855-371839481.jpeg', 3),
(22, 'Pan de Muerto', 'Pan tradicional de temporada con sabor a azahar.', 15.00, 60, '/images/1762298083785-960397345.jpeg', NULL),
(23, 'Rosca de Reyes', 'Rosca esponjosa decorada con frutas confitadas.', 180.00, 12, '/images/1762298093070-577065852.jpeg', NULL),
(24, 'Pan Integral con Semillas', 'Pan artesanal con mezcla de semillas saludables.', 25.00, 30, '/images/1762298106605-747932893.jpeg', NULL),
(28, 'Pan de Caja', 'Pan rebanado tipo sandwich, fresco y suave.', 30.00, 200, '/images/1762298166085-43152470.png', 2),
(29, 'Pan Francés', 'Pan artesanal con corteza dorada y miga ligera.', 10.00, 250, '/images/1762298175772-7302369.jpg', 2),
(33, 'Chocolatín', 'Pan relleno de chocolate fundido, suave y esponjoso.', 12.00, 180, '/images/1762298198834-200608519.webp', 3),
(34, 'Cocol', 'Pan dulce con anís y azúcar, típico mexicano.', 7.00, 220, '/images/1762298214820-863935940.jpeg', 3),
(35, 'Bigote', 'Pan suave en forma de bigote con toque de vainilla.', 8.50, 180, '/images/1762298225914-379741735.jpg', 3),
(39, 'Brownie', 'Bizcocho denso y húmedo de chocolate.', 25.00, 100, '/images/1762298251865-157068918.jpg', 4),
(40, 'Tarta de Frutas', 'Tarta con base crujiente y frutas frescas de temporada.', 110.00, 20, '/images/1762298262745-166046308.jpeg', 4),
(41, 'Cheesecake de Fresa', 'Pastel de queso con mermelada natural de fresa.', 100.00, 25, '/images/1762298270518-467446859.jpeg', 4),
(42, 'Pan de Muerto', 'Pan tradicional de temporada con sabor a azahar.', 15.00, 120, '/images/1762298284672-31184358.jpeg', NULL),
(43, 'Rosca de Reyes', 'Rosca esponjosa decorada con frutas confitadas.', 180.00, 30, '/images/1762298293577-623307221.jpeg', NULL),
(44, 'Pan Integral con Semillas', 'Pan artesanal con mezcla de semillas saludables.', 25.00, 200, '/images/1762298302197-73064153.jpeg', NULL),
(45, 'Pan de Centeno', 'Pan oscuro con alto contenido de fibra y sabor intenso.', 28.00, 150, '/images/1762298315485-576400294.jpeg', NULL),
(46, 'Focaccia Italiana', 'Pan plano con aceite de oliva y romero.', 40.00, 100, '/images/1762298325960-888818191.jpeg', NULL),
(47, 'Pan Vegano', 'Hecho sin productos animales, con harina integral y miel de agave.', 30.00, 80, '/images/1762298335642-532257792.jpeg', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('admin','cliente') DEFAULT 'cliente'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `email`, `password`, `rol`) VALUES
(1, 'César', 'adrianburonmovis@gmail.com', '123456', 'cliente'),
(2, 'Administrador', 'admin@miapp.com', 'admin123', 'admin'),
(3, 'César', 'cesar@gmail.com', '12345678', 'cliente'),
(4, 'César', '<marquee>@gmail.com', '123456', 'cliente');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `carrito_items`
--
ALTER TABLE `carrito_items`
  ADD PRIMARY KEY (`id_carrito`),
  ADD UNIQUE KEY `id_usuario` (`id_usuario`,`id_producto`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `fk_categoria` (`id_categoria`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `carrito_items`
--
ALTER TABLE `carrito_items`
  MODIFY `id_carrito` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `carrito_items`
--
ALTER TABLE `carrito_items`
  ADD CONSTRAINT `carrito_items_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  ADD CONSTRAINT `carrito_items_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `detalle_pedidos`
--
ALTER TABLE `detalle_pedidos`
  ADD CONSTRAINT `detalle_pedidos_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`),
  ADD CONSTRAINT `detalle_pedidos_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
