# any product object is an instance of Product model
class Product < ApplicationRecord
    # ploaded images are managed by Active Storage and stored with unique filenames
    has_one_attached :image

    validates(:name, :description, presence: true)
    validates(:price, numericality: {greater_than_or_equal_to: 0})
    validates(:name, uniqueness: true)
    validates(:image, presence: true, content_type: { in: %w[image/gif image/jpeg image/png], message: "must be GIF, JPG, or PNG" })

    has_many(:cartitems, dependent: :destroy)
    has_many(:reviews, dependent: :destroy)

    before_destroy(:make_sure_so_cart_items_under_this_product)

    # do not delete this product if it is inside any shopping carts
    def make_sure_so_cart_items_under_this_product
        # only block deletion if the product is in an active cart (not yet ordered)
        if self.cartitems.where(order_id: nil).empty?
            return true
        else
            return false
        end
    end

    def average_rating
        reviews.average(:rating)
    end
end