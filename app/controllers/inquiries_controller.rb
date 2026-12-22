class InquiriesController < ApplicationController

  rate_limit to: 10, within: 1.minute, only: :create

  def new
    @kind = params[:kind]
    raise ActionController::RoutingError, "Not Found" unless Inquiry::KINDS.include?(@kind)
    @inquiry = Inquiry.new(kind: @kind)
    @page_title = inquiry_title(@kind)
  end

  def create
    @inquiry = Inquiry.new(inquiry_params)
    @kind = @inquiry.kind
    @page_title = inquiry_title(@kind)
    if @inquiry.save
      redirect_to root_path, notice: "Your request has been received. Our team will review it.", status: :see_other
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
  
  def inquiry_params
    params.require(:inquiry).permit(:kind, :adult_name, :email, :phone, :grade, :preferred_date, :message)
  end
  
  def inquiry_title(kind)
    {"admission"=>"Apply Now", "information"=>"Request Information", "tour"=>"Schedule a Tour", "contact"=>"Contact Us", "career"=>"Careers", "donation"=>"Support Our School"}.fetch(kind, "Send an Enquiry")
  end
end
