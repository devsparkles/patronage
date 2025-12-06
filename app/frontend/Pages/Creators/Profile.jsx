import React from 'react'
import { Head, Link } from '@inertiajs/react'

export default function Profile({ creator, products, recentPosts }) {
  return (
    <>
      <Head title={creator.display_name} />

      <div className="min-h-screen bg-gray-50">
        {/* Cover Image */}
        <div className="h-64 bg-gradient-to-r from-purple-500 to-pink-500">
          {creator.cover_image_url && (
            <img src={creator.cover_image_url} alt="Cover" className="w-full h-full object-cover" />
          )}
        </div>

        {/* Profile Section */}
        <div className="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="relative -mt-16">
            <div className="flex items-end space-x-6">
              {/* Avatar */}
              <div className="flex-shrink-0">
                <div className="relative">
                  {creator.avatar_url ? (
                    <img
                      className="h-32 w-32 rounded-full ring-4 ring-white bg-white"
                      src={creator.avatar_url}
                      alt={creator.display_name}
                    />
                  ) : (
                    <div className="h-32 w-32 rounded-full ring-4 ring-white bg-gradient-to-br from-purple-500 to-pink-500 flex items-center justify-center text-white text-4xl font-bold">
                      {creator.display_name.charAt(0).toUpperCase()}
                    </div>
                  )}
                </div>
              </div>

              {/* Name and Bio */}
              <div className="flex-1 min-w-0 pb-5 pt-5">
                <h1 className="text-3xl font-bold text-gray-900 truncate">
                  {creator.display_name}
                </h1>
                {creator.bio && (
                  <p className="mt-2 text-gray-600">{creator.bio}</p>
                )}
              </div>
            </div>
          </div>

          {/* Products/Tiers Section */}
          {products && products.length > 0 && (
            <div className="mt-8">
              <h2 className="text-2xl font-bold text-gray-900 mb-6">Membership Tiers</h2>
              <div className="grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3">
                {products.map((product) => (
                  product.tiers.map((tier) => (
                    <div key={tier.id} className="bg-white rounded-lg shadow-md p-6 border border-gray-200 hover:shadow-lg transition-shadow">
                      <h3 className="text-xl font-semibold text-gray-900 mb-2">
                        {tier.name}
                      </h3>
                      <p className="text-gray-600 mb-4">{tier.description}</p>

                      {/* Pricing */}
                      <div className="mb-4">
                        {tier.prices.map((price) => (
                          <div key={price.id} className="mb-2">
                            <span className="text-2xl font-bold text-gray-900">
                              ${(price.amount_cents / 100).toFixed(2)}
                            </span>
                            <span className="text-gray-600">/{price.recurrence}</span>
                          </div>
                        ))}
                      </div>

                      {/* Benefits */}
                      {tier.benefits && tier.benefits.length > 0 && (
                        <ul className="space-y-2 mb-6">
                          {tier.benefits.map((benefit, idx) => (
                            <li key={idx} className="flex items-start">
                              <svg className="h-5 w-5 text-green-500 mr-2 mt-0.5" fill="currentColor" viewBox="0 0 20 20">
                                <path fillRule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clipRule="evenodd" />
                              </svg>
                              <span className="text-gray-700">{benefit}</span>
                            </li>
                          ))}
                        </ul>
                      )}

                      <Link
                        href="/join"
                        className="block w-full text-center bg-purple-600 text-white px-4 py-2 rounded-lg hover:bg-purple-700 transition-colors font-medium"
                      >
                        Join Now
                      </Link>
                    </div>
                  ))
                ))}
              </div>
            </div>
          )}

          {/* Recent Posts */}
          {recentPosts && recentPosts.length > 0 && (
            <div className="mt-12 mb-8">
              <h2 className="text-2xl font-bold text-gray-900 mb-6">Recent Posts</h2>
              <div className="space-y-4">
                {recentPosts.map((post) => (
                  <Link
                    key={post.id}
                    href={`/posts/${post.slug}`}
                    className="block bg-white rounded-lg shadow-md p-6 hover:shadow-lg transition-shadow"
                  >
                    <h3 className="text-xl font-semibold text-gray-900 mb-2">
                      {post.title}
                    </h3>
                    {post.excerpt && (
                      <p className="text-gray-600 mb-2">{post.excerpt}</p>
                    )}
                    <p className="text-sm text-gray-500">
                      {new Date(post.published_at).toLocaleDateString()}
                    </p>
                  </Link>
                ))}
              </div>
            </div>
          )}
        </div>
      </div>
    </>
  )
}
