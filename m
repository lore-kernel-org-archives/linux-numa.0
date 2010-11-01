From: Andi Kleen <andi@firstfloor.org>
Subject: Re: NUMA page allocation from next Node
Date: Mon, 1 Nov 2010 19:00:59 +0100
Message-ID: <20101101180059.GJ25817@basil.fritz.box>
References: <AANLkTik9wVDCYNqspr_LnoYGbbsfArRbH8upzsu650fC@mail.gmail.com>
 <20101027213652.GA12345@sgi.com>
 <AANLkTik3OZf9TM6iS5520GBqxGucVZ39OQKRZYQPhe04@mail.gmail.com>
 <20101029195235.GA3769@tpepper-t61p.dolavim.us>
 <AANLkTi=s47jwWEDkUpUQGxZjf=oojyDUj74HKBhi-Tnv@mail.gmail.com>
 <1288623553.3229.24.camel@useless.localdomain>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <1288623553.3229.24.camel@useless.localdomain>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Cc: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>, Tim Pepper <lnxninja@linux.vnet.ibm.com>, linux-numa@vger.kernel.org

> Because the SLIT on the IBM platform has distances > 20.  Looks like IBM
> is populating the SLIT on those platforms with "real" values.  The HP
> bios is not supplying a slit, letting the remote distances default to
> 20.  That is the threshold for setting zone_reclaim_mode.  A patch was
> submitted recently to bump the threshold to ~30.  Now that vendors are
> starting to populate the SLIT with values > 20, we've begun to see the
> behavior that you experienced. 

I think it's intentional by the vendors: they use it a way to make
Linux behave like they want.

-Andi
