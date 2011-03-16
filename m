From: snmp snmp <snmp.ml@gmail.com>
Subject: Query
Date: Wed, 16 Mar 2011 15:06:35 +0530
Message-ID: <AANLkTi=-4cLY1oHDavCMNzcK2uCTaZ3t58XTYeBHyTvU@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:mime-version:date:message-id:subject:from:to
         :content-type;
        bh=JhCjwJK+0F5ldEH86y9mFZlMDRMD1QzmNcWVj2MT/k4=;
        b=fpBboG3j1OZ0qxy6fV+pODX/sfZEJae0cp31z1GPXXW/IobgFq0kiEZhhz10fRl1N4
         9bJP7xV5QY+GDJ1cWaF/eatKvx3cLMyZKW/cX5di1zlhRMa3rv/VNHpVv9D/q2nsfVF/
         qWA4PS5KZYkUvHoj0S04wyZ1ffvF2VNOR5VdA=
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hi ,
     Me and my friends are working on a new concept.
     Idea is to run different kernels on different cores in a
multicore architecture. Each kernel is performing logically different
tasks. We believe to improve the cache performance and reduce cpu idle
time. This concept can be applied to filers , graphics processing
systems , embedded systems.
     Our implementation is on Intel core 2 duo machine. So far our
implementation includes running two kernels simultaneously (one on
each core) , handling hard-disk on one core and ethernet on another
core so as to divide the network and disk subsystem.

     But here we are unable to measure the performance. Can u please
suggest any method to measure the performance in terms of throughput
and response time?

     Thank you.
