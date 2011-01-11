From: Cliff Wickman <cpw@sgi.com>
Subject: regression in numactl --cpunodebind=N
Date: Tue, 11 Jan 2011 10:34:54 -0600
Message-ID: <20110111163454.GA19794@sgi.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

In running the test suite today I find this failure:
(this is with the released 2.0.6 code)


./checkaffinity
--show doesn't agree with cpunodebind for node 1
./checkaffinity FAILED!!!!
make: *** [regress2] Error 1



In running the failing command:

numactl --cpunodebind=1 numactl --show
policy: default
preferred node: current
physcpubind: 2 3 
cpubind: 0 1 2 3 4 5 6 7 
nodebind: 0 1 2 3 4 5 6 7 
membind: 0 1 2 3 4 5 6 7 

Anyone else seeing this failure?

-Cliff
-- 
Cliff Wickman
SGI
cpw@sgi.com
(651) 683-3824
