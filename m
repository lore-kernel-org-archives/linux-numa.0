From: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>
Subject: Re: NUMA page allocation from next Node
Date: Fri, 29 Oct 2010 14:46:49 +0530
Message-ID: <AANLkTi=RCmTsParW4NtxjJ=d3CAjrTo9BzQ9L=ozF33u@mail.gmail.com>
References: <AANLkTik9wVDCYNqspr_LnoYGbbsfArRbH8upzsu650fC@mail.gmail.com>
 <20101027213652.GA12345@sgi.com> <AANLkTik3OZf9TM6iS5520GBqxGucVZ39OQKRZYQPhe04@mail.gmail.com>
 <AANLkTikDtKc7RdAWJagqCf7T0JKscfe0Hd0ojc8g7yYo@mail.gmail.com>
 <AANLkTikNckdZ=P=-KnNt=tD4md-5pCr0KbK8yd9AzNvU@mail.gmail.com> <20101029084915.GD11149@basil.fritz.box>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:received:mime-version:received:in-reply-to
         :references:from:date:message-id:subject:to:cc:content-type;
        bh=iVF5st4jNN0sma1L2TZnZB3A1r3Q4XfO0/KzhB6UkLE=;
        b=XcFnlloY4EgK5Y0cQG8mEjba3l6C2lfsuVbUcGIAhcmtMFn5KSsxp365kY6gtgnJDv
         uEM+bK/J0RtVbn8k2yHPjRzVB4lTmVSxCfq683gug06YjkkfYPAMhFUNJcyStlbjX5LD
         mUNAfPoAAD8pGrYnHW3y29OMuH0JByH6G+0Gg=
In-Reply-To: <20101029084915.GD11149@basil.fritz.box>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andi Kleen <andi@firstfloor.org>
Cc: jiahua@gmail.com, Cliff Wickman <cpw@sgi.com>, linux-numa@vger.kernel.org

You mean changing node or zone through this ...

/proc/sys/vm/zone_reclaim_mode


On Fri, Oct 29, 2010 at 2:19 PM, Andi Kleen <andi@firstfloor.org> wrote:
> On Fri, Oct 29, 2010 at 12:36:47PM +0530, Tharindu Rukshan Bamunuarachchi wrote:
>> What kind of NUMA setting i should look for ? I gather following config values ?
>
> Most likely one of the systems forces zone reclaim by having large
> SLIT values and the other doesn't. You can configure zone reclaim
> manually through sysctl.
>
> You should not get a lockup though in any case, that's some kind of
> VM bug in 2.6.27. I would recommend reporting that to Novell.
>
> -Andi
>
