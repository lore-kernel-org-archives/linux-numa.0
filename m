From: "Max Laier" <max@laiers.net>
Subject: Re: alloc_pages_node(... GFP_KERNEL | GFP_THISNODE ...) fails
Date: Fri, 29 May 2009 18:18:44 +0200
Message-ID: <77c923d17135ad7a3be01d4661b51210.squirrel@mlaier.homeunix.org>
References: <200905290230.16306.max@laiers.net>
    <f568093c0905281743i63e1a24ak681df87bc83826ce@mail.gmail.com>
    <alpine.DEB.1.10.0905282043390.32466@gentwo.org>
    <200905290309.33194.max@laiers.net>
    <alpine.DEB.1.10.0905290951340.17436@gentwo.org>
    <20090529150157.GT1065@one.firstfloor.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7BIT
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <20090529150157.GT1065@one.firstfloor.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: Andi Kleen <andi@firstfloor.org>
Cc: Christoph Lameter <cl@linux-foundation.org>, Max Laier <max@laiers.net>, linux-numa@vger.kernel.org, David Rientjes <rientjes@google.com>


Am Fr, 29.05.2009, 17:01, schrieb Andi Kleen:
> On Fri, May 29, 2009 at 09:54:06AM -0400, Christoph Lameter wrote:
>> On Fri, 29 May 2009, Max Laier wrote:
>>
>> > Same result.  "numa_hit" in node 7 increases, while "nr_free_pages"
>> stays
>> > the same.  Anything else you'd want me to watch out for?
>>
>> That looks like a bug in fake numa.
>
> I also got some reports of fake numa being a bit broken recently.

That might have been me too - I sent you a private mail earlier this week.

I guess the question is, what is special about my allocation in KVM as
opposed to the allocation in the test module (that works as expected). 
The userland test tools from the numactl package also work as expected in
membind mode.

Also, I have been reading the fake numa setup back and forth and I really
don't see any obvious difference to the ACPI driven setup - so maybe it's
a general problem, but it's just that more people are running fake numa so
the problem is reported there first?

I'll take another look at the fake numa setup later today.  Any chance
somebody could give the KVM thing a try on real numa hardware?  Though
there are probably not that many systems that have real numa and kvm
support ... dual socket Gainestown setup anyone?

-- 
/"\  Best regards,                      | mlaier@freebsd.org
\ /  Max Laier                          | ICQ #67774661
 X   http://pf4freebsd.love2party.net/  | mlaier@EFnet
/ \  ASCII Ribbon Campaign              | Against HTML Mail and News
