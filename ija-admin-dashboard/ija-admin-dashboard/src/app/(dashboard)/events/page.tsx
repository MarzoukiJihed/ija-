'use client'
import { EventTableCols } from "@/@core/types"
import EventTable from "@/components/custom-components/events/events-table"
import { EventDetailsDialog } from "@/components/custom-components/events/view-event-details-dialog"
import { getEvents } from "@/libs/api/event"
import Table from "@/views/dashboard/Table"
import { Crown1, Edit, User } from "iconsax-react"
import { useEffect, useState } from "react"

const Events = () => {
  const [rowsData, setRowsData] = useState<EventTableCols[]>([])
  const [page, setPage] = useState(0)
  const [rowsPerPage] = useState(13)
  const [selectedEvents, setSelectedEvents] = useState<string[]>([])
  const [viewDialogOpen, setViewDialogOpen] = useState(false)
  const [selectedEvent, setSelectedEvent] = useState<EventTableCols | null>(null)

    useEffect(() => {
      const fetchEvents = async () => {
          try {
          const token = localStorage.getItem('jwt_token') // or however you're storing it
          if (!token) return
  
          const events = await getEvents({ token })
  
          console.log('Fetched events:', events)
  
          const formatted = events.map((event: any) => ({
              id: event.id,
              eventName: event.title,
              creator: event.organizerName,
              creatorId: event.organizerId,
              category: event.category,
              startDate: event.startDate,
              location: event.location,
              description: event.description,
              imageUrls: event.imagePaths,
          }))
  
          setRowsData(formatted)
          } catch (err) {
          console.error('Failed to fetch users:', err)
          }
      }
  
    fetchEvents()
    }, [])

    const handleChangePage = (event: unknown, newPage: number) => {
    setPage(newPage)
    }

    const handleSelectAllClick = (event: React.ChangeEvent<HTMLInputElement>) => {
    if (event.target.checked) {
        const newSelected = rowsData.map((n) => n.id)
        setSelectedEvents(newSelected)
        return
    }
    setSelectedEvents([])
    }


    const handleSelectEvent = (id: string) => {
    const selectedIndex = selectedEvents.indexOf(id)
    let newSelected: string[] = []

    if (selectedIndex === -1) {
        newSelected = newSelected.concat(selectedEvents, id)
    } else if (selectedIndex === 0) {
        newSelected = newSelected.concat(selectedEvents.slice(1))
    } else if (selectedIndex === selectedEvents.length - 1) {
        newSelected = newSelected.concat(selectedEvents.slice(0, -1))
    } else if (selectedIndex > 0) {
        newSelected = newSelected.concat(
        selectedEvents.slice(0, selectedIndex),
        selectedEvents.slice(selectedIndex + 1),
        )
    }

    setSelectedEvents(newSelected)
    }
    const handleDeleteSelected = () => {
    // Implement your delete logic here
    }
    const handleViewEvent = (id: string) => {
    const selectedEvent = rowsData.find((event) => event.id === id)
    setSelectedEvent(selectedEvent || null)
    setViewDialogOpen(true)
    }


  return (
    <>
      <EventTable
        columns={["Event Name", "Creator","Category","Date", "Location", "Actions"]}
        data={rowsData}
        selectedItems={selectedEvents}
        page={page}
        rowsPerPage={rowsPerPage}
        onPageChange={handleChangePage}
        onSelectAll={handleSelectAllClick}
        onSelectItem={handleSelectEvent}
        onDeleteItem={() => {}}
        onDeleteSelected={() => {}} 
        onViewItem={handleViewEvent}
      />
      {selectedEvent && (
        <EventDetailsDialog
          eventDetails={selectedEvent}
          open={viewDialogOpen}
          onOpenChange={setViewDialogOpen}
          onEdit={() => {}}
          onDelete={() => {}}
        />
      )}
    </>
  )
}

export default Events

