ActiveAdmin.register Customer do

  # See permitted parameters documentation:
  # https://github.com/activeadmin/activeadmin/blob/master/docs/2-resource-customization.md#setting-up-strong-parameters
  #
  # Uncomment all parameters which should be permitted for assignment
  #

  form do |f|
    f.inputs 'Customer Details' do
      f.input :full_name, as: :string
      f.input :phone_number, as: :string
      f.input :email_address, as: :string
      f.input :notes, as: :text
      f.input :image, as: :file
    end
    f.actions
  end

  permit_params :full_name, :phone_number, :email_address, :notes, :image

  show do
    attributes_table do
      row :full_name
      row :phone_number
      row :email_address
      row :notes
      row :image do |customer|
        if customer.image.attached?
          image_tag customer.image, style: "width: 200px;"
        end
      end
    end
  end

  #
  # or
  #
  # permit_params do
  #   permitted = [:full_name, :phone_number, :email_address, :notes]
  #   permitted << :other if params[:action] == 'create' && current_user.admin?
  #   permitted
  # end

end
