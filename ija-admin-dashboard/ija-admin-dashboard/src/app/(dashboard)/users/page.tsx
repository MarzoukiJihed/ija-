'use client'

import { UserTableCols } from "@/@core/types"
import UserTable from "@/components/custom-components/users/user-table"
import { UserDetailsDialog } from "@/components/custom-components/users/view-user-details-dialog"
import { getUserEventCount, getUsers } from "@/libs/api/users"

import Table from "@/views/dashboard/Table"
import { Avatar, Chip, Dialog, DialogContent, DialogTitle, Divider, IconButton, Typography } from "@mui/material"
import { Box as BoxIcon, CloseSquare, Crown, Crown1, Edit, User } from "iconsax-react"
import { useState, useEffect } from "react"

const Users = () => {
    const [rowsData, setRowsData] = useState<UserTableCols[]>([])
    const [page, setPage] = useState(0)
    const [rowsPerPage] = useState(10)
    const [selectedUsers, setSelectedUsers] = useState<string[]>([])
    const [viewDialogOpen, setViewDialogOpen] = useState(false)
    const [selectedUser, setSelectedUser] = useState<UserTableCols | null>(null)
    const [eventsAttended, setEventsAttended] = useState(0)

    useEffect(() => {
    const fetchUsers = async () => {
        try {
        const token = localStorage.getItem('jwt_token') // or however you're storing it
        if (!token) return

        const users = await getUsers({ token })

        const formatted = users.map((user: any) => ({
            id: user.id,
            fullName: user.firstName + ' ' + user.lastName,
            email: user.email,
            role: user.roles[user.roles.length - 1], 
            imageUrl: user.profilePicture,    
            icon: user.roles[
            user.roles.length - 1
            ] === "ADMIN" ? Crown
            : user.roles[
            user.roles.length - 1
            ] === "CREATOR" ? Edit : User,
            details: user.details || {},
            eventsAttended: user.eventsAttended || []
        }))

        setRowsData(formatted)
        } catch (err) {
        console.error('Failed to fetch users:', err)
        }
    }

    fetchUsers()
    }, [])

    useEffect(() => {
        const fetchEventsAttended = async () => {
            try {
                const token = localStorage.getItem('jwt_token')
                if (!token || !selectedUser?.id) return

                const eventCount = await getUserEventCount({ token, userId: selectedUser.id })
                setEventsAttended(eventCount)
            } catch (err) {
                console.error('Failed to fetch events attended:', err)
            }
        }

        if (selectedUser) {
            fetchEventsAttended()
        }
    }, [selectedUser])

    const handleChangePage = (event: unknown, newPage: number) => {
    setPage(newPage)
    }

    const handleSelectAllClick = (event: React.ChangeEvent<HTMLInputElement>) => {
    if (event.target.checked) {
        const newSelected = rowsData.map((n) => n.id)
        setSelectedUsers(newSelected)
        return
    }
    setSelectedUsers([])
    }


    const handleSelectUser = (id: string) => {
    const selectedIndex = selectedUsers.indexOf(id)
    let newSelected: string[] = []

    if (selectedIndex === -1) {
        newSelected = newSelected.concat(selectedUsers, id)
    } else if (selectedIndex === 0) {
        newSelected = newSelected.concat(selectedUsers.slice(1))
    } else if (selectedIndex === selectedUsers.length - 1) {
        newSelected = newSelected.concat(selectedUsers.slice(0, -1))
    } else if (selectedIndex > 0) {
        newSelected = newSelected.concat(
        selectedUsers.slice(0, selectedIndex),
        selectedUsers.slice(selectedIndex + 1),
        )
    }

    setSelectedUsers(newSelected)
    }

    const handleDeleteUser = async (userId: string) => {
    try {
        const token = localStorage.getItem('token')
        if (!token) return

        // Add your delete API call here
        // await deleteUser({ token, userId })

        // Update the local state after successful deletion
        setRowsData(rowsData.filter(user => user.id !== userId))
        setSelectedUsers(selectedUsers.filter(id => id !== userId))
    } catch (error) {
        console.error('Failed to delete user:', error)
    }
    }

    const handleDeleteSelected = async () => {
    try {
        const token = localStorage.getItem('token')
        if (!token) return

        // Add your bulk delete API call here
        // await deleteMultipleUsers({ token, userIds: selectedUsers })

        // Update the local state after successful deletion
        setRowsData(rowsData.filter(user => !selectedUsers.includes(user.id)))
        setSelectedUsers([])
    } catch (error) {
        console.error('Failed to delete users:', error)
    }
    }

    return (
        <>
            <UserTable
                columns={["User", "Email", "Role", "Actions"]}
                data={rowsData}
                selectedItems={selectedUsers}
                page={page}
                rowsPerPage={rowsPerPage}
                onPageChange={handleChangePage}
                onSelectAll={handleSelectAllClick}
                onSelectItem={handleSelectUser}
                onDeleteItem={handleDeleteUser}
                onDeleteSelected={handleDeleteSelected} 
                onViewItem={
                    (id: string) => {
                        const user = rowsData.find(u => u.id === id)
                        setSelectedUser(user || null)
                        setViewDialogOpen(true)
                    }
                }
            />
            
            {selectedUser && (
                <UserDetailsDialog 
                    userDetails={{ details: selectedUser, eventsAttended: eventsAttended}}         
                    open={viewDialogOpen}
                    onOpenChange={(open: boolean) => setViewDialogOpen(open)}
                    onEdit={() => {
                        // Handle edit logic here
                        console.log('Edit user:', selectedUser)
                    }}
                    onDelete={() => {
                        handleDeleteUser(selectedUser.id)
                        setViewDialogOpen(false)
                    }}
                />
            )}
        </>
    )
}
export default Users
