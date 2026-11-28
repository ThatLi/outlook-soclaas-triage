-- Keep the legacy list_event_id name: it now links all temporary bot replies.
ALTER TABLE cloud_outbox ADD COLUMN cleanup_kind TEXT NOT NULL DEFAULT 'result';
ALTER TABLE cloud_task_feedback ADD COLUMN kind TEXT NOT NULL DEFAULT 'command';
ALTER TABLE cloud_task_feedback ADD COLUMN cleanup_error TEXT;
