Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032077;
	b=CwrKk6XO26hFKdoKyPfYomgh/YERrsa7l+xbVoRV3trDiLhfg06Qf4FONYST/yHFliwX
	 Me8nSIxOjbubBiLP+0+GAGU8uZpSiie/BeoLuDuRhdRbrMeQdyW+6j9PnxaRmOgF8sh3a
	 vbzz9vvWA5edP9jLGBkSr4k6az9HFzP/dKJBOmIrH1PAViGT0bWSrJQGA9JK1wEw0K8Zh
	 EbxNiavqGAi7ysxNm5HlBzscUKj0LGhe32wHzfu8Jm54Pfe9i3W9IIIFlTbCmgIknGjuW
	 tEMCQLcS82b1lQtFTMJxNOpq3NLR5hP2K5TP/EfdUybECY9FTqNcZ3ydLu1idQz8EoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032077;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=9GB5mrQvOlJtT4REAaIAvjRW1saX4r4dB1iJKKe9vbg=;
	b=F/jLQ5/0dXitIk5BbPqAx0bzZuAPY8A4vAId8TmZlFcxDun2RTM++ykoP/ywQ5lN6BOS
	 l9wRguv0utBhQuY/2fHm67O08hnui8D4tdFyAVm3ZO1mSiFUhH3E9HcoD9MGZT1ZfpwV0
	 GpxA8W5WW+BTwoPCagLSDSvwSD9GHxAwk4J2IrnWzwb59GjhvU3UWz4IWmYisn7JgSE1G
	 /rP8G2xI1s0ip4xzFu8pJFd+os6mbPXe6dDDZLORIK5ecGDgBrNbMIXlAf73Ek9vUGzPq
	 okoK77XHwdL59RjAtGMUMBt56m7dga5fKpin97TYDlQlTfOklR2DVfvly2Ohgnv7GOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=tA4jnNDw;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=TKSAG0Wd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B711606A31D
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B711606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=tA4jnNDw;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=TKSAG0Wd
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797032076;
	 b=XabDf/6Y9+zFdSxA4SzbLO7SygpsVhRPH38qQQoSTZHda+up9aw/MmktDsAR91V8HXI9W9mb39
	  fr04hhyeoAXa7qaCUV+aUXqjfsGiB0tQYY5u+uVuiG8/xDdv/AW2LCf0gAg8yMQ+gpbz211DjH
	  AqgGeZdK3XCyRV1v1piMop5VqgWPqS3ABpr095pOHun3KXXViHLh5rsefGEFrMcycd7Unp3ft+
	  2M8PWJPoh0Aj4qmqrF+hm148AVBMJEY7VPRtL6THPw2cwChBBUNMMzof5maYYyUUGrE5HTOWFj
	  A98005Us4emC1bzg2OkVeZkomoc0IBLzj4r3Rt9exqoh8Q==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1797032076;
	bh=u3i1nC7qyMji1HtqgQJklCTJE1Whe994Kf2s5lr/Jx8=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=UV8gSD2kHvAbl6RA9iwqcqolpq/qyGNyIc7g9eXiFFWgRbxcdxnt9pCtWIBLDD3oZlv83GnV9Z
	  3aBm5eYmUqwZuNO2HtqMSp3sBxtHSkxk3aHFr0TbrCjw12VED1QXdguwbXygfOAi9K41lwr2tq
	  5Cujt7ObmGSH9Z0+r5rLRh9r3gR5PCdb8EmfGZdamRS4D39bQpEcwXHZX3cKvs5JD8IDIltzqf
	  Wosd0BvGIl/asRWnVz+tyA1YLqQVbcdUzmGbEgD/FV+xpewlmmyfnE2/mzw08dua71myNIRBiR
	  AmiC5DrEfpBVx4fHb52U++LUpirRdlb5E4igPUW84mdIuA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=9GB5mrQvOlJtT4REAaIAvjRW1saX4r4dB1iJKKe9vbg=; b=tA4jnNDw/oiMy5rqpw2wA8BtkH
	P9YJ0+Pz2X+mZlV6pKARJZHiy1kgvmG4h/7gRai/eK3qNFdMH/Fb1vueN8UD0hBhMaF15pWu+qejR
	dgQpunsHxEQRWP16Tm+4g3viZBte7bh9YBW4Mh5L5bS6FrD50Y6ktIaf72utdNB5dXMA=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8D-0000000FK0V-0xL8
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 23:34:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=9GB5mrQvOlJtT4REAaIAvjRW1saX4r4dB1iJKKe9vbg=; b=TKSAG0Wd5BY6BpKPLbd/Eq6yKo
	mT4EdxOU+TwxIIL3+1wIcrGUdtnrxua8vh9rIElG20f7nIe2f5rD2i8UjvON0ftKCzGL/sQ++dEyy
	RUpdz3mRWAkJDrkxWcCLWTtf75A2RjbKqqzLmvw0cMvS9MBizj3+VCABniKracIUvdQ8=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA89-000000001nt-1LtN;
	Fri, 11 Dec 2026 23:34:25 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:05 +0100
Subject: [PATCH v2 7/9] spi: virtio: use variable instead of type for
 sizeof()
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-7-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=830; i=francesco@valla.it;
 h=from:subject:message-id; bh=u3i1nC7qyMji1HtqgQJklCTJE1Whe994Kf2s5lr/Jx8=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHdXiOasilHfymtb63e81k9p9XoHfbkaemvmLar0fm
 zS5enw7SlkYxLgYZMUUWULW3bi3Z675t7QNjI9g5rAygQxh4OIUgIkEXGVkmNKrXMbY8bjAdJPR
 tNUV399UtzeqcbfOdchZufW5opT7Cob/mdJ9i9ien9u87NAtj5CzEYx76/IClRdtjNpgXb/i49I
 5jAA=
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 18d69d30e80e7756995a6b3b7e03a5e0
X-AntiAbuse: ID - 18d69d30e80e7756995a6b3b7e03a5e0
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8D-0000000FK0V-0xL8-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

Use the variable itself instead of its type as argument of sizeof(),
just like it's done for the only other sg_init_one() invocation that
uses a sizeof() as argument.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index a41ba66cdd4a..d2d8681a61a0 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -233,8 +233,7 @@ static int virtio_spi_transfer_one(struct spi_controller *ctrl,
 		incnt++;
 	}
 
-	sg_init_one(&sg_in_result, &spi_req->result,
-		    sizeof(struct spi_transfer_result));
+	sg_init_one(&sg_in_result, &spi_req->result, sizeof(spi_req->result));
 	sgs[outcnt + incnt] = &sg_in_result;
 	incnt++;
 

-- 
2.56.1

