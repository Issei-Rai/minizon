class Admin::CategoriesController < Admin::Base
  
    def index
      @categories = Category.all
    end
  
    def new
      @category = Category.new
    end
  
    def create
      @category = Category.new(params[:category])
      if @category.save
        redirect_to admin_categories_path, notice: "カテゴリーが追加されました。"
      else
        render :new
      end
    end

    def edit
        @category = Category.find(params[:id])
        
    end

    def update
        @category = Category.find(params[:id])
        if @category.update(params[:category])
            redirect_to admin_categories_path, notice: "カテゴリー情報を更新しました。"
        else
            render :edit
        end
    end

    def destroy
      @category = Category.find(params[:id])
      if @category.destroy
        redirect_to admin_categories_path, notice: "カテゴリーを削除しました。"
      else
        redirect_to admin_categories_path, alert: @category.errors.full_messages.to_sentence
      end
    end
    
  
  end
  