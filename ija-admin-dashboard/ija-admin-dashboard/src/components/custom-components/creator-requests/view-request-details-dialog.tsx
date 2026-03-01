  "use client"

  import { Button } from "@mui/material"
  import { Dialog, DialogContent, DialogActions } from "@mui/material"
  import { Chip } from "@mui/material"
  import { Avatar } from "@mui/material"
  import { Calendar } from "iconsax-react"
  import { Divider } from "@mui/material"

  interface RequestDetailsDialogProps {
    requestDetails: {
      id: string
      status: string
      fullName: string
      imageUrl: string
      requestDate: string
      reason: string
    }
    open: boolean
    onOpenChange: (open: boolean) => void
  }

  export function RequestDetailsDialog({ requestDetails, open, onOpenChange }: RequestDetailsDialogProps) {
    const getStatusBadge = (status: string) => {
      switch (status.toUpperCase()) {
        case "APPROVED":
          return <Chip label="Approved" className="bg-green-500/20 text-green-500" size="small" />
        case "REJECTED":
          return <Chip label="Rejected" className="bg-red-500/20 text-red-500" size="small" />
        default:
          return <Chip label="Pending" className="bg-yellow-500/20 text-yellow-500" size="small" />
      }
    }

    return (
      <Dialog open={open} onClose={() => onOpenChange(false)} maxWidth="sm" fullWidth>
        <DialogContent sx={{ p: 0, overflow: 'hidden' }}>
          <div className="absolute inset-0 bg-gradient-to-br from-primary/10 to-transparent opacity-50 pointer-events-none" />
          <div className="h-32 bg-primary/20 relative">
            <div className="absolute bottom-0 left-0 right-0 h-16 bg-gradient-to-t from-background to-transparent" />
          </div>
          <div className="px-6 pb-2 relative -mt-16">
            <div className="flex flex-col items-center text-center">
              <Avatar
                sx={{ width: 80, height: 80 }}
                src={requestDetails.imageUrl}
                alt={requestDetails.fullName}
                className="border-4 border-background shadow-xl"
              />
              <div className="mt-4">
                <div className="flex items-center justify-center gap-2 mb-1">
                  <h2 className="text-2xl font-bold">{requestDetails.fullName}</h2>
                  {getStatusBadge(requestDetails.status)}
                </div>
                <p className="text-sm text-muted-foreground">@{requestDetails.fullName.replace(" ", "")}</p>
              </div>
            </div>
          </div>
          <div className="px-6 py-4 relative space-y-6">
            <div className="space-y-2">
              <h3 className="text-sm font-medium">Request Date</h3>
              <p className="text-sm text-muted-foreground flex items-center gap-1">
                <Calendar size={16} className="text-gray-500" />
                {new Date(requestDetails.requestDate).toLocaleDateString('en-US', {
                  weekday: 'long',
                  year: 'numeric',
                  month: 'long',
                  day: 'numeric'
                })}
              </p>
            </div>
            <div className="space-y-2">
              <h3 className="text-sm font-medium">Reason for Request</h3>
              <p className="text-sm text-muted-foreground">{requestDetails.reason}</p>
            </div>
          </div>
          <Divider />
          <DialogActions sx={{ px: 3, py: 2 }}>
            <div className="flex items-center justify-between w-full">
              <Button variant="outlined" onClick={() => onOpenChange(false)}>
                Close
              </Button>
            </div>
          </DialogActions>
        </DialogContent>
      </Dialog>
    )
  }
