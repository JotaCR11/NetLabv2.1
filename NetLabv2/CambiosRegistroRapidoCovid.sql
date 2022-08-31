insert into ExamenAgrupado 
select 19,'COVID',1,NULL
--
Update Examen set idExamenAgrupado = 19 where idexamen in (select idexamen from Examen where nombre like '%2019%')
--
CREATE PROCEDURE pNLS_GetExamenAgrupado  
@idExamenAgrupado INT   
AS  
Select distinct ex.idExamen,ex.nombre 
from Examen ex 
where ex.idExamenAgrupado = @idExamenAgrupad
