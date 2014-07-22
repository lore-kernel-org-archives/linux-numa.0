From: Filipe Brandenburger <filbranden@google.com>
Subject: Official git repo for numactl (any other VCS would be fine as well)
Date: Tue, 22 Jul 2014 15:01:38 -0700
Message-ID: <CADU+-uAhDWt2jkH=p7NSEqWKELPWQjZsy-8sY_17QBciUw4n4w@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=mime-version:date:message-id:subject:from:to:cc:content-type;
        bh=X06+0oud83Yk3/OHBaS2BVEv320bzvgcP3wfQRhSVNo=;
        b=G+axk4527Jjwijx/GdmLD7H5fdMN342OtbVBCjf7hJoyeQHSvmWoNykMRDxDus28qv
         pcQ1QZTvRKVSzHUCfWdWWuwFUtIIvkONLfPgjBWBO0QIpJE2V1/ASsv8fuYtjRy9NCiD
         /sM3bEpby03h6sd48ieohcSwVTdqEhoe8bEVjti33ykv58vvMJXaIvT9wGuRnWM1JMpi
         81o/JpL+5Y6gSziNet8vchAiAe77yIZQ76yg7z3cMuVxHxvGv3lS0yAd8yhKD2eeMIp3
         iqVJAUziN5MGwfSznZPB5ycBjuyYWSJfx70jFWqBBuFBiCeBqDrImHIE0DcGkiZyzuGD
         83OQ==
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Cliff Wickman <cpw@sgi.com>
Cc: linux-numa@vger.kernel.org

Hi Cliff,

Any chance to set up an official git repository for the numactl source code?

This was asked before but not sure it was set up...
http://thread.gmane.org/gmane.linux.kernel.numa/704

Looking at numactl-2.0.10-rc1.tar.gz, there are some minor issues with
the distribution, such as:
- an empty "numastat" and a x86_64 binary "test/move_pages" are
included in the tarball
- many source code files are marked executable

Furthermore, a central git repository would make it easy to distribute
a central .gitignore file which would make it easier to develop using
git.

I also have some improvements to the Makefile by cleaning up temporary
files used for detecting features (such as "threadtest", "empty.c" and
"empty.o") and renaming second use of $(THREAD_SUPPORT) to
$(TREE_VECTORIZE_SUPPORT) since that's what that feature seems to be
detecting...

I'd be happy to help set up a git repository, except that I don't
really have access to the code history, so I guess the best I could do
is build it from the unpacked sources present in old_versions/ of the
download FTP site, which would be fairly coarse... If you have better
tracking of the history, do you think it would be worth exposing it?

Thanks!
Filipe
