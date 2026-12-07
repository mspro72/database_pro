do $$
begin

	begin
		drop table if exists dim_company;
		drop sequence if exists seq_dim_company;
		drop table if exists dim_jobs;
		drop sequence if exists seq_dim_jobs;
		drop table if exists dim_storages;
		drop sequence if exists seq_dim_storages;
	end;

	-- компании
	begin
		create sequence seq_dim_company;
		create table dim_company
		(
			id bigint primary key default nextval('public.seq_dim_company'),
			external_id bigint unique not null,
			company_name text not null,
			date_add timestamp default now()
		);
		comment on table dim_company is 'Ресурс: Компании';
		comment on column dim_company.external_id is 'Внешний код компании';
	end;

	-- должности
	begin
		create sequence seq_dim_jobs;
		create table dim_jobs
		(
			id bigint primary key default nextval('public.seq_dim_jobs'),
			external_id bigint unique not null,
			job_title text not null,
			date_add timestamp default now()
		);
		comment on table dim_jobs is 'Ресурс: Должности';
		comment on column dim_jobs.external_id is 'Внешний код должности';
	end;

	-- склады (места продаж). dim_storage - это складские операции, поэтому отдельный ресурс
	begin
		create sequence seq_dim_storages;
		create table dim_storages
		(
			id bigint primary key default nextval('public.seq_dim_storages'),
			external_id bigint unique not null,
			company_id bigint,
			name text,
			date_add timestamp default now()
		);
		comment on table dim_storages is 'Ресурс: Склады';
		comment on column dim_storages.external_id is 'Внешний код склада';
		comment on column dim_storages.company_id is 'Внешний код компании';
	end;

end $$;
