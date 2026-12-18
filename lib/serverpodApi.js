const API_BASE_URL = (
  process.env.NEXT_PUBLIC_SERVERPOD_API_URL || 'http://localhost:8082/api/v1'
).replace(/\/+$/, '')

async function request(path, options = {}) {
  const response = await fetch(`${API_BASE_URL}${path}`, {
    ...options,
    headers: {
      ...(options.body ? { 'Content-Type': 'application/json' } : {}),
      ...options.headers,
    },
  })

  const payload = await response.json()
  if (!response.ok) {
    throw new Error(payload.error || `Server request failed (${response.status})`)
  }

  return payload
}

function jsonBody(body) {
  return { body: JSON.stringify(body) }
}

export const getProducts = () => request('/products')
export const getProduct = (id) => request(`/products/${encodeURIComponent(id)}`)
export const getCart = (cartId) =>
  request(`/cart?cartId=${encodeURIComponent(cartId)}`)
export const addCartItem = (cartId, productId) =>
  request('/cart/items', {
    method: 'POST',
    ...jsonBody({ cartId, productId }),
  })
export const updateCartItem = (cartId, productId, quantity) =>
  request(`/cart/items/${encodeURIComponent(productId)}`, {
    method: 'PUT',
    ...jsonBody({ cartId, quantity }),
  })
export const removeCartItem = (cartId, productId) =>
  request(
    `/cart/items/${encodeURIComponent(productId)}?cartId=${encodeURIComponent(cartId)}`,
    { method: 'DELETE' }
  )
export const createOrder = (cartId) =>
  request('/orders', {
    method: 'POST',
    ...jsonBody({ cartId }),
  })
export const getOrders = (cartId) =>
  request(`/orders?cartId=${encodeURIComponent(cartId)}`)
