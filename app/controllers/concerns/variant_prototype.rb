# PROTOTYPE: three looks for the index and builder pages, picked with ?variant=A|B|C in development.
module VariantPrototype
  VARIANTS = { "A" => "Galeria kart", "B" => "Bestiariusz", "C" => "Edycja na karcie" }.freeze

  private

  def default_render(*)
    return super unless prototype?

    I18n.with_locale(:pl) do
      render "adversaries/prototype/#{action_name}_#{params[:variant].downcase}", layout: "prototype"
    end
  end

  def prototype?
    Rails.env.development? && VARIANTS.key?(params[:variant]) && action_name.in?(%w[index new])
  end
end
