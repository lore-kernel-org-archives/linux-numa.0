From: Andreas Hollmann <hollmann@in.tum.de>
Subject: Urgent: numactl-2.0.8 - make does not create numastat binary
Date: Thu, 10 Jan 2013 15:23:25 +0100
Message-ID: <CAGz0_-1XzURmBE4L2gC2sMq=VrYPnUZts6KapAdFCC7pUtE30w@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hi,

I've noticed that make doesn't create a binary
for numastat with numactl-2.0.8.

The tar file contains already an empty file "numastat"
with a timestamp as recent as in the c file. Therefore,
make doesn't create a binary for numastat. Making
numastat works after running "make clean".

First distributions like Arch ship already numactl-2.0.8
where numastat is not working. So there should be a
new release without this issue.

btw: The new numastat is quite nice!

Best regards,
Andreas Hollmann
