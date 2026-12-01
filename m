Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148549;
	b=JOCdoCfLrdVCMY0TyKh+lhGvByb22cLaAswM4VJu/05GD0kL7SvbIVRaViTyz4/q8G2X
	 RewvOPsNXeM8imuQ1xJuvpu7tjZADg49z9vHAYFfwVwHRwI1E0nTRQQJ2qCB9OWigUMsz
	 2S0WNUFhmDyXXBLyJgapg0PMioU6v1cv+yE3HfGI9n1a3VYEsPg9hoya4v22Q12Ryqr3C
	 li77QJzSdiM/8/TST3cfEL5reWpFjIXvKSvTYfAhnkZMQG4DOwKpPon9ajtWcId5xAW4A
	 Ciqs4yu39q4z3Bo5BY69qdgz7Ca6v+WHE5WAULfQHmOvVvcvgIETb1L2YPWsh1gzfUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gGmboYYPz7+pRTthv7PnKKgMcpMWKt0QPt415Cm85aw=;
	b=eMP5NQdp/f/LCAvj9HSma8HDTxvC2EusqnYDYa28itKn8E9UCsQiVbnuAyd3u0ZJg4Ph
	 NPuNKH+Na87yfbRyHyOC/MxWxVdB55dwnDtnpx0tBklwi86XQK2zyK1NLBgUXzz4GQwUk
	 bqSmqHEWIG7jBvC4+F2NKdpMAazYYwcYeh3VOWuTJJM28uMzit8bd2wKIPhgFxVHP226+
	 dwhC4/clqvkUSUOmly/8XF5Mi0lXAUUhrGR1O7eOYBJsyRAyZCCbfV9Iwi9/1Uw5Y2RpX
	 3C8OWatSZog5HfwfB9Uy1hdKH/8F79MWVhzjzH8Efg4L+Ikl/R/nER37vca1QKeM95w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VugJS4V/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F80D606A68D;
	Tue,  1 Dec 2026 18:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VugJS4V/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620921F0089A;
	Tue,  1 Dec 2026 18:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148549;
	bh=gGmboYYPz7+pRTthv7PnKKgMcpMWKt0QPt415Cm85aw=;
	h=From:To:Cc:Subject:Date;
	b=VugJS4V/1f2Nkj1D9Dv/ckToxHlV53xG9x/AQRjzQpHdiyslBdr4f2qngvheAVzeb
	 oP9XEYLzkCRpB2LCRdk0MYLLGBbmd8Sws5TBNYzz7xq/GTipGjGvvZTC2OHMgco+Sj
	 aS1Vqa71q4lNdX5yhlOXpKz+A+Y01BlL9QoySfzN2CfQmGZ/n9e915/79d+Ktk2Gif
	 UrH/fCT0wH9OS1FwGvfAc7zVDFga3RgeI8HAEJVjYX5U/rPxa+kJNcobyOEowEyR9M
	 lnO7wML86B0ELsnIS3rrRZYmeDDD6R7yhLFgyTfGwqInpSmZkegR5LFfusW1HoD9Y1
	 jjZ+SJCpmmkMQ==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nathan Chancellor <nathan@kernel.org>,
	llvm@lists.linux.dev
Subject: [PATCH] spi: spidev_fdx: Remove the unused verbose counter
Date: Tue,  1 Dec 2026 13:08:55 -0500
Message-ID: <20261201180855.740952-7-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

-v only increments verbose, and nothing reads it. clang 23 warns about
that:

  spidev_fdx.c:16:12: warning: variable 'verbose' set but not used [-Wunused-but-set-global]

Remove the variable. -v is still accepted.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/spi/spidev_fdx.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/tools/spi/spidev_fdx.c b/tools/spi/spidev_fdx.c
index 45f0fd2444dda..b8c76873c44b9 100644
--- a/tools/spi/spidev_fdx.c
+++ b/tools/spi/spidev_fdx.c
@@ -13,8 +13,6 @@
 #include <linux/spi/spidev.h>
 
 
-static int verbose;
-
 static int do_read(int fd, int len)
 {
 	unsigned char	buf[32], *bp;
@@ -127,7 +125,6 @@ int main(int argc, char **argv)
 				goto usage;
 			continue;
 		case 'v':
-			verbose++;
 			continue;
 		case 'h':
 		case '?':
-- 
2.53.0

