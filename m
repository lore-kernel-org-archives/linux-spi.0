Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796351162;
	b=Uad3/hfhUSlgeb7nvnfaXzvxPIb/Q9Lw+Oa36HvohLakS+j66eeTsx29KCfib4TbQPbh
	 9c0mBDSW9zmE9vxbuPSKGKhBawKGqFATkS/dngebWV0BCMhjqVeVsbq4E3DkSkYcy8V37
	 NtgpRHmQ70gzBFiO+FPrNX2dGqsRQNyvqUdoq8zqvbbRzDROm+S8OJTkJjSkJ21Oei5nY
	 ToNR8MJX+vVsJSa+Gb+v6IUibr1AwI0ZP0IYpPoQiZINLJ5huE22hKKJViZkftPFdWa2M
	 QLtqUeNO714mgnC17aIIueUjxFEJMSoee3UrOkIkk1+M1xVrus2NEA4iJmEwL3p9XAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351162;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rxIqfBXTMCkaBvd6Qp4XnpoZQPCnjRT5o5uuMZkCwi0=;
	b=w07e+CsIcnsaNWFxteXuOFKlTjH7QSkbolojIAfJG2TJiL34Nbldzhoix4RaIgSX2r3q
	 ocimRThOHl1FybMc8+vJRCyI2A+gUPB9UvMzB3FKrSSl6VKG3gF5Sa8Au8mM921fgvuYj
	 +t/QpihkVx0Jbyqe/yZmVifM7Stifga0l/hGk5cNiWaBQuWWMTg+Q6E6GkP+j1e7uN3vI
	 ekT8uuWaVVJAGZGlGgNwyvpMpOCN2QbwKy1udl0GvixbB3i3EoxCe62LbrXCuXY7/E+M/
	 jS5yHKX4jg6J2tdaVg7wxlBVOiDiH7vUzwrIKMZ+zbzwbMNJCsQE9bmd/vRWUZT6I0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLfvtuNH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9FF606A322;
	Fri,  4 Dec 2026 02:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLfvtuNH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796351162;
	b=yR1lZGVUMdf3rtVEhxBOTOYiTDHAawBv9OqZxdBgiiu97lkGfTv/E2118E2TIc5SXsLN
	 2zkJU+0NLLg/I0nvFFZh6AY0jEvo84HGwYt0+i5gbE70AgAl//xLfBVjbkoWfK+NQGG1i
	 xpXRCcxYc1rGO+zU5qCN32FbRQaEMQ3z1h0JxcUXblynCctM7PAuTadBZopyg1jtA12fN
	 wYi/p0pZah6smwoTix5q1jAH44tyDyE7GOtPLEll4kb9izP5nPfgOpFYL99DSpXdbvwOJ
	 YCP2fryg3QwvLzwo75F/Uk7dLJSSTcujldf3wYBQgneb9nZqgoxfwGeKwQneSdY8XHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796351162;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rxIqfBXTMCkaBvd6Qp4XnpoZQPCnjRT5o5uuMZkCwi0=;
	b=rjwn3AFDY/7qy7gRoStFGJ/LOLunkjDdTa91X776zPV1wMs7UYIub+6wLhArwaiY3pYU
	 dxJSIwRhSlN/E9KhsEDzDrId9V/HA12Q79dhfflkHsBaPbHnAYlqpkGRfpoJpIC4QLenb
	 cKndznncSDrUvYFoOi8AWjw6CY8gT8vTLZVknzcrMqQaurpL0zG6PdCfofQFq6HXNiEkL
	 h27WcI60ISeUsoBaZNKhRd8Y8V+guVeDdRu4TFEgqDlIsWqCl9kU9tIgIkW/DDre0Pm9m
	 HexkwTBkCPjtSp8miaCU8lvL9tzeu4aya6v54BShqJir1RdqX1/r7ufGl/SbRi6kieg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A7241F000CE;
	Fri,  4 Dec 2026 02:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796351161;
	bh=rxIqfBXTMCkaBvd6Qp4XnpoZQPCnjRT5o5uuMZkCwi0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dLfvtuNHonoQffhCkAVAJtsyfHx6rBgLrhoQ/p6YM6I34o8izQ8X82Zb8dBKNo56m
	 +bFeozH5YFu3XuYFLiu/c7bAyNruOsAQZr3MLfkuBHnKDxL3oRhFC78OxflThavfn9
	 hvrin/yx3OyTwrnRjw8wssTYBYdzX1+hdw3/UfC6SIi4/t59EteJnbGH+BvTrfguDr
	 7Xt9ZcmXztZmKjT5e2AbsCaT8rU8mazcW4SEeqzLLphiwknHJfoq9r5tInhAhu2D1l
	 ByQonRO20xGfmUfeKoCHUq0z7SWttW1OX3VvwUl54S95wGGhTNXTBQzzyfjKnTpxlr
	 Dr2dK9GkOHTfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BEFDF42211;
	Fri,  4 Dec 2026 02:26:00 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 23:25:59 -0300
Subject: [PATCH] spi: qup: Decide HS mode from the rate set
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
Message-Id: <20261203-spi-qup-hs-rate-v1-1-7beeb89dbcfd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrE1CSYOriEXpYCyoDiIRd1cs3
 +L/C4Q8k0AVXeDpYOFlDkjjCLrRzAMh22BQidKpSjIUx7juDkdBbzZC3WdlUapct9ZCqJynns/
 vWDe/ZW8n6rZ3A/f9ALpu5lRzAAAA
X-Change-ID: 20261203-spi-qup-hs-rate-6f3989246bdd
To: Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796351160; l=2174;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=zm6mYAk3scQdtMMiF/MrZNe0AtWgg7taVqdYA38Vf28=;
 b=ODh8UV6HHGsIgd8Wum2LKGc+RvZGPLoDOnIqSGdRyjojzOy9YNoyFDp3tPe4ejFjsdzk8ZYHO
 NJx1JWBDZqVABJyH3Y5K+69yVeQbZVG3RPi8N6+hdZuCJkD3ZOcC5U8
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

HS mode is chosen from the transfer's requested speed, but the core
clock is set to a rate from its table, which can be below or above
that speed. A transfer at 26 MHz on a clock that rounds down to 25 MHz
then runs with HS mode, and one at 25.5 MHz on a clock that rounds up
to 50 MHz runs without it.

Decide it from the rate the clock was set to.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Found on a Motorola Moto X4 (SDM630), whose board file is not in
mainline yet, on sdm660-mainline's kernel, with the gcc-sdm660 patch
that makes the SDM660's QUP SPI clocks round down:
https://lore.kernel.org/r/20261203-sdm660-qup-spi-floor-v1-1-4836670e274c@gmail.com
Its codec asks for 26 MHz and ran at 25 MHz with HS mode on. With this
patch the HS_MODE bit of SPI_CONFIG, read as each transfer starts, is
clear there; and with the codec at 25.5 MHz on a clock rounding up to
50 MHz, it is set where it was clear. The codec's register map, read
back over SPI 1000 times, does not change in any of the four cases.

No error was seen with HS mode on at 25 MHz; this follows the vendor's
driver, which compares the rate it set:
https://github.com/LineageOS/android_kernel_motorola_msm8998/blob/ce9ea8f125c7302ae9b2fec84f23a69271e957c3/drivers/spi/spi_qsd.c#L615-L622
---
 drivers/spi/spi-qup.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-qup.c b/drivers/spi/spi-qup.c
index 6be0b942d7c4..3ec9dced67a3 100644
--- a/drivers/spi/spi-qup.c
+++ b/drivers/spi/spi-qup.c
@@ -829,7 +829,8 @@ static int spi_qup_io_config(struct spi_device *spi, struct spi_transfer *xfer)
 	 * HS_MODE improves signal stability for spi-clk high rates,
 	 * but is invalid in loop back mode.
 	 */
-	if ((xfer->speed_hz >= SPI_HS_MIN_RATE) && !(spi->mode & SPI_LOOP))
+	if (clk_get_rate(controller->cclk) >= SPI_HS_MIN_RATE &&
+	    !(spi->mode & SPI_LOOP))
 		config |= SPI_CONFIG_HS_MODE;
 	else
 		config &= ~SPI_CONFIG_HS_MODE;

---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-spi-qup-hs-rate-6f3989246bdd

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>


