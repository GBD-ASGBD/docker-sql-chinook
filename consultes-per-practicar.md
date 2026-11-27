# Consultes SQL per practicar — Banc ampliat (Chinook, PostgreSQL)
A continuació trobaràs un llistat amb enunciats per crear consultes SQL i la seva possible solució que et poden servir per practicar.

Les consultes estan pensades per a la base de dades **Chinook** en PostgreSQL i estan ordenades per nivells de dificultat.

Cada enunciat indica el nombre de files que hauria de retornar la consulta perquè puguis comprovar si la teva solució és correcta sense haver de mirar la solució. Quan el resultat és curt, dins de la solució també trobaràs el resultat complet. Recorda que una mateixa consulta es pot resoldre de diverses maneres: si el resultat coincideix, segurament la teva també és bona.

Tingues en compte que l'esquema d'una consulta SQL és el següent:
```
SELECT[ALL | DISTINCT ] <nom_camp> [{,<nom_camp>}]
    [,avg(nom_camp)] [,sum(nom_camp)] [,count(nom_camp)] //min, max...
    [(SELECT subconsulta)]
FROM     <nom_taula> [{,<nom_taula>}]
    [{[INNER|{LEFT|RIGHT|FULL} OUTER] JOIN  <nom_taula> ON <nom_camp>}]
[WHERE <condicion> [{ AND|OR <condició>}]
    [(SELECT subconsulta)]]
[GROUP BY <nom_camp> [{,<nom_camp>}]]
[HAVING <condició>[{ AND|OR <condició>}]]
[ORDER BY <nom_camp> [ASC | DESC]
    [{,<nom_camp> [ASC | DESC ]}]]
LIMIT x
```

## Recordatori de l'esquema de la base de dades

| Taula | Camps principals |
|---|---|
| `artist` | artist_id, name |
| `album` | album_id, title, artist_id → artist |
| `track` | track_id, name, album_id → album, media_type_id → media_type, genre_id → genre, composer, milliseconds, bytes, unit_price |
| `genre` | genre_id, name |
| `media_type` | media_type_id, name |
| `playlist` | playlist_id, name |
| `playlist_track` | playlist_id → playlist, track_id → track |
| `customer` | customer_id, first_name, last_name, company, address, city, state, country, postal_code, phone, fax, email, support_rep_id → employee |
| `employee` | employee_id, last_name, first_name, title, reports_to → employee, birth_date, hire_date, address, city, state, country, postal_code, phone, fax, email |
| `invoice` | invoice_id, customer_id → customer, invoice_date, billing_address, billing_city, billing_state, billing_country, billing_postal_code, total |
| `invoice_line` | invoice_line_id, invoice_id → invoice, track_id → track, unit_price, quantity |

## 1. Consultes Simples (una sola taula)

### Nivell 1 — Bàsic

1. Mostra el nom de tots els gèneres musicals ordenats alfabèticament.

    *Resultat esperat: 25 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name
    FROM genre
    ORDER BY name;
    ```


    </details>

2. Mostra el nom i el preu de les cançons que costen 1.99.

    *Resultat esperat: 213 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name, unit_price
    FROM track
    WHERE unit_price = 1.99;
    ```


    </details>

3. Llista el nom, el cognom i la ciutat dels clients de França, ordenats per cognom.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, city
    FROM customer
    WHERE country = 'France'
    ORDER BY last_name;
    ```

    **Resultat:**

    | first_name | last_name | city |
    |---|---|---|
    | Camille | Bernard | Paris |
    | Marc | Dubois | Lyon |
    | Wyatt | Girard | Bordeaux |
    | Dominique | Lefebvre | Paris |
    | Isabelle | Mercier | Dijon |

    </details>

4. Mostra els títols dels àlbums que contenen la paraula `Live` (amb la L majúscula).

    *Resultat esperat: 17 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT title
    FROM album
    WHERE title LIKE '%Live%';
    ```


    </details>

5. Mostra el nom dels artistes que comencen per `The ` (amb l'espai inclòs), ordenats alfabèticament.

    *Resultat esperat: 14 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name
    FROM artist
    WHERE name LIKE 'The %'
    ORDER BY name;
    ```


    </details>

6. Mostra el nom, el cognom i la data de contractació dels empleats que tenen el càrrec `Sales Support Agent`.

    *Resultat esperat: 3 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, hire_date
    FROM employee
    WHERE title = 'Sales Support Agent';
    ```

    **Resultat:**

    | first_name | last_name | hire_date |
    |---|---|---|
    | Jane | Peacock | 2002-04-01 00:00:00 |
    | Margaret | Park | 2003-05-03 00:00:00 |
    | Steve | Johnson | 2003-10-17 00:00:00 |

    </details>

7. Mostra el nom i la durada (en mil·lisegons) de les 10 cançons més llargues.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name, milliseconds
    FROM track
    ORDER BY milliseconds DESC
    LIMIT 10;
    ```


    </details>

8. Mostra l'identificador, la data i el total de les 5 factures amb l'import més alt.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id, invoice_date, total
    FROM invoice
    ORDER BY total DESC
    LIMIT 5;
    ```

    **Resultat:**

    | invoice_id | invoice_date | total |
    |---|---|---|
    | 404 | 2025-11-13 00:00:00 | 25.86 |
    | 299 | 2024-08-05 00:00:00 | 23.86 |
    | 194 | 2023-04-28 00:00:00 | 21.86 |
    | 96 | 2022-02-18 00:00:00 | 21.86 |
    | 89 | 2022-01-18 00:00:00 | 18.86 |

    </details>

9. Mostra el nom, el cognom i el país dels clients que **no** tenen informat l'estat (`state`).

    *Resultat esperat: 29 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, country
    FROM customer
    WHERE state IS NULL;
    ```


    </details>

10. Mostra el nom, el cognom i l'empresa dels clients que treballen per una empresa (el camp `company` no és nul).

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, company
    FROM customer
    WHERE company IS NOT NULL;
    ```


    </details>

11. Llista els països on tenim clients, sense repeticions i ordenats alfabèticament.

    *Resultat esperat: 24 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT DISTINCT country
    FROM customer
    ORDER BY country;
    ```


    </details>

12. Mostra les ciutats de facturació (`billing_city`) d'Alemanya (`Germany`) sense repeticions.

    *Resultat esperat: 3 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT DISTINCT billing_city
    FROM invoice
    WHERE billing_country = 'Germany';
    ```

    **Resultat:**

    | billing_city |
    |---|
    | Berlin |
    | Stuttgart |
    | Frankfurt |

    </details>

13. Mostra el nom de les cançons que tenen com a compositor exactament `AC/DC`.

    *Resultat esperat: 8 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name
    FROM track
    WHERE composer = 'AC/DC';
    ```


    </details>

14. Mostra les factures (id, data i total) dels clients amb identificador 1, 5 o 10. Fes servir l'operador `IN`.

    *Resultat esperat: 21 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id, invoice_date, total
    FROM invoice
    WHERE customer_id IN (1, 5, 10);
    ```


    </details>

15. Mostra les factures amb un total entre 10 i 15 (ambdós inclosos), ordenades per total de més gran a més petit. Fes servir `BETWEEN`.

    *Resultat esperat: 53 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id, customer_id, total
    FROM invoice
    WHERE total BETWEEN 10 AND 15
    ORDER BY total DESC;
    ```


    </details>

16. Mostra el nom, el cognom i el país dels clients del Brasil (`Brazil`) o de Portugal, ordenats per país i després per cognom.

    *Resultat esperat: 7 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, country
    FROM customer
    WHERE country = 'Brazil' OR country = 'Portugal'
    ORDER BY country, last_name;
    ```


    </details>

17. Mostra el nom, el cognom i el càrrec dels empleats que viuen a `Calgary`.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, title
    FROM employee
    WHERE city = 'Calgary';
    ```

    **Resultat:**

    | first_name | last_name | title |
    |---|---|---|
    | Nancy | Edwards | Sales Manager |
    | Jane | Peacock | Sales Support Agent |
    | Margaret | Park | Sales Support Agent |
    | Steve | Johnson | Sales Support Agent |
    | Michael | Mitchell | IT Manager |

    </details>

18. Mostra el nom de les cançons que contenen la paraula `love`, sense tenir en compte majúscules i minúscules.

    *Resultat esperat: 114 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name
    FROM track
    WHERE name ILIKE '%love%';
    ```


    </details>

19. Mostra el nom, el cognom i el correu dels clients que tenen un correu de Gmail.

    *Resultat esperat: 8 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, email
    FROM customer
    WHERE email LIKE '%@gmail.com';
    ```


    </details>

20. Mostra el nom i el compositor de les cançons de l'àlbum amb identificador 1, ordenades per nom.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name, composer
    FROM track
    WHERE album_id = 1
    ORDER BY name;
    ```


    </details>

21. Mostra els clients (nom, cognom, ciutat) que **no** són dels Estats Units (`USA`) ni del Canadà. Ordena'ls per cognom.

    *Resultat esperat: 38 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, city
    FROM customer
    WHERE country NOT IN ('USA', 'Canada')
    ORDER BY last_name;
    ```


    </details>

### Nivell 2 — Funcions, càlculs i dates

22. Mostra el nom de cada cançó i la seva durada en minuts arrodonida a 2 decimals (columna `durada_min`). Només les que duren més de 10 minuts, de més llarga a més curta.

    *Resultat esperat: 260 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name, ROUND(milliseconds / 60000.0, 2) AS durada_min
    FROM track
    WHERE milliseconds > 600000
    ORDER BY milliseconds DESC;
    ```


    </details>

23. Mostra el nom i la mida en MB (arrodonida a 2 decimals) de les 10 cançons que ocupen més espai. Recorda que 1 MB = 1024 × 1024 bytes.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name, ROUND(bytes / 1024.0 / 1024.0, 2) AS mida_mb
    FROM track
    ORDER BY bytes DESC
    LIMIT 10;
    ```


    </details>

24. Mostra el nom complet de cada client en una sola columna anomenada `nom_complet` (nom + espai + cognom), ordenat per cognom.

    *Resultat esperat: 59 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name || ' ' || last_name AS nom_complet
    FROM customer
    ORDER BY last_name;
    ```


    </details>

25. Mostra l'id, la data i el total de les factures de l'any 2023.

    *Resultat esperat: 83 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id, invoice_date, total
    FROM invoice
    WHERE EXTRACT(YEAR FROM invoice_date) = 2023;
    ```


    </details>

26. Mostra les factures emeses al mes de desembre de qualsevol any, ordenades per data.

    *Resultat esperat: 35 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id, invoice_date, total
    FROM invoice
    WHERE EXTRACT(MONTH FROM invoice_date) = 12
    ORDER BY invoice_date;
    ```


    </details>

27. Mostra les factures del primer trimestre de 2024 (de l'1 de gener al 31 de març) fent servir comparacions de dates.

    *Resultat esperat: 21 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id, invoice_date, total
    FROM invoice
    WHERE invoice_date >= '2024-01-01' AND invoice_date < '2024-04-01'
    ORDER BY invoice_date;
    ```


    </details>

28. Mostra el nom, el cognom i l'edat (en anys) que tenia cada empleat quan el van contractar.

    *Resultat esperat: 8 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name,
           EXTRACT(YEAR FROM AGE(hire_date, birth_date)) AS edat_contractacio
    FROM employee;
    ```


    </details>

29. Mostra el nom i el cognom dels empleats ordenats de més gran a més jove, juntament amb el seu any de naixement.

    *Resultat esperat: 8 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, EXTRACT(YEAR FROM birth_date) AS any_naixement
    FROM employee
    ORDER BY birth_date;
    ```


    </details>

30. Mostra els clients que tenen fax i el telèfon dels quals comença per `+55`.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, phone, fax
    FROM customer
    WHERE fax IS NOT NULL AND phone LIKE '+55%';
    ```

    **Resultat:**

    | first_name | last_name | phone | fax |
    |---|---|---|---|
    | Luís | Gonçalves | +55 (12) 3923-5555 | +55 (12) 3923-5566 |
    | Eduardo | Martins | +55 (11) 3033-5446 | +55 (11) 3033-4564 |
    | Alexandre | Rocha | +55 (11) 3055-3278 | +55 (11) 3055-8131 |
    | Roberto | Almeida | +55 (21) 2271-7000 | +55 (21) 2271-7070 |
    | Fernanda | Ramos | +55 (61) 3363-5547 | +55 (61) 3363-7855 |

    </details>

31. Mostra en majúscules el nom dels artistes que contenen la paraula `metal` (sense distingir majúscules).

    *Resultat esperat: 1 fila.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT UPPER(name) AS artista
    FROM artist
    WHERE name ILIKE '%metal%';
    ```

    **Resultat:**

    | artista |
    |---|
    | METALLICA |

    </details>

32. Mostra els 5 títols d'àlbum més llargs (en nombre de caràcters) i la seva longitud.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT title, LENGTH(title) AS longitud
    FROM album
    ORDER BY LENGTH(title) DESC
    LIMIT 5;
    ```

    **Resultat:**

    | title | longitud |
    |---|---|
    | Tchaikovsky: 1812 Festival Overture, Op.49, Capriccio Italien & Beethoven: Wellington's Victory | 95 |
    | J.S. Bach: Chaconne, Suite in E Minor, Partita in E Major & Prelude, Fugue and Allegro | 86 |
    | Great Performances - Barber's Adagio and Other Romantic Favorites for Strings | 77 |
    | Pure Cult: The Best Of The Cult (For Rockers, Ravers, Lovers & Sinners) [UK] | 76 |
    | 20th Century Masters - The Millennium Collection: The Best of Scorpions | 71 |

    </details>

33. Mostra el nom, el cognom i l'empresa de tots els clients. Si no tenen empresa, ha d'aparèixer el text `Particular`.

    *Resultat esperat: 59 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name, COALESCE(company, 'Particular') AS empresa
    FROM customer;
    ```


    </details>

34. Mostra les factures amb un total superior a 10 facturades als Estats Units o al Canadà, ordenades per país i total descendent.

    *Resultat esperat: 23 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id, billing_country, total
    FROM invoice
    WHERE total > 10
      AND billing_country IN ('USA', 'Canada')
    ORDER BY billing_country, total DESC;
    ```


    </details>

35. Mostra les cançons de 0.99 que duren entre 3 i 4 minuts i que són del gènere amb identificador 2 (Jazz).

    *Resultat esperat: 34 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name, milliseconds
    FROM track
    WHERE unit_price = 0.99
      AND milliseconds BETWEEN 180000 AND 240000
      AND genre_id = 2;
    ```


    </details>

36. Mostra els diferents dominis de correu (la part que va després de l'`@`) que fan servir els clients, sense repeticions.

    *Resultat esperat: 41 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT DISTINCT SPLIT_PART(email, '@', 2) AS domini
    FROM customer
    ORDER BY domini;
    ```


    </details>

37. Mostra les factures que es van emetre en cap de setmana (dissabte o diumenge). Pista: `EXTRACT(DOW ...)` retorna 0 per diumenge i 6 per dissabte.

    *Resultat esperat: 117 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id, invoice_date, total
    FROM invoice
    WHERE EXTRACT(DOW FROM invoice_date) IN (0, 6)
    ORDER BY invoice_date;
    ```


    </details>

38. Paginació: mostra les cançons de la posició 11 a la 20 ordenades alfabèticament pel nom.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT track_id, name
    FROM track
    ORDER BY name
    LIMIT 10 OFFSET 10;
    ```


    </details>

39. Mostra els clients el cognom dels quals comença per vocal.

    *Resultat esperat: 2 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT first_name, last_name
    FROM customer
    WHERE LEFT(last_name, 1) IN ('A', 'E', 'I', 'O', 'U')
    ORDER BY last_name;
    ```

    **Resultat:**

    | first_name | last_name |
    |---|---|
    | Roberto | Almeida |
    | Hugh | O'Reilly |

    </details>

40. Mostra el nom de les cançons i el compositor de les cançons que tenen el compositor informat i on el compositor conté una barra `/` (és a dir, hi ha més d'un compositor). Mostra només les 15 primeres per ordre alfabètic.

    *Resultat esperat: 15 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name, composer
    FROM track
    WHERE composer LIKE '%/%'
    ORDER BY name
    LIMIT 15;
    ```


    </details>

41. Mostra cada factura amb la data formatada com a `DD/MM/YYYY` (columna `data`) i el total amb l'IVA del 21% aplicat (columna `total_iva`, 2 decimals). Només les factures del client 7.

    *Resultat esperat: 7 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id,
           TO_CHAR(invoice_date, 'DD/MM/YYYY') AS data,
           ROUND(total * 1.21, 2) AS total_iva
    FROM invoice
    WHERE customer_id = 7;
    ```


    </details>

42. Mostra el nom de les cançons que tenen exactament 4 caràcters.

    *Resultat esperat: 66 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT name
    FROM track
    WHERE LENGTH(name) = 4
    ORDER BY name;
    ```


    </details>

### Nivell 3 — Funcions d'agregació (sense GROUP BY)

43. Quantes cançons hi ha a la base de dades?

    *Resultat esperat: 1 fila.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT COUNT(*) AS num_cancons
    FROM track;
    ```

    **Resultat:**

    | num_cancons |
    |---|
    | 3503 |

    </details>

44. Mostra el preu mitjà (2 decimals), el preu mínim i el preu màxim de les cançons.

    *Resultat esperat: 1 fila.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT ROUND(AVG(unit_price), 2) AS mitjana,
           MIN(unit_price) AS minim,
           MAX(unit_price) AS maxim
    FROM track;
    ```

    **Resultat:**

    | mitjana | minim | maxim |
    |---|---|---|
    | 1.05 | 0.99 | 1.99 |

    </details>

45. Quin és l'import total facturat durant l'any 2025?

    *Resultat esperat: 1 fila.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT SUM(total) AS total_2025
    FROM invoice
    WHERE EXTRACT(YEAR FROM invoice_date) = 2025;
    ```

    **Resultat:**

    | total_2025 |
    |---|
    | 450.58 |

    </details>

46. Quants compositors diferents hi ha?

    *Resultat esperat: 1 fila.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT COUNT(DISTINCT composer) AS num_compositors
    FROM track;
    ```

    **Resultat:**

    | num_compositors |
    |---|
    | 852 |

    </details>

47. En una sola consulta, mostra el nombre total de cançons, quantes tenen compositor i quantes no en tenen.

    *Resultat esperat: 1 fila.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT COUNT(*) AS total,
           COUNT(composer) AS amb_compositor,
           COUNT(*) - COUNT(composer) AS sense_compositor
    FROM track;
    ```

    **Resultat:**

    | total | amb_compositor | sense_compositor |
    |---|---|---|
    | 3503 | 2526 | 977 |

    </details>

48. Mostra el client (`customer_id`) que té la factura més antiga i la data d'aquesta factura (sense subconsultes).

    *Resultat esperat: 1 fila.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT customer_id, invoice_date
    FROM invoice
    ORDER BY invoice_date, invoice_id
    LIMIT 1;
    ```

    **Resultat:**

    | customer_id | invoice_date |
    |---|---|
    | 2 | 2021-01-01 00:00:00 |

    </details>

## 2. Consultes amb JOIN

### Nivell 1 — JOIN entre dues taules

1. Mostra el títol de cada àlbum juntament amb el nom del seu artista, ordenat per artista i títol.

    *Resultat esperat: 347 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT ar.name AS artista, al.title AS album
    FROM album al
    JOIN artist ar ON al.artist_id = ar.artist_id
    ORDER BY ar.name, al.title;
    ```


    </details>

2. Mostra el nom de les cançons del gènere `Jazz`.

    *Resultat esperat: 130 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name
    FROM track t
    JOIN genre g ON t.genre_id = g.genre_id
    WHERE g.name = 'Jazz';
    ```


    </details>

3. Mostra el nom i la durada en segons de les cançons de l'àlbum `Let There Be Rock`.

    *Resultat esperat: 8 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name, t.milliseconds / 1000 AS segons
    FROM track t
    JOIN album a ON t.album_id = a.album_id
    WHERE a.title = 'Let There Be Rock';
    ```


    </details>

4. Mostra el títol dels àlbums d'`Iron Maiden` ordenats alfabèticament.

    *Resultat esperat: 21 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT al.title
    FROM album al
    JOIN artist ar ON al.artist_id = ar.artist_id
    WHERE ar.name = 'Iron Maiden'
    ORDER BY al.title;
    ```


    </details>

5. Mostra l'id, la data i el total de les factures del client `Frank Harris`.

    *Resultat esperat: 7 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT i.invoice_id, i.invoice_date, i.total
    FROM invoice i
    JOIN customer c ON i.customer_id = c.customer_id
    WHERE c.first_name = 'Frank' AND c.last_name = 'Harris';
    ```


    </details>

6. Mostra el nom i cognom de cada client juntament amb el nom i cognom de l'empleat que l'atén (`support_rep_id`).

    *Resultat esperat: 59 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.first_name AS nom_client, c.last_name AS cognom_client,
           e.first_name AS nom_empleat, e.last_name AS cognom_empleat
    FROM customer c
    JOIN employee e ON c.support_rep_id = e.employee_id
    ORDER BY c.last_name;
    ```


    </details>

7. Mostra el nom i el preu de les cançons que són del tipus de mitjà `Protected MPEG-4 video file`. Mostra només les 20 primeres per ordre alfabètic.

    *Resultat esperat: 20 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name, t.unit_price
    FROM track t
    JOIN media_type m ON t.media_type_id = m.media_type_id
    WHERE m.name = 'Protected MPEG-4 video file'
    ORDER BY t.name
    LIMIT 20;
    ```


    </details>

8. Mostra el detall de la factura 100: nom de cada cançó, preu unitari i quantitat.

    *Resultat esperat: 4 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name, il.unit_price, il.quantity
    FROM invoice_line il
    JOIN track t ON il.track_id = t.track_id
    WHERE il.invoice_id = 100;
    ```

    **Resultat:**

    | name | unit_price | quantity |
    |---|---|---|
    | #9 Dream | 0.99 | 1 |
    | Give Peace a Chance | 0.99 | 1 |
    | Whatever Gets You Thru the Night | 0.99 | 1 |
    | Gimme Some Truth | 0.99 | 1 |

    </details>

9. Mostra el nom i cognom dels clients de `Prague` i l'id, data i total de les seves factures.

    *Resultat esperat: 14 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.first_name, c.last_name, i.invoice_id, i.invoice_date, i.total
    FROM customer c
    JOIN invoice i ON c.customer_id = i.customer_id
    WHERE c.city = 'Prague'
    ORDER BY c.last_name, i.invoice_date;
    ```


    </details>

10. Mostra el nom del client i el total de les factures superiors a 15 €.

    *Resultat esperat: 11 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.first_name, c.last_name, i.total
    FROM invoice i
    JOIN customer c ON i.customer_id = c.customer_id
    WHERE i.total > 15
    ORDER BY i.total DESC;
    ```


    </details>

11. Mostra els clients (nom, cognom, país) atesos per l'empleada `Jane Peacock`.

    *Resultat esperat: 21 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.first_name, c.last_name, c.country
    FROM customer c
    JOIN employee e ON c.support_rep_id = e.employee_id
    WHERE e.first_name = 'Jane' AND e.last_name = 'Peacock'
    ORDER BY c.country;
    ```


    </details>

12. Mostra el nom de cada cançó de l'àlbum amb id 6 i el nom del seu gènere. Fes servir la sintaxi `JOIN ... USING`.

    *Resultat esperat: 13 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name, g.name AS genere
    FROM track t
    JOIN genre g USING (genre_id)
    WHERE t.album_id = 6;
    ```


    </details>

13. Mostra els noms dels gèneres que tenen alguna cançó de preu 1.99, sense repeticions.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT DISTINCT g.name
    FROM genre g
    JOIN track t ON t.genre_id = g.genre_id
    WHERE t.unit_price = 1.99
    ORDER BY g.name;
    ```

    **Resultat:**

    | name |
    |---|
    | Comedy |
    | Drama |
    | Sci Fi & Fantasy |
    | Science Fiction |
    | TV Shows |

    </details>

14. Mostra les factures (id, data, total) de clients que tenen empresa, juntament amb el nom de l'empresa.

    *Resultat esperat: 70 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.company, i.invoice_id, i.invoice_date, i.total
    FROM invoice i
    JOIN customer c ON i.customer_id = c.customer_id
    WHERE c.company IS NOT NULL
    ORDER BY c.company, i.invoice_date;
    ```


    </details>

### Nivell 2 — Diverses taules, LEFT JOIN i self join

15. Mostra el nom de la cançó, el títol de l'àlbum i el nom de l'artista de totes les cançons del gènere `Blues`.

    *Resultat esperat: 81 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name AS canco, al.title AS album, ar.name AS artista
    FROM track t
    JOIN album al ON t.album_id = al.album_id
    JOIN artist ar ON al.artist_id = ar.artist_id
    JOIN genre g ON t.genre_id = g.genre_id
    WHERE g.name = 'Blues'
    ORDER BY ar.name, al.title;
    ```


    </details>

16. Mostra el nom de les cançons de la playlist `Grunge` i el nom del seu artista.

    *Resultat esperat: 15 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name AS canco, ar.name AS artista
    FROM playlist p
    JOIN playlist_track pt ON p.playlist_id = pt.playlist_id
    JOIN track t ON pt.track_id = t.track_id
    JOIN album al ON t.album_id = al.album_id
    JOIN artist ar ON al.artist_id = ar.artist_id
    WHERE p.name = 'Grunge';
    ```


    </details>

17. Mostra el nom i cognom de cada empleat i el nom i cognom del seu cap (*self join*). Només els empleats que tenen cap.

    *Resultat esperat: 7 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT e.first_name, e.last_name,
           c.first_name AS nom_cap, c.last_name AS cognom_cap
    FROM employee e
    JOIN employee c ON e.reports_to = c.employee_id;
    ```


    </details>

18. Repeteix la consulta anterior però fent que també surtin els empleats que **no** tenen cap. Què canvia?

    *Resultat esperat: 8 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT e.first_name, e.last_name,
           c.first_name AS nom_cap, c.last_name AS cognom_cap
    FROM employee e
    LEFT JOIN employee c ON e.reports_to = c.employee_id;
    ```


    </details>

19. Mostra els artistes que **no** tenen cap àlbum a la base de dades.

    *Resultat esperat: 71 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT ar.name
    FROM artist ar
    LEFT JOIN album al ON ar.artist_id = al.artist_id
    WHERE al.album_id IS NULL
    ORDER BY ar.name;
    ```


    </details>

20. Quantes cançons no s'han venut mai? Pista: `LEFT JOIN` amb `invoice_line`.

    *Resultat esperat: 1 fila.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT COUNT(*) AS mai_venudes
    FROM track t
    LEFT JOIN invoice_line il ON t.track_id = il.track_id
    WHERE il.invoice_line_id IS NULL;
    ```

    **Resultat:**

    | mai_venudes |
    |---|
    | 1519 |

    </details>

21. Mostra les playlists (id i nom) que no tenen cap cançó.

    *Resultat esperat: 4 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT p.playlist_id, p.name
    FROM playlist p
    LEFT JOIN playlist_track pt ON p.playlist_id = pt.playlist_id
    WHERE pt.track_id IS NULL;
    ```

    **Resultat:**

    | playlist_id | name |
    |---|---|
    | 2 | Movies |
    | 6 | Audiobooks |
    | 4 | Audiobooks |
    | 7 | Movies |

    </details>

22. Mostra els empleats que **no** tenen cap client assignat.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT e.first_name, e.last_name, e.title
    FROM employee e
    LEFT JOIN customer c ON c.support_rep_id = e.employee_id
    WHERE c.customer_id IS NULL;
    ```

    **Resultat:**

    | first_name | last_name | title |
    |---|---|---|
    | Nancy | Edwards | Sales Manager |
    | Laura | Callahan | IT Staff |
    | Michael | Mitchell | IT Manager |
    | Andrew | Adams | General Manager |
    | Robert | King | IT Staff |

    </details>

23. Mostra el detall de la factura 5: nom de la cançó, artista, preu i quantitat.

    *Resultat esperat: 14 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name AS canco, ar.name AS artista, il.unit_price, il.quantity
    FROM invoice_line il
    JOIN track t ON il.track_id = t.track_id
    JOIN album al ON t.album_id = al.album_id
    JOIN artist ar ON al.artist_id = ar.artist_id
    WHERE il.invoice_id = 5;
    ```


    </details>

24. Mostra el nom i cognom (sense repeticions) dels clients que han comprat alguna cançó de `Queen`.

    *Resultat esperat: 15 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT DISTINCT c.first_name, c.last_name
    FROM customer c
    JOIN invoice i ON c.customer_id = i.customer_id
    JOIN invoice_line il ON i.invoice_id = il.invoice_id
    JOIN track t ON il.track_id = t.track_id
    JOIN album al ON t.album_id = al.album_id
    JOIN artist ar ON al.artist_id = ar.artist_id
    WHERE ar.name = 'Queen'
    ORDER BY c.last_name;
    ```


    </details>

25. Mostra el nom de les cançons de la playlist `Heavy Metal Classic`, el seu artista i el gènere.

    *Resultat esperat: 26 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name AS canco, ar.name AS artista, g.name AS genere
    FROM playlist p
    JOIN playlist_track pt ON p.playlist_id = pt.playlist_id
    JOIN track t ON pt.track_id = t.track_id
    JOIN album al ON t.album_id = al.album_id
    JOIN artist ar ON al.artist_id = ar.artist_id
    JOIN genre g ON t.genre_id = g.genre_id
    WHERE p.name = 'Heavy Metal Classic'
    ORDER BY ar.name;
    ```


    </details>

26. Mostra els clients i els empleats que viuen a la mateixa ciutat (nom del client, nom de l'empleat i ciutat).

    *Resultat esperat: 1 fila.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.first_name || ' ' || c.last_name AS client,
           e.first_name || ' ' || e.last_name AS empleat,
           c.city
    FROM customer c
    JOIN employee e ON c.city = e.city;
    ```

    **Resultat:**

    | client | empleat | city |
    |---|---|---|
    | Mark Philips | Andrew Adams | Edmonton |

    </details>

27. Mostra les cançons del gènere `Classical` que són a la playlist `Classical 101 - The Basics`, amb el compositor.

    *Resultat esperat: 25 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name, t.composer
    FROM playlist p
    JOIN playlist_track pt ON p.playlist_id = pt.playlist_id
    JOIN track t ON pt.track_id = t.track_id
    JOIN genre g ON t.genre_id = g.genre_id
    WHERE p.name = 'Classical 101 - The Basics'
      AND g.name = 'Classical';
    ```


    </details>

28. Mostra les cançons (nom, àlbum) que s'han venut a clients de `Spain`, sense repeticions.

    *Resultat esperat: 38 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT DISTINCT t.name AS canco, al.title AS album
    FROM customer c
    JOIN invoice i ON c.customer_id = i.customer_id
    JOIN invoice_line il ON i.invoice_id = il.invoice_id
    JOIN track t ON il.track_id = t.track_id
    JOIN album al ON t.album_id = al.album_id
    WHERE c.country = 'Spain'
    ORDER BY al.title, t.name;
    ```


    </details>

29. Mostra el nom de cada empleat, el del seu cap i el del cap del seu cap (doble *self join*). Han de sortir tots els empleats.

    *Resultat esperat: 8 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT e.first_name || ' ' || e.last_name AS empleat,
           c1.first_name || ' ' || c1.last_name AS cap,
           c2.first_name || ' ' || c2.last_name AS cap_del_cap
    FROM employee e
    LEFT JOIN employee c1 ON e.reports_to = c1.employee_id
    LEFT JOIN employee c2 ON c1.reports_to = c2.employee_id;
    ```


    </details>

30. Mostra els noms dels artistes (sense repeticions) que tenen alguna cançó de vídeo (el tipus de mitjà conté la paraula `video`).

    *Resultat esperat: 7 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT DISTINCT ar.name
    FROM artist ar
    JOIN album al ON ar.artist_id = al.artist_id
    JOIN track t ON al.album_id = t.album_id
    JOIN media_type m ON t.media_type_id = m.media_type_id
    WHERE m.name ILIKE '%video%'
    ORDER BY ar.name;
    ```


    </details>

31. Mostra les factures de l'any 2025 amb el nom del client i el nom de l'empleat que l'atén.

    *Resultat esperat: 80 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT i.invoice_id, i.invoice_date, i.total,
           c.first_name || ' ' || c.last_name AS client,
           e.first_name || ' ' || e.last_name AS empleat
    FROM invoice i
    JOIN customer c ON i.customer_id = c.customer_id
    JOIN employee e ON c.support_rep_id = e.employee_id
    WHERE EXTRACT(YEAR FROM i.invoice_date) = 2025
    ORDER BY i.invoice_date;
    ```


    </details>

32. Mostra tots els gèneres i, si n'hi ha, les cançons d'aquest gènere amb durada superior a 50 minuts. Han de sortir tots els gèneres encara que no tinguin cap cançó així. Pista: la condició ha d'anar al `ON`, no al `WHERE`.

    *Resultat esperat: 25 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT g.name AS genere, t.name AS canco
    FROM genre g
    LEFT JOIN track t ON t.genre_id = g.genre_id
                     AND t.milliseconds > 3000000
    ORDER BY g.name;
    ```


    </details>

33. Mostra les cançons que s'han venut a algun client atès per `Steve Johnson`, sense repeticions, ordenades per nom. Mostra només les 20 primeres.

    *Resultat esperat: 20 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT DISTINCT t.name
    FROM employee e
    JOIN customer c ON c.support_rep_id = e.employee_id
    JOIN invoice i ON i.customer_id = c.customer_id
    JOIN invoice_line il ON il.invoice_id = i.invoice_id
    JOIN track t ON t.track_id = il.track_id
    WHERE e.first_name = 'Steve' AND e.last_name = 'Johnson'
    ORDER BY t.name
    LIMIT 20;
    ```


    </details>

34. Mostra les parelles de cançons diferents que tenen exactament el mateix nom (mostra l'id i el nom de cadascuna). Cada parella només ha de sortir una vegada. Mostra les 20 primeres per nom.

    *Resultat esperat: 20 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t1.track_id, t2.track_id, t1.name
    FROM track t1
    JOIN track t2 ON t1.name = t2.name AND t1.track_id < t2.track_id
    ORDER BY t1.name
    LIMIT 20;
    ```


    </details>
## 3. Consultes d'agrupació (GROUP BY i HAVING)

### Nivell 1 — GROUP BY sobre una taula

1. Mostra el nombre de clients de cada país, ordenat de més a menys clients.

    *Resultat esperat: 24 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT country, COUNT(*) AS num_clients
    FROM customer
    GROUP BY country
    ORDER BY num_clients DESC;
    ```


    </details>

2. Mostra quants empleats hi ha de cada càrrec (`title`).

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT title, COUNT(*) AS num_empleats
    FROM employee
    GROUP BY title
    ORDER BY num_empleats DESC;
    ```

    **Resultat:**

    | title | num_empleats |
    |---|---|
    | Sales Support Agent | 3 |
    | IT Staff | 2 |
    | General Manager | 1 |
    | IT Manager | 1 |
    | Sales Manager | 1 |

    </details>

3. Mostra quants clients té assignats cada empleat de suport (`support_rep_id`).

    *Resultat esperat: 3 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT support_rep_id, COUNT(*) AS num_clients
    FROM customer
    GROUP BY support_rep_id
    ORDER BY support_rep_id;
    ```

    **Resultat:**

    | support_rep_id | num_clients |
    |---|---|
    | 3 | 21 |
    | 4 | 20 |
    | 5 | 18 |

    </details>

4. Mostra quantes cançons hi ha de cada preu (`unit_price`).

    *Resultat esperat: 2 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT unit_price, COUNT(*) AS num_cancons
    FROM track
    GROUP BY unit_price
    ORDER BY unit_price;
    ```

    **Resultat:**

    | unit_price | num_cancons |
    |---|---|
    | 0.99 | 3290 |
    | 1.99 | 213 |

    </details>

5. Mostra quantes cançons té cada gènere (`genre_id`), ordenat per l'identificador del gènere.

    *Resultat esperat: 25 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT genre_id, COUNT(*) AS num_cancons
    FROM track
    GROUP BY genre_id
    ORDER BY genre_id;
    ```


    </details>

6. Mostra quantes cançons té cada àlbum (`album_id`). Mostra només els 10 àlbums amb més cançons.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT album_id, COUNT(*) AS num_cancons
    FROM track
    GROUP BY album_id
    ORDER BY num_cancons DESC, album_id
    LIMIT 10;
    ```


    </details>

7. Mostra quants àlbums té cada artista (`artist_id`). Mostra només els 10 artistes amb més àlbums.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT artist_id, COUNT(*) AS num_albums
    FROM album
    GROUP BY artist_id
    ORDER BY num_albums DESC, artist_id
    LIMIT 10;
    ```


    </details>

8. Mostra quantes factures té cada client (`customer_id`), ordenat per identificador de client.

    *Resultat esperat: 59 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT customer_id, COUNT(*) AS num_factures
    FROM invoice
    GROUP BY customer_id
    ORDER BY customer_id;
    ```


    </details>

9. Mostra l'import total facturat a cada país de facturació, de més a menys.

    *Resultat esperat: 24 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT billing_country, SUM(total) AS total
    FROM invoice
    GROUP BY billing_country
    ORDER BY total DESC;
    ```


    </details>

10. Mostra els 5 països de facturació que han generat més ingressos.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT billing_country, SUM(total) AS total
    FROM invoice
    GROUP BY billing_country
    ORDER BY total DESC
    LIMIT 5;
    ```

    **Resultat:**

    | billing_country | total |
    |---|---|
    | USA | 523.06 |
    | Canada | 303.96 |
    | France | 195.10 |
    | Brazil | 190.10 |
    | Germany | 156.48 |

    </details>

11. Mostra l'import mitjà (2 decimals) de les factures de cada país de facturació, ordenat alfabèticament per país.

    *Resultat esperat: 24 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT billing_country, ROUND(AVG(total), 2) AS mitjana
    FROM invoice
    GROUP BY billing_country
    ORDER BY billing_country;
    ```


    </details>

12. Mostra, per a cada factura, el nombre de línies que té. Mostra només les 10 primeres factures per identificador.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id, COUNT(*) AS num_linies
    FROM invoice_line
    GROUP BY invoice_id
    ORDER BY invoice_id
    LIMIT 10;
    ```


    </details>

13. Mostra quantes cançons té cada playlist (`playlist_id`) a la taula `playlist_track`.

    *Resultat esperat: 14 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT playlist_id, COUNT(*) AS num_cancons
    FROM playlist_track
    GROUP BY playlist_id
    ORDER BY playlist_id;
    ```


    </details>

14. Per a cada tipus de mitjà (`media_type_id`), mostra el nombre de cançons i la durada mitjana en minuts (2 decimals).

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT media_type_id,
           COUNT(*) AS num_cancons,
           ROUND(AVG(milliseconds) / 60000.0, 2) AS durada_mitjana_min
    FROM track
    GROUP BY media_type_id
    ORDER BY media_type_id;
    ```

    **Resultat:**

    | media_type_id | num_cancons | durada_mitjana_min |
    |---|---|---|
    | 1 | 3034 | 4.43 |
    | 2 | 237 | 4.70 |
    | 3 | 214 | 39.05 |
    | 4 | 7 | 4.35 |
    | 5 | 11 | 4.61 |

    </details>

15. Mostra, per a cada gènere (`genre_id`), la durada de la cançó més curta i de la més llarga (en mil·lisegons).

    *Resultat esperat: 25 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT genre_id, MIN(milliseconds) AS mes_curta, MAX(milliseconds) AS mes_llarga
    FROM track
    GROUP BY genre_id
    ORDER BY genre_id;
    ```


    </details>

16. Mostra quants clients hi ha a cada ciutat dels Estats Units (`USA`).

    *Resultat esperat: 12 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT city, COUNT(*) AS num_clients
    FROM customer
    WHERE country = 'USA'
    GROUP BY city
    ORDER BY num_clients DESC, city;
    ```


    </details>

### Nivell 2 — HAVING, dates i agrupació per diverses columnes

17. Mostra els països que tenen més de 3 clients.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT country, COUNT(*) AS num_clients
    FROM customer
    GROUP BY country
    HAVING COUNT(*) > 3
    ORDER BY num_clients DESC;
    ```

    **Resultat:**

    | country | num_clients |
    |---|---|
    | USA | 13 |
    | Canada | 8 |
    | France | 5 |
    | Brazil | 5 |
    | Germany | 4 |

    </details>

18. Mostra els països que només tenen un client, ordenats alfabèticament.

    *Resultat esperat: 15 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT country
    FROM customer
    GROUP BY country
    HAVING COUNT(*) = 1
    ORDER BY country;
    ```


    </details>

19. Mostra el total facturat per any, ordenat cronològicament.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT EXTRACT(YEAR FROM invoice_date) AS any_factura, SUM(total) AS total
    FROM invoice
    GROUP BY EXTRACT(YEAR FROM invoice_date)
    ORDER BY any_factura;
    ```

    **Resultat:**

    | any_factura | total |
    |---|---|
    | 2021 | 449.46 |
    | 2022 | 481.45 |
    | 2023 | 469.58 |
    | 2024 | 477.53 |
    | 2025 | 450.58 |

    </details>

20. Per a cada any, mostra l'import de la factura mínima, la màxima i la mitjana (2 decimals).

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT EXTRACT(YEAR FROM invoice_date) AS any_factura,
           MIN(total) AS minima,
           MAX(total) AS maxima,
           ROUND(AVG(total), 2) AS mitjana
    FROM invoice
    GROUP BY EXTRACT(YEAR FROM invoice_date)
    ORDER BY any_factura;
    ```

    **Resultat:**

    | any_factura | minima | maxima | mitjana |
    |---|---|---|---|
    | 2021 | 0.99 | 13.86 | 5.42 |
    | 2022 | 0.99 | 21.86 | 5.80 |
    | 2023 | 0.99 | 21.86 | 5.66 |
    | 2024 | 0.99 | 23.86 | 5.75 |
    | 2025 | 0.99 | 25.86 | 5.63 |

    </details>

21. Mostra els 5 mesos (format `YYYY-MM`) amb més facturació.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT TO_CHAR(invoice_date, 'YYYY-MM') AS mes, SUM(total) AS total
    FROM invoice
    GROUP BY TO_CHAR(invoice_date, 'YYYY-MM')
    ORDER BY total DESC
    LIMIT 5;
    ```

    **Resultat:**

    | mes | total |
    |---|---|
    | 2022-01 | 52.62 |
    | 2023-04 | 51.62 |
    | 2023-06 | 50.62 |
    | 2025-11 | 49.62 |
    | 2024-08 | 47.62 |

    </details>

22. Mostra el nombre de factures i el total facturat de cada mes de l'any 2024 (número de mes de l'1 al 12).

    *Resultat esperat: 12 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT EXTRACT(MONTH FROM invoice_date) AS mes,
           COUNT(*) AS num_factures,
           SUM(total) AS total
    FROM invoice
    WHERE EXTRACT(YEAR FROM invoice_date) = 2024
    GROUP BY EXTRACT(MONTH FROM invoice_date)
    ORDER BY mes;
    ```


    </details>

23. Mostra quantes factures s'han emès cada dia de la setmana (0 = diumenge ... 6 = dissabte).

    *Resultat esperat: 7 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT EXTRACT(DOW FROM invoice_date) AS dia_setmana, COUNT(*) AS num_factures
    FROM invoice
    GROUP BY EXTRACT(DOW FROM invoice_date)
    ORDER BY dia_setmana;
    ```


    </details>

24. Mostra els 10 compositors amb més cançons (sense tenir en compte les cançons sense compositor).

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT composer, COUNT(*) AS num_cancons
    FROM track
    WHERE composer IS NOT NULL
    GROUP BY composer
    ORDER BY num_cancons DESC, composer
    LIMIT 10;
    ```


    </details>

25. Mostra els compositors que tenen entre 15 i 20 cançons (ambdós inclosos).

    *Resultat esperat: 13 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT composer, COUNT(*) AS num_cancons
    FROM track
    WHERE composer IS NOT NULL
    GROUP BY composer
    HAVING COUNT(*) BETWEEN 15 AND 20
    ORDER BY num_cancons DESC, composer;
    ```


    </details>

26. Mostra les ciutats de facturació on l'import mitjà de les factures és superior a 6.

    *Resultat esperat: 11 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT billing_city, ROUND(AVG(total), 2) AS mitjana
    FROM invoice
    GROUP BY billing_city
    HAVING AVG(total) > 6
    ORDER BY mitjana DESC;
    ```


    </details>

27. Per a cada client (`customer_id`), mostra el nombre de factures i l'import total gastat. Mostra només els clients que han gastat més de 45.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT customer_id, COUNT(*) AS num_factures, SUM(total) AS total_gastat
    FROM invoice
    GROUP BY customer_id
    HAVING SUM(total) > 45
    ORDER BY total_gastat DESC;
    ```

    **Resultat:**

    | customer_id | num_factures | total_gastat |
    |---|---|---|
    | 6 | 7 | 49.62 |
    | 26 | 7 | 47.62 |
    | 57 | 7 | 46.62 |
    | 45 | 7 | 45.62 |
    | 46 | 7 | 45.62 |

    </details>

28. Mostra els identificadors dels àlbums que tenen més de 20 cançons i quantes en tenen.

    *Resultat esperat: 17 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT album_id, COUNT(*) AS num_cancons
    FROM track
    GROUP BY album_id
    HAVING COUNT(*) > 20
    ORDER BY num_cancons DESC;
    ```


    </details>

29. Mostra els àlbums (`album_id`) que només tenen una cançó.

    *Resultat esperat: 82 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT album_id
    FROM track
    GROUP BY album_id
    HAVING COUNT(*) = 1
    ORDER BY album_id;
    ```


    </details>

30. Mostra, per a cada gènere (`genre_id`), la durada total de les seves cançons en hores (2 decimals), de més a menys.

    *Resultat esperat: 25 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT genre_id, ROUND(SUM(milliseconds) / 3600000.0, 2) AS hores
    FROM track
    GROUP BY genre_id
    ORDER BY hores DESC;
    ```


    </details>

31. Mostra els gèneres (`genre_id`) en què la durada mitjana de les cançons supera els 5 minuts, amb la mitjana en minuts (2 decimals).

    *Resultat esperat: 7 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT genre_id, ROUND(AVG(milliseconds) / 60000.0, 2) AS mitjana_min
    FROM track
    GROUP BY genre_id
    HAVING AVG(milliseconds) > 300000
    ORDER BY mitjana_min DESC;
    ```


    </details>

32. Per a cada país de facturació i any, mostra el nombre de factures i el total facturat. Mostra només les combinacions amb més de 30 € facturats i ordena per país i any.

    *Resultat esperat: 25 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT billing_country,
           EXTRACT(YEAR FROM invoice_date) AS any_factura,
           COUNT(*) AS num_factures,
           SUM(total) AS total
    FROM invoice
    GROUP BY billing_country, EXTRACT(YEAR FROM invoice_date)
    HAVING SUM(total) > 30
    ORDER BY billing_country, any_factura;
    ```


    </details>

33. Per a cada gènere i preu (`genre_id`, `unit_price`), mostra quantes cançons hi ha. Ordena per gènere i preu.

    *Resultat esperat: 25 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT genre_id, unit_price, COUNT(*) AS num_cancons
    FROM track
    GROUP BY genre_id, unit_price
    ORDER BY genre_id, unit_price;
    ```


    </details>

34. Mostra els clients (`customer_id`) que tenen alguna factura superior a 15 €, juntament amb l'import de la seva factura més alta. Pista: es pot fer amb `HAVING MAX(...)`.

    *Resultat esperat: 11 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT customer_id, MAX(total) AS factura_maxima
    FROM invoice
    GROUP BY customer_id
    HAVING MAX(total) > 15
    ORDER BY factura_maxima DESC;
    ```


    </details>

35. Mostra els dominis de correu (la part que va després de l'`@`) dels clients i quants clients fan servir cadascun. Mostra només els dominis que fan servir 2 clients o més.

    *Resultat esperat: 9 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT SPLIT_PART(email, '@', 2) AS domini, COUNT(*) AS num_clients
    FROM customer
    GROUP BY SPLIT_PART(email, '@', 2)
    HAVING COUNT(*) >= 2
    ORDER BY num_clients DESC, domini;
    ```


    </details>

36. Mostra per a cada client (`customer_id`) la data de la primera i de l'última factura. Mostra només els 10 primers clients.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT customer_id, MIN(invoice_date) AS primera, MAX(invoice_date) AS ultima
    FROM invoice
    GROUP BY customer_id
    ORDER BY customer_id
    LIMIT 10;
    ```


    </details>

37. Mostra les factures (`invoice_id`) que tenen més de 10 línies i quantes línies tenen.

    *Resultat esperat: 59 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT invoice_id, COUNT(*) AS num_linies
    FROM invoice_line
    GROUP BY invoice_id
    HAVING COUNT(*) > 10
    ORDER BY num_linies DESC, invoice_id;
    ```


    </details>

38. Mostra quantes cançons hi ha per a cada lletra inicial del nom de la cançó. Mostra només les lletres que tenen més de 200 cançons.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT LEFT(name, 1) AS inicial, COUNT(*) AS num_cancons
    FROM track
    GROUP BY LEFT(name, 1)
    HAVING COUNT(*) > 200
    ORDER BY num_cancons DESC;
    ```

    **Resultat:**

    | inicial | num_cancons |
    |---|---|
    | T | 368 |
    | S | 366 |
    | B | 224 |
    | C | 213 |
    | M | 208 |

    </details>

39. Mostra, per a cada ciutat on hi ha clients, el nombre de clients i quants empleats diferents els atenen. Mostra només les ciutats amb més d'un client.

    *Resultat esperat: 6 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.city,
           COUNT(*) AS num_clients,
           COUNT(DISTINCT c.support_rep_id) AS num_empleats
    FROM customer c
    GROUP BY c.city
    HAVING COUNT(*) > 1
    ORDER BY num_clients DESC, c.city;
    ```


    </details>

### Nivell 3 — Agrupació amb JOIN

40. Mostra el nom de cada gènere i el nombre de cançons que té, ordenat de més a menys.

    *Resultat esperat: 25 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT g.name, COUNT(*) AS num_cancons
    FROM genre g
    JOIN track t ON t.genre_id = g.genre_id
    GROUP BY g.genre_id, g.name
    ORDER BY num_cancons DESC;
    ```


    </details>

41. Mostra els 10 artistes amb més àlbums (nom de l'artista) i quants en tenen.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT ar.name, COUNT(*) AS num_albums
    FROM artist ar
    JOIN album al ON ar.artist_id = al.artist_id
    GROUP BY ar.artist_id, ar.name
    ORDER BY num_albums DESC, ar.name
    LIMIT 10;
    ```


    </details>

42. Mostra el nom del tipus de mitjà i quantes cançons n'hi ha de cada un.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT m.name, COUNT(*) AS num_cancons
    FROM media_type m
    JOIN track t ON t.media_type_id = m.media_type_id
    GROUP BY m.media_type_id, m.name
    ORDER BY num_cancons DESC;
    ```

    **Resultat:**

    | name | num_cancons |
    |---|---|
    | MPEG audio file | 3034 |
    | Protected AAC audio file | 237 |
    | Protected MPEG-4 video file | 214 |
    | AAC audio file | 11 |
    | Purchased AAC audio file | 7 |

    </details>

43. Mostra el total de vendes gestionat per cada empleat de suport (nom complet i import total).

    *Resultat esperat: 3 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT e.first_name || ' ' || e.last_name AS empleat, SUM(i.total) AS vendes
    FROM employee e
    JOIN customer c ON c.support_rep_id = e.employee_id
    JOIN invoice i ON i.customer_id = c.customer_id
    GROUP BY e.employee_id, e.first_name, e.last_name
    ORDER BY vendes DESC;
    ```

    **Resultat:**

    | empleat | vendes |
    |---|---|
    | Jane Peacock | 833.04 |
    | Margaret Park | 775.40 |
    | Steve Johnson | 720.16 |

    </details>

44. Mostra els 10 millors clients (nom complet i país) segons l'import total gastat.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.first_name || ' ' || c.last_name AS client, c.country, SUM(i.total) AS gastat
    FROM customer c
    JOIN invoice i ON i.customer_id = c.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.country
    ORDER BY gastat DESC
    LIMIT 10;
    ```


    </details>

45. Mostra els ingressos generats per cada gènere (preu unitari × quantitat de les línies de factura), de més a menys.

    *Resultat esperat: 24 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT g.name, SUM(il.unit_price * il.quantity) AS ingressos
    FROM genre g
    JOIN track t ON t.genre_id = g.genre_id
    JOIN invoice_line il ON il.track_id = t.track_id
    GROUP BY g.genre_id, g.name
    ORDER BY ingressos DESC;
    ```


    </details>

46. Mostra els 10 artistes que han generat més ingressos.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT ar.name, SUM(il.unit_price * il.quantity) AS ingressos
    FROM artist ar
    JOIN album al ON al.artist_id = ar.artist_id
    JOIN track t ON t.album_id = al.album_id
    JOIN invoice_line il ON il.track_id = t.track_id
    GROUP BY ar.artist_id, ar.name
    ORDER BY ingressos DESC, ar.name
    LIMIT 10;
    ```


    </details>

47. Mostra les 10 cançons més venudes (suma de quantitats) amb el nom de l'artista. En cas d'empat, ordena per nom de cançó.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.name AS canco, ar.name AS artista, SUM(il.quantity) AS unitats
    FROM invoice_line il
    JOIN track t ON il.track_id = t.track_id
    JOIN album al ON t.album_id = al.album_id
    JOIN artist ar ON al.artist_id = ar.artist_id
    GROUP BY t.track_id, t.name, ar.name
    ORDER BY unitats DESC, t.name
    LIMIT 10;
    ```


    </details>

48. Mostra totes les playlists (id i nom) amb el nombre de cançons que tenen, incloent-hi les que en tenen 0.

    *Resultat esperat: 18 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT p.playlist_id, p.name, COUNT(pt.track_id) AS num_cancons
    FROM playlist p
    LEFT JOIN playlist_track pt ON pt.playlist_id = p.playlist_id
    GROUP BY p.playlist_id, p.name
    ORDER BY p.playlist_id;
    ```


    </details>

49. Mostra els 10 àlbums amb la durada total més llarga (en minuts, 2 decimals) i el seu artista.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT al.title, ar.name, ROUND(SUM(t.milliseconds) / 60000.0, 2) AS minuts
    FROM album al
    JOIN artist ar ON al.artist_id = ar.artist_id
    JOIN track t ON t.album_id = al.album_id
    GROUP BY al.album_id, al.title, ar.name
    ORDER BY minuts DESC
    LIMIT 10;
    ```


    </details>

50. Per a cada país, mostra el nombre de clients i el total facturat a aquests clients. Compte: per comptar clients cal `COUNT(DISTINCT ...)`.

    *Resultat esperat: 24 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.country,
           COUNT(DISTINCT c.customer_id) AS num_clients,
           SUM(i.total) AS facturat
    FROM customer c
    JOIN invoice i ON i.customer_id = c.customer_id
    GROUP BY c.country
    ORDER BY facturat DESC;
    ```


    </details>

51. Mostra quantes cançons de cada gènere han comprat els clients dels Estats Units (`USA`), de més a menys.

    *Resultat esperat: 22 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT g.name, SUM(il.quantity) AS unitats
    FROM customer c
    JOIN invoice i ON i.customer_id = c.customer_id
    JOIN invoice_line il ON il.invoice_id = i.invoice_id
    JOIN track t ON t.track_id = il.track_id
    JOIN genre g ON g.genre_id = t.genre_id
    WHERE c.country = 'USA'
    GROUP BY g.genre_id, g.name
    ORDER BY unitats DESC, g.name;
    ```


    </details>

52. Mostra el nombre d'unitats venudes per a cada tipus de mitjà.

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT m.name, SUM(il.quantity) AS unitats
    FROM media_type m
    JOIN track t ON t.media_type_id = m.media_type_id
    JOIN invoice_line il ON il.track_id = t.track_id
    GROUP BY m.media_type_id, m.name
    ORDER BY unitats DESC;
    ```

    **Resultat:**

    | name | unitats |
    |---|---|
    | MPEG audio file | 1976 |
    | Protected AAC audio file | 146 |
    | Protected MPEG-4 video file | 111 |
    | Purchased AAC audio file | 4 |
    | AAC audio file | 3 |

    </details>

53. Mostra el total de vendes de cada empleat de suport per any.

    *Resultat esperat: 15 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT e.first_name || ' ' || e.last_name AS empleat,
           EXTRACT(YEAR FROM i.invoice_date) AS any_factura,
           SUM(i.total) AS vendes
    FROM employee e
    JOIN customer c ON c.support_rep_id = e.employee_id
    JOIN invoice i ON i.customer_id = c.customer_id
    GROUP BY e.employee_id, e.first_name, e.last_name, EXTRACT(YEAR FROM i.invoice_date)
    ORDER BY empleat, any_factura;
    ```


    </details>

54. Mostra els clients que han comprat cançons de més de 10 gèneres diferents i quants gèneres han comprat.

    *Resultat esperat: 2 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.first_name, c.last_name, COUNT(DISTINCT t.genre_id) AS num_generes
    FROM customer c
    JOIN invoice i ON i.customer_id = c.customer_id
    JOIN invoice_line il ON il.invoice_id = i.invoice_id
    JOIN track t ON t.track_id = il.track_id
    GROUP BY c.customer_id, c.first_name, c.last_name
    HAVING COUNT(DISTINCT t.genre_id) > 10
    ORDER BY num_generes DESC, c.last_name;
    ```

    **Resultat:**

    | first_name | last_name | num_generes |
    |---|---|---|
    | Luis | Rojas | 12 |
    | Ladislav | Kovács | 11 |

    </details>

55. Mostra els artistes que tenen cançons de més d'un gènere i quants gèneres diferents tenen.

    *Resultat esperat: 21 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT ar.name, COUNT(DISTINCT t.genre_id) AS num_generes
    FROM artist ar
    JOIN album al ON al.artist_id = ar.artist_id
    JOIN track t ON t.album_id = al.album_id
    GROUP BY ar.artist_id, ar.name
    HAVING COUNT(DISTINCT t.genre_id) > 1
    ORDER BY num_generes DESC, ar.name;
    ```


    </details>

56. Mostra, per a cada cap, quants empleats li reporten directament.

    *Resultat esperat: 3 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.first_name || ' ' || c.last_name AS cap, COUNT(*) AS subordinats
    FROM employee e
    JOIN employee c ON e.reports_to = c.employee_id
    GROUP BY c.employee_id, c.first_name, c.last_name
    ORDER BY subordinats DESC;
    ```

    **Resultat:**

    | cap | subordinats |
    |---|---|
    | Nancy Edwards | 3 |
    | Michael Mitchell | 2 |
    | Andrew Adams | 2 |

    </details>

57. Mostra el títol i l'artista dels àlbums dels quals no s'ha venut mai cap cançó.

    *Resultat esperat: 43 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT al.title, ar.name
    FROM album al
    JOIN artist ar ON ar.artist_id = al.artist_id
    JOIN track t ON t.album_id = al.album_id
    LEFT JOIN invoice_line il ON il.track_id = t.track_id
    GROUP BY al.album_id, al.title, ar.name
    HAVING COUNT(il.invoice_line_id) = 0
    ORDER BY ar.name, al.title;
    ```


    </details>

58. Mostra els ingressos mensuals (format `YYYY-MM`) de l'any 2025 provinents de cançons del gènere `Rock`.

    *Resultat esperat: 12 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT TO_CHAR(i.invoice_date, 'YYYY-MM') AS mes,
           SUM(il.unit_price * il.quantity) AS ingressos
    FROM invoice i
    JOIN invoice_line il ON il.invoice_id = i.invoice_id
    JOIN track t ON t.track_id = il.track_id
    JOIN genre g ON g.genre_id = t.genre_id
    WHERE g.name = 'Rock'
      AND EXTRACT(YEAR FROM i.invoice_date) = 2025
    GROUP BY TO_CHAR(i.invoice_date, 'YYYY-MM')
    ORDER BY mes;
    ```


    </details>

59. Mostra, per a cada playlist que tingui cançons, la seva durada total en hores (2 decimals).

    *Resultat esperat: 14 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT p.playlist_id, p.name, ROUND(SUM(t.milliseconds) / 3600000.0, 2) AS hores
    FROM playlist p
    JOIN playlist_track pt ON pt.playlist_id = p.playlist_id
    JOIN track t ON t.track_id = pt.track_id
    GROUP BY p.playlist_id, p.name
    ORDER BY hores DESC;
    ```


    </details>

60. Mostra els 5 compositors que han generat més ingressos (excloent les cançons sense compositor).

    *Resultat esperat: 5 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT t.composer, SUM(il.unit_price * il.quantity) AS ingressos
    FROM track t
    JOIN invoice_line il ON il.track_id = t.track_id
    WHERE t.composer IS NOT NULL
    GROUP BY t.composer
    ORDER BY ingressos DESC, t.composer
    LIMIT 5;
    ```

    **Resultat:**

    | composer | ingressos |
    |---|---|
    | Steve Harris | 57.42 |
    | U2 | 32.67 |
    | Billy Corgan | 22.77 |
    | Bill Berry-Peter Buck-Mike Mills-Michael Stipe | 21.78 |
    | Titas | 21.78 |

    </details>

61. Mostra el nombre de cançons de cada artista que apareixen a la playlist `90’s Music` (fixa't que l'apòstrof és tipogràfic). Mostra els 10 artistes amb més cançons.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT ar.name, COUNT(*) AS num_cancons
    FROM playlist p
    JOIN playlist_track pt ON pt.playlist_id = p.playlist_id
    JOIN track t ON t.track_id = pt.track_id
    JOIN album al ON al.album_id = t.album_id
    JOIN artist ar ON ar.artist_id = al.artist_id
    WHERE p.name = '90’s Music'
    GROUP BY ar.artist_id, ar.name
    ORDER BY num_cancons DESC, ar.name
    LIMIT 10;
    ```


    </details>

62. Mostra les factures que contenen cançons de 3 o més gèneres diferents, juntament amb el nom del client.

    *Resultat esperat: 90 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT i.invoice_id, c.first_name, c.last_name, COUNT(DISTINCT t.genre_id) AS num_generes
    FROM invoice i
    JOIN customer c ON c.customer_id = i.customer_id
    JOIN invoice_line il ON il.invoice_id = i.invoice_id
    JOIN track t ON t.track_id = il.track_id
    GROUP BY i.invoice_id, c.first_name, c.last_name
    HAVING COUNT(DISTINCT t.genre_id) >= 3
    ORDER BY num_generes DESC, i.invoice_id;
    ```


    </details>

63. Per a cada client, mostra el nombre de cançons diferents que ha comprat i el nombre d'artistes diferents. Ordena per nombre d'artistes descendent i mostra els 10 primers.

    *Resultat esperat: 10 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.first_name, c.last_name,
           COUNT(DISTINCT il.track_id) AS cancons,
           COUNT(DISTINCT al.artist_id) AS artistes
    FROM customer c
    JOIN invoice i ON i.customer_id = c.customer_id
    JOIN invoice_line il ON il.invoice_id = i.invoice_id
    JOIN track t ON t.track_id = il.track_id
    JOIN album al ON al.album_id = t.album_id
    GROUP BY c.customer_id, c.first_name, c.last_name
    ORDER BY artistes DESC, c.last_name
    LIMIT 10;
    ```


    </details>

64. Mostra tots els gèneres amb el nombre de línies de factura d'aquest gènere facturades a `France`. Han de sortir també els gèneres amb 0 vendes a França. Pista: la condició del país ha d'anar a l'`ON`.

    *Resultat esperat: 25 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT g.name, COUNT(i.invoice_id) AS linies_venudes
    FROM genre g
    LEFT JOIN track t ON t.genre_id = g.genre_id
    LEFT JOIN invoice_line il ON il.track_id = t.track_id
    LEFT JOIN invoice i ON i.invoice_id = il.invoice_id
                       AND i.billing_country = 'France'
    GROUP BY g.genre_id, g.name
    ORDER BY linies_venudes DESC, g.name;
    ```


    </details>

65. Mostra la mitjana d'import de les factures per a cada empleat de suport, només per als empleats amb una mitjana superior a 5.7.

    *Resultat esperat: 2 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT e.first_name, e.last_name, ROUND(AVG(i.total), 2) AS mitjana
    FROM employee e
    JOIN customer c ON c.support_rep_id = e.employee_id
    JOIN invoice i ON i.customer_id = c.customer_id
    GROUP BY e.employee_id, e.first_name, e.last_name
    HAVING AVG(i.total) > 5.7
    ORDER BY mitjana DESC;
    ```

    **Resultat:**

    | first_name | last_name | mitjana |
    |---|---|---|
    | Steve | Johnson | 5.72 |
    | Jane | Peacock | 5.71 |

    </details>

66. Mostra els artistes amb més de 5 àlbums, ordenats per nombre d'àlbums i nom.

    *Resultat esperat: 6 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT ar.name, COUNT(*) AS num_albums
    FROM artist ar
    JOIN album al ON al.artist_id = ar.artist_id
    GROUP BY ar.artist_id, ar.name
    HAVING COUNT(*) > 5
    ORDER BY num_albums DESC, ar.name;
    ```


    </details>

67. Gairebé tots els clients tenen 7 factures. Mostra el nom, el cognom i el país dels clients que en tenen menys de 7, i quantes en tenen.

    *Resultat esperat: 1 fila.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT c.first_name, c.last_name, c.country, COUNT(*) AS num_factures
    FROM customer c
    JOIN invoice i ON i.customer_id = c.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.country
    HAVING COUNT(*) < 7;
    ```

    **Resultat:**

    | first_name | last_name | country | num_factures |
    |---|---|---|---|
    | Puja | Srivastava | India | 6 |

    </details>

68. Mostra el nom de l'artista i el preu mitjà (2 decimals) de les seves cançons, només per als artistes amb una mitjana superior a 1.5.

    *Resultat esperat: 6 files.*

    <details>
    <summary>Solució</summary>

    ```sql
    SELECT ar.name, ROUND(AVG(t.unit_price), 2) AS preu_mitja
    FROM artist ar
    JOIN album al ON al.artist_id = ar.artist_id
    JOIN track t ON t.album_id = al.album_id
    GROUP BY ar.artist_id, ar.name
    HAVING AVG(t.unit_price) > 1.5
    ORDER BY preu_mitja DESC, ar.name;
    ```


    </details>
