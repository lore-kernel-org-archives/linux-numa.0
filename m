From: "Tim Pepper" <lnxninja@linux.vnet.ibm.com>
Subject: Re: NUMA page allocation from next Node
Date: Fri, 29 Oct 2010 12:52:36 -0700
Message-ID: <20101029195235.GA3769@tpepper-t61p.dolavim.us>
References: <AANLkTik9wVDCYNqspr_LnoYGbbsfArRbH8upzsu650fC@mail.gmail.com>
 <20101027213652.GA12345@sgi.com>
 <AANLkTik3OZf9TM6iS5520GBqxGucVZ39OQKRZYQPhe04@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <AANLkTik3OZf9TM6iS5520GBqxGucVZ39OQKRZYQPhe04@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>
Cc: linux-numa@vger.kernel.org

On Fri 29 Oct at 07:35:35 +0530 btharindu@gmail.com said:
> Finally I could isolate the issue further.
> I tried following kernels and hardware.
> Issue is visible only with IBM + SLES 11.
> 
> 1. SLES 11 + IBM HW --> Issue is Visible
> 2. SLES 11 + HP, Sun HW --> Issue is not Visible
> 2. 2.6.32 Vanilla + Any HW --> Issue is not Visible
> 3. 2.6.36 Vanilla + Any HW --> Issue is not Visible

It would be interesting to see the output of "numactl --hardware" for each
of these scenarios.

-- 
Tim Pepper  <lnxninja@linux.vnet.ibm.com>
IBM Linux Technology Center
