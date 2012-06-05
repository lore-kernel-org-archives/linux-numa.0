From: Wei Chen <acee06.weichen@gmail.com>
Subject: How can I know whether my memory is allocated on the node expected?
Date: Tue, 5 Jun 2012 15:16:01 +0900
Message-ID: <CADbtAaJCeNfPso+0H1gzqOEAE7VNbc_LL_gQWM+uQ3pZxJ4Rag@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:date:message-id:subject:from:to:content-type;
        bh=RQnVfHFt0IUlio7BeWtfd+/E3Exe9E8abab4Hm8eXvM=;
        b=FB90iAFUip8gdteQPukUbzzh2ASIXdtezhxi00oh8f3qFRjTJ/YxNRMIQl96z7D3J7
         vGlSwCiEfh1JUvU+Pfq9gngYUWOrgotKiMFSPbCZZ0SsmN7xKrccjvI7WoUoq4yB8Iet
         6mb6UkWgzngmlkpmC171icTA1yubDLENbEw/m7PF0T9+XYEsXtHED+t4UE5eYXWbwXxe
         IGo80m4Jqz6gvIcDz3qXxpskuDmOHQou9hzlEOdsyVpULEpS1rD6gsKqj4kWcBioPk6E
         PiFbdZtp3bQ0LDWNGM4omBZnseIIqiwT5m51JKQMbtz74f9iwnG99PuHcfwftwlzB2kv
         6jVg==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hello everyone,

I wanna get more information about my running process and the allocated memory.
When I do the tests for the NUMA API, how can I know
numa_alloc_onnode() does what I expect?
Because I found problems that in my tests sometimes the access to the
i-th node memory by the i-th node processor is slower.

Thank you.

Best regards,
Chen
