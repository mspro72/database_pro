do $$
begin
	begin
		drop table if exists fact_sales;
		drop table if exists fact_personnel;

		drop sequence if exists seq_fact_sales;
		drop sequence if exists seq_fact_personnel;
	end;

	-- Факты по продажам
	begin
		create sequence seq_fact_sales;
		comment on sequence seq_fact_sales is 'Счётчик для таблицы fact_sales';

		create table fact_sales
		(
			id bigint primary key default nextval('public.seq_fact_sales'),
			company_id bigint not null references dim_company(id),
			storage_id bigint not null references dim_storages(id),
			product_id bigint not null references dim_product(id),
			category_group_id bigint not null references dim_category(id),
			employee_id bigint not null references dim_personnel(id),
			size_id bigint not null references dim_ranges(id),
			quantity decimal(10,4) not null,
			amount decimal(14,2) not null,
			time_id bigint not null references dim_time(id)
		);

		comment on table fact_sales is 'Факты продаж';
		comment on column fact_sales.id is 'Код';
		comment on column fact_sales.company_id is 'Код компании';
		comment on column fact_sales.storage_id is 'Код склада';
		comment on column fact_sales.product_id is 'Код номенклатуры';
		comment on column fact_sales.category_group_id is 'Код группы номенклатуры';
		comment on column fact_sales.employee_id is 'Код сотрудника';
		comment on column fact_sales.size_id is 'Код единицы измерения';
		comment on column fact_sales.quantity is 'Количество';
		comment on column fact_sales.amount is 'Сумма';
		comment on column fact_sales.time_id is 'Код временного отрезка';
	end;

	-- Факты по персоналу
	begin
		create sequence seq_fact_personnel;
		comment on sequence seq_fact_personnel is 'Счётчик для таблицы fact_personnel';

		create table fact_personnel
		(
			id bigint primary key default nextval('public.seq_fact_personnel'),
			employee_id bigint not null constraint fk_fact_personnel_employee references dim_personnel(id),
			job_id bigint not null constraint fk_fact_personnel_job references dim_jobs(id),
			working_hours decimal(18,2) not null,
			amount decimal(14,2) not null,
			time_id bigint not null constraint fk_fact_personnel_time references dim_time(id)
		);

		comment on table fact_personnel is 'Факты персонала';
		comment on column fact_personnel.id is 'Код';
		comment on column fact_personnel.employee_id is 'Код сотрудника';
		comment on column fact_personnel.job_id is 'Код должности';
		comment on column fact_personnel.working_hours is 'Количество отработанных часов';
		comment on column fact_personnel.amount is 'Сумма выплаченной зарплаты';
		comment on column fact_personnel.time_id is 'Код временного отрезка';

		comment on constraint fk_fact_personnel_employee on fact_personnel is 'Связь с ресурсом "Персонал"';
		comment on constraint fk_fact_personnel_job on fact_personnel is 'Связь с ресурсом "Должности"';
		comment on constraint fk_fact_personnel_time on fact_personnel is 'Связь с ресурсом "Время"';
	end;
end $$;
