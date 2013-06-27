From: "Andrew J. Schorr" <aschorr@telemetry-investments.com>
Subject: Re: memory leaks in numa_run_on_node
Date: Wed, 26 Jun 2013 20:53:36 -0400
Message-ID: <20130627005336.GA25022@ti119.telemetry-investments.com>
References: <20130627000512.GA22273@ti119.telemetry-investments.com>
 <20130627003141.GJ6123@two.firstfloor.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20130627003141.GJ6123@two.firstfloor.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andi Kleen <andi@firstfloor.org>
Cc: linux-numa@vger.kernel.org

Hi Andi,

On Thu, Jun 27, 2013 at 02:31:41AM +0200, Andi Kleen wrote:
> libnuma caches the node masks of CPUs. This is a global cache that
> is bounded by the number of CPUs. It's not a leak that will grow
> over time.
> 
> So it's a false positive.

Thanks for the quick response, and sorry for the false bug report.

What's the proper forum for asking questions about how to use the API?
The documentation is rather slender. :-)

In particular, I'd like to know if this is valid code for binding the
memory to node 0, regardless of the number of nodes on the system:

   {
      unsigned long mask = 1;
      struct bitmask nodemask;

      nodemask.size = 1;
      nodemask.maskp = &mask;
      numa_set_membind(&nodemask);
   }

I tried calling set_mempolicy directly for this trivial case, but I get
EINVAL when I try:

   {
      unsigned long mask = 1;
      set_mempolicy(MPOL_BIND, &mask, 1);
   }

Increasing the 3rd arg from 1 to 2 seems to solve the problem, but I cannot
understand why from "man 2 set_mempolicy".

Any guidance on these issues or pointers to where to find help would
be appreciated.

Thanks,
Andy
