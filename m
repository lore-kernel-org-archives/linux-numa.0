From: David Rientjes <rientjes@google.com>
Subject: Re: First-Touch policy on NUMA: some pages on the wrong node
Date: Wed, 18 Mar 2015 15:43:15 -0700 (PDT)
Message-ID: <alpine.DEB.2.10.1503181542050.29186@chino.kir.corp.google.com>
References: <CAGz0_-3KwuT37UsYA0zAAX_J_AQpUguGDPcMaKuiV3X+rK9rOA@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=date:from:to:cc:subject:in-reply-to:message-id:references
         :user-agent:mime-version:content-type;
        bh=NE0o95s27cZ5Ur4mK1rSNunOktI11nQNpOgPGmNlKfg=;
        b=fp078/FGqVmX36uOSMsI3ywSV52YZao2QsyUCDDjwKLMaD2rOneGnDIRt5tzR54poh
         pCxVxltuRDb6DIxAqu0XfuqizDSQFGKiUJatduWzdTrxj3btLnN1FbysqgNDkWouxRF1
         jCZAmZuwD+jPRhVoSOCJ+eky4OmGdQIXFws1kSOreTeHNs7ignaxClSbi4DA1kh6tgIC
         2vWeOrjvIodoyi3J+q8oEKR2mCWeHyKUWBs/QaWEsEGyN06Eq3y5pDHofDmpKRs47gn/
         +Gf6ICFcpcWlaM6QSc36qj5PwGPK40ATcwbwOlUdCKuqq549SIzsq56AU0m2XHJ9NE2z
         EXLQ==
In-Reply-To: <CAGz0_-3KwuT37UsYA0zAAX_J_AQpUguGDPcMaKuiV3X+rK9rOA@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andreas Hollmann <hollmann@in.tum.de>
Cc: linux-numa <linux-numa@vger.kernel.org>

On Wed, 18 Mar 2015, Andreas Hollmann wrote:

> Hi,
> 
> im looking into memory allocation and page placement on NUMA systems.
> 
> My oberservation is that not all pages touched by a thread running on a certain
> node result in pages put on the node of the thread.
> 
> What I did
> 
> - allocating memory with posix_memalign() on page boundaries.
> - pinning one thread per node (sched_setaffinity()) and initializing
> the array using OpenMP
> - checking the page placement using move_pages()
> - move pages to the node I expect
> - checking the page placement again
> 
> 
> Here is the output:
> 
> Thread 3 initialzed 4194304 elements.
> Thread 0 initialzed 4194304 elements.
> Thread 1 initialzed 4194304 elements.
> Thread 2 initialzed 4194304 elements.
> 
> Each thread had the same number of elements. So it's fine.
> 
> Node 0 Pages 7688
> Node 1 Pages 8192
> Node 2 Pages 8192
> Node 3 Pages 8696
> 
> The pages however are not evenly distributed. The difference
> is arround 13 % (max-min/min).
> 
> Node 0 Pages 8192
> Node 1 Pages 8192
> Node 2 Pages 8192
> Node 3 Pages 8192
> 
> After using move_pages() it looks like the result I expect.
> 
> Kernel Version is: 3.16.4-1
> 
> This was done for a 128 MiB array. Smaller arrays show even worse page
> placements.
> The bahavior is repeatable, so get exactly the same distribution each
> time I run the application.
> 
> Is there any explanation for this bahavior?

Probably depends on the setting of /proc/sys/vm/zone_reclaim_mode, which 
determines whether we try to reclaim locally vs. immediately allocating 
remote memory when local memory is depleted.
