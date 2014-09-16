From: David Rientjes <rientjes@google.com>
Subject: Re: move_pages fails on 2 node system
Date: Tue, 16 Sep 2014 13:22:51 -0700 (PDT)
Message-ID: <alpine.DEB.2.02.1409161322250.27041@chino.kir.corp.google.com>
References: <CAFpQJXUR_ghZVhgtxi6X7gvmk2mbA1gTYzd47ohv65ex63rAbw@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=date:from:to:cc:subject:in-reply-to:message-id:references
         :user-agent:mime-version:content-type;
        bh=ShcrzDcXLLfyk37ziwWoABTTfKIpJ6lkY9CwNTWMGfo=;
        b=AOdDagLB0rkplrMZbhPwoVPRt4qYRKElqfN9Gv789b1YCQgin234KZzBg7pOgrpT8o
         wqd211eKS3bgWj0OuJwZ6vpM2hZgGVN9Oc3mB3NO2XxHzESjREZ8DTErGxxfP4OzH5Nw
         k+Ekba6Bg6NsbYhxOVkZS34cklilgXR1LaoHeYOUfUtBhsSqckQ3r+aRLBopz/i4mQai
         Ry4znptHb4iTq6hYRr6FnS6pBZNWOBPrNk4PRXRZxWr34hEDSGI+KPaj27g5logveCqe
         NyR1wlkgBTpcnE2Y4Gq50fcEBMlgWUpXp0RPSRcfAWDB0Y6eWb+N7r0FqySvtQDXPIGy
         B0UA==
In-Reply-To: <CAFpQJXUR_ghZVhgtxi6X7gvmk2mbA1gTYzd47ohv65ex63rAbw@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Ganapatrao Kulkarni <gpkulkarni@gmail.com>
Cc: linux-numa@vger.kernel.org

On Tue, 16 Sep 2014, Ganapatrao Kulkarni wrote:

> Hi,
> 
> i have come across a bug(likely) when ran move_pages test for 2 node system.
> below patch fixes the issue.
> 
> 
> diff --git a/test/move_pages.c b/test/move_pages.c
> index 70c6556..bab152d 100755
> --- a/test/move_pages.c
> +++ b/test/move_pages.c
> @@ -29,6 +29,7 @@ int main(int argc, char **argv)
>         pagesize = getpagesize();
> 
>         nr_nodes = numa_max_node();
> +       nr_nodes = nr_nodes + 1;
> 
>         if (nr_nodes < 2) {
>                 printf("A minimum of 2 nodes is required for this test.\n");

If this patch fixes it, then why is numa_max_node() returning 1 on a 2 
node system?
