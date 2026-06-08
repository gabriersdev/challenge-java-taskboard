--liquibase formatted sql
--changeset junior:202408191938
--comment: set unblock_reason nullable

SELECT 1;

--rollback SELECT 1;