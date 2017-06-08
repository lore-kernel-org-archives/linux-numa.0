From: Serge Ayoun <serge.ayoun@gmail.com>
Subject: Several calls to set_mempolicy and heap consistency
Date: Thu, 8 Jun 2017 17:05:43 +0300
Message-ID: <CAF4-xDgmjwru24+zgKwr02cYVbK1Mg0-CYMMMZj5BjQiFQi3ow@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20161025;
        h=mime-version:from:date:message-id:subject:to;
        bh=zJnGm8mwzxC/lsVxCDITgphDo23MJXm+ZDd7VlnbqYc=;
        b=Jfy5jPLDBnZlLvF3OL9L/MZ8l+ZoP1m+zYPebqNF1TOaPLWWz+OFfdvSQ2gy2JffjZ
         iDRQLIQGEIsZejk4+kCQcZ2MCJzs8WKih3DkeMG1e0aJh1lXbppRn0Iedt4FXkYV8Dbi
         PIMv3yOjV5LrIC62C7/dh5DOOoovughG78Os8LjxTjZIuBxVB0QNA+w30QzbiKTdqzVg
         IE790WtkPlracgS4xKJzw7UeiMmKhmKK7D7FPAnXz+RWrgK52u3NLQ3CN1s7kQxeHrbv
         SmIGyVFnnvC34a0dafKUb5Nr2U4TbivlDITd/lgS0ncbAbEBehMjzNfdg5IAiVHM8Q0S
         cFCQ==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

We are trying to understand the usage model with numa in order to see
how SGX technology can cope with NUMA and we have a few points that
are not clear. Maybe someone can put some light:

Imagine (for example) that someone calls set_mempolicy(node=1) on say
thread t1. And calls set_mempolicy(node=2) on thread t2.

Any subsequent allocations made on thread t1 will come from node 1 -
agreed. But then if those buffers are freed back to the heap and
thread t2 calls alloc(), can the same buffer (just freed by t1) be
returned to t2 by the heap? In short how does the heap ensure
consistency of the policies across threads? Is their extra code
required in the heap manager in order to be NUMA compliant.

Second question: suppose t1 calls set_mempolicy(node=1) at some time=0
and calls set_mempolicy(node=2) at time=100. Again buffers being
released back to the heap between time 0 and 100 are all from node 1
and potentially can be used for allocation after time 100; i.e. those
allocations will not be consistent with the policy set at time 100.
The question is about how those conflicts are being resolved, special
heap manager / rules about using the NUMA apis / others?

Thanks in advance,
Serge
