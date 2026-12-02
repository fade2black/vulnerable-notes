class CommentsController < ApplicationController
  before_action :require_login

  def create
    note = Note.find(params[:note_id])
    note.comments.create(body: params.require(:comment)[:body], user: current_user)
    redirect_to note_path(note), notice: "Comment posted."
  end
end
