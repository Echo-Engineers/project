import { getCartSessionId } from '@/lib/cartSession'
import { getOrders } from '@/lib/serverpodApi'
import Head from 'next/head'
import Link from 'next/link'
import React, { useEffect, useState } from 'react'

export default function OrderHistory() {
    const [orders, setOrders] = useState([])
    const [error, setError] = useState('')
    const [loading, setLoading] = useState(true)

    useEffect(() => {
        let isMounted = true

        getOrders(getCartSessionId())
            .then((result) => {
                if (isMounted) {
                    setOrders(result)
                }
            })
            .catch((loadError) => {
                if (isMounted) {
                    setError(loadError.message)
                }
            })
            .finally(() => {
                if (isMounted) {
                    setLoading(false)
                }
            })

        return () => {
            isMounted = false
        }
    }, [])

    return (
        <>
            <Head>
                <title>Order History | Shopping Cart</title>
            </Head>
            <main className='w-full min-h-screen px-4 py-6 flex flex-col items-center'>
                <div className='w-full max-w-4xl'>
                    <Link href='/' className='text-indigo-600 hover:text-indigo-900'>← Back to shopping</Link>
                    <h1 className='text-lg font-extrabold py-2 mb-2 border-b border-indigo-600'>Order History</h1>
                    {loading && <p>Loading orders...</p>}
                    {error && <p role='alert' className='my-2 text-red-600'>{error}</p>}
                    {!loading && !error && orders.length === 0 && <p>No orders yet.</p>}
                    {orders.map((order) => (
                        <section key={order.id} className='w-full bg-gray-100 px-4 py-3 mb-4'>
                            <div className='flex flex-wrap justify-between gap-2'>
                                <p className='font-semibold'>Order #{order.id}</p>
                                <p>{new Date(order.createdAt).toLocaleString()}</p>
                                <p>Total ${order.total}</p>
                            </div>
                            <ul className='mt-2'>
                                {order.items.map((item, index) => (
                                    <li key={`${order.id}-${index}`} className='flex justify-between gap-4 py-1'>
                                        <span>{item.product_name} × {item.product_quantity}</span>
                                        <span>${item.product_price * item.product_quantity}</span>
                                    </li>
                                ))}
                            </ul>
                        </section>
                    ))}
                </div>
            </main>
        </>
    )
}
