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
import { UserTableCols } from '@/@core/types'
import { useEffect, useState } from 'react'
import { getUsers } from '@/libs/api/users'
import { Crown1, Edit, Eye, Monitor, PenTool, SearchNormal, Trash, User, UserEdit } from 'iconsax-react'
import { Avatar, Checkbox, InputAdornment, MenuItem, Pagination, TextField } from '@mui/material'
import Image from 'next/image'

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

const UserTable = ({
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

  const column = columns.map(col => ({
    header: col
  }))
  return (
    <Card>
      <div className='overflow-x-auto'>
        <table className={tableStyles.table}>
          <thead>
            <tr>
              <th colSpan={6}>


                <div className='flex flex-col sm:flex-row items-center gap-4 mb-4 w-full'>
                  <TextField
                    size='small'
                    placeholder='Search users...'


                    sx={{ width: { xs: '100%', sm: '100%' } }}
                    InputProps={{
                      startAdornment: (
                        <InputAdornment position='start'>
                          <SearchNormal fontSize='small' />
                        </InputAdornment>
                      )
                    }}
                  />
                  <TextField
                    select
                    size='small'
                    defaultValue=''


                    sx={{ width: { xs: '100%', sm: '200px' }, marginLeft: { sm: 'auto' } }}
                    SelectProps={{
                      displayEmpty: true
                    }}
                  >
                    <MenuItem value="">All Roles</MenuItem>
                    {
                      [...new Set(data.map(row => row.role))].map((role, index) => (
                        <MenuItem key={index} value={role}>
                          {String(role)}
                        </MenuItem>
                      ))
                    }
                  </TextField>
                </div>
              </th>


            </tr>            
            <tr>
              <th>
                <Checkbox
                  checked={selectedItems.length > 0 && selectedItems.length === data.length}
                  indeterminate={selectedItems.length > 0 && selectedItems.length < data.length}
                  onChange={onSelectAll}
                />
              </th>
              {column.map((col, index) => (
                <th key={index}>{col.header}</th>
              ))}
            </tr>
          </thead>
          <tbody>
            {data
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
                      <Avatar src={row.imageUrl} alt={row.fullName} className='h-10 w-10' />
                      <div className='flex flex-col'>
                        <Typography color='text.primary' className='font-medium'>
                          {row.fullName}
                        </Typography>
                        <Typography variant='body2'>@{row.fullName.replace(" ", "")}</Typography>
                      </div>
                    </div>
                  </td>
                  <td className='!plb-1'>
                    <Typography>{row.email}</Typography>
                  </td>
                  <td className='!plb-1'>
                    <div className={`inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full text-xs font-medium
                      ${row.role.toLowerCase() === 'admin' ? 'bg-slate-100 shadow-sm text-green-400' : 
                        row.role.toLowerCase() === 'user' ? 'bg-slate-100 shadow-sm text-violet-400' :
                        row.role.toLowerCase() === 'creator' ? 'bg-slate-100 shadow-sm text-cyan-500' :
                        'bg-gray-100 text-gray-800'}`}>
                      <row.icon size={14} />
                      {row.role}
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
              <td colSpan={5}>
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
                    count={Math.ceil(data.length / rowsPerPage)}
                    page={page + 1}
                    onChange={onPageChange}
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
export default UserTable
