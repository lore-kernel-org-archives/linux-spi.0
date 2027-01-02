Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879939;
	b=w2CdWc1XdYy7SCHbOKCH6IY/BBDAw5t7Sc6M/BYzv29/rYrbsjBZJgnBAKWpCpIWoIqz
	 hde2iVlbTLEbfMy41B8/5V0XTM/0zxIR+ow3dW4P7IJS4gi8lb3xo0aoa9o2sg8AhPbwx
	 A0ODYtG7VRWjkFibZM3g2qEyvHzV4bt67dkOhaQDPYDqMEDUgHZMOz89YgTdQfArPidhH
	 FuAKA37V2jqVnHo/DTrNkG3dbxmUXDP/2xSAPMN74kntcpfspv4gTH1yfL+Qo/R9BnXf1
	 ZOVJL8EoKe7qFRG1et7GlFRjVHX/A/5gzvoubrlXGJVqlHNqLGmpcWpvtDzCTe4rGIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=C0XV7Gis7JzDUnmAjT9cgwCF3lSgz7Up9Xdr1IIoo74=;
	b=ETMH7c5Oaa7I2mqw0TrBl9G0xea/7/SLN2Z/auHF3zbXDW/0bNhrWcSyi5SM50qlKFLt
	 BzeaSqAspGK/E6aPHM5HUOvgZV1ioKCwyvCNpjOkiGbPOLxtY6t/1ylJ47a5Ctml/O5ye
	 ASDV0vNfJmbwHUXKlcDA6gHYLuPosJj0mYuN3mP5cJLEjLbXus9930+PimuyCW498vi2n
	 o9NmgORZ3aW9wsLH0b01hVRG96jRzZuf0vHkMqE6nZKZuzKhAbYbHxvOoYPh3QmrHC7tR
	 v1KvhKSR4+pwdiAeoDCSqFG/mXYH+70tX7ltQ+3Rf4Kj7WafdyI41Nyx3lS9u8b6G3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHduyNP2;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006E8606A31F
	for <linux-spi@vger.kernel.org>; Sat,  2 Jan 2027 08:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 006E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHduyNP2
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so3974832b3a.1
        for <linux-spi@vger.kernel.org>; Sat, 02 Jan 2027 00:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798879938; x=1799484738; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C0XV7Gis7JzDUnmAjT9cgwCF3lSgz7Up9Xdr1IIoo74=;
        b=xHduyNP2SAYEmxlh4FzmKJGCO9Tl1ISnGWYMcJUOCXwlTP1N+lDgxEAKq98X5V6UIC
         LKyUXTeIxgs9peLcQUz9O30y6PQtJQWDXXoDZo0yKwOf+jSAnPS+J1er9u6++axouTJ5
         WwrOqOQ0VgzrGHmSniU5Dnjv/x2fGe02/Tj3xKnb6qJRQvm9tBsiR7LUJlIYe0fszoCK
         2HItHGohf+OGZzsAp4prgsLH2WHNDlomAdxCHpeuGvhNHxT75n4fgDCSkDouYeR955hL
         yCA1WGbt9u4K87/Kud2KNgavSg0Molhv2THdQWGV7q1PKjpf0QKVYgbNJLnGc3LG9MpA
         yDGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798879938; x=1799484738;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C0XV7Gis7JzDUnmAjT9cgwCF3lSgz7Up9Xdr1IIoo74=;
        b=scEdnhQGnbb4ZC8Ite06qA7/ijUXDDhsZyWtGPg2DFVPy0UtE/sYlhbV5d5n97uZRk
         nYlTMGKRjzs0Yc9f5N+IOtXkW8Wq8BPxAMns/1S73Q8awcha9B3KPpimwYcbBx/uTSLn
         6JiS90hHZH6RR1AkIaZ4XfR8Mc3TGK3zzehtL/Ybvlcbh3CBjUQ4oOZThLduTpQaR6WG
         sG/nFIqlvhs/FUh0yZJtflvTCWPbpYujUkufd0DFSvdp8d7OOXli2Qa9VlqFdb9evVop
         FwzrnpuNXLYMqSsGDGK2VRANC9K31sEKSUAyqdQrmhuoJ80eX3GLqYg8DnIFshIVSNZP
         +tsw==
X-Forwarded-Encrypted: i=1; AL+hErEl/E9JbOPqhOQauqZkjvD+bBL6ROH5b5oXRqOuL/MySagvhmVRIenCdwTGgNtD3r9zXavogX+jNzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJrpHVbMc5JLC5vdNMXS8ulUvr/Zo8iL16ltAkBohd6+A6fddI
	ThAxhOJPfiG6QbsLQOS+UrUVIW9FzJfmGbpQ4z/VbmfWjDtqcWHTj/IT
X-Gm-Gg: AZFdTZepuR1euWC97CDrJM36wPlIwOZZd2rDkVljLla7nrw7utsqtvIdDA+DsrPxpdk
	13PqV6ifBUx0nmNaxhJkTMCIM0wAelXbhXlTsgYMKC5zaZoMFejS/UjIiIzX8Al5mRqMuHjM9xY
	vKENir0s/u956M0/kKZppBnHYTwGMkmxeqmGKU8hLRwd7jKP8lTjNF2nNAxfUgPDaxPScFU0Gn+
	qfUcRz0Uh6xf7e4Ra4yQeErVDKqBABYvyeV6CYgQm6xyQS4fhCktxWhl2BbGz/TLEN2vjSDRpYW
	pdxf1LJcbzeqoRHzPP2kwpzm42nVGliN90er1Jbed1OPhnr9Wk8dEc5DzjG3wVVoPo31bkcO0D4
	rQ1gsdxEbT9+azMZjwIBVKfHo1T53NPul8VavAAfTOYWXfZ5uHk3N8h8mAOrb+DguDECV7M+/4I
	/QyVunsKFWHewISEcyxk8E7W/cYwRFzMzjDejONtviH8JQTQGoVaDj23sXy1faxYMRZTWAZ2UeB
	BRGeDyiM6WIDRbd3TNN/RXsMmVZ+fjR/3SX8Lxx7F4MKKdY/GI5p2g/PUK45CesNRiElIdcmhfc
	c6Z84zl3452kyPG0XDsUS1o5gwxeOwh4vJ6OgJpZPmXS/8IM/EY6TcK6ipPrXSz3a140A6L2ci6
	2tfN5dtasYsEiq2ljS5tRsD1L5YaK
X-Received: by 2002:a05:6a00:180f:b0:8e1:a586:27ed with SMTP id d2e1a72fcca58-8f274bc8b9emr27700677b3a.3.1798879938205;
        Sat, 02 Jan 2027 00:52:18 -0800 (PST)
Received: from junjungu-PC.localdomain ([2408:820c:9009:b6e2::6a87])
        by smtp.googlemail.com with ESMTPSA id d2e1a72fcca58-8f24628adf7sm30368883b3a.42.2027.01.02.00.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:52:17 -0800 (PST)
From: Felix Gu <ustc.gu@gmail.com>
Date: Sat, 02 Jan 2027 16:52:09 +0800
Subject: [PATCH] spi: sh-sci: Fix controller leak when platform data is
 missing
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
Message-Id: <20270102-sh-sci-v1-1-505b5d5b24ea@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVpR0O4ilhQg7FAOohEenfF8
 kv+924Q8kwCVXKDp5OF1yXCpAm4qV1GUtxHA2ostNGoZFLiWOWWLKIpeltmEOPN08DXd1Q3v+X
 oZnL7u4YQHqMQXzRqAAAA
X-Change-ID: 20270102-sh-sci-64e42217d493
To: Mark Brown <broonie@kernel.org>, Axel Lin <axel.lin@ingics.com>, 
 Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Mark Brown <broonie@linaro.org>, linux-spi@vger.kernel.org, 
 Felix Gu <ustc.gu@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798879933; l=954;
 i=ustc.gu@gmail.com; s=20261030; h=from:subject:message-id;
 bh=Hq+svIaY1k+o3UQQp9PEUHooAIPGq+QyLwqnJ4wc8II=;
 b=gZ0UkY4TMhN1m8rXJuB1WBPZ/UafA+6E4KDB6i2GnWDbumOVe4tbj4BwUoLD5m8kYZSrauTVn
 IM+IuhKBAI4DixCe+VxkpaXfbuHSsIZMI7Ovixbbv0jG2nzRm8FJexq
X-Developer-Key: i=ustc.gu@gmail.com; a=ed25519;
 pk=fjDJtbnSeysEBjmOfNYqYUUDS6g7Tfov9W5oGngTBfo=

If platform data is missing, sh_sci_spi_probe() jumps to err1 before
sp->bitbang.ctlr has been assigned.

Pass host directly to spi_controller_put() to release the
controller.

Fixes: ed8eb250d7b0 ("spi: sh-sci: Prevent NULL pointer dereference")
Signed-off-by: Felix Gu <ustc.gu@gmail.com>
---
 drivers/spi/spi-sh-sci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-sh-sci.c b/drivers/spi/spi-sh-sci.c
index f66efaabcaca..2d89adb339a6 100644
--- a/drivers/spi/spi-sh-sci.c
+++ b/drivers/spi/spi-sh-sci.c
@@ -166,7 +166,7 @@ static int sh_sci_spi_probe(struct platform_device *dev)
 	setbits(sp, PIN_INIT, 0);
 	iounmap(sp->membase);
  err1:
-	spi_controller_put(sp->bitbang.ctlr);
+	spi_controller_put(host);
  err0:
 	return ret;
 }

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20270102-sh-sci-64e42217d493

Best regards,
--  
Felix Gu <ustc.gu@gmail.com>

