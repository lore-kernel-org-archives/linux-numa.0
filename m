From: Andi Kleen <andi@firstfloor.org>
Subject: Re: NUMA page allocation from next Node
Date: Fri, 29 Oct 2010 10:49:15 +0200
Message-ID: <20101029084915.GD11149@basil.fritz.box>
References: <AANLkTik9wVDCYNqspr_LnoYGbbsfArRbH8upzsu650fC@mail.gmail.com>
 <20101027213652.GA12345@sgi.com>
 <AANLkTik3OZf9TM6iS5520GBqxGucVZ39OQKRZYQPhe04@mail.gmail.com>
 <AANLkTikDtKc7RdAWJagqCf7T0JKscfe0Hd0ojc8g7yYo@mail.gmail.com>
 <AANLkTikNckdZ=P=-KnNt=tD4md-5pCr0KbK8yd9AzNvU@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <AANLkTikNckdZ=P=-KnNt=tD4md-5pCr0KbK8yd9AzNvU@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>
Cc: jiahua@gmail.com, Cliff Wickman <cpw@sgi.com>, linux-numa@vger.kernel.org

On Fri, Oct 29, 2010 at 12:36:47PM +0530, Tharindu Rukshan Bamunuarachchi wrote:
> What kind of NUMA setting i should look for ? I gather following config values ?

Most likely one of the systems forces zone reclaim by having large
SLIT values and the other doesn't. You can configure zone reclaim
manually through sysctl.

You should not get a lockup though in any case, that's some kind of 
VM bug in 2.6.27. I would recommend reporting that to Novell.

-Andi
