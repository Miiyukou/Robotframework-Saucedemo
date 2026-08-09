*** Variables ***
${LOGIN_USERNAME_FIELD}    id=user-name
${LOGIN_PASSWORD_FIELD}    id=password
${LOGIN_BUTTON}    id=login-button
${LOGIN_ERROR_MESSAGE}    css=[data-test="error"]

${BACKPACK_ADD_BUTTON}     id=add-to-cart-sauce-labs-backpack
${CART_LINK}               css=.shopping_cart_link
${CART_BADGE}              css=.shopping_cart_badge
${CART_ITEM}               css=.cart_item
${CART_ITEM_NAME}          css=.inventory_item_name
${CART_ITEM_PRICE}         css=.inventory_item_price
${BACKPACK_REMOVE_BUTTON}  id=remove-sauce-labs-backpack
${BACKPACK_IMAGE}    css=[data-test="inventory-item-sauce-labs-backpack-img"]
${BACKPACK_PRICE}    css=[data-test="inventory-item-price"] >> nth=0

${CHECKOUT_BUTTON}    id=checkout
${FIRST_NAME_FIELD}    id=first-name
${LAST_NAME_FIELD}    id=last-name
${POSTAL_CODE_FIELD}    id=postal-code
${CONTINUE_BUTTON}    id=continue
${FINISH_BUTTON}    id=finish
${ORDER_CONFIRMATION}    css=.complete-header
${CHECKOUT_ERROR}    css=[data-test="error"]
