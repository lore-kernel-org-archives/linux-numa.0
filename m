From: Andi Kleen <andi@firstfloor.org>
Subject: Re: NUMA page allocation from next Node
Date: Mon, 1 Nov 2010 18:59:48 +0100
Message-ID: <20101101175948.GI25817@basil.fritz.box>
References: <AANLkTik9wVDCYNqspr_LnoYGbbsfArRbH8upzsu650fC@mail.gmail.com>
 <20101027213652.GA12345@sgi.com>
 <AANLkTik3OZf9TM6iS5520GBqxGucVZ39OQKRZYQPhe04@mail.gmail.com>
 <20101029195235.GA3769@tpepper-t61p.dolavim.us>
 <AANLkTi=s47jwWEDkUpUQGxZjf=oojyDUj74HKBhi-Tnv@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <AANLkTi=s47jwWEDkUpUQGxZjf=oojyDUj74HKBhi-Tnv@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>
Cc: Tim Pepper <lnxninja@linux.vnet.ibm.com>, linux-numa@vger.kernel.org

On Mon, Nov 01, 2010 at 07:48:08PM +0530, Tharindu Rukshan Bamunuarachchi wrote:
> Tim,
> 
> I found that default value for "zone_reclaim_mode" is zero in HP
> machine. But It is one in IBM.
> Why does it set 1 or 0 in different hardware ?

See my earlier mail: it depends on the SLIT.

-Andi
