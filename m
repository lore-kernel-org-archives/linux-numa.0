From: "Andi Kleen" <andi@firstfloor.org>
Subject: Re: realloc function
Date: Tue, 4 Jan 2011 23:20:07 +0100
Message-ID: <e92e5084878b3f88a2861a9ba7b0388f.squirrel@www.firstfloor.org>
References: <4D20B7E6.9020207@cslab.ece.ntua.gr>
    <cb6acfbaf0298126322f9e92f46b5b17.squirrel@www.firstfloor.org>
    <4D22461A.4050206@cslab.ece.ntua.gr>
Mime-Version: 1.0
Content-Transfer-Encoding: 7BIT
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <4D22461A.4050206@cslab.ece.ntua.gr>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: Vasileios Karakasis <bkk@cslab.ece.ntua.gr>
Cc: Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org, 'Kornilios Kourtis' <kkourt@cslab.ece.ntua.gr>

> Hi,
>
> I am sending you the updated patch (against the latest 2.0.6 version). I
> call numa_police_memory_int() only for the newly allocated pages, when
> the area is expanded. I also added a numa_realloc_onnode() function in
> the same fashion as that of the numa_alloc_onnode(), which sets a
> specific memory binding. I pass the MPOL_MF_MOVE flag to mbind(), but I
> am not sure if this is worth it, since  the call becomes too slow even
> in the case of no page migration. Without the MPOL_MF_MOVE flag, of
> course, if the policy changes between realloc's, previously allocated
> pages won't be affected.

Thinking about it more police_* is likely still the wrong semantics.
That will always set the current policy.

But the user more likely wants the same policy the original
mapping had, right?

This could be implemented by calling get_mempolicy() on the old
mapping with MPOL_F_ADDR and setting it on the new pages in
the new mapping.

-Andi

