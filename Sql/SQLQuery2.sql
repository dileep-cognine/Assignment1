create OR alter procedure dbo.GetAgeByDOB
    @DOB date
as
begin
    SET nocount on;

    select 
        @DOB AS DOB,
        datediff(year, @DOB, getdate()) 
            - case 
                when month(@DOB) > month(getdate()) 
                  OR (month(@DOB) = month(getdate()) AND day(@DOB) > day(getdate())) 
                then 1 
                else 0 
              end as age
end
GO

-- To run the procedure:
EXEC dbo.GetAgeByDOB @DOB = '2003-01-02'
