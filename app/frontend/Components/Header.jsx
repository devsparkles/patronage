import React from 'react'
import { Link } from '@inertiajs/react'
import { Container } from '@/components/Container'
import { Button } from '@/components/ui/button'
import { Heart } from 'lucide-react'

export function Header({ auth }) {
  return (
    <header className="py-6 sticky top-0 z-50 bg-white/95 backdrop-blur supports-[backdrop-filter]:bg-white/60 border-b border-slate-900/10">
      <Container>
        <nav className="relative flex justify-between">
          <div className="flex items-center gap-x-2">
            <Link href="/" className="flex items-center gap-x-2">
              <Heart className="h-7 w-7 text-primary fill-primary" />
              <span className="text-xl font-bold text-slate-900">
                Patronage
              </span>
            </Link>
          </div>
          <div className="flex items-center gap-x-5 md:gap-x-8">
            <div className="hidden md:flex md:gap-x-6">
              <Link
                href="#features"
                className="inline-block rounded-lg px-2 py-1 text-sm text-slate-700 hover:bg-slate-100 hover:text-slate-900"
              >
                Features
              </Link>
              <Link
                href="#"
                className="inline-block rounded-lg px-2 py-1 text-sm text-slate-700 hover:bg-slate-100 hover:text-slate-900"
              >
                Pricing
              </Link>
              <Link
                href="#"
                className="inline-block rounded-lg px-2 py-1 text-sm text-slate-700 hover:bg-slate-100 hover:text-slate-900"
              >
                About
              </Link>
            </div>
            {auth?.user ? (
              <div className="flex items-center gap-x-4">
                <span className="text-sm text-slate-600 hidden sm:inline">
                  {auth.user.display_name}
                </span>
                <Link href="/users/sign_out" method="delete" as="button">
                  <Button variant="ghost" size="sm">
                    Sign out
                  </Button>
                </Link>
              </div>
            ) : (
              <>
                <Link href="/users/sign_in">
                  <Button variant="outline" size="sm">
                    Sign in
                  </Button>
                </Link>
                <Link href="/users/sign_up">
                  <Button size="sm">Get started</Button>
                </Link>
              </>
            )}
          </div>
        </nav>
      </Container>
    </header>
  )
}
