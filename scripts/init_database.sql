/*
=========================================================================================
                    Create DataBase and Schema
====================================================================================
Script Purpose :-

Checks whether a record exists in the specified table based on a given condition using the IF EXISTS statement.

Warning:-

This script only checks for the existence of matching records. It does not insert, update, or delete any data.


*/



use master;


IF EXISTS (
    SELECT 1
    FROM sys.database 
    WHERE name = 'datawarehouse'
)
BEGIN
    PRINT 'Record Exists';
END



--create 'data warehouse' database
create database datawarehouse ;
use datawarehouse;

--create the schema
create schema Bronze;
go
create schema Sliver;
go
create schema Gold;
go
