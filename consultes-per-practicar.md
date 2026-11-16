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
