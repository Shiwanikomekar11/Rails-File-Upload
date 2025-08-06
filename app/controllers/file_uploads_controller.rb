class FileUploadsController < ApplicationController
  before_action :authenticate_user!, except: [:public_view]
  before_action :set_file_upload, only: [:destroy]
  skip_before_action :verify_authenticity_token, only: [:create] 

  def index
    @files = current_user.file_uploads
  end

  def new
    @file_upload = FileUpload.new
  end

  def create
    @file_upload = current_user.file_uploads.build(file_upload_params)
    if @file_upload.save
      redirect_to file_uploads_path, notice: "Uploaded!"
    else
      render :new
    end
  end

  def destroy
    @file_upload.destroy
    redirect_to file_uploads_path, notice: "File deleted."
  end

  def public_view
    @file_upload = FileUpload.find_by!(token: params[:token], public: true)

    if @file_upload.file.attached?
      file = @file_upload.file
      send_data file.download,
                filename: file.filename.to_s,
                content_type: file.content_type,
                disposition: "inline" # or "attachment"
    else
      redirect_to root_path, alert: "File not found or not shared."
    end
  end


  private

  def file_upload_params
    params.require(:file_upload).permit(:title, :description, :file, :public)
  end

  def set_file_upload
    @file_upload = current_user.file_uploads.find(params[:id])
  end
end
