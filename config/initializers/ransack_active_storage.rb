# config/initializers/ransack_active_storage.rb

Rails.application.config.to_prepare do
  ActiveStorage::Attachment.class_eval do
    def self.ransackable_attributes(auth_object = nil)
      ["blob_id", "created_at", "id", "name", "record_id", "record_type"]
    end
  end

  # Often you will also need to allowlist its associations to prevent similar errors
  ActiveStorage::Attachment.class_eval do
    def self.ransackable_associations(auth_object = nil)
      ["blob", "record"]
    end
  end
end