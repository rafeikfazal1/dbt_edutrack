{{config(materialized='table')}}
select current_user() as username,
       current_role() as rolename,
       current_database() as databasename