From: Andi Kleen <andi@firstfloor.org>
Subject: Re: about the meaning of numactl -i
Date: Thu, 14 Apr 2011 19:29:22 +0200
Message-ID: <20110414172922.GI16484@one.firstfloor.org>
References: <BANLkTikq-_Hhr+TAVD7Z34nAiXHHY6SSrA@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <BANLkTikq-_Hhr+TAVD7Z34nAiXHHY6SSrA@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Alfredo Buttari <alfredo.buttari@enseeiht.fr>
Cc: linux-numa@vger.kernel.org

On Thu, Apr 14, 2011 at 03:40:58PM +0200, Alfredo Buttari wrote:
> Hi all,
> I have a simple question regarding the functioning of the numactl
> command with the -i flag.
> 
> Does it mean that, if I have, e.g., multiple allocations in my
> executable then these allocations are interleaved on the numa nodes in
> a round-robin fashion?
> 
> or does it mean that if I have, e.g., a single big allocation in my
> executable the corresponding memory area will be split into multiple,
> non-contiguous regions which are then interleaved on the numa nodes in
> rr fashion?
> 
> or both of the above?

It depends on whether you apply it to a process or to a shm mapping.
For a process it would the first, for a shm mapping the later.
Also for a process this happens in first touch fault-order.

-Andi

-- 
ak@linux.intel.com -- Speaking for myself only.
