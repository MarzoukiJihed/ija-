// React Imports
import { Icon } from 'iconsax-react'
import { List } from 'postcss/lib/list'
import type { ReactNode } from 'react'

export type Skin = 'default' | 'bordered'

export type Mode = 'light' | 'dark'

export type SystemMode = 'light' | 'dark'

export type Direction = 'ltr' | 'rtl'

export type ChildrenType = {
  children: ReactNode
}

export type UserTableCols = {
  id: string
  fullName: string
  email: string
  role: string
  icon: Icon
  imageUrl: string
}

export type UserDetails = {
  details: UserTableCols
  eventsAttended: number
}

export type EventTableCols = {
  id: string
  eventName: string
  creator: string
  creatorId: string
  category: string
  startDate: string
  location: string
  description: string
  imageUrls: string[]
}

export type CreatorTableCols={
  id:string
  fullName:string
  requestDate:string
  reason:string
  statuts:string


}


export type ThemeColor = 'primary' | 'secondary' | 'error' | 'warning' | 'info' | 'success'
