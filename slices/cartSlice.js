import { createSlice } from '@reduxjs/toolkit'

const initialState = {
    cart : [],
    total : 0,
}

export const cartSlice = createSlice({
  name: 'Cart',
  initialState,
  reducers: {
    setCart : (state , action) => {
      state.cart = [...state.cart , action.payload]
    },
    setDeleteCart : (state , action) => {
      state.cart = action.payload
      state.total = action.payload.reduce(
        (total, item) => total + item.product_price * item.product_quantity,
        0
      )
    },
    setCartSnapshot: (state, action) => {
      state.cart = action.payload.items
      state.total = action.payload.total
    },
  },
})

export const { setCart, setDeleteCart, setCartSnapshot } = cartSlice.actions

export const  cartReducer =  cartSlice.reducer;