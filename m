From: Cliff Wickman <cpw@sgi.com>
Subject: numactl-2.0.4-rc3 addition
Date: Fri, 2 Jul 2010 17:43:36 -0500
Message-ID: <20100702224336.GA19438@sgi.com>
References: <20100702205438.GA17411@sgi.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20100702205438.GA17411@sgi.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hi again,

On Fri, Jul 02, 2010 at 03:54:38PM -0500, Cliff Wickman wrote:
> Hi linux-numa members,
> 
> numactl-2.0.4-rc3.tar.gz
> is now on ftp://oss.sgi.com/www/projects/libnuma/download/
> 
> It includes:
> - Fix numactl for a machine with sparse cpu ids (Anton Blanchard)
> - Fix makefile to remove move_pages on make clean (Andi)
> - Fix numa_node_to_cpus() (Sharyathi Nagesh)
> - Rename 'thread' to 'task' (Lee Schermerhorn)
> - Remove other trailing spaces (Cliff)
> 
> and recently:
> - Man page correction/clarification for numa_node_to_cpus() (Ian Wienand)
> - Man page clarification for numactl (Mike MacCana)
> - Fix numactl --hardware for cpu-less nodes (Thomas Renninger)
> - Fix set_configured_cpus() (Jan Beulich)
> - Fix memory corrupting use of strlen (Jan Beulich)

I found one other patch that for some reason had never been applied:
- Add a DSO destructor for memory deallocation (Neil Horman)

It is now included in numactl-2.0.4-rc3.tar.gz.

-Cliff
-- 
Cliff Wickman
SGI
cpw@sgi.com
(651) 683-3824
