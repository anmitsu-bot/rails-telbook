class TelephonesController < ApplicationController
    def new
        @friend = Friend.find(params[:friend_id])
        @tele_num = Telephone.mine(@friend.id).order(:id)
        @telephone = Telephone.new
    end

    def create
        @friend = Friend.find(params[:friend_id])
        @telephone = @friend.telephones.new(params[:telephone])
        if @telephone.save
            redirect_to new_friend_telephone_path(@friend), notice: "電話番号が追加されました。"
        else
            @tele_num = Telephone.mine(@friend.id).order(:id)
            render "new"
        end
    end
    def destroy
        @friend = Friend.find(params[:friend_id])
        @telephone = @friend.telephones.find(params[:id])
        @telephone.destroy
        redirect_to new_friend_telephone_path(@friend), notice: "電話番号を削除しました。"

    end
end
