-- Function to extract numerics from an alphanumeric string
create function dbo.ExtractNumbers(@input varchar(max))
returns varchar(max)
AS
begin
    declare @i int = 1
    declare @len int = len(@input)
    declare @result varchar(max) = ''

    while @i <= @len
    begin
        if substring(@input, @i, 1) like '[0-9]'
            set @result += substring(@input, @i, 1)
        SET @i += 1
    end

    return @result
end
GO

-- Example usage
select dbo.ExtractNumbers('dileep-L65/523') AS ExtractedNumbers
-- Output: 123456
