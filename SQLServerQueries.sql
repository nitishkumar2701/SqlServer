select * from [dbo].[CustSupportTickets]

select distinct status from CustSupportTickets
-- to get distinct values in status column

select * from CustSupportTickets order by Support_Level
-- order by clause

--operators
select * from CustSupportTickets where Country = 'Germany' and Support_Level = 'Tier 2'
-- AND
select * from CustSupportTickets where SLA_For_first_response = 'Within SLA' or SLA_For_Resolution = 'Within SLA'
-- OR
select * from CustSupportTickets where not Support_Level = 'Tier 1'
-- NOT

--Null Values
select * from CustSupportTickets where Agent_Name is Null
select * from CustSupportTickets where Agent_Name is not Null

select min(Agent_interactions) from CustSupportTickets
--min function
select max(Agent_interactions) from CustSupportTickets
-- max function
select count(*) from CustSupportTickets
--count function
select sum(Survey_results) from CustSupportTickets
-- sum function

select * from CustSupportTickets where Agent_Name like '%a'
-- all agent name ends with a
select * from CustSupportTickets where Agent_Name like 'a%'
-- all agaent name starts with a
select * from CustSupportTickets where Agent_Name like '%a%'
-- all agaent name has a letter a in their name

select * from CustSupportTickets where Status in ('Closed','Resolved')
-- IN operator
select * from CustSupportTickets where Ticket_ID BETWEEN 1400 and 1500
-- Between operator

select Status as Ticket_Status from CustSupportTickets
-- alias for status column as Ticket_Status

-- wild card in sql

-- Symbol	Description
--  %	    Represents zero or more characters
--  _	    Represents a single character
--  []	    Represents any single character within the brackets *
--  ^	    Represents any character not in the brackets *
--  -	    Represents any single character within the specified range *
--  {}	    Represents any escaped character **