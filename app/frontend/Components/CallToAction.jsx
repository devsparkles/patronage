import React from 'react'
import { Link } from '@inertiajs/react'
import { Container } from '@/components/Container'
import { Button } from '@/components/ui/button'

export function CallToAction({ auth }) {
  return (
    <section
      id="get-started-today"
      className="relative overflow-hidden bg-primary py-32"
    >
      <Container className="relative">
        <div className="mx-auto max-w-lg text-center">
          <h2 className="font-bold text-3xl tracking-tight text-white sm:text-4xl">
            Get started today
          </h2>
          <p className="mt-4 text-lg tracking-tight text-white/90">
            Join thousands of creators who are already building sustainable
            businesses with Patronage. It's free to start, and takes less than a
            minute.
          </p>
          <div className="mt-10">
            {auth?.user ? (
              <Link href="/dashboard">
                <Button
                  size="lg"
                  variant="secondary"
                  className="w-full sm:w-auto"
                >
                  Go to Dashboard
                </Button>
              </Link>
            ) : (
              <Link href="/users/sign_up">
                <Button
                  size="lg"
                  variant="secondary"
                  className="w-full sm:w-auto"
                >
                  Start Creating for Free
                </Button>
              </Link>
            )}
          </div>
        </div>
      </Container>
    </section>
  )
}
