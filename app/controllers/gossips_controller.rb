class GossipsController < ApplicationController
  before_action :authenticate_user, except: [:index]
  
  def index
    @gossips = Gossip.all
    @cities = City.all
  end

  def show
    @gossip = Gossip.find(params[:id])
  end

  def new
    @gossip = Gossip.new
  end

  def create
    @gossip = Gossip.new(gossip_params)
    @gossip.user = current_user 
    if @gossip.save
      flash[:notice] = "Potin crée avec succès"
      redirect_to @gossip 
    else
      flash.now[:alert] = "Nous n'avons pas pu enregistrer votre potin"
      @gossip.errors.full_messages.each do |message|
      message
      end
    
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @gossip = Gossip.find(params[:id])
      redirect_to gossip_path(@gossip), alert: "Vous n'avez pas le droit de modifier ce potin." unless @gossip.user == current_user
  end

  def update
    @gossip = Gossip.find(params[:id])
        if @gossip.update(gossip_params)
          redirect_to @gossip
        else
          render :edit, status: :unprocessable_entity
        end
      
  end

  def destroy
    @gossip = Gossip.find(params[:id])
    redirect_to gossip_path(@gossip), alert: "Vous n'avez pas le droit de modifier ce potin." unless @gossip.user == current_user
    @gossip.destroy
    flash[:notice] = "Potin supprimé avec succès."
    redirect_to gossips_path
  end

  private
  def gossip_params
    params.require(:gossip).permit(:title, :content)
  end

end
