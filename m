From: Andreas Grapentin <andreas@grapentin.org>
Subject: Re: utility for numa placement of POSIX shared memory segments
Date: Sat, 15 Jan 2022 11:05:42 +0100
Message-ID: <20220115100542.qanbvb6dhz27sdyj@parabolabook-BM15.localdomain>
References: <D6DA3DAD-286C-4D15-A394-447546711B79@grapentin.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <D6DA3DAD-286C-4D15-A394-447546711B79@grapentin.org>
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org


Hello,

I am resending the message below to the list, because it seems to have
gotten lost in transit somehow.
Apologies if you should receive multiple copies of this mail.

Best,
Andreas

On Tue, Jan 11, 2022 at 07:28:37AM +0100, Andreas Grapentin wrote:
> Hello,
> 
> I recently wrote out of necessity a small utility to move memory pages
> of a posix named shared memory segment between NUMA nodes. A friend
> pointed out that this utility could make a good addition to numactl,
> maybe as a separate executable alongside migratepages.
> 
> The repository of the tools in question is already public and
> available on github:
> https://github.com/oaken-source/move_shmem_pages
> 
> Would this be a welcome addition to numactl? If so, I could prepare a
> PR or two to the numactl github repository to add this functionality.
> 
> Thanks for your time, and best Regards,
> Andreas Grapentin
