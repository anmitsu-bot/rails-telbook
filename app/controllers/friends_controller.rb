class FriendsController < ApplicationController

    def index
        @friends = Friend.all.order(:id)
    end
    def new

    end
    def edit

    end
    def create

    end
    def update

    end
    def destroy

    end
end
