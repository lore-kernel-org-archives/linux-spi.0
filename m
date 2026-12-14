Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236939;
	b=Xm3cCo5tQINSUoXfqNyV07QHcmOtb56GP3294EjQbZwViRaJtOHZynAFHDLACJQxJXV+
	 jRlRl4a3Gvy4/WqOJZ32k35euy47TgrebhdSG7tgXFDZ6HvDpuJPaRL564JxWNWv8YdrS
	 yq/fwt6rU8Op16W/8H0+rpza2pvVEIFy8nsH+vfNPXpVe/3bgdflGVP248RyCou+i4U3r
	 CUob2RmPGaFnzR2soGbIxqCzzI9MCJO/zBjDKeEkQlTCg6h38Bwm6DiIckhG+h71FGP4J
	 Qv1rTEihpBVMFKmVjSRqwaAygC8yFCMvpCBXnVKK9qXA3WHmFFIqK/lN9B2KWVsJAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236939;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=aBzGz0GDrmiroHNYcgMMQJG+WgXdKiY8u4X2vraueFI=;
	b=JifSAPOoJCE9m2fB+EhEjQrtCw/PEVc6lRgt0EcEfhxuSYp7OWd2AK8gL1J21pXnHhhb
	 bRhltc5Y3Dv4wpal+xzeriTZwsXGJhPD5yCcKS0+FIs2l6dKBXsQ0pQG8kTewZhpYB4RG
	 dtq0qh5g59/gwkekAAZDmsE/P1iqXbaBU9zFD0OcnYOfYDkaA/UDZ3sYQKlcKprkRRi1k
	 QT1MGH879Ezz3/tQod6wRgLQJumNc6sotQcBYVk7/DYgELrU7pshc9YCArkWHVcT6HaHY
	 Q4ptWZGaXuRr+Y0KMIsN3vLX2HERlw4HKrcLHXMq/a4JRSXM8sU5+CzFFGKsPnoJCTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QTLfSqXO;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248C0606A327;
	Mon, 14 Dec 2026 08:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 248C0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=QTLfSqXO
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d380397;
	Mon, 14 Dec 2026 16:28:53 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Mark Brown <broonie@kernel.org>,
	linux-spi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] spi: mpc52xx-psc: configure PSC before requesting the IRQ
Date: Mon, 14 Dec 2026 16:28:53 +0800
Message-ID: <20261214082853.2496843-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa273ab44ee03a1kunm2820dd341901e3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSkpDVhhKH09LGB5DHklPTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=QTLfSqXOrRJQGlMpWLVwZ9Z2jByVx2EOmFU0utf8EFXHO9pBsiCCY0/VCcJ/Nq90knkHRuEJKhNeRilcEbrjJaOQf2a1iAiSstD3FEOTBo2aVP7cEnWlsMETG+uQmV4Zpx9jugRrsK7c2zscGUfgpAU6X9qtFZavirwY+GsNg/M=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=aBzGz0GDrmiroHNYcgMMQJG+WgXdKiY8u4X2vraueFI=;
	h=date:mime-version:subject:message-id:from;

mpc52xx_psc_spi_of_probe() installs mpc52xx_psc_spi_isr() with
devm_request_irq() before mpc52xx_psc_spi_port_config() masks the PSC
interrupt and before init_completion() initializes mps->done, so a
pending RXRDY interrupt left by the bootloader or a kexec boot reaches
the handler with a zeroed completion.  complete() then walks a zeroed
wait list and dereferences a bogus pointer in hard IRQ context.

Move init_completion() and the PSC configuration ahead of the IRQ
request.

Fixes: 00b8fd236764 ("MPC52xx PSC SPI master driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested with the powerpc cross toolchain (gcc 11.4,
mpc5200_defconfig) in default and W=1 configurations; the patched
object builds without warnings, and the patch applies cleanly to
v7.4-rc6 (292ac9b693fa).  Runtime testing on MPC5200 hardware was not
possible.  checkpatch --strict is clean.

 drivers/spi/spi-mpc52xx-psc.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-mpc52xx-psc.c b/drivers/spi/spi-mpc52xx-psc.c
index 954f6caceb31..cce653f29b6b 100644
--- a/drivers/spi/spi-mpc52xx-psc.c
+++ b/drivers/spi/spi-mpc52xx-psc.c
@@ -330,16 +330,16 @@ static int mpc52xx_psc_spi_of_probe(struct platform_device *pdev)
 	if (mps->irq < 0)
 		return mps->irq;
 
-	ret = devm_request_irq(dev, mps->irq, mpc52xx_psc_spi_isr, 0,
-			       "mpc52xx-psc-spi", mps);
-	if (ret)
-		return ret;
+	init_completion(&mps->done);
 
 	ret = mpc52xx_psc_spi_port_config(host->bus_num, mps);
 	if (ret < 0)
 		return dev_err_probe(dev, ret, "can't configure PSC! Is it capable of SPI?\n");
 
-	init_completion(&mps->done);
+	ret = devm_request_irq(dev, mps->irq, mpc52xx_psc_spi_isr, 0,
+			       "mpc52xx-psc-spi", mps);
+	if (ret)
+		return ret;
 
 	return devm_spi_register_controller(dev, host);
 }
-- 
2.43.0

