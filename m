From: Cliff Wickman <cpw@sgi.com>
Subject: Re: find the node that a cpu belongs to
Date: Thu, 19 Mar 2009 09:16:16 -0500
Message-ID: <20090319141616.GA9810@sgi.com>
References: <20090317010910.GA9590@solar.cslab.ece.ntua.gr> <20090317104522.GN11935@one.firstfloor.org> <20090317113242.GA30922@solar.cslab.ece.ntua.gr>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20090317113242.GA30922@solar.cslab.ece.ntua.gr>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Kornilios Kourtis <kkourt@cslab.ece.ntua.gr>
Cc: Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org

Hi Kornilios,

I applied and tested your patch (adding numa_node_of_cpu()).

It looks good.  Thanks.

It is in the numactl-2.0.3-rc2.tar.gz tarball.
(ftp://oss.sgi.com/www/projects/libnuma/download/)

-Cliff
-- 
Cliff Wickman
Silicon Graphics, Inc.
cpw@sgi.com
(651) 683-3824
