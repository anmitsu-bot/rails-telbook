class FriendsController < ApplicationController

    def index
        @friends = Friend.order(:id).page(params[:page]).per(10)
    end
    def new
        @friend = Friend.new()
    end
    def edit
        @friend = Friend.find(params[:id])
    end
    def create
        @friend = Friend.new(params[:friend])
        if @friend.save
            redirect_to :root, notice: "友達が追加されました。"
        else
            render "new"
        end
    end
    def update
        @friend = Friend.find(params[:id])
        @friend.assign_attributes(params[:friend])
        if @friend.save
            redirect_to :root, notice: "友達が改名しました。"
        else
            render "edit"
        end
    end
    def destroy
        @friend = Friend.find(params[:id])
        @friend.destroy
        redirect_to friends_path, notice: "友達を削除しました。", status: :see_other
    end
end
