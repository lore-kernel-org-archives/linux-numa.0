From: Kevin Wilson <wkevils@gmail.com>
Subject: Why I don't see Node 0 when running numstat on one specific F23 server
Date: Sun, 27 Mar 2016 17:30:48 +0300
Message-ID: <CAGXs5wV2VkqAondT=NMt=NTXzXFr4pbP+zr24EG9vQTnNWP10w@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20120113;
        h=mime-version:date:message-id:subject:from:to;
        bh=guDIBTB3A4R7thDWu53m3xB98OrGVLTkkllJmvxwCjw=;
        b=CKjQPk3wFRCU2sRj739hwt+Y0PzFIBw2TGlRPIajoxQem2eKXypf7rtq1K5+mzKeEL
         pUhOTlXLwIK1p/vkcAED5LSnyURmBj+hEdo5ZmDDzSyDRtfbg51p38k/RzYXat3V8x3B
         UwApxe1hXe2ybuekB1UQr+vJgPQbZcA0EvT6HpstIuACQy8pdyacRoVPf41Qx/TnWzil
         z6SFmtM+Zt1EPNFKCMaXrPXsjDHWnFzLMySY//9pnWVVPgYIJUrFaP7tdCGyLGZch/F/
         BgfQVus14NOppcHe8YykmBjfuSmo0A0mrYRTqINF0h94+wNiHBJjkyhbwUlRzE5mxzkN
         Jf0g==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hello, Linux numa experts,

I have a server running F23 64 bit.
When I run
numastat
I see only node 1.

On two other machines, I do see node 0 and not 1 (and in fact I think
that this is the same for all the machines on which I have access in
the past, which is quite a large number).

What is the reason for this ? is it configurable somehow (BIOS, kernel
command line, etc)? could it bee
a problem with RAM/HW on that specific machine?

Regards,
Kevin
