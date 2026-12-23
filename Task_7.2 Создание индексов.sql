CREATE INDEX idx_child_user_id ON child(user_id);
CREATE INDEX idx_squad_mentor_id ON squad(mentor_id);
CREATE INDEX idx_event_app_child_created ON event_application(child_id, created_at DESC);
CREATE INDEX idx_app_status_id ON event_application(status_id);