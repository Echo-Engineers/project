import Image from 'next/image'
import React from 'react'
import { useSelector } from 'react-redux'
import Link from 'next/link'

import {  toast } from 'react-toastify';



export default function Card({ item, cartId, onCartChange }) {
    const cart = useSelector(state => state.cart.cart)

    const AddToCart = async () => {
        if (cart.some((prod) => prod.id === item.id)) {
            return toast.error(`${item.product_name} already in cart !`)
        }

        try {
            await onCartChange(item.id)
            toast.success(`${item.product_name} added to cart !`)
        } catch (error) {
            toast.error(error.message)
        }
    }

    return (
        <div className='w-72  mx-4 my-2 bg-gray-50'>
            <Link href={`/products/${item.id}`} aria-label={`View ${item.product_name} details`}>
                <Image priority width={400} height={400} src={item?.product_image} alt='product image' />
            </Link>
            <div className='flex px-4 w-full h-16  justify-between items-center '>
                <h1 className='font-semibold text-lg'>
                    <Link href={`/products/${item.id}`} className='text-inherit no-underline'>
                        {item?.product_name}
                    </Link>
                </h1>
                <p className='text-base '>$ {item?.product_price}</p>
            </div>
            <button onClick={AddToCart} disabled={!cartId} className='w-full px-2 py-2 bg-indigo-600 hover:bg-indigo-900 transition-all duration-1000 text-white rounded disabled:opacity-50'>Add to Cart</button>
        </div>
    )
}
