import React from 'react'
import { Link } from '@inertiajs/react'
import { Container } from '@/components/Container'
import { Button } from '@/components/ui/button'
import { Heart, Play } from 'lucide-react'

export function Hero({ auth }) {
  return (
    <Container className="pt-20 pb-16 text-center lg:pt-32">
      <h1 className="mx-auto max-w-4xl font-bold text-5xl tracking-tight text-slate-900 sm:text-7xl">
        Empower Creators.{' '}
        <span className="relative whitespace-nowrap text-primary">
          <svg
            aria-hidden="true"
            viewBox="0 0 418 42"
            className="absolute top-2/3 left-0 h-[0.58em] w-full fill-primary/30"
            preserveAspectRatio="none"
          >
            <path d="M203.371.916c-26.013-2.078-76.686 1.963-124.73 9.946L67.3 12.749C35.421 18.062 18.2 21.766 6.004 25.934 1.244 27.561.828 27.778.874 28.61c.07 1.214.828 1.121 9.595-1.176 9.072-2.377 17.15-3.92 39.246-7.496C123.565 7.986 157.869 4.492 195.942 5.046c7.461.108 19.25 1.696 19.17 2.582-.107 1.183-7.874 4.31-25.75 10.366-21.992 7.45-35.43 12.534-36.701 13.884-2.173 2.308-.202 4.407 4.442 4.734 2.654.187 3.263.157 15.593-.78 35.401-2.686 57.944-3.488 88.365-3.143 46.327.526 75.721 2.23 130.788 7.584 19.787 1.924 20.814 1.98 24.557 1.332l.066-.011c1.201-.203 1.53-1.825.399-2.335-2.911-1.31-4.893-1.604-22.048-3.261-57.509-5.556-87.871-7.36-132.059-7.842-23.239-.254-33.617-.116-50.627.674-11.629.54-42.371 2.494-46.696 2.967-2.359.259 8.133-3.625 26.504-9.81 23.239-7.825 27.934-10.149 28.304-14.005.417-4.348-3.529-6-16.878-7.066Z" />
          </svg>
          <span className="relative">Build Communities.</span>
        </span>
      </h1>
      <p className="mx-auto mt-6 max-w-2xl text-lg tracking-tight text-slate-700">
        The modern membership platform for creators. Turn your passion into
        sustainable income with exclusive content, tiers, and direct support
        from your biggest fans.
      </p>
      <div className="mt-10 flex justify-center gap-x-6">
        {auth?.user ? (
          <Link href="/dashboard">
            <Button size="lg">Go to Dashboard</Button>
          </Link>
        ) : (
          <>
            <Link href="/users/sign_up">
              <Button size="lg">Start Creating for Free</Button>
            </Link>
            <Link href="#features">
              <Button size="lg" variant="outline">
                <Play className="h-4 w-4 fill-primary" />
                <span className="ml-3">See how it works</span>
              </Button>
            </Link>
          </>
        )}
      </div>
      <div className="mt-36 lg:mt-44">
        <p className="font-semibold text-base text-slate-900">
          Trusted by thousands of creators worldwide
        </p>
        <div className="mt-8 flex items-center justify-center gap-x-12">
          <div className="flex items-center gap-2 text-slate-600">
            <Heart className="h-5 w-5 fill-red-500 text-red-500" />
            <span className="text-sm font-medium">50K+ Creators</span>
          </div>
          <div className="h-8 w-px bg-slate-300" />
          <div className="text-slate-600">
            <span className="text-sm font-medium">$10M+ paid out</span>
          </div>
          <div className="h-8 w-px bg-slate-300" />
          <div className="text-slate-600">
            <span className="text-sm font-medium">500K+ Members</span>
          </div>
        </div>
      </div>
    </Container>
  )
}
