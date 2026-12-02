class NotesController < ApplicationController
  before_action :require_login
  before_action :set_note, only: %i[show edit update destroy]

  def index
    @my_notes = current_user.notes.order(created_at: :desc)
    @public_notes = Note.visible_to_all.where.not(user: current_user).includes(:user).order(created_at: :desc)
  end

  def show
    @comment = Comment.new
  end

  def new
    @note = Note.new
  end

  def create
    @note = current_user.notes.new(note_params)
    if @note.save
      redirect_to @note, notice: "Note created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @note.update(note_params)
      redirect_to @note, notice: "Note updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @note.destroy
    redirect_to notes_path, notice: "Note deleted."
  end

  private

  # VULN #3 (IDOR): notes are looked up by id only, with no ownership or
  # visibility check, so any logged-in user can read/edit/delete any note.
  def set_note
    @note = Note.find(params[:id])
  end

  def note_params
    params.require(:note).permit(:title, :body, :public)
  end
end
