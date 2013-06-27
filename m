From: "Andrew J. Schorr" <aschorr@telemetry-investments.com>
Subject: Re: memory leaks in numa_run_on_node
Date: Wed, 26 Jun 2013 21:15:44 -0400
Message-ID: <20130627011544.GA31742@ti119.telemetry-investments.com>
References: <20130627000512.GA22273@ti119.telemetry-investments.com>
 <20130627003141.GJ6123@two.firstfloor.org>
 <20130627005336.GA25022@ti119.telemetry-investments.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20130627005336.GA25022@ti119.telemetry-investments.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andi Kleen <andi@firstfloor.org>
Cc: linux-numa@vger.kernel.org

On Wed, Jun 26, 2013 at 08:53:36PM -0400, Andrew J. Schorr wrote:
> I tried calling set_mempolicy directly for this trivial case, but I get
> EINVAL when I try:
> 
>    {
>       unsigned long mask = 1;
>       set_mempolicy(MPOL_BIND, &mask, 1);
>    }
> 
> Increasing the 3rd arg from 1 to 2 seems to solve the problem, but I cannot
> understand why from "man 2 set_mempolicy".

In linux-3.6/mm/mempolicy.c:get_nodes(), maxnode is decremented immediately.  I
cannot see from the man page why that is done, but it seems to explain the
problem I found.  I guess this explains why libnuma.c:setpol adds 1 to the
bitmask size.  But I still cannot see where this odd behavior is documented in
the man page.  If anybody can enlighten me, I'd appreciate it.

Perhaps this is why it is not recommended to use this API directly. :-)

Regards,
Andy
