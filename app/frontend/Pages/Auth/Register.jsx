import React, { useState } from 'react'
import { Head, Link, useForm } from '@inertiajs/react'

export default function Register() {
  const { data, setData, post, processing, errors } = useForm({
    user: {
      email: '',
      username: '',
      name: '',
      password: '',
      password_confirmation: '',
    },
  })

  const handleSubmit = (e) => {
    e.preventDefault()
    post('/users')
  }

  return (
    <>
      <Head title="Sign Up" />

      <div className="min-h-screen bg-gradient-to-br from-purple-500 to-pink-500 flex items-center justify-center px-4 py-12">
        <div className="max-w-md w-full bg-white rounded-2xl shadow-2xl p-8">
          {/* Logo/Title */}
          <div className="text-center mb-8">
            <h1 className="text-3xl font-bold text-gray-900 mb-2">
              Join Patronage
            </h1>
            <p className="text-gray-600">
              Create your account and start supporting creators
            </p>
          </div>

          {/* Form */}
          <form onSubmit={handleSubmit} className="space-y-5">
            {/* Email Field */}
            <div>
              <label
                htmlFor="email"
                className="block text-sm font-medium text-gray-700 mb-2"
              >
                Email
              </label>
              <input
                id="email"
                type="email"
                value={data.user.email}
                onChange={(e) =>
                  setData('user', { ...data.user, email: e.target.value })
                }
                className={`w-full px-4 py-3 rounded-lg border ${
                  errors['user.email'] ? 'border-red-500' : 'border-gray-300'
                } focus:ring-2 focus:ring-purple-500 focus:border-transparent outline-none transition`}
                placeholder="you@example.com"
                required
              />
              {errors['user.email'] && (
                <p className="mt-1 text-sm text-red-600">
                  {errors['user.email']}
                </p>
              )}
            </div>

            {/* Username Field */}
            <div>
              <label
                htmlFor="username"
                className="block text-sm font-medium text-gray-700 mb-2"
              >
                Username
              </label>
              <input
                id="username"
                type="text"
                value={data.user.username}
                onChange={(e) =>
                  setData('user', { ...data.user, username: e.target.value })
                }
                className={`w-full px-4 py-3 rounded-lg border ${
                  errors['user.username']
                    ? 'border-red-500'
                    : 'border-gray-300'
                } focus:ring-2 focus:ring-purple-500 focus:border-transparent outline-none transition`}
                placeholder="yourusername"
              />
              {errors['user.username'] && (
                <p className="mt-1 text-sm text-red-600">
                  {errors['user.username']}
                </p>
              )}
              <p className="mt-1 text-xs text-gray-500">
                Optional - This will be your creator page URL if you become a
                creator
              </p>
            </div>

            {/* Name Field */}
            <div>
              <label
                htmlFor="name"
                className="block text-sm font-medium text-gray-700 mb-2"
              >
                Full Name
              </label>
              <input
                id="name"
                type="text"
                value={data.user.name}
                onChange={(e) =>
                  setData('user', { ...data.user, name: e.target.value })
                }
                className={`w-full px-4 py-3 rounded-lg border ${
                  errors['user.name'] ? 'border-red-500' : 'border-gray-300'
                } focus:ring-2 focus:ring-purple-500 focus:border-transparent outline-none transition`}
                placeholder="John Doe"
              />
              {errors['user.name'] && (
                <p className="mt-1 text-sm text-red-600">
                  {errors['user.name']}
                </p>
              )}
            </div>

            {/* Password Field */}
            <div>
              <label
                htmlFor="password"
                className="block text-sm font-medium text-gray-700 mb-2"
              >
                Password
              </label>
              <input
                id="password"
                type="password"
                value={data.user.password}
                onChange={(e) =>
                  setData('user', { ...data.user, password: e.target.value })
                }
                className={`w-full px-4 py-3 rounded-lg border ${
                  errors['user.password']
                    ? 'border-red-500'
                    : 'border-gray-300'
                } focus:ring-2 focus:ring-purple-500 focus:border-transparent outline-none transition`}
                placeholder="Minimum 6 characters"
                required
              />
              {errors['user.password'] && (
                <p className="mt-1 text-sm text-red-600">
                  {errors['user.password']}
                </p>
              )}
            </div>

            {/* Password Confirmation Field */}
            <div>
              <label
                htmlFor="password_confirmation"
                className="block text-sm font-medium text-gray-700 mb-2"
              >
                Confirm Password
              </label>
              <input
                id="password_confirmation"
                type="password"
                value={data.user.password_confirmation}
                onChange={(e) =>
                  setData('user', {
                    ...data.user,
                    password_confirmation: e.target.value,
                  })
                }
                className={`w-full px-4 py-3 rounded-lg border ${
                  errors['user.password_confirmation']
                    ? 'border-red-500'
                    : 'border-gray-300'
                } focus:ring-2 focus:ring-purple-500 focus:border-transparent outline-none transition`}
                placeholder="Re-enter your password"
                required
              />
              {errors['user.password_confirmation'] && (
                <p className="mt-1 text-sm text-red-600">
                  {errors['user.password_confirmation']}
                </p>
              )}
            </div>

            {/* General Errors */}
            {errors.error && (
              <div className="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg">
                {errors.error}
              </div>
            )}

            {/* Submit Button */}
            <button
              type="submit"
              disabled={processing}
              className={`w-full bg-purple-600 text-white py-3 px-4 rounded-lg font-semibold text-lg transition ${
                processing
                  ? 'opacity-50 cursor-not-allowed'
                  : 'hover:bg-purple-700'
              }`}
            >
              {processing ? 'Creating account...' : 'Create Account'}
            </button>
          </form>

          {/* Terms */}
          <p className="mt-6 text-xs text-center text-gray-500">
            By signing up, you agree to our Terms of Service and Privacy Policy
          </p>

          {/* Sign In Link */}
          <div className="mt-6 text-center">
            <p className="text-gray-600">
              Already have an account?{' '}
              <Link
                href="/users/sign_in"
                className="text-purple-600 hover:text-purple-700 font-semibold"
              >
                Sign in
              </Link>
            </p>
          </div>

          {/* Back to Home */}
          <div className="mt-4 text-center">
            <Link
              href="/"
              className="text-sm text-gray-500 hover:text-gray-700"
            >
              ← Back to home
            </Link>
          </div>
        </div>
      </div>
    </>
  )
}
