ActiveAdmin.register User do
  # Qué parámetros permites editar desde el panel
  permit_params :email, :password, :password_confirmation

  # Vista de índice
  index do
    selectable_column
    id_column
    column :email
    column :created_at
    actions
  end

  # Filtros en la barra lateral
  filter :email
  filter :created_at

  # Formulario de edición/creación
  form do |f|
    f.inputs do
      f.input :email
      f.input :password
      f.input :password_confirmation
    end
    f.actions
  end
end

