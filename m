From: Christos Margiolas <chrmargiolas@googlemail.com>
Subject: migrate already accessed memory allocations.
Date: Mon, 6 Dec 2010 00:37:32 +0100
Message-ID: <AANLkTinc3rAPFGWbutcYCi667z+gg47X01yKKDZWJfqT@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=gamma;
        h=domainkey-signature:mime-version:received:received:date:message-id
         :subject:from:to:content-type;
        bh=eJVNXBxQef7CV3k8ekXXUFN7THU0shqtDB3gfJXdd7E=;
        b=AkPY8kSEB5I+WKUjFXIkD6zlxkWl9VXT9jqohnXMBQ2J7oj37gKjgC/5XVwVNwgS/3
         8axmQ3SGjxs0XwZMJ/+nIVMPjXCEmOCW8I8l5fmSgdWzh58c+TaGulkQOP/OMRPPwiXe
         I/ND8mDIynyIFQ71onQvZeJvpWN2Um1f+MG54=
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: linux-numa@vger.kernel.org

Hello,

How can I move already allocated and accessed memory to a different
node? I know how to do it, if the memory pages are not faulted, but in
my code I want to transfer enough megabytes of data to an other node
for processing them locally.


Thanks
Christos
