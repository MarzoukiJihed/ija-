export async function getEvents({token}: {token: string}) {
    const res = await fetch(`${process.env.NEXT_PUBLIC_API_URL}/${process.env.NEXT_PUBLIC_EVENTS_ENDPOINT}/all`, {
    method: 'GET',
    headers: { 
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${token}`
    },
    })

    if (!res.ok) throw new Error('Failed to fetch data')

    return res.json()
}


