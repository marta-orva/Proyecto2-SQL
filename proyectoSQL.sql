---------
--1.Muestra los nombres de todas las películas con una clasificación por edades de ‘R’
---------
select title from film f where rating = 'R';
---------
--2.Encuentra los nombres de los actores que tengan un “actor_id” entre 30 y 40
---------
select  first_name from actor a where actor_id >= 30 and a.actor_id <= 40;
---------
--3. Obtén las películas cuyo idioma coincide con el idioma original
---------
select title from film f where language_id = original_language_id;
---------
--4. Ordena las películas por duración de forma ascendente
---------
select title from film f order by length asc;
---------
--5. Encuentra el nombre y apellido de los actores que tengan ‘Allen’ en su apellido
---------
select first_name, last_name from actor a where last_name = 'ALLEN'; 
-- usamos el apellido en mayúsculas 'ALLEN' porque así están almacenados los registros en la tabla
---------
--6.Encuentra la cantidad total de películas en cada clasificación de la tabla “film” y muestra la clasificación junto con el recuento
---------
select count(*),rating from film f group by rating;
---------
--7. Encuentra el título de todas las películas que son ‘PG-13’ o tienen una duración mayor a 3 horas en la tabla film
---------
select title  from film f where rating = 'PG-13' or length > 180;
---------
--8. Encuentra la variabilidad de lo que costaría reemplazar las películas
---------
select variance(replacement_cost) from film;
---------
--9. Encuentra la mayor y menor duración de una película de nuestra BBDD
---------
select MIN(length) as menor_duracion, MAX(length) as mayor_duracion from film;
---------
--10. Encuentra lo que costó el antepenúltimo alquiler ordenado por día.
---------
select p.amount as coste_alquiler, r.rental_date from rental r
join payment p on r.rental_id = p.rental_id
order by r.rental_date desc
limit 1 offset 2;
-- ordenamos de forma descendente por fecha y saltamos los 2 primeros registros (offset 2) para obtener el antepenúltimo alquiler
---------
--11. Encuentra el título de las películas en la tabla “film” que no sean ni ‘NC17’ ni ‘G’ en cuanto a su clasificación
-- NC17 no existe remplazado con NC-17 que existe
---------
select f.title from film f where f.rating NOT in ('NC-17', 'G');
-- usamos not in para excluir las clasificaciones 'NC-17' y 'G'
---------
--12. Encuentra el promedio de duración de las películas para cada clasificación de la tabla film y muestra la clasificación junto con el promedio de duración.
---------
select rating as clasificacion, avg(length) as promedio_duracion
from film 
group by rating;
---------
--13. Encuentra el título de todas las películas que tengan una duración mayor a 180 minutos.
---------
select f.title from film f where f.length  > 180;
---------
--14. ¿Cuánto dinero ha generado en total la empresa?
---------
select sum(amount) from payment;
---------
--15. Muestra los 10 clientes con mayor valor de id.
---------
select c.first_name , c.last_name  from customer c
order by customer_id desc
limit 10;
---------
--16. Encuentra el nombre y apellido de los actores que aparecen en la película con título ‘Egg Igby’.
---------
select a.first_name, a.last_name from film f 
join film_actor fa on fa.film_id = f.film_id
join actor a on a.actor_id = fa.actor_id 
where f.title = 'EGG IGBY';
-- unimos film con actor a través de la tabla intermedia film_actor
---------
--17. Selecciona todos los nombres de las películas únicos.
---------
select distinct title from film;
---------
--18. Encuentra el título de las películas que son comedias y tienen una duración mayor a 180 minutos en la tabla “film”
---------
select f.title from film f 
join film_category fc on fc.film_id = f.film_id 
join category c on c.category_id = fc.category_id 
where c.name = 'Comedy' and f.length > 180;
-- cruzamos film con category mediante film_category y aplicamos ambos filtros en el where
---------
--19. Encuentra las categorías de películas que tienen un promedio de duración superior a 110 minutos y muestra el nombre de la categoría junto con el promedio de duración.
---------
select c.name as categoria, avg(length) as promedio_duracion
from film f 
join film_category fc on fc.film_id = f.film_id 
join category c on c.category_id = fc.category_id 
where f.length > 110
group by c.name;
-- filtramos con where las películas de más de 110 minutos y agrupamos por nombre de categoría para calcular su promedio
---------
--20. ¿Cuál es la media de duración del alquiler de las películas?
---------
select avg(f.rental_duration ) from film f;
---------
--21. Crea una columna con el nombre y apellidos de todos los actores y actrices.
---------
select concat(a.first_name, ' ', a.last_name) from actor a;
---------
--22. Números de alquiler por día, ordenados por cantidad de alquiler de forma descendente.
---------
select rental_date , count(*) as total_alquileres
from rental
group by rental_date
order by total_alquileres desc;
-- agrupamos por rental_date y ordenamos de forma descendente según el conteo de alquileres
---------
--23. Encuentra las películas con una duración superior al promedio.
---------
select f.title from film f where f.length > (select avg(length) from film);
-- la subconsulta calcula primero la duración media global para compararla con cada película
---------
--24. Averigua el número de alquileres registrados por mes.
---------
select to_char(r.rental_date, 'yyyy-mm') as mes, count(r.*) as total_alquileres
from rental r
group by to_char(rental_date, 'yyyy-mm')
order by mes;
-- formateamos la fecha a 'yyyy-mm' con to_char para agrupar todos los alquileres de cada mes y año
---------
--25. Encuentra el promedio, la desviación estándar y varianza del total pagado.
---------
select avg(p.amount) as promedio, stddev(p.amount) as desviacion_estandar, variance(p.amount) as varianza from payment p;
---------
--26. ¿Qué películas se alquilan por encima del precio medio?
---------
select f.title from film f where f.rental_rate > (select avg(rental_rate) from film);
-- comparamos la tarifa de alquiler con el promedio calculado dinámicamente en la subconsulta
---------
--27. Muestra el id de los actores que hayan participado en más de 40 películas.
---------
select fa.actor_id from film_actor fa 
group by fa.actor_id
having count(fa.film_id) > 40;
-- agrupamos por actor_id y filtramos con having los grupos con más de 40 registros
---------
--28. Obtener todas las películas y, si están disponibles en el inventario, mostrar la cantidad disponible.
---------
select f.title, count(i.inventory_id) from film f
left join inventory i on i.film_id = f.film_id
group by f.title ;
-- usamos left join para incluir todas las películas del catálogo aunque tengan 0 copias en inventario
---------
--29. Obtener los actores y el número de películas en las que ha actuado.
---------
select a.first_name , a.last_name, count(fa.film_id) as "número de películas" from actor a 
join film_actor fa on fa.actor_id = a.actor_id 
group by a.first_name , a.last_name;
-- unimos actor con film_actor mediante join y agrupamos por nombre y apellido para contar sus películas
---------
--30. Obtener todas las películas y mostrar los actores que han actuado en ellas, incluso si algunas películas no tienen actores asociados.
---------
select f.title, string_agg(concat(a.first_name, ' ', a.last_name), ', ') as actores
from film f
left join film_actor fa on f.film_id = fa.film_id
left join actor a on fa.actor_id = a.actor_id
group by f.film_id, f.title;
-- usamos left join para conservar películas sin reparto y string_agg para concatenar los nombres en una sola fila
---------
--31. Obtener todos los actores y mostrar las películas en las que han actuado, incluso si algunos actores no han actuado en ninguna película.
---------
select f.title, string_agg(concat(a.first_name, ' ', a.last_name), ', ') as actores
from actor a
left join film_actor fa on a.actor_id  = fa.actor_id
left join film f on fa.actor_id = a.actor_id
group by f.film_id, f.title;
-- partimos desde actor con left join hacia film_actor y film y concatenamos los nombres con string_agg
---------
--32. Obtener todas las películas que tenemos y todos los registros de alquiler.
---------
select f.title, r.rental_id, r.rental_date
from film f
full outer join inventory i on f.film_id = i.film_id
full outer join rental r on i.inventory_id = r.inventory_id;
-- usamos full outer join para conservar tanto películas nunca alquiladas como posibles registros sin película asociada
---------
--33. Encuentra los 5 clientes que más dinero se hayan gastado con nosotros.
---------
select c.first_name, c.last_name, sum(p.amount)
from customer c
join payment p on c.customer_id = p.customer_id
group by c.customer_id, c.first_name, c.last_name
order by sum(p.amount) desc
limit 5;
---------
--34. Selecciona todos los actores cuyo primer nombre es 'Johnny'.
---------
select a.first_name, a.last_name from actor a where a.first_name = 'JOHNNY';
---------
--35. Renombra la columna “first_name” como Nombre y “last_name” como Apellido.
---------
select a.first_name as "Nombre", a.last_name as "Apellido" from actor a where a.first_name = 'JOHNNY';
---------
--36. Encuentra el ID del actor más bajo y más alto en la tabla actor.
---------
select min(a.actor_id), max(a.actor_id) from actor a;
---------
--37. Cuenta cuántos actores hay en la tabla “actor”.
---------
select count(a.actor_id) from actor a;
---------
--38. Selecciona todos los actores y ordénalos por apellido en orden ascendente.
---------
select a.first_name, a.last_name from actor a 
order by a.last_name asc;
---------
--39. Selecciona las primeras 5 películas de la tabla “film”.
---------
select f.title from film f 
limit 5;
---------
--40. Agrupa los actores por su nombre y cuenta cuántos actores tienen el mismo nombre. ¿Cuál es el nombre más repetido?
---------
select a.first_name, count(a.actor_id) from actor a 
group by a.first_name
order by count(a.actor_id) desc;
---------
--41. Encuentra todos los alquileres y los nombres de los clientes que los realizaron.
---------
select r.rental_id, c.first_name, c.last_name  from rental r 
join customer c on c.customer_id = r.customer_id;
---------
--42. Muestra todos los clientes y sus alquileres si existen, incluyendo aquellos que no tienen alquileres.
---------
select c.first_name, c.last_name, r.rental_id  from customer c
left join rental r on c.customer_id = r.customer_id;
-- usamos left join desde customer para mantener en el listado a los clientes que nunca han alquilado
---------
--43.  Realiza un CROSS JOIN entre las tablas film y category. ¿Aporta valor esta consulta? ¿Por qué? Deja después de la consulta la contestación.
---------
select f.title, c.name 
from film f
cross join category c;
-- No aporta valor porque vincula cada categoria con cada film
---------
--44.  Encuentra los actores que han participado en películas de la categoría 'Action'
---------
select a.first_name, a.last_name from actor a 
join film_actor fa on fa.actor_id = a.actor_id 
join film f on f.film_id = fa.film_id 
join film_category fc on fc.film_id = fa.film_id 
join category c on c.category_id = fc.category_id 
where c.name = 'Action'; 
-- recorremos las tablas desde actor hasta category filtrando por la categoría 'Action'
---------
--45.  Encuentra todos los actores que no han participado en películas.
---------
select a.first_name, a.last_name
from actor a
where a.actor_id not in (select actor_id from film_actor);
-- filtramos con not in los ids de actores que no aparecen en la tabla intermedia film_actor
---------
--46.  Selecciona el nombre de los actores y la cantidad de películas en las que han participado.
---------
select a.first_name, a.last_name, count(fa.film_id)
from actor a
join film_actor fa on fa.actor_id = a.actor_id
group by a.first_name, a.last_name;
---------
--47.  Crea una vista llamada “actor_num_peliculas” que muestre los nombres de los actores y el número de películas en las que han participado.
---------
create view actor_num_peliculas as
select 
    a.first_name, 
    a.last_name, 
    count(fa.film_id) as num_peliculas
from actor a
join film_actor fa on a.actor_id = fa.actor_id
group by a.first_name, a.last_name;
-- creamos una vista (create view) para consultar recurrentemente el conteo de películas por actor
---------
--48.   Calcula el número total de alquileres realizados por cada cliente.
---------
select c.first_name, c.last_name, count(r.rental_id) from customer c 
join rental r on r.customer_id = c.customer_id
group by c.first_name, c.last_name;
---------
--49.   Calcula la duración total de las películas en la categoría 'Action'
---------
select c.name, sum(f.length) from category c
join film_category fc on fc.category_id  = c.category_id 
join film f on f.film_id = fc.film_id 
where c.name = 'Action'
group by c.name; 
---------
--50.    Crea una tabla temporal llamada “cliente_rentas_temporal” para almacenar el total de alquileres por cliente.
---------
create temp table cliente_rentas_temporal as
select c.first_name, c.last_name, count(r.rental_id) from customer c 
join rental r on r.customer_id = c.customer_id
group by c.first_name, c.last_name;
-- creamos una tabla temporal (temp table) que existirá únicamente durante la sesión actual en la base de datos
---------
--51.    Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las películas que han sido alquiladas al menos 10 veces.
---------
create temp table peliculas_alquiladas as
select 
    f.title,
    count(r.rental_id) as total_alquileres
from film f
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
group by f.title
having count(r.rental_id) >= 10;
-- agrupamos por título y filtramos con having las películas con 10 o más alquileres registrados
---------
--52.    Encuentra el título de las películas que han sido alquiladas por el cliente con el nombre ‘Tammy Sanders’ y que aún no se han devuelto. Ordena los resultados alfabéticamente por título de película.
---------
select f.title
from customer c
join rental r on c.customer_id = r.customer_id
join inventory i on r.inventory_id = i.inventory_id
join film f on i.film_id = f.film_id
where c.first_name = 'TAMMY'
  and c.last_name = 'SANDERS'
  and r.return_date is null
order by f.title asc;
-- filtramos con is null en return_date para detectar los alquileres que siguen pendientes de devolución
---------
--53.    Encuentra los nombres de los actores que han actuado en al menos una película que pertenece a la categoría ‘Sci-Fi’. Ordena los resultados alfabéticamente por apellido.
---------
select distinct a.first_name, a.last_name from actor a 
join film_actor fa on fa.actor_id = a.actor_id 
join film f on f.film_id = fa.film_id 
join film_category fc on fc.film_id = fa.film_id 
join category c on c.category_id = fc.category_id 
where c.name = 'Sci-Fi'
order by a.last_name asc;
-- recorremos las tablas conectadas desde actor hasta category y eliminamos duplicados con distinct

---------
--54.    Encuentra el nombre y apellido de los actores que han actuado en películas que se alquilaron después de que la película ‘Spartacus Cheaper’ se alquilara por primera vez. Ordena los resultados alfabéticamente por apellido.
---------
select distinct a.first_name, a.last_name
from actor a
join film_actor fa on a.actor_id = fa.actor_id
join film f on fa.film_id = f.film_id
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
where r.rental_date > (
    select min(r2.rental_date)
    from rental r2
    join inventory i2 on r2.inventory_id = i2.inventory_id
    join film f2 on i2.film_id = f2.film_id
    where f2.title ilike 'SPARTACUS CHEAPER'
)
order by a.last_name asc;
-- la subconsulta obtiene la fecha del primer alquiler histórico (min) de 'spartacus cheaper' como punto de corte
---------
--55.    Encuentra el nombre y apellido de los actores que no han actuado en ninguna película de la categoría ‘Music’.
---------
select a.first_name, a.last_name
from actor a
where a.actor_id not in (
    select fa.actor_id
    from film_actor fa
    join film_category fc on fa.film_id = fc.film_id
    join category c on fc.category_id = c.category_id
    where c.name = 'Music'
);
-- la subconsulta obtiene todos los actores que sí hicieron películas de 'music' para excluirlos con not in
---------
--56.    Encuentra el título de todas las películas que fueron alquiladas por más de 8 días.
---------
select distinct f.title
from film f
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
where (date(r.return_date) - date(r.rental_date)) > 8;
-- convertimos ambas marcas de tiempo a fecha con date() y restamos para filtrar diferencias mayores a 8 días
---------
--57.    Encuentra el título de todas las películas que son de la misma categoría que ‘Animation’.
---------
select f.title
from film f
join film_category fc on f.film_id = fc.film_id
join category c on fc.category_id = c.category_id
where c.name = 'Animation';
---------
--58.    Encuentra los nombres de las películas que tienen la misma duración que la película con el título ‘Dancing Fever’. Ordena los resultados alfabéticamente por título de película.
---------
select f.title
from film f
where f.length = (select f2.length from film f2 where f2.title = 'DANCING FEVER')
order by title asc;
-- la subconsulta obtiene la duración exacta de 'dancing fever' para buscar coincidencias
---------
--59.     Encuentra los nombres de los clientes que han alquilado al menos 7 películas distintas. Ordena los resultados alfabéticamente por apellido.
---------
select c.last_name, c.first_name 
from customer c
join rental r on r.customer_id = c.customer_id 
join inventory i on i.inventory_id = r.inventory_id 
group by c.customer_id, c.first_name, c.last_name
having count(distinct i.film_id) >= 7
order by c.last_name asc;
-- usamos count(distinct i.film_id) dentro de having para contar películas diferentes y no alquileres repetidos del mismo título
---------
--60.     Encuentra la cantidad total de películas alquiladas por categoría y muestra el nombre de la categoría junto con el recuento de alquileres.
---------
select c.name as categoria, count(r.rental_id) as total_alquileres
from category c
join film_category fc on c.category_id = fc.category_id
join film f on fc.film_id = f.film_id
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
group by c.category_id, c.name
order by total_alquileres desc;
---------
--61.     Encuentra el número de películas por categoría estrenadas en 2006.
---------
select c.name as categoria, count(f.film_id ) as total_peliculas
from category c
join film_category fc on c.category_id = fc.category_id
join film f on fc.film_id = f.film_id
where f.release_year = 2006
group by c.name
order by total_peliculas desc;
---------
--62.     Obtén todas las combinaciones posibles de trabajadores con las tiendas que tenemos.
---------
select st.staff_id, st.first_name, st.last_name, s.store_id
from staff st
cross join store s;
-- usamos cross join para generar todas las combinaciones posibles (producto cartesiano) entre empleados y tiendas
---------
--63.     Encuentra la cantidad total de películas alquiladas por cada cliente y muestra el ID del cliente, su nombre y apellido junto con la cantidad de películas alquiladas.
---------
select c.customer_id, c.first_name, c.last_name, count(r.rental_id) as total_alquileres
from customer c
left join rental r on c.customer_id = r.customer_id
group by c.customer_id, c.first_name, c.last_name;
-- usamos left join y count(r.rental_id) para que los clientes sin alquileres aparezcan con valor 0



