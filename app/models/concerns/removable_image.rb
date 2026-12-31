module RemovableImage
  extend ActiveSupport::Concern

  class_methods do
    # Declares a single Active Storage image slot that can also be removed
    # through a `remove_<slot>` checkbox in the admin forms.
    def has_removable_image(slot)
      attr_accessor :"remove_#{slot}"

      after_save :"purge_#{slot}_if_requested"
      validate :"#{slot}_must_be_an_image"

      define_method(:"purge_#{slot}_if_requested") do
        return unless ActiveModel::Type::Boolean.new.cast(public_send(:"remove_#{slot}"))

        attachment = public_send(slot)
        attachment.purge if attachment.attached?
        public_send(:"remove_#{slot}=", false)
      end

      define_method(:"#{slot}_must_be_an_image") do
        attachment = public_send(slot)
        return unless attachment.attached?

        blob = attachment.blob
        errors.add(slot, "must be an image file") unless blob.content_type.to_s.start_with?("image/")
        errors.add(slot, "must be smaller than 15 MB") if blob.byte_size > 15.megabytes
      end
    end
  end
end
