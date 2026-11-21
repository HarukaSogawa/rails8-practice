class HelloController < ApplicationController
  layout "hello"

  def index
    @header = "layout sample"
    @footer = "copyright"
    @title = "Session Sample"

    if request.post?
      if params[:name].blank?
        flash[:notice] = "Please input your name!"
      else
         @msg = "Hello #{params[:name]}"
         flash[:notice] = "登録が完了しました！"
      end
      redirect_to action: "index", title: @title, msg: @msg
    else
      @msg = params[:msg]? params[:msg] : "Sample flash."
    end
  end
end
