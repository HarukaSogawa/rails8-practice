class PeopleController < ApplicationController
  layout "people"

  def index
    @msg = "Person data."
    @data = Person.all
  end

  def show
    @msg = "Indexed data."
    @data = Person.find(params[:id])
  end

  def add
    @msg = "add new data."
    @person = Person.new
  end

  def create
    if request.post? then
      @person = Person.new person_params
      if @person.save then
        flash[:notice] = "登録しました。"
      else
        @msg = "登録できませんでした。"
        flash[:notice] = @msg
        render :add, status: :unprocessable_entity
        return
      end
    end
    redirect_to "/people/index"
  end

  def edit
    @msg = "edit data.[id = " + params[:id] + "]"
    @person = Person.find(params[:id])
  end

  def update
    obj = Person.find(params[:id])
    obj.update(person_params)
    redirect_to "/people/index"
  end

  def delete
    obj = Person.find(params[:id])
    obj.destroy
    redirect_to "/people/index"
  end

  def find
    @people = []
    @msg = "Please type search word..."

    if request.post?
      # パラメーターが空でないことを確認してからリダイレクト
      if params[:find].present?
        redirect_to action: :find, find: params[:find]
      else
        @msg = "Search word cannot be empty."
      end
    else
      # GETリクエストで検索実行
      if params[:find].present?
        f = params[:find].split(",")
        @people = Person.all.limit(f[0]).offset(f[1])
        @msg = if @people.any?
          "count = #{params[:find]}."
        else
          "No person found for '#{params[:find]}'."
        end
      end
    end
  end

  def person_params
    params.require(:person).permit(:name, :age, :mail)
  end
end
