import { IconButton, Menu, MenuItem, Divider } from '@mui/material'
import { MoreSquare } from 'iconsax-react'
import { useState } from 'react'
import { RequestDetailsDialog } from './view-request-details-dialog'

interface ActionRequestProps {
    request: {
      id: string
      status: string
      fullName: string
      imageUrl: string
      requestDate: string
      reason: string
    }
    updateRequestStatus: (id: string, status: string) => void
}

export const ActionRequest = ({ request, updateRequestStatus }: ActionRequestProps) => {
    const [anchorEl, setAnchorEl] = useState<null | HTMLElement>(null)
    const [openDialog, setOpenDialog] = useState(false)
    const open = Boolean(anchorEl)

    const handleClick = (event: React.MouseEvent<HTMLElement>) => {
      setAnchorEl(event.currentTarget)
    }

    const handleClose = () => {
      setAnchorEl(null)
    }

    const requestDetails = {
      id: request.id,
      status: request.status,
      fullName: request.fullName,
      imageUrl: request.imageUrl,
      requestDate: request.requestDate,
      reason: request.reason
    }

    return (
      <>
        <IconButton
          onClick={handleClick}
          aria-controls={open ? 'action-menu' : undefined}
          aria-haspopup="true"
          aria-expanded={open ? 'true' : undefined}
        >
          <MoreSquare fontSize="small" />
        </IconButton>
        <Menu
          id="action-menu"
          anchorEl={anchorEl}
          open={open}
          onClose={handleClose}
          anchorOrigin={{
            vertical: 'bottom',
            horizontal: 'right',
          }}
          transformOrigin={{
            vertical: 'top',
            horizontal: 'right',
          }}
        >
          <MenuItem onClick={() => {
            handleClose()
            setOpenDialog(true)
          }}>View details</MenuItem>
          {request.status.toLowerCase() === "rejected" && (
            <MenuItem onClick={() => {
              updateRequestStatus(request.id, "approved")
              handleClose()
            }}>
              Approve request
            </MenuItem>
          )}
          {request.status.toLowerCase() === "approved" && (
            <MenuItem onClick={() => {
              updateRequestStatus(request.id, "rejected")
              handleClose()
            }}>
              Revoke approval
            </MenuItem>
          )}
        </Menu>
        <RequestDetailsDialog
          requestDetails={requestDetails}
          open={openDialog}
          onOpenChange={setOpenDialog}
        />
      </>
    )
}
