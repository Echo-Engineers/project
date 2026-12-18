import Card from '@/components/Card'
import { getCartSessionId } from '@/lib/cartSession'
import {
    addCartItem,
    createOrder,
    getCart,
    getProducts,
    removeCartItem,
    updateCartItem,
} from '@/lib/serverpodApi'
import { setCartSnapshot } from '@/slices/cartSlice'
import { useDispatch, useSelector } from 'react-redux'
import React, { useEffect, useState } from 'react'
import { ToastContainer, toast } from 'react-toastify'
import { BsCart } from 'react-icons/bs'
import Link from 'next/link'
import Image from 'next/image'
import { AiFillDelete } from 'react-icons/ai'

export default function Landing() {
    const dispatch = useDispatch()
    const cart = useSelector((state) => state.cart.cart)
    const totalPrice = useSelector((state) => state.cart.total)
    const [products, setProducts] = useState([])
    const [cartId, setCartId] = useState(null)
    const [error, setError] = useState('')
    const [loading, setLoading] = useState(true)

    useEffect(() => {
        let isMounted = true

        const loadStore = async () => {
            try {
                const sessionId = getCartSessionId()
                const [productList, cartData] = await Promise.all([
                    getProducts(),
                    getCart(sessionId),
                ])
                if (isMounted) {
                    setCartId(sessionId)
                    setProducts(productList)
                    dispatch(setCartSnapshot(cartData))
                    setError('')
                }
            } catch (loadError) {
                if (isMounted) {
                    setError(loadError.message)
                }
            } finally {
                if (isMounted) {
                    setLoading(false)
                }
            }
        }

        loadStore()
        return () => {
            isMounted = false
        }
    }, [dispatch])

    const applyCart = (cartData) => {
        dispatch(setCartSnapshot(cartData))
        setError('')
    }

    const handleAddToCart = async (productId) => {
        const cartData = await addCartItem(cartId, productId)
        applyCart(cartData)
    }

    const handleIncrement = async (id, quantity) => {
        try {
            applyCart(await updateCartItem(cartId, id, quantity + 1))
        } catch (updateError) {
            setError(updateError.message)
        }
    }

    const handleDecrement = async (id, quantity) => {
        if (quantity <= 1) {
            return
        }
        try {
            applyCart(await updateCartItem(cartId, id, quantity - 1))
        } catch (updateError) {
            setError(updateError.message)
        }
    }

    const handleDelete = async (id) => {
        try {
            applyCart(await removeCartItem(cartId, id))
        } catch (deleteError) {
            setError(deleteError.message)
        }
    }

    const handlePlaceOrder = async () => {
        try {
            await createOrder(cartId)
            applyCart({ items: [], total: 0 })
            toast.success('Order placed successfully!')
        } catch (orderError) {
            setError(orderError.message)
        }
    }

    return (
        <div className='w-full px-2 py-2 flex flex-col items-center'>
            <div className='flex items-center gap-4 py-2 mb-2 border-b border-indigo-600'>
                <h1 className='text-lg font-extrabold'>Shopping Cart</h1>
                <Link href='/orders' className='text-sm text-indigo-600 hover:text-indigo-900'>Order History</Link>
            </div>
            <div className='fixed top-0 right-0 '>
                <Link href="#cart" className='relative'><BsCart className=" md:text-6xl mx-4  text-2xl" /></Link>
                <p className='absolute z-10 top-0 right-1 text-red-600 text-xl font-semibold'>{cart.length}</p>
            </div>
            {error && <p role='alert' className='my-2 text-red-600'>{error}</p>}
            <div className=' w-full h-full flex md:flex-row flex-col '>
                <div className=':w-8/12 w-full py-4 flex flex-wrap'>
                    {loading && <p className='px-4'>Loading products...</p>}
                    {!loading && products.map((item) => (
                        <Card
                            key={item.id}
                            item={item}
                            cartId={cartId}
                            onCartChange={handleAddToCart}
                        />
                    ))}
                </div>
                <div id='cart' className='lg:w-4/12 w-full py-4 px-2'>
                    {cart.map((prod) => (
                        <div key={prod.id} className='w-full bg-gray-100  py-2 mb-2 flex items-center justify-around'>
                            <Image src={prod.product_image} alt="" width={100} height={100} className="rounded-full" />
                            <p>{prod.product_name}</p>
                            <p>{prod.product_price}</p>
                            <div className='flex '>
                                <button onClick={() => handleIncrement(prod.id, prod.product_quantity)} className="cursor-pointer text-xl">+</button>
                                <p className='text-xl'>{prod.product_quantity}</p>
                                <button onClick={() => handleDecrement(prod.id, prod.product_quantity)} className="cursor-pointer text-xl">-</button>
                            </div>
                            <AiFillDelete onClick={() => handleDelete(prod.id)} className="text-red-500 cursor-pointer text-xl" />
                        </div>
                    ))}
                    <div className='px-2 py-2 flex justify-end items-center gap-4'>
                        <p>Total Price {totalPrice}</p>
                        <button
                            onClick={handlePlaceOrder}
                            disabled={!cartId || cart.length === 0}
                            className='px-3 py-2 bg-indigo-600 hover:bg-indigo-900 text-white rounded disabled:opacity-50'
                        >
                            Place order
                        </button>
                    </div>
                </div>
            </div>
            <ToastContainer />
        </div>
    )
}
