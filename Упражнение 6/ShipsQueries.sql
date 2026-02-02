use ships;

-- Намеретe имената на битките, в които са участвали поне 3 кораба с под 9 оръдия и от тях поне два са с резултат ‘ok’
select battle from Outcomes o
join ships s on o.ship =s.name
join classes c on s.class = c.class
where numguns >= 9
group by battle
having count(*) >= 3 and sum(case result when 'ok' then 1 else 0 end) >= 2