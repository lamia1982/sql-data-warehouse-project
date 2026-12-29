/*
=======================================================================================================================================
Stord Procedure :Load Bronze Layer (source -> Bronze)
===================================================================================================================================
Script Purpose:
This stord Procedure Load Data into the 'bronze' schema from external csv files.
It preform the follwing action :
-Turncats the  bronze table befor loading data.
- use the 'Bluck Insert' command to Load Data from csv files to bronze table 

Parameters :
Non
This stored Procedure not accept  any parameter or return any value .
Usage Example :
Execu bronze.load_bronze;
======================================================================================================================================
*/
create or alter procedure bronze.load_bronze as
begin
declare @start_time datetime,@end_time datetime ,@batch_start_time datetime,@batch_end_time datetime ;
  begin try 
      set @batch_start_time=GETDATE();
		print '===================================================';
		print 'Loading Bronze layer';
		print '===================================================';

		print '----------------------------------------------------';
		print 'Loading CRM Table';
		print '----------------------------------------------------';
		set @start_time=GETDATE();

		PRINT '>> Truncating Table :bronze.crm_cust_info >>';
		Truncate table bronze.crm_cust_info;

		PRINT '>> Inserting Data Into :bronze.crm_cust_info >>';

		Bulk Insert Bronze.crm_cust_info
		from
		'C:\Users\Lamia-Pro14\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		with(
		firstrow=2,
		fieldterminator =',',
		tablock
		);

				set @end_time=GETDATE();
				Print '<< Load Duration : '+cast(DateDiff(second,@start_time,@end_time) as nvarchar) +' seconds';
				print '>>------------------';




         set @start_time=GETDATE();
		PRINT '>> Truncating Table :bronze.crm_prd_info >>';
		Truncate table bronze.crm_prd_info;
		PRINT '>> Inserting Data Into :bronze.crm_prd_info >>';

		Bulk Insert Bronze.crm_prd_info
		from
		'C:\Users\Lamia-Pro14\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		with(
		firstrow=2,
		fieldterminator =',',
		tablock
		);

		set @end_time=GETDATE();
				Print '<< Load Duration : '+cast(DateDiff(second,@start_time,@end_time) as nvarchar) +' seconds';
				print '>>------------------';


        set @start_time=GETDATE();
		PRINT '>> Truncating Table :bronze.crm_sales_detail >>';
		Truncate table bronze.crm_sales_details;
		PRINT '>> Inserting Data Into :bronze.crm_sales_detail >>';

		Bulk Insert Bronze.crm_sales_details
		from
		'C:\Users\Lamia-Pro14\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		with(
		firstrow=2,
		fieldterminator =',',
		tablock
		);

		set @end_time=GETDATE();
				Print '<< Load Duration : '+cast(DateDiff(second,@start_time,@end_time) as nvarchar) +' seconds';
				print '>>------------------';






		print '----------------------------------------------------';
		print 'Loading ERP Table';
		print '----------------------------------------------------';

		set @start_time=GETDATE();
		PRINT '>> Truncating Table :bronze.erp_cust_az12>>';
		Truncate table bronze.erp_cust_az12;
		PRINT '>> Inserting Data Into :bronze.erp_cust_az12 >>';
		Bulk Insert Bronze.erp_cust_az12
		from
		'C:\Users\Lamia-Pro14\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
		with(
		firstrow=2,
		fieldterminator =',',
		tablock
		);
		set @end_time=GETDATE();
				Print '<< Load Duration : '+cast(DateDiff(second,@start_time,@end_time) as nvarchar) +' seconds';
				print '>>------------------';
        set @start_time=getdate()
		PRINT '>> Truncating Table :bronze.erp_loc_a101>>';
		Truncate table bronze.erp_loc_a101;
		PRINT '>> Inserting Data Into :bronze.erp_loc_a101 >>';
		Bulk Insert Bronze.erp_loc_a101
		from
		'C:\Users\Lamia-Pro14\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
		with(
		firstrow=2,
		fieldterminator =',',
		tablock
		);
		set @end_time=GETDATE();
				Print '<< Load Duration : '+cast(DateDiff(second,@start_time,@end_time) as nvarchar) +' seconds';
				print '>>------------------';


        set @start_time=GETDATE();
		PRINT '>> Truncating Table :bronze.erp_px_cat_g1v2';
		Truncate table bronze.erp_px_cat_g1v2;
		PRINT '>> Inserting Data Into :bronze.erp_px_cat_g1v2>>';
		Bulk Insert Bronze.erp_px_cat_g1v2
		from
		'C:\Users\Lamia-Pro14\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
		with(
		firstrow=2,
		fieldterminator =',',
		tablock
		);

		set @end_time=GETDATE();
				Print '<< Load Duration : '+cast(DateDiff(second,@start_time,@end_time) as nvarchar) +' seconds';
				print '>>------------------';

      set @batch_end_time =getdate()
	  	  print '==============================================';
		print ' lOADING Bronze Layer  is Complete';
		Print '   --Total  Load Duration : '+cast(DateDiff(second,@batch_start_time,@batch_end_time) as nvarchar) +' seconds';
        print '>>=======================================================';

		
 end try 
	begin catch
	print '=============================================================================================================';
		print 'Error Occured During lOADING Bronze Layer ';
		print 'Error Message '+ error_message();
		print 'Error Number '+ cast(error_number() as nvarchar);
		print 'Error state '+ cast(error_state() as nvarchar);

	print '=============================================================================================================';

	end catch 
end
