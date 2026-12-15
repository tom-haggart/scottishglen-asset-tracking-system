-- Part 3 changes for the ScottishGlen Asset Tracker (Microsoft SQL Server).
-- This runs once against the existing database: adds software assets,
-- links between assets and software, and password hashes are for logging in.
-- Tables are created in dependency order: a table must exist before another points at it.

-- Software assets. OS details are collected automatically from the machine the app runs on.
-- One row per distinct OS, linked to ever asset that runs it, so there is no hardware column here.
create table software (
    software_id int identity(1, 1) primary key,
    os_name varchar(100) not null,
    os_version varchar(100) not null,
    os_manufacturer varchar(100) not null,
    -- Stops multiple identical software rows for the same OS.
    unique (os_name, os_version, os_manufacturer)
);

-- Links assets to the software installed on them. One asset can have many software,
-- and one piece of software can be on many assets, so the links need their own table (many - to - many).
-- Points at asset, not hardware_details, as assets holds the employee column.
create table asset_software_link (
    asset_id int not null,
    software_id int not null,
    -- Client asked for the link date to be recorded automatically.
    link_date date not null default getdate(),
    -- The same asset and software can only be linked once.
    primary key (asset_id, software_id),
    foreign key (asset_id) references asset(asset_id),
    foreign key (software_id) references software(software_id)
);

-- For logging in. Stores a bcrypt hash, never the password itself.
-- char(60): bcrypt hashes are always 60 characters.
-- Employee cant log in until IT user sets a password.
alter table employee add password_hash char(60) null;