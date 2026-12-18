import { getProduct } from '@/lib/serverpodApi'
import Head from 'next/head'
import Image from 'next/image'
import Link from 'next/link'
import React, { useEffect, useState } from 'react'

const SEEDED_PRODUCT_IDS = [1, 2, 3, 4, 5, 6]

export async function getStaticPaths() {
    return {
        paths: SEEDED_PRODUCT_IDS.map((id) => ({
            params: { id: String(id) },
        })),
        fallback: false,
    }
}

export async function getStaticProps({ params }) {
    return {
        props: {
            productId: params.id,
        },
    }
}

export default function ProductDetails({ productId }) {
    const [product, setProduct] = useState(null)
    const [error, setError] = useState('')

    useEffect(() => {
        let isMounted = true
        getProduct(productId)
            .then((result) => {
                if (isMounted) {
                    setProduct(result)
                }
            })
            .catch((loadError) => {
                if (isMounted) {
                    setError(loadError.message)
                }
            })

        return () => {
            isMounted = false
        }
    }, [productId])

    return (
        <>
            <Head>
                <title>{product ? `${product.product_name} | Shopping Cart` : 'Product | Shopping Cart'}</title>
            </Head>
            <main className='w-full min-h-screen px-4 py-6 flex flex-col items-center'>
                <div className='w-full max-w-4xl'>
                    <Link href='/' className='text-indigo-600 hover:text-indigo-900'>← Back to shopping</Link>
                    {error && <p role='alert' className='my-4 text-red-600'>{error}</p>}
                    {!product && !error && <p className='my-4'>Loading product...</p>}
                    {product && (
                        <div className='mt-6 flex flex-col md:flex-row gap-8 items-start'>
                            <Image
                                src={product.product_image}
                                alt={product.product_name}
                                width={400}
                                height={400}
                                className='w-full max-w-md bg-gray-50'
                                priority
                            />
                            <div className='flex flex-col gap-4'>
                                <h1 className='text-2xl font-extrabold'>{product.product_name}</h1>
                                <p className='text-lg'>$ {product.product_price}</p>
                                <p>{product.description}</p>
                            </div>
                        </div>
                    )}
                </div>
            </main>
        </>
    )
}
