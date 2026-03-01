'use client'
// MUI Imports
import Grid from '@mui/material/Grid'

// Components Imports
import Award from '@views/dashboard/Award'
import Transactions from '@views/dashboard/Transactions'
import WeeklyOverview from '@views/dashboard/WeeklyOverview'
import TotalEarning from '@views/dashboard/TotalEarning'
import LineChart from '@views/dashboard/LineChart'
import DistributedColumnChart from '@views/dashboard/DistributedColumnChart'
import DepositWithdraw from '@views/dashboard/DepositWithdraw'
import SalesByCountries from '@views/dashboard/SalesByCountries'
import CardStatVertical from '@components/card-statistics/Vertical'
import Table from '@views/dashboard/Table'
import CardHorizontalRatings from '@/views/card-basic/CardHorizontalRatings'
import { Calendar1, MoneyRecive, Profile2User, Ticket, Ticket2 } from 'iconsax-react'
import { Card, Typography } from '@mui/material'
import CustomAvatar from '@/@core/components/mui/Avatar'
import { useEffect, useState } from "react"
import { getUsers } from '@/libs/api/users'
import { getEvents } from '@/libs/api/event'


const DashboardAnalytics = () => {
  const [totalUsers, setTotalUsers] = useState(0)
  const [totalEvents, setTotalEvents] = useState(0)

  useEffect(() => {
    const fetchTotalUsers = async () => {
      try {
        const token = localStorage.getItem('jwt_token') // or however you're storing it
        if (!token) return

        const response = await getUsers({ token })
        setTotalUsers(response.length)

      } catch (error) {
        console.error('Error fetching total users:', error)
      }
    }
    fetchTotalUsers()
  }, [])

  useEffect(() => {
    const fetchTotalEvents = async () => {
      try {
        const token = localStorage.getItem('jwt_token') // or however you're storing it
        if (!token) return
        const response = await getEvents({ token })
        setTotalEvents(response.length) 
        console.log(response)
      } catch (error) {
        console.error('Error fetching total events:', error)
      }
    }
    fetchTotalEvents()
  }, [])
  return (
    <Grid container spacing={6}>
      <Grid item xs={12}>
        {/* <Transactions /> */}
        <Grid container spacing={4}>
          <Grid item xs={12} sm={6} md={3}>
            <Card className='p-4'>
              <div className='flex items-center gap-3'>
                <CustomAvatar variant='rounded' color='primary' className='shadow-xs'>
                  {<Profile2User size='32' variant='Bulk' />}
                </CustomAvatar>
                <div>
                  <Typography>{"Total Users"}</Typography>
                  <Typography variant='h5'>{totalUsers}</Typography>
                </div>
              </div>
            </Card>
          </Grid>
          <Grid item xs={12} sm={6} md={3}>
            <Card className='p-4'>
              <div className='flex items-center gap-3'>
                <CustomAvatar variant='rounded' color='secondary' className='shadow-xs'>
                  {<Calendar1 size='32' variant='Bulk' />}
                </CustomAvatar>
                <div>
                  <Typography>{"Total Events"}</Typography>
                  <Typography variant='h5'>{totalEvents}</Typography>
                </div>
              </div>
            </Card>
          </Grid>
          <Grid item xs={12} sm={6} md={3}>
            <Card className='p-4'>
              <div className='flex items-center gap-3'>
                <CustomAvatar variant='rounded' color='success' className='shadow-xs'>
                  {<Ticket size='32' variant='Bulk' />}
                </CustomAvatar>
                <div>
                  <Typography>{"Tickets Sold"}</Typography>
                  <Typography variant='h5'>{"25"}</Typography>
                </div>
              </div>
            </Card>
          </Grid>
          <Grid item xs={12} sm={6} md={3}>
            <Card className='p-4'>
              <div className='flex items-center gap-3'>
                <CustomAvatar variant='rounded' color='error' className='shadow-xs'>
                  {<MoneyRecive size='32' variant='Bulk' />}
                </CustomAvatar>
                <div>
                  <Typography>{"Revenue"}</Typography>
                  <Typography variant='h5'>{"25.5%"}</Typography>
                </div>
              </div>
            </Card>
          </Grid>
        </Grid>
      </Grid>      

      <Grid item xs={12}>
        <WeeklyOverview />
      </Grid>


      <Grid container item xs={12} spacing={3}>
        <Grid item xs={12} md={6}>
          <TotalEarning />
        </Grid>
        <Grid item xs={12} md={6}>
          <SalesByCountries />
        </Grid>
      </Grid>
      <Grid item xs={12}>
        {/* <Table /> */}
      </Grid>
    </Grid>
  )
}
export default DashboardAnalytics
