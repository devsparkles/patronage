import React from 'react'
import { Head, Link } from '@inertiajs/react'

export default function New({ creator, products }) {
  return (
    <>
      <Head title={`Join ${creator.display_name}`} />

      <div className="min-h-screen bg-gray-50">
        <div className="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
          <div className="mb-8">
            <Link href="/" className="text-purple-600 hover:text-purple-700 mb-4 inline-block">
              ← Back to Profile
            </Link>
            <h1 className="text-3xl font-bold text-gray-900">
              Become a member of {creator.display_name}
            </h1>
            <p className="mt-2 text-gray-600">
              Choose a membership tier to get exclusive content and support this creator
            </p>
          </div>

          {products && products.length > 0 ? (
            <div className="grid grid-cols-1 gap-6 sm:grid-cols-2 lg:grid-cols-3">
              {products.map((product) => (
                product.tiers.map((tier) => (
                  <div
                    key={tier.id}
                    className="bg-white rounded-lg shadow-lg p-8 border-2 border-gray-200 hover:border-purple-500 transition-colors"
                  >
                    <h3 className="text-2xl font-bold text-gray-900 mb-3">
                      {tier.name}
                    </h3>
                    <p className="text-gray-600 mb-6">{tier.description}</p>

                    {/* Pricing Options */}
                    <div className="mb-6">
                      {tier.prices.map((price) => (
                        <div key={price.id} className="mb-3">
                          <div className="flex items-baseline">
                            <span className="text-3xl font-bold text-gray-900">
                              ${(price.amount_cents / 100).toFixed(2)}
                            </span>
                            <span className="ml-1 text-gray-600">/{price.recurrence}</span>
                          </div>
                        </div>
                      ))}
                    </div>

                    {/* Benefits */}
                    {tier.benefits && tier.benefits.length > 0 && (
                      <ul className="space-y-3 mb-8">
                        {tier.benefits.map((benefit, idx) => (
                          <li key={idx} className="flex items-start">
                            <svg
                              className="h-6 w-6 text-green-500 mr-2 flex-shrink-0"
                              fill="currentColor"
                              viewBox="0 0 20 20"
                            >
                              <path
                                fillRule="evenodd"
                                d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z"
                                clipRule="evenodd"
                              />
                            </svg>
                            <span className="text-gray-700">{benefit}</span>
                          </li>
                        ))}
                      </ul>
                    )}

                    <button
                      className="w-full bg-purple-600 text-white px-6 py-3 rounded-lg hover:bg-purple-700 transition-colors font-semibold text-lg"
                      onClick={() => alert('Stripe integration coming soon!')}
                    >
                      Select Plan
                    </button>
                  </div>
                ))
              ))}
            </div>
          ) : (
            <div className="bg-white rounded-lg shadow-md p-12 text-center">
              <p className="text-gray-500 text-lg">No membership tiers available yet</p>
            </div>
          )}

          {/* Info Section */}
          <div className="mt-12 bg-blue-50 border border-blue-200 rounded-lg p-6">
            <h3 className="text-lg font-semibold text-blue-900 mb-2">
              How it works
            </h3>
            <ul className="space-y-2 text-blue-800">
              <li>• Choose a membership tier that suits you</li>
              <li>• Get instant access to exclusive content</li>
              <li>• Cancel anytime, no long-term commitments</li>
              <li>• Support your favorite creator</li>
            </ul>
          </div>
        </div>
      </div>
    </>
  )
}
