import React from 'react'
import { Head } from '@inertiajs/react'
import { Header } from '@/components/Header'
import { Hero } from '@/components/Hero'
import { PrimaryFeatures } from '@/components/PrimaryFeatures'
import { CallToAction } from '@/components/CallToAction'
import { Footer } from '@/components/Footer'

export default function Home({ auth }) {
  return (
    <>
      <Head title="Patronage - Empower Creators, Build Communities" />
      <Header auth={auth} />
      <main>
        <Hero auth={auth} />
        <PrimaryFeatures />
        <CallToAction auth={auth} />
      </main>
      <Footer />
    </>
  )
}
