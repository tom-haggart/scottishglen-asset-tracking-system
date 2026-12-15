-- Part 3 changes for the ScottishGlen Asset Tracker (Microsoft SQL Server).
-- This runs once against the exisiting database: adds software assets,
-- the link is between assets and software, and password hashes are for logging in.
-- Tables are created in dependency order: a table must exist before another points at it.

create table software (
    software_id int identity(1, 1) primary key,
    os_name varchar(100) not null,
    os_version varchar(100) not null,
    os_manufacturer varchar(100) not null,
    unique (os_name, os_version, os_manufacturer)
);

create table asset_software_link (
    asset_id int not null,
    software_id int not null,
    link_date date not null default getdate(),
    primary key (asset_id, software_id),
    foreign key (asset_id) references asset(asset_id),
    foreign key (software_id) references software(software_id)
);

alter table employee add password_hash char(60) null;