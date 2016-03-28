From: David Rientjes <rientjes@google.com>
Subject: Re: Why I don't see Node 0 when running numstat on one specific F23
 server
Date: Mon, 28 Mar 2016 13:42:09 -0700 (PDT)
Message-ID: <alpine.DEB.2.10.1603281341270.8771@chino.kir.corp.google.com>
References: <CAGXs5wV2VkqAondT=NMt=NTXzXFr4pbP+zr24EG9vQTnNWP10w@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=date:from:to:cc:subject:in-reply-to:message-id:references
         :user-agent:mime-version;
        bh=gNNR3LuZ4eg4ZyuX0kUsSXWy7t9O4oV+WzEPA8n6J1U=;
        b=TzfovOprmKZlhxmbf7e7JJu+NpAQfXSh3uoKciw6gd5jkFNvAbfU0Ri0ZU4YAHzWvj
         esLiylJIqKoNVFdAJ2fBQDz6EDq3CQWB5Td3/AqY4AlvfIDUZe1wA4dCskvfiF6+sSXg
         Tv62PDMSNFSz9GNjZyrr970v6dBY/54hMdTkSOelYCmfx7nCBBk6kdRKZWyfJCWZfyGZ
         SdSHv+JfDMqdQto4x5fdl35A4oJy4eIqtElritfSFYWmr87VDFDvY3gJ/+YPj7wpkJU4
         VnEvOqDs1YkTM48UpC26OJ4w1zrGgRvu5P3FRQpV5H90IdTc55WkpeDRw5mJLv90j2Wp
         4uCQ==
In-Reply-To: <CAGXs5wV2VkqAondT=NMt=NTXzXFr4pbP+zr24EG9vQTnNWP10w@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Kevin Wilson <wkevils@gmail.com>
Cc: linux-numa@vger.kernel.org

On Sun, 27 Mar 2016, Kevin Wilson wrote:

> Hello, Linux numa experts,
> 
> I have a server running F23 64 bit.
> When I run
> numastat
> I see only node 1.
> 
> On two other machines, I do see node 0 and not 1 (and in fact I think
> that this is the same for all the machines on which I have access in
> the past, which is quite a large number).
> 
> What is the reason for this ? is it configurable somehow (BIOS, kernel
> command line, etc)? could it bee
> a problem with RAM/HW on that specific machine?
> 

It's possible and allowed to only have node 1 (node 0 is hotpluggable on 
some configs), please send your dmesg if you'd like us to have a look.
