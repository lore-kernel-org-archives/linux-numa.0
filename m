From: Michael Spiegel <michael.m.spiegel@gmail.com>
Subject: numa_get_mems_allowed bug
Date: Fri, 26 Nov 2010 22:24:37 -0500
Message-ID: <AANLkTi=hURt9Sq7ZB3YMtb_B3mpedbbyyu6GLTLcGEOg@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:mime-version:received:received:date:message-id
         :subject:from:to:content-type;
        bh=6sVw58+8xBnepksGguNk1EJFOKZNQy3dsk9F4Qx4LR0=;
        b=KL6WhQQyhYy9BEqVbeUAWstR2UI5y18s2DQDdL0qd+h8gdsANcUEAzEAc3E3NsykEl
         vhnvR5I1Hv7NiO8g+iZq3tPNicw/XmM5TaREmYoxyQ99RkX+x/YMpytVYW5N5e19WMyd
         9EhrTJrp72sSK7tjeejV1kFkjAN/JnaqFdshY=
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Happy Thanksgiving to all.  It appears that numa_get_mems_allowed()
does not use the MPOL_F_MEMS_ALLOWED flag.  The return value I receive
when calling this function is an empty nodemask.  I've put together a
hack that uses MPOL_F_MEMS_ALLOWED, and I get the correct nodemask.
The hack I put together does not do the proper error checking that is
performed by getpol().  I'm not sure what is the best patch to fix the
issue.  Perhaps add a third argument to getpol() that accepts an
unsigned long flag?

Cheers,
--Michael
