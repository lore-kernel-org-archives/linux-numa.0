From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH 1/12] nodemask:  make NODEMASK_ALLOC more general
Date: Thu, 8 Oct 2009 13:17:21 -0700 (PDT)
Message-ID: <alpine.DEB.1.00.0910081315150.6998@chino.kir.corp.google.com>
References: <20091008162454.23192.91832.sendpatchset@localhost.localdomain> <20091008162501.23192.66287.sendpatchset@localhost.localdomain>
Mime-Version: 1.0
Return-path: <owner-linux-mm@kvack.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1255033048; bh=SsN06FjptEu91WRgjWki0NM8NZo=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=FS2IEsuf+Xo9I0rwmoaduIXZnr1Dn6o
	OtZtq94oATbYZEXP/HbFj2HFlfoSd4dv3rYFirJn0CAUpd+p4S8LdsQ==
In-Reply-To: <20091008162501.23192.66287.sendpatchset@localhost.localdomain>
Sender: owner-linux-mm@kvack.org
List-Id: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Lee Schermerhorn <lee.schermerhorn@hp.com>
Cc: linux-mm@kvack.org, linux-numa@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, Mel Gorman <mel@csn.ul.ie>, Randy Dunlap <randy.dunlap@oracle.com>, Nishanth Aravamudan <nacc@us.ibm.com>, Andi Kleen <andi@firstfloor.org>, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, eric.whitney@hp.com

On Thu, 8 Oct 2009, Lee Schermerhorn wrote:

> From: David Rientjes <rientjes@google.com>
> 
> [PATCH 1/12] nodemask:  make NODEMASK_ALLOC more general
> 
> NODEMASK_ALLOC(x, m) assumes x is a type of struct, which is unnecessary.
> It's perfectly reasonable to use this macro to allocate a nodemask_t,
> which is anonymous, either dynamically or on the stack depending on
> NODES_SHIFT.
> 

Acked-by: KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>
Signed-off-by: David Rientjes <rientjes@google.com>

The former is from http://marc.info/?l=linux-mm&m=125453157828809

--
To unsubscribe, send a message with 'unsubscribe linux-mm' in
the body to majordomo@kvack.org.  For more info on Linux MM,
see: http://www.linux-mm.org/ .
Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
