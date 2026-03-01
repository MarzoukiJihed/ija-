export async function getCreators({token}: {token: string}) {
    const res = await fetch(`${process.env.NEXT_PUBLIC_API_URL}/${process.env.NEXT_PUBLIC_CREATORS_ENDPOINT}/all`, {
    method: 'GET',
    headers: { 
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${token}`
    },
    })

    if (!res.ok) throw new Error('Failed to fetch data')

    return res.json()
}

export async function rejectCreator({token, requestId}: {token: string, requestId: string}) {
    const res = await fetch(`${process.env.NEXT_PUBLIC_API_URL}/${process.env.NEXT_PUBLIC_CREATORS_ENDPOINT}/reject?request-id=${requestId}`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
            'Authorization': `Bearer ${token}`
        },
    })

    if (!res.ok) throw new Error('Failed to reject creator')

    return res.json()
}

export async function acceptCreator({token, requestId}: {token: string, requestId: string}) {
    const res = await fetch(`${process.env.NEXT_PUBLIC_API_URL}/${process.env.NEXT_PUBLIC_CREATORS_ENDPOINT}/accept?request-id=${requestId}`, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
            'Authorization': `Bearer ${token}`
        },
    })

    if (!res.ok) throw new Error('Failed to accept creator')

    return res.json()
}
