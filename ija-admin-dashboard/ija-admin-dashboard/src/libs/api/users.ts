export async function getUsers({token}: {token: string}) {
    const res = await fetch(`${process.env.NEXT_PUBLIC_API_URL}/${process.env.NEXT_PUBLIC_USERS_ENDPOINT}`, {
    method: 'GET',
    headers: { 
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${token}`
    },
    })

    if (!res.ok) throw new Error('Failed to fetch data')

    return res.json()
}


export async function getUserEventCount({
  token,
  userId,
}: {
  token: string;
  userId: string;
}) {
  const res = await fetch(
    `${process.env.NEXT_PUBLIC_API_URL}/${process.env.NEXT_PUBLIC_USERS_ENDPOINT}/${userId}/events-attended`,
    {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "Authorization": `Bearer ${token}`,
      },
    }
  );

  if (!res.ok) throw new Error("Failed to fetch event count");

  return res.json(); 
}

export async function getMyDetails({token}: {token: string}) {
  const res = await fetch(
    `${process.env.NEXT_PUBLIC_API_URL}/${process.env.NEXT_PUBLIC_USERS_ENDPOINT}/me`,
    {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "Authorization": `Bearer ${token}`,
      },
    }
  );

  if (!res.ok) throw new Error("Failed to fetch user details");

  return res.json();
}

export async function getUserById({
  token,
  userId,
}: {
  token: string;
  userId: string;
}) {
  const res = await fetch(
    `${process.env.NEXT_PUBLIC_API_URL}/${process.env.NEXT_PUBLIC_USERS_ENDPOINT}/user/id/${userId}`,
    {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "Authorization": `Bearer ${token}`,
      },
    }
  );

  if (!res.ok) throw new Error("Failed to fetch user");

  return res.json();
}


