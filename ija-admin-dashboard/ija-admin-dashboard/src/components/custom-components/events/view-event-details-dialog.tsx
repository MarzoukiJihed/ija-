  "use client"

  import { Button } from "@mui/material"
  import { Dialog, DialogContent, DialogActions } from "@mui/material"
  import { Chip } from "@mui/material"
  import { Avatar } from "@mui/material"
  import { Edit2, Trash, Calendar, Location, TicketDiscount } from "iconsax-react"
  import { Divider } from "@mui/material"
  import { EventTableCols } from "@/@core/types"
  import { useState, useEffect } from "react"
  import { getUserById } from "@/libs/api/users"
  import { Carousel } from 'react-responsive-carousel'
  import "react-responsive-carousel/lib/styles/carousel.min.css"

  interface EventDetailsDialogProps {
    eventDetails: EventTableCols
    open: boolean
    onOpenChange: (open: boolean) => void
    onEdit: () => void
    onDelete: () => void
  }

  export function EventDetailsDialog({ eventDetails, open, onOpenChange, onEdit, onDelete }: EventDetailsDialogProps) {
    const [creator, setCreator] = useState<any>(null)
    const [showImageCarousel, setShowImageCarousel] = useState(false)

    useEffect(() => {
      const fetchCreator = async () => {
        try {
          const token = localStorage.getItem('jwt_token') || ''
          const userData = await getUserById({
            token,
            userId: eventDetails.creatorId
          })
          setCreator(userData)
        } catch (error) {
          console.error('Failed to fetch creator details:', error)
        }
      }

      if (eventDetails.creatorId) {
        fetchCreator()
      }
    }, [eventDetails.creatorId])

    const getStatusBadge = (status: string) => {
      switch (status.toLowerCase()) {
        case "upcoming":
          return <Chip label="Upcoming" className="bg-blue-600/20 text-blue-600" size="small" />
        case "published":
          return <Chip label="Published" className="bg-green-600/20 text-green-600" size="small" />
        case "completed":
          return <Chip label="Completed" className="bg-gray-600/20 text-gray-600" size="small" />
        case "cancelled":
          return <Chip label="Cancelled" className="bg-red-600/20 text-red-600" size="small" />
        default:
          return <Chip label={status} size="small" />
      }
    }

    const getCategoryChip = (category: string) => {
      const categoryClasses = {
        'Sports': 'bg-green-500 text-white',
        'Music': 'bg-blue-500 text-white',
        'Art': 'bg-purple-500 text-white',
        'Education': 'bg-cyan-500 text-white',
        'Technology': 'bg-yellow-500 text-black',
        'Travel': 'bg-teal-500 text-white',
        'Food': 'bg-orange-500 text-white',
        'Business': 'bg-indigo-500 text-white',
        'Health': 'bg-red-500 text-white',
        'Fashion': 'bg-pink-500 text-white',
        'Gaming': 'bg-violet-500 text-white'
      }[category] || 'bg-gray-500 text-white'

      return <Chip label={category} size="small" className={categoryClasses} />
    }

    return (
      <>
        <Dialog open={open} onClose={() => onOpenChange(false)} maxWidth="sm" fullWidth>
          <DialogContent sx={{ p: 0, overflow: 'hidden' }}>
            <div className="absolute inset-0 bg-gradient-to-br from-primary/10 to-transparent opacity-50 pointer-events-none" />
            <div className="h-32 bg-primary/20 relative">
              <div className="absolute bottom-0 left-0 right-0 h-16 bg-gradient-to-t from-background to-transparent" />
            </div>
            <div className="px-6 pb-2 relative -mt-16">
              <div className="flex items-start gap-4">
                <div className="relative w-[80px] h-[80px] cursor-pointer" onClick={() => setShowImageCarousel(true)}>
                  {eventDetails.imageUrls.map((url, index) => (
                    <div
                      key={index}
                      className="absolute rounded-lg border-4 border-background shadow-md hover:opacity-90 transition-opacity"
                      style={{
                        width: '80px',
                        height: '80px',
                        backgroundImage: `url(${url})`,
                        backgroundSize: 'cover',
                        backgroundPosition: 'center',
                        transform: `rotate(${index * 5}deg) translateY(${index * -2}px)`,
                        zIndex: 3 - index
                      }}
                    />
                  ))}
                </div>
                <div className="pt-4 flex-1">
                  <div className="flex items-center justify-between">
                    <div className="flex items-center gap-2">
                      {getCategoryChip(eventDetails.category)}
                      {getStatusBadge("Published")}
                    </div>
                  </div>
                  <h2 className="text-2xl font-bold mt-1">{eventDetails.eventName}</h2>
                  <div className="flex items-center gap-1 text-muted-foreground">
                    <Location size={16} />
                    <span className="text-sm">{eventDetails.location}</span>
                  </div>
                </div>
              </div>
            </div>
            <div className="px-6 py-2 relative space-y-6">
              <div className="grid grid-cols-2 gap-4 text-sm">
                <div className="space-y-1">
                  <p className="text-muted-foreground">Date</p>
                  <p className="font-medium flex items-center gap-1">
                    <Calendar className=" text-gray-500" size={16} />
                    {new Date(eventDetails.startDate).toLocaleDateString('en-US', { 
                      weekday: 'long',
                      year: 'numeric',
                      month: 'long',
                      day: 'numeric'
                    })}
                  </p>
                </div>
              </div>

              <div className="space-y-2">
                <h3 className="text-sm font-medium">Event Creator</h3>
                <div className="flex items-center gap-2">
                  <Avatar
                    sx={{ width: 32, height: 32 }}
                    src={creator?.profilePicture|| "/user-placeholder.png"}
                    alt="Creator"
                  >
                  </Avatar>
                  <div>
                    <p className="text-sm font-medium">{creator?.firstName +" "+ creator?.lastName|| 'Loading...'}</p>
                    <p className="text-xs text-muted-foreground">Event Organizer</p>
                  </div>
                </div>
              </div>
              <div className="space-y-2">
                <h3 className="text-sm font-medium">Description</h3>
                <p className="text-sm text-muted-foreground">{eventDetails.description}</p>
              </div>
            </div>
            <Divider />
            <DialogActions sx={{ px: 3, py: 2 }}>
              <div className="flex items-center justify-between w-full">
                <div className="flex gap-2">
                  <Button variant="outlined" onClick={() => onOpenChange(false)}>
                    Close
                  </Button>
                </div>
              </div>
            </DialogActions>
          </DialogContent>
        </Dialog>

        <Dialog 
          open={showImageCarousel} 
          onClose={() => setShowImageCarousel(false)}
          maxWidth="md"
          fullWidth
        >
          <DialogContent>
            <Carousel
              showThumbs={false}
              infiniteLoop
              showStatus={false}
              dynamicHeight
            >
              {eventDetails.imageUrls.map((url, index) => (
                <div key={index}>
                  <img src={url} alt={`Event image ${index + 1}`} style={{ maxHeight: '70vh', objectFit: 'contain' }} />
                </div>
              ))}
            </Carousel>
          </DialogContent>
          <DialogActions>
            <Button onClick={() => setShowImageCarousel(false)}>Close</Button>
          </DialogActions>
        </Dialog>
      </>
    )
  }
