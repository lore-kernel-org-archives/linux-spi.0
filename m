Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126015;
	b=u5NSxcNQ3P6Hb+IzRUZ7eoyaYfPV+ay+jzpbOG/sEsgT1Swfizut1t+RXixyZ7pCEVwm
	 9/dzqKlptLFoIjaND/qCZ6D37NJgvS62QrVf3ediQMHvpQRMBKLLMJMt6aPlPZPTm6gSv
	 /z0tFeLxCRXnb7G7Xl3OhlYDxMBmjJuN715ejh9jbGqmEEnyRWUkWn7gVPG5wjeVAqeTR
	 NAhlc8hC5/0CdncgUpFqK5La4nOa1bgfSpamX1KBYaWTRxYys+8KOljB8r2d2E3zV7092
	 i0e3+SaYCgrPHFk1t3rnxAI5gONE4Ih0OqJGQ7QF+8JAjloq7O6B7QL9hLGoLiFpnUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MUNMEP7mVWSYDsYOCnmiiXixlf5SAAhuDvGeFgDekEM=;
	b=m/P2uFAc3RAUVl2PJ6rflsSYtu2sK6dyCMW7n3TGzHrjFNeUWJm5t4fcIKl+djcBnIkF
	 Zzrle9fQeE7wSCmQ0d7HY5Lk1xWep6hpj3x6Go7rOfrBqXBfEf84u+ZwVuu/Naa0fcQG7
	 Rre8VKnLhuvcZ0/cGzBKEAug26fyyyZY1oZSeeMoQ5AFAx5U29L/ujlSzj8CP7Brsklva
	 vRs+80tYocOHaaqQP6v/H9dKPA4+mPLNLVJAcsYP/3Bw8wlTG+2Silp81/ufM6Xq33dfi
	 /+jOJc+tkBZXGGnXxP+Xbqo+g4vjQ+HXFYdxJHAe/cqFJP62GzUBYn0YpKjl9zbi3aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXnn+rw5;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648C6606A31F
	for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 15:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXnn+rw5
Received: by mail-pj2-f9.google.com with SMTP id 98e67ed59e1d1-3bb71feda03so855753a91.0
        for <linux-spi@vger.kernel.org>; Thu, 24 Dec 2026 07:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126014; x=1798730814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MUNMEP7mVWSYDsYOCnmiiXixlf5SAAhuDvGeFgDekEM=;
        b=jXnn+rw5bPN9eQ7hiJ95pyd1bv/ZEHzzn4J5iQOV0OJTOEQqrz6l3yf0+tQ8BxHlj3
         pWYpgkFwUa0OMIKCaseljJyz1LLAXNzhFP/eGDXRmnIdGG5g+ePX6GWVHCOwyGDh8p5f
         qEah3rPAafIJw2OkCHcD2mmekeJmJWP5QmiTkya4rh3/0O92C9/0b7gyRNgkrxwQt1xk
         HIfi3B7hRgitLj0aL2BQjDLyGqft+Mu3x+QFc/zsxQsCJi8MZ+F8Rm2dFE2egkddPRls
         ZTIxR5+NbTe9F+BiNJJxqG0Knw+Ymm95Db4psOUXFppZNU6xo94gUAoSNlUUUS71pp9f
         0zAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126014; x=1798730814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MUNMEP7mVWSYDsYOCnmiiXixlf5SAAhuDvGeFgDekEM=;
        b=lwQ6TlnreAxYXv1d0TxcmiUxh2U1dyt48oTo8Ri7AOuQ56wn8jfgMcZEK8cC7rTQsw
         R1/BkqKMP6H8HadeqVMCVQElXST6Qymhp4WNXbMtEgvhR7fHDxaFEl1Jw738c8yyQI8w
         gpU0gIaxiQXloUGtlQ5hSLzI1oxQRDmXBq7P1X6nu8CKCe1QpRkQti+J9j1sXrB4fvaU
         dGz9PN2IKA+m3Fszf3Hkm5b8t2GCMKXBu+7GIdkDYgtgRrp/8SayvTCIcfJi+q4ADT1W
         wBBe3GYWlAMKhL2kPI/yuNFucjmwYfUQ/hWBVyawymFrmfnksC/P2URG/d8GnrezwCTw
         pKog==
X-Forwarded-Encrypted: i=1; AL+hErErquUi5TDqyVPv08vVFbJIn/pvt/MFpTLcZF4jyZd4taAInabhBxjMvqZm5mucWOQErs4n92iwz8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHxw5lRiJJNXCbLJJVBKDq8wJ+QSZQ/WX5RkSe2gWe85vilON4
	tuLhMbi2J4WeDk0/SlXvGq5Zy6jBpcFerMKTGco1b7U+56XPO2Cbhcdx
X-Gm-Gg: AZFdTZeCdoSuqns6hbDXdSVaaa9zk+7gbTrXs4mVDOUYN6X4esK2wWV2eiETkfgTjcz
	UPJGQ1phlRqY8PJi2mJ7JcFg0XXCx0LHZC5YTaJpGpddIL8UVQfvYPH5fVFsYnxacNxggWYli4U
	jrSzaIzmOXDbCVM6YfcvwsTNv8NHiJHq/kbR7DoVGED7ZmwWJQOC07An/J7kzF9EzBMmygANHLG
	OxECplgL4OxNKluvsGp9POEQwWhIGn9LK1GK9dwR4BuPX5TuzgCmQ9qM69vn6H6EoWM1QXAVv6R
	xeoxSE3+RiZUzcvN1wjszQttTVee1mDVLZpDo49NTYffP9stKtpNjAr8Fq2KHykOLU6q3nLe4+5
	o2E23blWb9vofSW5NCgZFmYfkzTrySTTJumkALvS/RYPCHqZD5l9TAew36Npwr2dyAkrS7sJWqV
	pkE/ATC8Husnzegn3VJZHT6MsM5GrA2DH/apfK4nn8nGwfY+O+9Aj7nwyhi5k5LqLHVf7MjZ6e+
	3kUkO1yqz0+pCIuvScl9XWlA+Ezi1EuWoE14T4+piBvbzyamugJvR1hf4WYzL0Zpbf9KD75XylH
	JrrIRnDpaM3N9nBe+vbky5L9sFXKpnU4QwDjCqchjj3pv5B/l8gHbm7IWj9n
X-Received: by 2002:a17:90b:530c:b0:3bb:98cc:b823 with SMTP id 98e67ed59e1d1-3bbbb5bf94bmr6943486a91.38.1798126013453;
        Thu, 24 Dec 2026 07:26:53 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm27075213a91.10.2026.12.24.07.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:26:53 -0800 (PST)
From: l1za0.sec@gmail.com
To: conor.dooley@microchip.com
Cc: daire.mcnamara@microchip.com,
	broonie@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	l1zao@zju.edu.cn,
	stable@vger.kernel.org
Subject: Re: [PATCH] spi: microchip-core-qspi: honor chip select level
Date: Thu, 24 Dec 2026 23:26:43 +0800
Message-Id: <20261224152643.2436412-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <CAAwbnpf9kyVgF7OAZGQ1e=ikq_15_RQjaDtvgLiyKJXRBs2nKg@mail.gmail.com>
References: <CAAwbnpf9kyVgF7OAZGQ1e=ikq_15_RQjaDtvgLiyKJXRBs2nKg@mail.gmail.com>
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

On Sun, Dec 20, 2026 at 3:26 PM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 9:20 PM <l1za0.sec@gmail.com> wrote:
> >
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > The SPI core passes a line level to set_cs(). Inverting it leaves the
> > built-in chip select inactive during transfers and asserted at idle.
> > Use the requested level and adjust the spi-mem callers accordingly.
> >
> > This issue was identified by a tool developed by our research group,
> > which combines static analysis with LLM-based analysis to identify
> > potential bugs in the Linux kernel.
> >
> > The issue was identified through analysis only and has not been
> > triggered or reproduced at runtime. The described failure scenario
> > and impact are theoretical; we have no observed runtime symptoms or
> > corresponding kernel logs to report.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: 7672749e1496 ("spi: microchip-core-qspi: control built-in cs manually")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > ---
> >
> > diff --git a/drivers/spi/spi-microchip-core-qspi.c b/drivers/spi/spi-microchip-core-qspi.c
> > --- a/drivers/spi/spi-microchip-core-qspi.c
> > +++ b/drivers/spi/spi-microchip-core-qspi.c
> > @@ -164,7 +164,7 @@
> >         return 0;
> >  }
> >
> > -static void mchp_coreqspi_set_cs(struct spi_device *spi, bool enable)
> > +static void mchp_coreqspi_set_cs(struct spi_device *spi, bool level)
> >  {
> >         struct mchp_coreqspi *qspi = spi_controller_get_devdata(spi->controller);
> >         u32 val;
> > @@ -172,7 +172,7 @@
> >         val = readl(qspi->regs + REG_DIRECT_ACCESS);
> >
> >         val &= ~DIRECT_ACCESS_OP_SSEL;
> > -       val |= !enable << DIRECT_ACCESS_OP_SSEL_SHIFT;
> > +       val |= level << DIRECT_ACCESS_OP_SSEL_SHIFT;
> >
> >         writel(val, qspi->regs + REG_DIRECT_ACCESS);
> >  }
> > @@ -508,7 +508,7 @@
> >
> >         reinit_completion(&qspi->data_completion);
> >         mchp_coreqspi_config_op(qspi, op);
> > -       mchp_coreqspi_set_cs(mem->spi, true);
> > +       mchp_coreqspi_set_cs(mem->spi, false);
> >         if (op->cmd.opcode) {
> >                 qspi->txbuf = &opcode;
> >                 qspi->rxbuf = NULL;
> > @@ -549,7 +549,7 @@
> >                 err = -ETIMEDOUT;
> >
> >  error:
> > -       mchp_coreqspi_set_cs(mem->spi, false);
> > +       mchp_coreqspi_set_cs(mem->spi, true);
> >         mutex_unlock(&qspi->op_lock);
> >         mchp_coreqspi_disable_ints(qspi);
> >
> >
> > base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> > --
> > 2.43.0
>
> Please hold off on applying this patch for now. I need to properly reproduce
> and verify the issue before resending it.
>
> Sorry for the inconvenience.

Runtime testing with a RAM-backed register fixture confirmed that the patch
corrects the observed chip-select register levels in the regular SPI transfer
path. No code changes were made in v2; I have added the testing results and
a complete reproducer.

Testing:

Validated on Linux 7.4.0-rc7 at commit 9e74372f2d5d53703018ea93805f0f3315399193 
in a QEMU TCG x86_64 guest (q35, 512 MiB RAM, one vCPU). The kernel was 
built with the required SPI, SPI-MEM, Microchip CoreQSPI, clock, and device-tree 
options enabled. No sanitizer or lock debugging was enabled.

Since QEMU does not provide a Microchip CoreQSPI hardware model, I used 
a test-only platform-device and register fixture to allow the unmodified driver to 
bind and register an SPI controller. A reserved 4 KiB RAM page serves as the 
controller register space, with the required status bits configured. The driver 
source and firmware remain unmodified.

The reproducer creates an active-low SPI device and submits a four-byte transfer 
through spi_async(). It checks DIRECT_ACCESS.OP_SSEL after setup, during 
the transfer, and after completion. This exercises the regular transfer_one path, 
but does not cover spi-mem exec_op or the complete hardware protocol.

Without the patch, all five fresh baseline boots showed inverted chip-select
register levels: setup=0, transfer=1, and idle_after=0. With the patch, all ten
fresh boots showed the expected register levels: setup=1, transfer=0, and
idle_after=1. The SPI messages completed successfully in both cases. Thus,
the inverted register levels were observed in 5/5 baseline runs and in none
of the 10 patched runs. These observations validate the register-level
behavior in the fixture; they do not demonstrate byte reception by a target
device or correct signaling on physical hardware. The harness's
QCS_TARGET_FRAMED_BYTES output is derived from the sampled chip-select
level and is not an independent measurement of received bytes.

The reproducer files are included below. 

===== init.c =====

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <sys/reboot.h>
#include <sys/syscall.h>
#include <unistd.h>
#include <linux/reboot.h>

int main(void)
{
	const char begin[] = "QCS_USER_BEGIN\n";
	const char end[] = "QCS_USER_END\n";
	int fd, ret, saved_errno;

	(void)write(STDOUT_FILENO, begin, sizeof(begin) - 1);
	fd = open("/qspi_cs_harness.ko", O_RDONLY);
	if (fd < 0) {
		dprintf(STDOUT_FILENO, "QCS_MODULE_LOAD ret=-1 stage=open errno=%d\n",
			errno);
	} else {
		ret = syscall(SYS_finit_module, fd, "", 0);
		saved_errno = errno;
		close(fd);
		dprintf(STDOUT_FILENO, "QCS_MODULE_LOAD ret=%d errno=%d\n",
			ret, ret ? saved_errno : 0);
	}
	(void)write(STDOUT_FILENO, end, sizeof(end) - 1);
	sync();
	sleep(1);
	(void)reboot(LINUX_REBOOT_CMD_POWER_OFF);
	for (;;)
		pause();
	return 0;
}

===== qspi_cs_harness.c =====

#include <linux/clk-provider.h>
#include <linux/clk.h>
#include <linux/clkdev.h>
#include <linux/completion.h>
#include <linux/delay.h>
#include <linux/err.h>
#include <linux/init.h>
#include <linux/interrupt.h>
#include <linux/io.h>
#include <linux/ioport.h>
#include <linux/irq.h>
#include <linux/jiffies.h>
#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/of.h>
#include <linux/of_fdt.h>
#include <linux/platform_device.h>
#include <linux/spi/spi.h>
#include <linux/string.h>
#include <linux/types.h>

#include "harness_dtb.h"

#define QCS_REG_CONTROL		0x00
#define QCS_REG_STATUS		0x10
#define QCS_REG_DIRECT_ACCESS	0x14
#define QCS_REG_X4_TX_DATA	0x4c

#define QCS_STATUS_TXFIFOFULL	BIT(5)
#define QCS_STATUS_READY	BIT(7)
#define QCS_DA_EN_SSEL		BIT(0)
#define QCS_DA_OP_SSEL		BIT(1)

#define QCS_XFER_DELAY_US	60000
#define QCS_MAX_ATTEMPTS	3
#define QCS_LEVEL_UNKNOWN	2
#define QCS_SIM_PHYS		0x10000000ULL

static const u8 qcs_tx_bytes[4] = { 0xa5, 0x5a, 0xc3, 0x3c };
#define QCS_TX_WORD 0x3cc35aa5u

static void __iomem *qcs_regs;
static phys_addr_t qcs_phys;
static int qcs_irq = -1;

static void qcs_irq_noop(struct irq_data *data)
{
}

static struct irq_chip qcs_irq_chip = {
	.name = "qspi-cs-fixture",
	.irq_ack = qcs_irq_noop,
	.irq_mask = qcs_irq_noop,
	.irq_unmask = qcs_irq_noop,
	.flags = IRQCHIP_SKIP_SET_WAKE,
};

static u32 qcs_ssel_level(void)
{
	return (readl(qcs_regs + QCS_REG_DIRECT_ACCESS) & QCS_DA_OP_SSEL) ? 1 : 0;
}

static void qcs_xfer_complete(void *context)
{
	complete(context);
}

static int qcs_do_transfer(struct spi_device *spi, unsigned int *attempt,
			   int *in_flight, u32 *transfer_level,
			   u32 *after_level, int *message_status)
{
	struct spi_transfer xfer;
	struct spi_message msg;
	DECLARE_COMPLETION_ONSTACK(done);
	unsigned long deadline;
	bool seen;
	int ret;

	for (*attempt = 1; *attempt <= QCS_MAX_ATTEMPTS; (*attempt)++) {
		memset(&xfer, 0, sizeof(xfer));
		memset(&msg, 0, sizeof(msg));
		memset(&done, 0, sizeof(done));
		init_completion(&done);
		spi_message_init(&msg);

		xfer.tx_buf = qcs_tx_bytes;
		xfer.len = sizeof(qcs_tx_bytes);
		xfer.delay.value = QCS_XFER_DELAY_US;
		xfer.delay.unit = SPI_DELAY_UNIT_USECS;
		msg.complete = qcs_xfer_complete;
		msg.context = &done;
		spi_message_add_tail(&xfer, &msg);

		writel(0, qcs_regs + QCS_REG_X4_TX_DATA);
		smp_wmb();
		ret = spi_async(spi, &msg);
		if (ret)
			return ret;

		seen = false;
		*in_flight = 0;
		*transfer_level = QCS_LEVEL_UNKNOWN;
		deadline = jiffies + msecs_to_jiffies(2000);
		while (time_before(jiffies, deadline)) {
			u32 word;
			bool before, after;

			word = readl(qcs_regs + QCS_REG_X4_TX_DATA);
			if (word != QCS_TX_WORD) {
				usleep_range(100, 200);
				continue;
			}

			before = !completion_done(&done);
			*transfer_level = qcs_ssel_level();
			after = !completion_done(&done);
			*in_flight = before && after;
			seen = true;
			break;
		}

		if (!wait_for_completion_timeout(&done, msecs_to_jiffies(2000)))
			return -ETIMEDOUT;

		*after_level = qcs_ssel_level();
		*message_status = msg.status;
		if (seen && *in_flight)
			return 0;
	}

	return seen ? -EAGAIN : -ETIMEDOUT;
}

static int __init qspi_cs_harness_init(void)
{
	struct clk *clk;
	struct device_node *root = NULL, *node;
	struct platform_device *pdev;
	struct resource res[2];
	struct spi_controller *ctlr;
	struct spi_board_info board_info;
	struct spi_device *spi;
	u32 setup_da, after_da = QCS_LEVEL_UNKNOWN;
	u32 transfer_level = QCS_LEVEL_UNKNOWN;
	u32 attempt = 0;
	unsigned long after_setup;
	int in_flight = 0, message_status = -EINVAL;
	int ret, bound, clk_ret;

	pr_info("QCS_BEGIN\n");

	/*
	 * The guest command line reserves this one 4 KiB RAM-backed page via
	 * memmap=4K$0x10000000 so it is not normal System RAM and the target
	 * driver's managed request_mem_region()/ioremap() can claim it.
	 */
	qcs_phys = QCS_SIM_PHYS;
	qcs_regs = ioremap(qcs_phys, PAGE_SIZE);
	if (!qcs_regs) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=ioremap\n");
		return 0;
	}
	memset_io(qcs_regs, 0, PAGE_SIZE);
	writel(QCS_STATUS_READY, qcs_regs + QCS_REG_STATUS);

	qcs_irq = irq_alloc_descs(-1, 0, 1, -1);
	if (qcs_irq < 0) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=irq_alloc\n");
		return 0;
	}
	irq_set_chip_and_handler(qcs_irq, &qcs_irq_chip, handle_simple_irq);
	irq_clear_status_flags(qcs_irq, IRQ_NOREQUEST | IRQ_NOPROBE | IRQ_NOAUTOEN);

	if (!of_fdt_unflatten_tree((const unsigned long *)harness_dtb, NULL,
				   &root) || !root) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=unflatten_dtb\n");
		return 0;
	}
	node = of_get_child_by_name(root, "qspi-cs-fixture");
	if (!node) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=dt_node\n");
		return 0;
	}

	clk = clk_register_fixed_rate(NULL, "qspi-cs-fixture-clk", NULL, 0,
				      16000000);
	if (IS_ERR(clk)) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=clock_register\n");
		return 0;
	}
	clk_ret = clk_register_clkdev(clk, NULL, "qspi-cs-fixture");
	if (clk_ret) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=clock_lookup\n");
		return 0;
	}

	pdev = platform_device_alloc("qspi-cs-fixture", PLATFORM_DEVID_NONE);
	if (!pdev) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=platform_alloc\n");
		return 0;
	}
	memset(res, 0, sizeof(res));
	res[0].start = qcs_phys;
	res[0].end = qcs_phys + PAGE_SIZE - 1;
	res[0].flags = IORESOURCE_MEM;
	res[1].start = qcs_irq;
	res[1].end = qcs_irq;
	res[1].flags = IORESOURCE_IRQ;
	ret = platform_device_add_resources(pdev, res, ARRAY_SIZE(res));
	if (ret) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=platform_resources ret=%d\n",
			ret);
		return 0;
	}
	ret = platform_device_add(pdev);
	if (ret) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=platform_add ret=%d\n",
			ret);
		return 0;
	}

	/* Attach the unflattened node after device_add(), as it has no sysfs node. */
	pdev->dev.of_node = node;
	bound = device_attach(&pdev->dev);
	ctlr = platform_get_drvdata(pdev);
	pr_info("QCS_PROBE bound=%d ctlr=%d\n", bound, ctlr ? 1 : 0);
	if (bound != 1 || !ctlr) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=driver_bind bound=%d ctlr=%d\n",
			bound, ctlr ? 1 : 0);
		return 0;
	}

	memset(&board_info, 0, sizeof(board_info));
	strscpy(board_info.modalias, "qspi-level-target",
		sizeof(board_info.modalias));
	board_info.max_speed_hz = 1000000;
	board_info.chip_select = 0;
	board_info.mode = SPI_MODE_0;
	spi = spi_new_device(ctlr, &board_info);
	if (!spi) {
		pr_info("QCS_RESULT=HARNESS_INVALID reason=spi_new_device\n");
		return 0;
	}

	setup_da = readl(qcs_regs + QCS_REG_DIRECT_ACCESS);
	pr_info("QCS_SETUP_DA=0x%08x SETUP_LEVEL=%u\n", setup_da,
		(setup_da & QCS_DA_OP_SSEL) ? 1 : 0);

	ret = qcs_do_transfer(spi, &attempt, &in_flight, &transfer_level,
			      &after_da, &message_status);
	if (ret)
		pr_info("QCS_TRANSFER_ERROR ret=%d attempts=%u inflight=%d\n",
			ret, attempt, in_flight);

	after_setup = (setup_da & QCS_DA_OP_SSEL) ? 1 : 0;
	pr_info("QCS_CAPTURE attempts=%u inflight=%d transfer_level=%u after_level=%u message_status=%d\n",
		attempt, in_flight, transfer_level, after_da, message_status);
	pr_info("QCS_LEVELS setup=%lu transfer=%u idle_after=%u\n",
		after_setup, in_flight ? transfer_level : QCS_LEVEL_UNKNOWN,
		after_da);
	pr_info("QCS_TARGET_FRAMED_BYTES=%u\n",
		(in_flight && transfer_level == 0) ? 4 : 0);

	if (ret == 0 && message_status == 0 && in_flight &&
	    after_setup == 0 && transfer_level == 1 &&
	    after_da == 0) {
		pr_info("QCS_RESULT=CS_INVERTED\n");
	} else if (ret == 0 && message_status == 0 && in_flight &&
		   after_setup == 1 && transfer_level == 0 &&
		   after_da == 1) {
		pr_info("QCS_RESULT=CS_CORRECT\n");
	} else {
		pr_info("QCS_RESULT=UNEXPECTED\n");
	}
	pr_info("QCS_END\n");
	return 0;
}

module_init(qspi_cs_harness_init);
MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Test fixture for coreQSPI built-in chip select levels");

===== qspi_cs_harness.dts =====

/dts-v1/;

/ {
	qspi-cs-fixture {
		compatible = "microchip,coreqspi-rtl-v2";
		num-cs = <1>;
	};
};

===== Kbuild =====

obj-m += qspi_cs_harness.o

===== build.sh =====

#!/usr/bin/env bash
set -euo pipefail

here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
kernel=${KERNEL_BUILD:?set KERNEL_BUILD to the prepared kernel build directory}
cc=${CC:-gcc}
out="$here/artifacts"
stage="$out/module-src"

mkdir -p "$out"
rm -rf "$stage"
mkdir -p "$stage"

"$cc" -static -O2 -Wall -Wextra -Werror -o "$out/init" "$here/init.c"
file "$out/init"
sha256sum "$out/init"

dtc=$(command -v dtc || true)
if [ -z "$dtc" ]; then
	dtc="$kernel/scripts/dtc/dtc"
fi
test -x "$dtc" || { echo "dtc not found" >&2; exit 1; }
"$dtc" -I dts -O dtb -o "$out/qspi_cs_harness.dtb" \
	"$here/qspi_cs_harness.dts"
sha256sum "$out/qspi_cs_harness.dtb"

cp "$here/qspi_cs_harness.c" "$here/Kbuild" "$stage/"
python3 - "$out/qspi_cs_harness.dtb" > "$stage/harness_dtb.h" <<'PY'
import sys

data = open(sys.argv[1], "rb").read()
print("static const unsigned char harness_dtb[] __aligned(8) = {")
for offset in range(0, len(data), 12):
    print("\t" + ", ".join("0x%02x" % byte for byte in data[offset:offset + 12]) + ",")
print("};")
print("static const unsigned int harness_dtb_len __maybe_unused = %d;" % len(data))
PY
make -C "$kernel" M="$stage" modules
cp "$stage/qspi_cs_harness.ko" "$out/qspi_cs_harness.ko"
sha256sum "$out/qspi_cs_harness.ko"

root="$out/initramfs-root"
rm -rf "$root"
mkdir -p "$root"
cp "$out/init" "$root/init"
cp "$out/qspi_cs_harness.ko" "$root/qspi_cs_harness.ko"
chmod 0755 "$root/init"
chmod 0644 "$root/qspi_cs_harness.ko"
touch -d @0 "$root" "$root/init" "$root/qspi_cs_harness.ko"

(
	cd "$root"
	find . -print0 | LC_ALL=C sort -z | cpio --null -o --format=newc --owner=0:0
) | gzip -n -9 > "$out/initramfs.cpio.gz"
sha256sum "$out/initramfs.cpio.gz"
gzip -t "$out/initramfs.cpio.gz"
rm -rf "$root"

===== run-qemu.sh =====

#!/usr/bin/env bash
set -uo pipefail

here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
kernel=${1:?missing bzImage}
log=${2:?missing output log}
limit=${QEMU_TIMEOUT_SECONDS:-45}

mkdir -p "$(dirname -- "$log")"
test -r "$kernel"
test -r "$here/artifacts/initramfs.cpio.gz"

set +e
timeout --foreground --signal=TERM --kill-after=2s "${limit}s" \
	qemu-system-x86_64 \
	-machine q35 -accel tcg -cpu max -m 512M -smp 1 \
	-kernel "$kernel" -initrd "$here/artifacts/initramfs.cpio.gz" \
	-append "console=ttyS0 rdinit=/init panic=1 loglevel=7 memmap=4K\$0x10000000" \
	-display none -serial stdio -monitor none -no-reboot \
	-nic none \
	</dev/null >"$log" 2>&1
rc=$?
set -e

printf 'QEMU_EXIT=%s\n' "$rc" | tee -a "$log"
exit "$rc"
