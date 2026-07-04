-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 24-06-2026 a las 23:58:36
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `bodega_zegarrahuerta`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(60) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `nombre`, `descripcion`) VALUES
(1, 'Abarrotes', 'Arroz, fideos, aceite, azúcar y más'),
(2, 'Limpieza', 'Detergentes, desinfectantes, escobas y accesorios'),
(3, 'Bebidas', 'Aguas, jugos, gaseosas y lácteos'),
(4, 'Snacks y Dulces', 'Galletas, chocolates, caramelos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_pedido`
--

CREATE TABLE `detalle_pedido` (
  `id_detalle` int(11) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) GENERATED ALWAYS AS (`cantidad` * `precio_unitario`) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_pedido`
--

INSERT INTO `detalle_pedido` (`id_detalle`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`) VALUES
(1, 1, 1, 2, 12.50),
(2, 1, 3, 1, 5.50),
(3, 1, 9, 2, 5.80),
(4, 2, 5, 3, 3.80),
(5, 2, 16, 2, 5.00),
(6, 3, 2, 1, 8.90),
(7, 3, 10, 2, 4.50),
(8, 3, 13, 1, 9.90),
(9, 4, 2, 2, 9.00),
(10, 5, 7, 1, 4.20),
(11, 5, 1, 1, 12.50),
(12, 5, 3, 1, 5.50),
(13, 5, 13, 1, 9.90),
(14, 5, 15, 1, 2.20),
(15, 5, 5, 1, 3.80);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `codigo_tracking` varchar(20) NOT NULL,
  `nombre_cliente` varchar(100) NOT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  `estado` enum('Pendiente','En Proceso','Entregado','Cancelado') NOT NULL DEFAULT 'Pendiente',
  `metodo_pago` varchar(50) DEFAULT 'Tarjeta Simulada',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id_pedido`, `codigo_tracking`, `nombre_cliente`, `telefono`, `direccion`, `total`, `estado`, `metodo_pago`, `created_at`, `updated_at`) VALUES
(1, 'BZH-A1B2C3D4', 'Carlos Pérez', '987654321', 'Av. Lima 123', 45.80, 'Entregado', 'Tarjeta Simulada', '2026-06-22 13:54:05', '2026-06-24 21:10:15'),
(2, 'BZH-X9Y8Z7W6', 'María Quispe', '912345678', 'Jr. Miraflores 456', 22.50, 'En Proceso', 'Tarjeta Simulada', '2026-06-22 13:54:05', '2026-06-22 13:54:05'),
(3, 'BZH-Q3R4S5T6', 'Luis Torres', '956781234', 'Calle Real 789', 67.20, 'Entregado', 'Tarjeta Simulada', '2026-06-22 13:54:05', '2026-06-22 13:54:05'),
(4, 'BZH-XAG3F2AM', 'Wicho Pacheco Ortiz', 'No especificado', 'Por coordinar', 18.00, 'En Proceso', 'Tarjeta', '2026-06-24 21:22:40', '2026-06-24 21:30:29'),
(5, 'BZH-YVMKAM1J', 'Piere Carrillo', 'No especificado', 'Por coordinar', 38.10, 'En Proceso', 'Tarjeta', '2026-06-24 21:29:42', '2026-06-24 21:30:35');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(300) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `id_categoria` int(11) DEFAULT NULL,
  `imagen_url` varchar(255) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre`, `descripcion`, `precio`, `stock`, `id_categoria`, `imagen_url`, `activo`, `created_at`) VALUES
(1, 'Arroz Costeño 5kg', 'Arroz blanco extra calidad', 12.50, 49, 1, 'https://dojiw2m9tvv09.cloudfront.net/54185/product/arroz-a-ejo-750gr9390.png', 1, '2026-06-22 13:54:05'),
(2, 'Aceite Primor 1L', NULL, 9.00, 38, 1, NULL, 1, '2026-06-22 13:54:05'),
(3, 'Azúcar Rubia 2kg', 'Azúcar rubia suave', 5.50, 59, 1, NULL, 1, '2026-06-22 13:54:05'),
(4, 'Fideos Don Vittorio', 'Fideos spaghetti 500g', 3.20, 80, 1, NULL, 1, '2026-06-22 13:54:05'),
(5, 'Leche Gloria 400g', 'Leche evaporada entera', 3.80, 69, 1, NULL, 1, '2026-06-22 13:54:05'),
(6, 'Sal de Mesa 1kg', 'Sal yodada fina', 1.50, 100, 1, NULL, 1, '2026-06-22 13:54:05'),
(7, 'Atún Florida 170g', 'Atún en agua con sal', 4.20, 44, 1, NULL, 1, '2026-06-22 13:54:05'),
(8, 'Lenteja x 500g', 'Lenteja seleccionada nacional', 3.50, 35, 1, NULL, 1, '2026-06-22 13:54:05'),
(9, 'Detergente Ace 500g', 'Detergente en polvo multiusos', 5.80, 30, 2, NULL, 1, '2026-06-22 13:54:05'),
(10, 'Lejía Clorox 500ml', 'Blanqueador desinfectante', 4.50, 25, 2, NULL, 1, '2026-06-22 13:54:05'),
(11, 'Limpiatodo Sapolio 1L', 'Limpiador multiusos en spray', 7.20, 20, 2, NULL, 1, '2026-06-22 13:54:05'),
(12, 'Esponja Scotch-Brite', 'Esponja doble uso cocina', 2.50, 60, 2, NULL, 1, '2026-06-22 13:54:05'),
(13, 'Escoba Mediana', 'Escoba de plástico con palo', 9.90, 14, 2, NULL, 1, '2026-06-22 13:54:05'),
(14, 'Papel Higiénico x4', 'Papel doble hoja suave', 6.50, 40, 2, NULL, 1, '2026-06-22 13:54:05'),
(15, 'Agua San Luis 600ml', NULL, 2.20, 199, 1, NULL, 1, '2026-06-22 13:54:05'),
(16, 'Inca Kola 1.5L', 'Gaseosa clásica peruana', 5.00, 50, 3, NULL, 1, '2026-06-22 13:54:05'),
(17, 'Jugo Pulp Durazno', 'Néctar de durazno 400ml', 2.80, 35, 3, NULL, 1, '2026-06-22 13:54:05');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('admin','cliente') NOT NULL DEFAULT 'cliente',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `email`, `password`, `rol`, `created_at`) VALUES
(1, 'Administrador', 'admin@bodega.pe', 'bodega2024', 'admin', '2026-06-22 13:54:05');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`),
  ADD UNIQUE KEY `codigo_tracking` (`codigo_tracking`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `id_categoria` (`id_categoria`);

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
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_pedido`
--
ALTER TABLE `detalle_pedido`
  ADD CONSTRAINT `detalle_pedido_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedidos` (`id_pedido`) ON DELETE CASCADE,
  ADD CONSTRAINT `detalle_pedido_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
