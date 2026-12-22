module Admin
  class InquiriesController < BaseController

    def index
      @page_title = "Enquiry Inbox"
      @kind = params[:kind].presence_in(Inquiry::KINDS)
      @status = params[:status].presence_in(Inquiry::STATUSES)
      scope = Inquiry.all
      scope = scope.where(kind: @kind) if @kind
      scope = scope.where(status: @status) if @status
      @page = [params[:page].to_i, 1].max.clamp(1, 100000)
      @total = scope.count
      @inquiries = scope.order(created_at: :desc).limit(25).offset((@page - 1) * 25)
    end

    def show
      @inquiry = Inquiry.find(params[:id])
      @page_title = "Enquiry"
    end

    def update
      @inquiry = Inquiry.find(params[:id])
      @page_title = "Enquiry"
      if @inquiry.update(params.require(:inquiry).permit(:status))
        redirect_to admin_inquiry_path(@inquiry), notice: "Status updated.", status: :see_other
      else
        render :show, status: :unprocessable_entity
      end
    end
    
  end
end
