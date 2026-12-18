const STORAGE_KEY = 'shopping-cart-session'

export function getCartSessionId() {
  const existingId = window.localStorage.getItem(STORAGE_KEY)
  if (existingId) {
    return existingId
  }

  const cartId = window.crypto.randomUUID()
  window.localStorage.setItem(STORAGE_KEY, cartId)
  return cartId
}
