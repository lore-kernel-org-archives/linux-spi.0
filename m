Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.138.187.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797653716;
	b=yA9vJRvw2AghMbNx5BhPawua6uWeg7ybONEsrjGUuL/7/bd2thB07n6a/kCzQaH4Khq+
	 LN4Rbc8bR/Tr8SpspJrdcHrZO36WaZhy9tDulDbvUGJewFX+adn/LKy+8ZrSyuoXjC9y8
	 7KB4PR7zKJFVx+YttyJBW3wpJ9egCAyxivufru54xyADu5Npcf+jHSYhkKthXpbPO0MHe
	 nQg6Q0ugdwgT0ba2yOs5XJauyXFh9pF1g46cLvnHAn6ArHoVpSNwx6cmo3KPy+6CmX1KH
	 5pwOaHQXCdlrj1pMxPIOyygiiYze94CfIZbs0EfFf/hWkjw0RNt45FKW8fVFWnlCm6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797653716;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eZmOSjKuBdAtYqNjeDvB5XXl/WhYD85K9YQM5Z0bRrs=;
	b=PJSXGcdi8sw9/2GS6fYYsfuL3NoALN6h/Ph2fa1SOtQ4CkNPLc05YpVH6HhWIKNlNRZp
	 kNjdUIQlwqRYb53fPCBNIzxS/qHXs14gpACiWaa8afuVPRhC6UJ0Tjph2zvavo3uwya35
	 LT4c2C2VvFXSY12lF4sYkeQFNsKOREvDZJQLqA37rC0fRzwuV5wddEAJwvGRYIA+iUqzt
	 vMgXaMDI98P+GFL6Svc/GKw7KZPCat1unEDCOHd74dqn0SXZRTmM2iyAPa1xEyAEZBUpf
	 rE2hzkbTvMftl1x/X6ymSYFtXv3U22DcLZMmExBOZy3J1PhzBHI37wSv5zp9qFGno1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=168.138.187.110
Received: from sgoci-sdnproxy-2.icoremail.net (sgoci-sdnproxy-2.icoremail.net [168.138.187.110])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6893606A331;
	Sat, 19 Dec 2026 04:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6893606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=eZmOSjKuBd
	AtYqNjeDvB5XXl/WhYD85K9YQM5Z0bRrs=; b=ZtqdhJPJLVhA7DAqVhZJswJBD8
	PcVhNKVC97TLqP5e9Q3ZKrDcqtbJ8BRXS/HFZwFN/wEAs6d6mtdq8jlUvB/Cz+U4
	U/XWWks99mYgfOH7jsJP+tRXGMMKS8IhR+/ZywkL209t9d+REGoHIOSNd2x70aGb
	UaGz+5cCr0lqKHi7I=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAmbyK3BCZrsEADAA--.13931S2;
	Sat, 19 Dec 2026 12:14:49 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Mark Brown <broonie@kernel.org>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] spi: pxa2xx-pci: fix clock leak on unregister
Date: Sat, 19 Dec 2026 12:14:47 +0800
Message-Id: <20261219041447.272337-1-26031212453@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BLQMCkAmbyK3BCZrsEADAA--.13931S2
X-Coremail-Antispam: 1UD129KBjvJXoWxJr4kZry8uFyDCFW3JFy7Jrb_yoW8XFy3pa
	n3Wa40ya1YqF4j9a1UAa1xWF98K3W7ZFW2ka43t34fWrn5tryFyF4jkFy7tFZ8AFWIkw1U
	Jw4Y9r1Uua4jvF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr
	4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxG
	rwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gryl42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUx89NUUUUU
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUMBWslSWE3uwABsl

pxa2xx_spi_pci_clk_register() registers a fixed-rate clock using
clk_register_fixed_rate(), which allocates a struct clk_fixed_rate.
However, pxa2xx_spi_pci_clk_unregister() calls clk_unregister(), which
unregisters the clock without freeing the allocated struct clk_fixed_rate.

This leaks a 64-byte struct clk_fixed_rate whenever the device is removed
or probe fails after clock registration, as reported by kmemleak during
driver unbind testing in QEMU.

Use clk_unregister_fixed_rate() in pxa2xx_spi_pci_clk_unregister() to
properly free the fixed-rate clock structure.

Compile-tested on x86-64 with W=1 (no physical hardware).

Fixes: afa93c9017fd ("spi/pxa2xx-pci: Add common clock framework support in PCI glue layer")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/spi/spi-pxa2xx-pci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-pxa2xx-pci.c b/drivers/spi/spi-pxa2xx-pci.c
index cae77ac18..50e58c679 100644
--- a/drivers/spi/spi-pxa2xx-pci.c
+++ b/drivers/spi/spi-pxa2xx-pci.c
@@ -61,7 +61,7 @@ static struct dw_dma_slave lpt0_rx_param = { .src_id = 3 };
 
 static void pxa2xx_spi_pci_clk_unregister(void *clk)
 {
-	clk_unregister(clk);
+	clk_unregister_fixed_rate(clk);
 }
 
 static int pxa2xx_spi_pci_clk_register(struct pci_dev *dev, struct ssp_device *ssp,
-- 
2.34.1

