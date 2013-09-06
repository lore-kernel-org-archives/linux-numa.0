From: Petr Holasek <pholasek@redhat.com>
Subject: [PATCH 0/2] New numactl option for overriding of policy settings cpuset awareness
Date: Fri,  6 Sep 2013 16:33:55 +0200
Message-ID: <1378478037-14996-1-git-send-email-pholasek@redhat.com>
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Cliff Wickman <cpw@sgi.com>
Cc: Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org, Petr Holasek <pholasek@redhat.com>

Hello all,

based on Andi's yesterday proposal, I've reworked patch that it now provides
one --all/-a option which can be used for all policy settings when set before
them for overriding their default cpuset awareness.

Unfortunately, default cpuset-aware node mask is hardwired into some library
functions, so I've decided to create new library function for running of
process on certain nodes what means new version of library symbols.

thanks,
Petr

Petr Holasek (2):
  numactl: new option --all/-a was added for policy settings
  libnuma: new function numa_run_on_node_mask_all was added to libnuma

 libnuma.c         | 46 +++++++++++++++++++++++++++++++++++++++++++
 numa.h            |  2 ++
 numactl.8         |  6 ++++++
 numactl.c         | 58 ++++++++++++++++++++++++++++++++++++++++++++++---------
 versions.ldscript |  8 ++++++++
 5 files changed, 111 insertions(+), 9 deletions(-)

-- 
1.8.1.4
