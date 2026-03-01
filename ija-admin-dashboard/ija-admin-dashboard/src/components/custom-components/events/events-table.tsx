// MUI Imports
import Typography from '@mui/material/Typography'
import Card from '@mui/material/Card'
import Chip from '@mui/material/Chip'

// Third-party Imports
import classnames from 'classnames'

// Components Imports
import CustomAvatar from '@core/components/mui/Avatar'

// Styles Imports
import tableStyles from '@core/styles/table.module.css'
import { Crown1, Edit, Eye, Location, Monitor, PenTool, SearchNormal, Trash, User, UserEdit } from 'iconsax-react'

import { Avatar, Checkbox, Collapse, IconButton, InputAdornment, MenuItem, Pagination, TextField } from '@mui/material'
import Image from 'next/image'
import { useMemo, useState } from 'react'

interface TableProps {
  data: any[]
  selectedItems: string[]
  page: number
  rowsPerPage: number
  columns: string[]
  onSelectAll: (event: React.ChangeEvent<HTMLInputElement>) => void
  onSelectItem: (id: string) => void
  onDeleteItem: (id: string) => void
  onDeleteSelected: () => void
  onPageChange: (event: unknown, newPage: number) => void
  onViewItem: (id: string) => void
}

const EventTable = ({
  data,
  columns,
  selectedItems,
  page,
  rowsPerPage,
  onSelectAll,
  onSelectItem,
  onDeleteItem,
  onDeleteSelected,
  onPageChange,
  onViewItem
}: TableProps) => {
  const [sortConfig, setSortConfig] = useState<{ key: string; direction: 'asc' | 'desc' } | null>(null)
  const [searchQuery, setSearchQuery] = useState('')
  const [roleFilter, setRoleFilter] = useState('')
  const [categoryFilter, setCategoryFilter] = useState('')
  const [dateFilter, setDateFilter] = useState('')
  const [statusFilter, setStatusFilter] = useState('')

  const filteredAndSortedData = useMemo(() => {
    let filteredData = [...data]

    // Apply search filter
    if (searchQuery) {
      filteredData = filteredData.filter(item =>
        item.eventName.toLowerCase().includes(searchQuery.toLowerCase()) ||
        item.creator.toLowerCase().includes(searchQuery.toLowerCase()) ||
        item.category.toLowerCase().includes(searchQuery.toLowerCase()) ||
        item.location.toLowerCase().includes(searchQuery.toLowerCase())
      )
    }

    // Apply category filter
    if (categoryFilter) {
      filteredData = filteredData.filter(item => item.category === categoryFilter)
    }

    // Apply date filter
    if (dateFilter) {

      filteredData = filteredData.filter(item => {
        const itemDate = new Date(item.startDate).toISOString().split('T')[0]
        return itemDate === dateFilter
      })
    }

    // Apply sorting
    if (sortConfig !== null) {
      filteredData.sort((a, b) => {
        if (a[sortConfig.key] < b[sortConfig.key]) {
          return sortConfig.direction === 'asc' ? -1 : 1
        }
        if (a[sortConfig.key] > b[sortConfig.key]) {
          return sortConfig.direction === 'asc' ? 1 : -1
        }
        return 0
      })
    }
    return filteredData

  }, [data, sortConfig, searchQuery, roleFilter, categoryFilter, dateFilter])

  const requestSort = (key: string) => {
    let direction: 'asc' | 'desc' = 'asc'
    if (sortConfig && sortConfig.key === key && sortConfig.direction === 'asc') {
      direction = 'desc'
    }
    setSortConfig({ key, direction })
  }

  const column = columns.map(col => ({
    header: col,
    key: col.toLowerCase().replace(/\s+/g, '')
  }))

  return (
    <Card>
      <div className='overflow-x-auto'>
        <table className={tableStyles.table}>
          <thead>
            <tr>
              <th colSpan={7} className='!p-4'>
                <div className='flex flex-col gap-4 w-full'>
                  <div className='flex items-center gap-4'>
                    <TextField
                      size='small'
                      placeholder='Search event...'
                      value={searchQuery}
                      onChange={(e) => setSearchQuery(e.target.value)}
                      InputProps={{
                        startAdornment: (
                          <InputAdornment position='start'>
                            <SearchNormal fontSize='small' />
                          </InputAdornment>
                        )
                      }}
                      fullWidth
                    />
                    <TextField
                      select
                      size='small'
                      value={categoryFilter}
                      onChange={(e) => setCategoryFilter(e.target.value)}
                      sx={{ width: '150px', flexShrink: 0 }}
                      SelectProps={{
                        displayEmpty: true
                      }}
                    >
                      <MenuItem value="">All Categories</MenuItem>
                      {
                        [...new Set(data.map(row => row.category))].map((category, index) => (
                          <MenuItem key={index} value={category}>
                            {String(category)}
                          </MenuItem>
                        ))
                      }
                    </TextField>
                    <TextField
                      type="date"
                      size='small'
                      value={dateFilter}
                      onChange={(e) => setDateFilter(e.target.value)}
                      sx={{ width: '150px', flexShrink: 0 }}
                    />
                    <TextField
                      select
                      size='small'
                      value={statusFilter}
                      onChange={(e) => setStatusFilter(e.target.value)}
                      disabled
                      sx={{ width: '150px', flexShrink: 0 }}
                      SelectProps={{
                        displayEmpty: true
                      }}
                    >
                      <MenuItem value="">All Status</MenuItem>
                    </TextField>
                  </div>
                </div>
              </th>
            </tr>            
            <tr>
              <th>
                <Checkbox
                  checked={selectedItems.length > 0 && selectedItems.length === filteredAndSortedData.length}
                  indeterminate={selectedItems.length > 0 && selectedItems.length < filteredAndSortedData.length}
                  onChange={onSelectAll}
                />
              </th>
              {column.map((col, index) => (
                <th 
                  key={index}
                  onClick={() => requestSort(col.key)}
                  style={{ cursor: 'pointer' }}
                >
                  <div className="flex items-center">
                    {col.header}
                    {sortConfig?.key === col.key && (
                      <span className="ml-1">
                        {sortConfig.direction === 'asc' ? '↑' : '↓'}
                      </span>
                    )}
                  </div>
                </th>
              ))}
            </tr>
          </thead>
          <tbody>
            {filteredAndSortedData
              .slice(page * rowsPerPage, page * rowsPerPage + rowsPerPage)
              .map((row, index: number) => (
                <tr key={index}>
                  <td>
                    <Checkbox
                      checked={selectedItems.indexOf(row.id) !== -1}
                      onChange={() => onSelectItem(row.id)}
                    />
                  </td>
                  <td className='!plb-1'>
                    <div className='flex items-center gap-3'>
                      <div className='flex flex-col'>
                        <Typography color='text.primary' className='font-medium'>
                          {row.eventName}
                        </Typography>
                      </div>
                    </div>
                  </td>
                  <td className='!plb-1'>
                    <Typography>{row.creator}</Typography>
                  </td>
                  <td className='!plb-1'>
                    <Chip 
                      label={row.category}
                      size="small"
                      className={
                        row.category === 'Sports' ? 'bg-green-500 text-white' :
                        row.category === 'Music' ? 'bg-blue-500 text-white' :
                        row.category === 'Art' ? 'bg-purple-500 text-white' :
                        row.category === 'Education' ? 'bg-cyan-500 text-white' :
                        row.category === 'Technology' ? 'bg-yellow-500 text-black' :
                        row.category === 'Travel' ? 'bg-teal-500 text-white' :
                        row.category === 'Food' ? 'bg-orange-500 text-white' :
                        row.category === 'Business' ? 'bg-indigo-500 text-white' :
                        row.category === 'Health' ? 'bg-red-500 text-white' :
                        row.category === 'Fashion' ? 'bg-pink-500 text-white' :
                        row.category === 'Gaming' ? 'bg-violet-500 text-white' :
                        'bg-gray-500 text-white'
                      }                    
                    />
                  </td>
                  <td className='!plb-1'>
                    <Typography>{row.startDate}</Typography>
                  </td>
                  <td className='!plb-1'>
                    <div className='flex gap-2'>
                      {<Location className='DirectInbox'/>}
                      <Typography color='text.primary'>{row.location}</Typography>
                    </div>
                  </td>
                  <td className='!plb-1'>
                    <div className='flex justify-center gap-8'>
                      <Trash size={20} className='cursor-pointer text-red-500 hover:text-red-700' onClick={() => onDeleteItem(row.id)} />
                      <Monitor size={20} className='cursor-pointer text-blue-500 hover:text-blue-700' onClick={() => onViewItem(row.id)} />
                    </div>
                  </td>
                </tr>
            ))}
          </tbody>
          <tfoot>
            <tr>
              <td colSpan={7}>
                <div className='flex items-center justify-between p-4'>
                  {selectedItems.length > 0 && (
                    <button
                      onClick={onDeleteSelected}
                      className="bg-red-500 text-white px-4 py-2 rounded hover:bg-red-700"
                    >
                      Delete Selected ({selectedItems.length})
                    </button>
                  )}
                  <Pagination
                    count={Math.ceil(filteredAndSortedData.length / rowsPerPage)}
                    page={page}
                    onChange={(event, newPage) => onPageChange(event, newPage)}
                    color="primary"
                    shape="rounded"
                  />
                </div>
              </td>
            </tr>
          </tfoot>
        </table>
      </div>
    </Card>
  )
}

export default EventTable
