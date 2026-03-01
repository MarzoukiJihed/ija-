  // MUI Imports
  import Typography from '@mui/material/Typography'
  import Card from '@mui/material/Card'
  import Chip from '@mui/material/Chip'

  // Third-party Imports
  import classnames from 'classnames'

  // Components Imports
  import CustomAvatar from '@core/components/mui/Avatar'
  import { ActionRequest } from './action-request'

  // Styles Imports
  import tableStyles from '@core/styles/table.module.css'
  import { useEffect, useState } from 'react'
  import { SearchNormal, CloseCircle, TickCircle, TickSquare, CloseSquare } from 'iconsax-react'
  import { Avatar, Checkbox, IconButton, InputAdornment, MenuItem, Pagination, TextField } from '@mui/material'

  interface TableProps {
    data: any[]
    selectedItems: string[]
    page: number
    rowsPerPage: number
    columns: string[]
    onSelectAll: (event: React.ChangeEvent<HTMLInputElement>) => void
    onSelectItem: (id: string) => void
    onApproveRequest: (id: string) => void
    onRejectRequest: (id: string) => void
    onPageChange: (event: unknown, newPage: number) => void
  }

  const CreatorRequestsTable = ({
    data,
    columns,
    selectedItems,
    page,
    rowsPerPage,
    onSelectAll,
    onSelectItem,
    onApproveRequest,
    onRejectRequest,
    onPageChange
  }: TableProps) => {

    const [requests, setRequests] = useState(data)

    useEffect(() => {
      setRequests(data)
    }, [data])

    const handleApprove = (id: string) => {
      setRequests(prev =>
        prev.map(req =>
          req.id === id ? { ...req, status: 'APPROVED' } : req
        )
      )
      onApproveRequest(id)
    }

    const handleReject = (id: string) => {
      setRequests(prev =>
        prev.map(req =>
          req.id === id ? { ...req, status: 'REJECTED' } : req
        )
      )
      onRejectRequest(id)
    }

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

                  <div className='flex flex-col sm:flex-row items-center gap-2 mb-2 w-full'>
                    <TextField
                      size='small'
                      placeholder='Search requests...'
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
                      <MenuItem value="">All Status</MenuItem>
                      {
                        [...new Set(requests.map(row => row.status))].map((status, index) => (
                          <MenuItem key={index} value={status}>
                            {String(status)}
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
                    checked={selectedItems.length > 0 && selectedItems.length === requests.length}
                    indeterminate={selectedItems.length > 0 && selectedItems.length < requests.length}
                    onChange={onSelectAll}
                  />
                </th>
                {column.map((col, index) => (
                  <th key={index}>{col.header}</th>
                ))}
              </tr>
            </thead>
            <tbody>
              {requests
                .slice(page * rowsPerPage, page * rowsPerPage + rowsPerPage)
                .map((row, index: number) => (
                  <tr key={index}>
                    <td>
                      <Checkbox
                        checked={selectedItems.indexOf(row.id) !== -1}
                        onChange={() => onSelectItem(row.id)}
                      />
                    </td>



                    <td className='!plb-0.5'>
                      <div className='flex items-center gap-2'>
                        <Avatar src={row.imageUrl} alt={row.fullName} className='h-8 w-8' />
                        <div className='flex flex-col'>
                          <Typography color='text.primary' className='font-medium'>
                            {row.fullName}
                          </Typography>
                          <Typography variant='body2'>@{row.fullName.replace(" ", "")}</Typography>
                        </div>
                      </div>
                    </td>

                    <td className='!plb-0.5'>
                      <Typography>{new Date(row.requestDate).toLocaleDateString()}</Typography>
                    </td>

                    <td className='!plb-0.5' style={{ maxWidth: 150 }}>
                      <Typography
                        title={row.reason}
                        sx={{
                          overflow: 'hidden',
                          textOverflow: 'ellipsis',
                          whiteSpace: 'nowrap',
                          display: 'block'
                        }}
                      >
                        {row.reason}
                      </Typography>
                    </td>

                    <td className='!plb-0.5'>
                    <Chip 
                      label={row.status.toLowerCase()}
                      size="small"
                      className={`text-xs ${
                        row.status === 'APPROVED' ? 'bg-green-500/20 text-green-500' :
                        row.status === 'REJECTED' ? 'bg-red-500/20 text-red-500' :
                        'bg-yellow-500/20 text-yellow-500'
                      }`}                    
                    />
                  </td>


                    <td className='!plb-0.5'>
                      <div className='flex justify-end gap-4'>
                        {row.status !== 'APPROVED' && row.status !== 'REJECTED' ? (
                          <>
                          <IconButton
                            size='small'
                          >
                            <TickSquare
                              variant="Bulk" 
                              className='cursor-pointer text-green-500 hover:text-green-700' 
                              onClick={() => handleApprove(row.id)} 
                            />
                          </IconButton>
                          <IconButton
                            size='small'
                          >
                            <CloseSquare
                              variant="Bulk"
                              className='cursor-pointer text-red-500 hover:text-red-700' 
                              onClick={() => handleReject(row.id)} 
                            />
                          </IconButton>
                          <ActionRequest 
                            request={row}
                            updateRequestStatus={(id, status) => {
                              if (status === 'approved') {
                                handleApprove(id)
                              } else {
                                handleReject(id)
                              }
                            }}
                          />
                          </>
                        ) : (
                          <ActionRequest 
                            request={row}
                            updateRequestStatus={(id, status) => {
                              if (status === 'approved') {
                                handleApprove(id)
                              } else {
                                handleReject(id)
                              }
                            }}
                          />
                        )}
                      </div>
                    </td>
                  </tr>
              ))}
            </tbody>
            <tfoot>
              <tr>
                <td colSpan={6}>

                  <div className='flex items-center justify-end p-2'>
                    <Pagination
                      count={Math.ceil(requests.length / rowsPerPage)}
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




  export default CreatorRequestsTable
