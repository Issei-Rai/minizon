class ItemImagesController < ApplicationController
  before_action :login_required

  before_action do
    @item = current_user.items.find(params[:item_id])
  end

  #画像一覧
  def index
    @images = @item.images.order(:id)
  end

  #編集フォームにリダイレクト
  def show
    redirect_to action: "edit"
  end

  #新規登録フォーム
  def new
    @image = @item.images.build
  end

  #編集フォーム
  def edit
    @image = @item.images.find(params[:id])
  end

  #新規作成
  def create
    @image = @item.images.build(params[:image]) # ストロングパラメータを使わない
    if @image.save
      redirect_to [@item, :images], notice: "画像を作成しました。"
    else
      render "new"
    end
  end

  #更新
  def update
    @image = @item.images.find(params[:id])
    @image.assign_attributes(params[:image]) # ストロングパラメータを使わない
    if @image.save
      redirect_to [@item,:images], notice: "画像を更新しました。"
    else
      render "edit"
    end
  end

  #削除
  def destroy
    @image = @item.images.find(params[:id])
    @image.destroy
    redirect_to [@item, :images], notice: "画像を削除しました。"
  end
end
