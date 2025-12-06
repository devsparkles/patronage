import React, { useState } from 'react'
import { Head, Link, useForm } from '@inertiajs/react'

export default function Login() {
  const { data, setData, post, processing, errors } = useForm({
    user: {
      login: '',
      password: '',
      remember_me: false,
    },
  })

  const handleSubmit = (e) => {
    e.preventDefault()
    post('/users/sign_in')
  }

  return (
    <>
      <Head title="Sign In" />

      <div className="min-h-screen bg-gradient-to-br from-purple-500 to-pink-500 flex items-center justify-center px-4">
        <div className="max-w-md w-full bg-white rounded-2xl shadow-2xl p-8">
          {/* Logo/Title */}
          <div className="text-center mb-8">
            <h1 className="text-3xl font-bold text-gray-900 mb-2">
              Welcome Back
            </h1>
            <p className="text-gray-600">Sign in to your Patronage account</p>
          </div>

          {/* Form */}
          <form onSubmit={handleSubmit} className="space-y-6">
            {/* Email/Username Field */}
            <div>
              <label
                htmlFor="login"
                className="block text-sm font-medium text-gray-700 mb-2"
              >
                Email or Username
              </label>
              <input
                id="login"
                type="text"
                value={data.user.login}
                onChange={(e) =>
                  setData('user', { ...data.user, login: e.target.value })
                }
                className={`w-full px-4 py-3 rounded-lg border ${
                  errors['user.login']
                    ? 'border-red-500'
                    : 'border-gray-300'
                } focus:ring-2 focus:ring-purple-500 focus:border-transparent outline-none transition`}
                placeholder="Enter your email or username"
                required
              />
              {errors['user.login'] && (
                <p className="mt-1 text-sm text-red-600">
                  {errors['user.login']}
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
                placeholder="Enter your password"
                required
              />
              {errors['user.password'] && (
                <p className="mt-1 text-sm text-red-600">
                  {errors['user.password']}
                </p>
              )}
            </div>

            {/* Remember Me & Forgot Password */}
            <div className="flex items-center justify-between">
              <label className="flex items-center">
                <input
                  type="checkbox"
                  checked={data.user.remember_me}
                  onChange={(e) =>
                    setData('user', {
                      ...data.user,
                      remember_me: e.target.checked,
                    })
                  }
                  className="rounded border-gray-300 text-purple-600 focus:ring-purple-500"
                />
                <span className="ml-2 text-sm text-gray-600">Remember me</span>
              </label>

              <Link
                href="/users/password/new"
                className="text-sm text-purple-600 hover:text-purple-700 font-medium"
              >
                Forgot password?
              </Link>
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
              {processing ? 'Signing in...' : 'Sign In'}
            </button>
          </form>

          {/* Sign Up Link */}
          <div className="mt-6 text-center">
            <p className="text-gray-600">
              Don't have an account?{' '}
              <Link
                href="/users/sign_up"
                className="text-purple-600 hover:text-purple-700 font-semibold"
              >
                Sign up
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
