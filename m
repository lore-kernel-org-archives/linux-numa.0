From: Ajay Anandan <ajaydarez@gmail.com>
Subject: Libnuma: Memory allocation problem
Date: Thu, 23 Feb 2012 13:50:15 -0700
Message-ID: <CAHN9mi1_=sStk13fm_-YseQTjHbCuijGFOQ20EKxMFEBT-4DqA@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=mime-version:date:message-id:subject:from:to:content-type;
        bh=r5V3Nf0sLe0EiRmh6UtE6FmlkPSYlgjigwOSS/bXDGY=;
        b=ShVhK3agI3UyaMQhspXKrrMDJeU6wgto48SLbzfg8vfbZh/AgC9oFKuDvLa/GozpPO
         n3JYsVOfh4rRrqjgH3Hnl27dCQE1NnSbGHqhkyubzvXUIKkycirkjjbtxeia2U1Yik10
         4V3z7VCn8OowUypbSNyn0gcOE+6vhOZZZS1sQ=
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hi,
I am trying to allocate memory in my NUMA-compatible AMD opteron
machine using the numa_alloc_onnode.  I am getting a Memory not
available error (errno 12).  But the nodes have far more memory that
what is being allocated.

I am trying to allocate a simple structure

typedef struct
{
    int N;
    int nz;
    float *value;      /* scalar values */
    int *index;     /* offsets */
} sparseVector;

using a for loop like this:
    for(long int i=0; i<100000000; i++)
    {
        ret = alloc_onnode(sizeof(sparseVector) ,0, "niceee");
        if(ret == NULL)
        {
                    fprintf (stderr, "Error during memory allocation.
 ErrNo:%d - %s\n Memory allocated %ld ",errno, strerror(errno),
i*1000000);
                    exit(0);
        }
    }

I am always getting an error once I allocate 1572264 bytes of memory.
But the machine has 60 GB of ram and so each node roughly has 20 gb of
ram.  This should be more than enough for allocating the memory that I
need.  Also if I substitute the alloc_onnode with malloc, it allocates
memory without any problems.

Please let me know what could be the cause of this problem.. Is there
any kind of linux parameters that are limiting the total memory that
can be allocated??

I have been battling with this for a month now.  So please spare me
some time and give me some suggestions if you can.

Ajay.
