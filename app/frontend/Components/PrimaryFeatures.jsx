import React from 'react'
import { Container } from '@/components/Container'
import { Users, DollarSign, Lock, Zap, Heart, BarChart3 } from 'lucide-react'

const features = [
  {
    name: 'Membership Tiers',
    description:
      'Create multiple membership levels with unique perks and pricing. Give your supporters choices that fit their budget.',
    icon: Users,
  },
  {
    name: 'Instant Payouts',
    description:
      'Get paid directly with Stripe integration. Automatic payouts, no waiting periods, no hassle.',
    icon: DollarSign,
  },
  {
    name: 'Exclusive Content',
    description:
      'Share members-only posts, videos, downloads, and updates. Keep your community engaged with premium content.',
    icon: Lock,
  },
  {
    name: 'Lightning Fast',
    description:
      'Built on Rails 8.1 and React for blazing fast performance. Your members will love the experience.',
    icon: Zap,
  },
  {
    name: 'Community Building',
    description:
      'Foster meaningful connections with your biggest supporters. Build a community that truly cares about your work.',
    icon: Heart,
  },
  {
    name: 'Analytics Dashboard',
    description:
      'Track your growth with detailed insights. See revenue trends, member activity, and engagement metrics.',
    icon: BarChart3,
  },
]

export function PrimaryFeatures() {
  return (
    <section
      id="features"
      aria-label="Features for building your creator business"
      className="bg-slate-50 py-20 sm:py-32"
    >
      <Container>
        <div className="mx-auto max-w-2xl md:text-center">
          <h2 className="font-bold text-3xl tracking-tight text-slate-900 sm:text-4xl">
            Everything you need to monetize your passion
          </h2>
          <p className="mt-4 text-lg tracking-tight text-slate-700">
            Patronage gives you all the tools to build a sustainable creator
            business, from membership tiers to analytics.
          </p>
        </div>
        <div className="mx-auto mt-16 max-w-6xl">
          <div className="grid grid-cols-1 gap-8 sm:grid-cols-2 lg:grid-cols-3">
            {features.map((feature) => (
              <div key={feature.name} className="relative">
                <div className="flex items-center gap-x-4">
                  <div className="flex h-12 w-12 items-center justify-center rounded-lg bg-primary/10">
                    <feature.icon className="h-6 w-6 text-primary" />
                  </div>
                  <h3 className="text-base font-semibold leading-7 text-gray-900">
                    {feature.name}
                  </h3>
                </div>
                <p className="mt-3 text-base leading-7 text-gray-600">
                  {feature.description}
                </p>
              </div>
            ))}
          </div>
        </div>
      </Container>
    </section>
  )
}
