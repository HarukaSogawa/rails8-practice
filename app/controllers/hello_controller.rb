class HelloController < ApplicationController
  layout "hello"

  def index
    @header = "layout sample"
    @footer = "copyright"
    @title = "New Layout"
    @msg = "this is sample page!"
  end
end
