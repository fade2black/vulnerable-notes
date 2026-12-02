class DocumentsController < ApplicationController
  before_action :require_login

  DOCS_DIR = Rails.root.join("shared_docs")

  def index
    @documents = Dir.children(DOCS_DIR).sort
  end

  def download
    # VULN #6 (Path Traversal): the file name is joined to the path without
    # sanitising "../", so any file readable by the server can be downloaded.
    path = File.join(DOCS_DIR, params[:file].to_s)
    if File.file?(path)
      send_file path, disposition: "attachment", filename: File.basename(path)
    else
      redirect_to documents_path, alert: "Document not found."
    end
  end
end
