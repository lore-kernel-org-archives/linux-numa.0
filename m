From: Filipe Brandenburger <filbranden@google.com>
Subject: 2.0.11 release if libnuma/numactl
Date: Fri, 11 Dec 2015 07:47:59 -0800
Message-ID: <CADU+-uAiHyHxbCpt-q_tU0fFtCPrTcd-biGbB==Vwa=zUHrgBg@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=mime-version:date:message-id:subject:from:to:cc:content-type;
        bh=jipmvyy/GR/C6x3zHbrIrtzzoEJKOPAa0mW0rbL+So0=;
        b=WjCh0A02j+BzrO+CRcgBY8HAOwQva4CCo3R2Zw9yjlA9tE/FG7od6lMwmf5XtCiULs
         NVYMPRqSXGZ3Fwio8gcD8BfTCMUvqOJelRAiMB2A//EfbDXSTCGRNHHA/Pb8s/nqF8M9
         kIvROIWPqitLkQU9tEyP9dI4wcfkO2Jo8IXbK4XbIBEhFLpaO21aFKvwtdZjgPu7CS0V
         6qkxm4McBmuw2pUa7Sx8wxQltMR+ILpO4AT73goS+HpNb7N61eU2bCyirtt1OiqtAggX
         RmWrbtuKNGoCDrmddaEMz5E096inWvUQe/ndS/C6+zG6C40wdvvxAtr3nWfcomBBDBp+
         vRGw==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org
Cc: Cliff Wickman <cpw@sgi.com>, Petr Holasek <pholasek@redhat.com>

The current version of libnuma and numactl is now released as 2.0.11.

The github repo has been tagged with v2.0.11:
  https://github.com/numactl/numactl/releases/tag/v2.0.11

The latest tarball is available for download at:
  ftp://oss.sgi.com/www/projects/libnuma/download/numactl-2.0.11.tar.gz

This version includes two new commits:
- 150116 libnuma: numa_node_to_cpu skips over non-existing nodes (Petr Holasek)
- 151210 libnuma: supress warnings for non-existing node (Petr Holasek)

Furthermore, the tarball for 2.0.11 was generated using `make dist`,
fixing the issue with the 2.0.10 tarball that did not include the
`configure` script and auxiliary file and required running
autoconf/automake.

Thanks!
Filipe
