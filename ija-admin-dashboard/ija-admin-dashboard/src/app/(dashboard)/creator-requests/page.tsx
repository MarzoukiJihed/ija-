
'use client'

import { useState, useEffect } from "react"
import CreatorRequestsTable from "@/components/custom-components/creator-requests/creator-requests-table"
import { acceptCreator, getCreators, rejectCreator } from "@/libs/api/creator"

const CreatorRequests = () => {
    const [rowsData, setRowsData] = useState<any[]>([])
    const [page, setPage] = useState(0)
    const [rowsPerPage] = useState(10)
    const [selectedRequests, setSelectedRequests] = useState<string[]>([])

    useEffect(() => {
        const fetchCreatorRequests = async () => {
            try {
                const token = localStorage.getItem('jwt_token')
                if (!token) return

                const requests = await getCreators({ token })

                const formatted = requests.map((request: any) => ({
                    id: request.id,
                    fullName: request.user.firstName + ' ' + request.user.lastName,
                    imageUrl: request.user.profilePicture,
                    requestDate: request.createdAt,
                    reason: request.reason,
                    status: request.status
                }))

                setRowsData(formatted)
            } catch (err) {
                console.error('Failed to fetch creator requests:', err)
            }
        }

        fetchCreatorRequests()
    }, [])

    const handleChangePage = (event: unknown, newPage: number) => {
        setPage(newPage - 1)
    }

    const handleSelectAllClick = (event: React.ChangeEvent<HTMLInputElement>) => {
        if (event.target.checked) {
            const newSelected = rowsData.map((n) => n.id)
            setSelectedRequests(newSelected)
            return
        }
        setSelectedRequests([])
    }

    const handleSelectRequest = (id: string) => {
        const selectedIndex = selectedRequests.indexOf(id)
        let newSelected: string[] = []

        if (selectedIndex === -1) {
            newSelected = newSelected.concat(selectedRequests, id)
        } else if (selectedIndex === 0) {
            newSelected = newSelected.concat(selectedRequests.slice(1))
        } else if (selectedIndex === selectedRequests.length - 1) {
            newSelected = newSelected.concat(selectedRequests.slice(0, -1))
        } else if (selectedIndex > 0) {
            newSelected = newSelected.concat(
                selectedRequests.slice(0, selectedIndex),
                selectedRequests.slice(selectedIndex + 1),
            )
        }

        setSelectedRequests(newSelected)
    }

    const handleApproveRequest = async (id: string) => {
        try {
            const token = localStorage.getItem('jwt_token')
            if (!token) return

            await acceptCreator({ token, requestId: id })
            
            setRowsData(rowsData.map(request => 
                request.id === id 
                    ? { ...request, status: 'Approved' }
                    : request
            ))
        } catch (error) {
            console.error('Failed to approve request:', error)
        }
    }

    const handleRejectRequest = async (id: string) => {
        try {
            const token = localStorage.getItem('jwt_token')
            if (!token) return

            await rejectCreator({ token, requestId: id })
            
            setRowsData(rowsData.map(request => 
                request.id === id 
                    ? { ...request, status: 'Rejected' }
                    : request
            ))
        } catch (error) {
            console.error('Failed to reject request:', error)
        }
    }

    return (
        <CreatorRequestsTable
            columns={["User", "Request Date", "Reason", "Status", "Actions"]}
            data={rowsData}
            selectedItems={selectedRequests}
            page={page}
            rowsPerPage={rowsPerPage}
            onPageChange={handleChangePage}
            onSelectAll={handleSelectAllClick}
            onSelectItem={handleSelectRequest}
            onApproveRequest={handleApproveRequest}
            onRejectRequest={handleRejectRequest}
        />
    )
}

export default CreatorRequests

