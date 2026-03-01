"use client"

import { Button } from "@mui/material"
import { Dialog, DialogContent, DialogActions } from "@mui/material"
import { Chip } from "@mui/material"
import { Avatar } from "@mui/material"
import { Edit2, Trash, Message, ProfileTick, ShieldSecurity } from "iconsax-react"
import { Divider } from "@mui/material"
import { UserDetails, UserTableCols } from "@/@core/types"
import { useState, useEffect } from "react"

interface UserDetailsDialogProps {
  userDetails: UserDetails
  open: boolean
  onOpenChange: (open: boolean) => void
  onEdit: () => void
  onDelete: () => void
}

export function UserDetailsDialog({ userDetails, open, onOpenChange, onEdit, onDelete }: UserDetailsDialogProps) {




  const getRoleBadge = (role: string) => {
    switch (role.toLowerCase()) {
      case "admin":
        return <Chip label="Admin" className="role-chip bg-red-600/20 text-red-600" size="small" icon={<ShieldSecurity />}/>
      case "creator":
        return <Chip label="Creator" className=" role-chip bg-green-600/20 text-green-600 " size="small" icon={<Edit2 />} />
      case "user":
        return <Chip label="User" className=" role-chip bg-purple-600/20 text-purple-600 " variant="outlined" size="small" icon={<ProfileTick />} />
      default:
        return <Chip label={role} className=" role-chip " size="small" />
    }
  }

  
  const getStatusBadge = (status: string) => {
    switch (status) {
      case "active":
        return (
          <Chip label="Active" sx={{ bgcolor: 'green.500' }} />
        )
      case "inactive":
        return <Chip label="Inactive" color="secondary" />
      case "pending":
        return (
          <Chip label="Pending" variant="outlined" sx={{ borderColor: 'amber.500', color: 'amber.500' }} />
        )
      default:
        return <Chip label={status} />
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
          <div className="flex items-start gap-4">
            <Avatar
              sx={{ width: 80, height: 80, border: 4, borderColor: 'background.paper', boxShadow: 1 }}
              src={userDetails.details.imageUrl || "/placeholder.svg"}
              alt={userDetails.details.fullName}
            >
            </Avatar>
            <div className="pt-4 flex-1">
              <div className="flex items-center justify-between">
                <div className="flex items-center gap-2">
                  {getRoleBadge(userDetails.details.role)}
                </div>
              </div>
              <h2 className="text-2xl font-bold mt-1">{userDetails.details.fullName}</h2>
              <div className="flex items-center gap-1 text-muted-foreground">
                <Message size={16} />
                <span className="text-sm">{userDetails.details.email}</span>
              </div>
            </div>
          </div>
        </div>
        <div className="px-6 py-2 relative space-y-6">
          <div className="grid grid-cols-2 gap-4 text-sm">
            <div className="space-y-1">
              <p className="text-muted-foreground">User ID</p>
              <p className="font-medium">{userDetails.details.id}</p>
            </div>
            <div className="space-y-1">
              <p className="text-muted-foreground">Events Attended</p>
              <p className="font-medium">{userDetails.eventsAttended}</p>
            </div>
          </div>

          {userDetails.details.role === "creator" && (
            <div className="space-y-2">
              <h3 className="text-sm font-medium">Creator Stats</h3>
              <div className="grid grid-cols-2 gap-4 text-sm">
                <div className="space-y-1">
                  <p className="text-muted-foreground">Events Created</p>
                  <p className="font-medium">{25}</p>
                </div>
                <div className="space-y-1">
                  <p className="text-muted-foreground">Total Tickets Sold</p>
                  <p className="font-medium">1,245</p>
                </div>
              </div>
            </div>
          )}

          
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
  )
}

