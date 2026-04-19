SELECT 
  a.sotuvchi_id, 
  a.tovar_nomi, 
  SUM(a.sotilgan_miqdor) AS jami_sotilgan,
  SUM(a.sotilgan_miqdor * a.narx) AS jami_foyda,
  CUBE(a.sotuvchi_id, a.tovar_nomi) 
FROM 
  sotuvchilar a
GROUP BY 
  a.sotuvchi_id, 
  a.tovar_nomi
UNION ALL
SELECT 
  NULL, 
  NULL, 
  SUM(b.sotilgan_miqdor), 
  SUM(b.sotilgan_miqdor * b.narx), 
  NULL
FROM 
  sotuvchilar b
WHERE 
  b.sotuvchi_id = 1
GROUP BY 
  CUBE(b.sotuvchi_id, b.tovar_nomi)
UNION ALL
SELECT 
  NULL, 
  NULL, 
  SUM(c.sotilgan_miqdor), 
  SUM(c.sotilgan_miqdor * c.narx), 
  NULL
FROM 
  sotuvchilar c
WHERE 
  c.tovar_nomi = 'Tovar A'
GROUP BY 
  CUBE(c.sotuvchi_id, c.tovar_nomi)
UNION ALL
SELECT 
  d.sotuvchi_id, 
  NULL, 
  SUM(d.sotilgan_miqdor), 
  SUM(d.sotilgan_miqdor * d.narx), 
  NULL
FROM 
  sotuvchilar d
GROUP BY 
  d.sotuvchi_id
UNION ALL
SELECT 
  NULL, 
  e.tovar_nomi, 
  SUM(e.sotilgan_miqdor), 
  SUM(e.sotilgan_miqdor * e.narx), 
  NULL
FROM 
  sotuvchilar e
GROUP BY 
  e.tovar_nomi
UNION ALL
SELECT 
  NULL, 
  NULL, 
  SUM(f.sotilgan_miqdor), 
  SUM(f.sotilgan_miqdor * f.narx), 
  NULL
FROM 
  sotuvchilar f
UNION ALL
SELECT 
  g.sotuvchi_id, 
  g.tovar_nomi, 
  SUM(g.sotilgan_miqdor), 
  SUM(g.sotilgan_miqdor * g.narx), 
  NULL
FROM 
  sotuvchilar g
WHERE 
  g.sotuvchi_id = 1 AND g.tovar_nomi = 'Tovar A'
GROUP BY 
  g.sotuvchi_id, 
  g.tovar_nomi
UNION ALL
SELECT 
  h.sotuvchi_id, 
  NULL, 
  SUM(h.sotilgan_miqdor), 
  SUM(h.sotilgan_miqdor * h.narx), 
  NULL
FROM 
  sotuvchilar h
WHERE 
  h.sotuvchi_id = 1
GROUP BY 
  h.sotuvchi_id
UNION ALL
SELECT 
  NULL, 
  i.tovar_nomi, 
  SUM(i.sotilgan_miqdor), 
  SUM(i.sotilgan_miqdor * i.narx), 
  NULL
FROM 
  sotuvchilar i
WHERE 
  i.tovar_nomi = 'Tovar A'
GROUP BY 
  i.tovar_nomi