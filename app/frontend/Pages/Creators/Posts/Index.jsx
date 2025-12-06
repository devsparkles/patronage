import React from 'react'
import { Head, Link } from '@inertiajs/react'

export default function Index({ creator, posts, pagination }) {
  return (
    <>
      <Head title={`Posts - ${creator.display_name}`} />

      <div className="min-h-screen bg-gray-50">
        <div className="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
          <div className="mb-8">
            <Link href="/" className="text-purple-600 hover:text-purple-700 mb-4 inline-block">
              ← Back to Profile
            </Link>
            <h1 className="text-3xl font-bold text-gray-900">All Posts</h1>
          </div>

          <div className="space-y-6">
            {posts && posts.length > 0 ? (
              posts.map((post) => (
                <Link
                  key={post.id}
                  href={`/posts/${post.slug}`}
                  className="block bg-white rounded-lg shadow-md p-6 hover:shadow-lg transition-shadow"
                >
                  <h2 className="text-2xl font-semibold text-gray-900 mb-2">
                    {post.title}
                  </h2>
                  {post.excerpt && (
                    <p className="text-gray-600 mb-3">{post.excerpt}</p>
                  )}
                  <p className="text-sm text-gray-500">
                    {new Date(post.published_at).toLocaleDateString('en-US', {
                      year: 'numeric',
                      month: 'long',
                      day: 'numeric'
                    })}
                  </p>
                </Link>
              ))
            ) : (
              <div className="bg-white rounded-lg shadow-md p-12 text-center">
                <p className="text-gray-500 text-lg">No posts yet</p>
              </div>
            )}
          </div>

          {/* Pagination */}
          {pagination && pagination.total_pages > 1 && (
            <div className="mt-8 flex justify-center space-x-2">
              {pagination.current_page > 1 && (
                <Link
                  href={`/posts?page=${pagination.current_page - 1}`}
                  className="px-4 py-2 bg-white border border-gray-300 rounded-md hover:bg-gray-50"
                >
                  Previous
                </Link>
              )}
              <span className="px-4 py-2 bg-white border border-gray-300 rounded-md">
                Page {pagination.current_page} of {pagination.total_pages}
              </span>
              {pagination.current_page < pagination.total_pages && (
                <Link
                  href={`/posts?page=${pagination.current_page + 1}`}
                  className="px-4 py-2 bg-white border border-gray-300 rounded-md hover:bg-gray-50"
                >
                  Next
                </Link>
              )}
            </div>
          )}
        </div>
      </div>
    </>
  )
}
