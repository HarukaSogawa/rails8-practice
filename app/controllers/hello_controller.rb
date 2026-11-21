class HelloController < ApplicationController
  def index
    if request.post?
      @title = "Result"
      @s1 = params[:s1]
      if @s1
        @msg = "you Selected: "
        for val in params["s1"]
          @msg += val + " "
        end
      else
        @msg = "not selected..."
      end
      redirect_to action: :index, check1: @check1,
        title: @title, msg: @msg
    else
      # パラメータがない場合はデフォルト値を設定
      @title = params[:title] || "index"
      @msg = params[:msg] || "type text..."
      @value = params[:check1] || false
    end
  end
end
