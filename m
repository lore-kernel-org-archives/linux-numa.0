From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH 10/11] hugetlb:  handle memory hot-plug events
Date: Tue, 6 Oct 2009 21:12:02 -0700 (PDT)
Message-ID: <alpine.DEB.1.00.0910062111490.3099@chino.kir.corp.google.com>
References: <20091006031739.22576.5248.sendpatchset@localhost.localdomain> <20091006031838.22576.61261.sendpatchset@localhost.localdomain>
Mime-Version: 1.0
Return-path: <owner-linux-mm@kvack.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1254888728; bh=mg1V8S5WS7A50OfAl4UY7+Gb/c4=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=OQ2ohfBXf1Cex83ERi/xTV2jFgcFGR3
	gWIzcrSW8bnxVplMAemLi0QUWzy1v3GH+hkpPlbzJhrR/RaAJNurb/Q==
In-Reply-To: <20091006031838.22576.61261.sendpatchset@localhost.localdomain>
Sender: owner-linux-mm@kvack.org
List-Id: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Lee Schermerhorn <lee.schermerhorn@hp.com>
Cc: linux-mm@kvack.org, linux-numa@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, Mel Gorman <mel@csn.ul.ie>, Randy Dunlap <randy.dunlap@oracle.com>, Nishanth Aravamudan <nacc@us.ibm.com>, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, eric.whitney@hp.com

On Mon, 5 Oct 2009, Lee Schermerhorn wrote:

> [PATCH 10/11] hugetlb:  per node attributes -- handle memory hot plug
> 
> Against:  2.6.31-mmotm-090925-1435
> 
> Register per node hstate attributes only for nodes with memory.
> 
> With Memory Hotplug, memory can be added to a memoryless node and
> a node with memory can become memoryless.  Therefore, add a memory
> on/off-line notifier callback to [un]register a node's attributes
> on transition to/from memoryless state.
> 
> N.B.,  Only tested build, boot, libhugetlbfs regression.
>        i.e., no memory hotplug testing.
> 
> Signed-off-by: Lee Schermerhorn <lee.schermerhorn@hp.com>

Acked-by: David Rientjes <rientjes@google.com>

--
To unsubscribe, send a message with 'unsubscribe linux-mm' in
the body to majordomo@kvack.org.  For more info on Linux MM,
see: http://www.linux-mm.org/ .
Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
