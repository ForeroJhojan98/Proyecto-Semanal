-- ============================================
-- PROYECTO SEMANAL: Funciones de Agregación
-- Semana 06 — COUNT, SUM, AVG, GROUP BY, HAVING
-- ============================================

-- NOTA: Dominio: Periódico digital

-- ============================================
-- REPORTE 1: Totales globales
-- ============================================
SELECT
    COUNT(*)     AS total_articulos,
    SUM(views)   AS suma_visitas,
    AVG(views)   AS promedio_visitas
FROM articles;

-- ============================================
-- REPORTE 2: Extremos
-- ============================================
SELECT
    MIN(views) AS minimo_visitas,
    MAX(views) AS maximo_visitas
FROM articles;

-- ============================================
-- REPORTE 3: Subtotales por categoría (GROUP BY)
-- ============================================
SELECT
    c.name       AS categoria,
    COUNT(*)     AS total_articulos,
    AVG(a.views) AS promedio_visitas
FROM   articles a
JOIN   categories c ON a.category_id = c.category_id
GROUP BY c.name
ORDER BY total_articulos DESC;

-- ============================================
-- REPORTE 4: Filtro de grupos (HAVING)
-- ============================================
SELECT
    c.name       AS categoria,
    COUNT(*)     AS total_articulos
FROM   articles a
JOIN   categories c ON a.category_id = c.category_id
GROUP BY c.name
HAVING COUNT(*) > 5;
