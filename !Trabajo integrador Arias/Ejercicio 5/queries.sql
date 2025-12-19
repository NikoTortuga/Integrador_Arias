use DB_integrador_5;

CREATE VIEW vista_libros_cocina AS
SELECT 
    t.title        AS titulo,
    CONCAT(a.au_fname, ' ', a.au_lname) AS autor,
    t.price        AS precio,
    p.pub_name     AS editorial
FROM titles t
JOIN titleauthor ta ON t.title_id = ta.title_id
JOIN authors a ON ta.au_id = a.au_id
JOIN publishers p ON t.pub_id = p.pub_id
WHERE t.type IN ('mod_cook', 'trad_cook');

SELECT * FROM vista_libros_cocina;

