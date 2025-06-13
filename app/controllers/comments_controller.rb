class CommentsController < ApplicationController
    before_action :authenticate_user, except: [:index]
  
  def index
    @comments = @gossip.comments
  end

  def show
  end

  def new
    @comment = @gossip.comments.new
  end

  def create
    @gossip = Gossip.find(params[:gossip_id])
    @comment = @gossip.comments.new(comment_params)
    @comment.user = current_user

    if @comment.save
      flash[:success] = "Commentaire ajouté !"
    else
      flash[:error] = "Erreur : #{@comment.errors.full_messages.join(', ')}"
    end

    redirect_to gossip_path(@gossip)
  end

  def edit
    @gossip = Gossip.find(params[:gossip_id])
    @comment = Comment.find(params[:id])      
  end

  def update
    @gossip = Gossip.find(params[:gossip_id])
    @comment = @gossip.comments.find(params[:id])
    if @comment.update(comment_params)
      flash[:notice] = "Commentaire mis à jour !"
      redirect_to gossip_path(@gossip)
    else
      flash[:alert] = "Erreur de mise à jour."
      render :edit
    end
  end

  def destroy
    @gossip = Gossip.find(params[:gossip_id])
    @comment = @gossip.comments.find(params[:id])
    @comment.destroy
    flash[:notice] = "Commentaire supprimé !"
    redirect_to gossip_path(@gossip)
  end


  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
