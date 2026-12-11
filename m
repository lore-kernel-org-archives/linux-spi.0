Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797032074;
	b=nJoe9/jEsTHGrmUiuFrxiUixfMf813WNMu2XTHym+w4qrEMXLKV3EieOzYXgfA+OQj4n
	 beLhO3//f9atEP+BZoQpBOTOC9K7TmcyUlAFduS8VoLkW7H06jnwmlV+YrBycBI0gbi4D
	 FSm+ANVayQ6Fhe+bON+/wo0UeVEhOXoQzWEb974A5XiOIAmCRxE+dlymH6HrVnMhaMYZ1
	 G2VCAngJSaXSnbTxlMZErUAH1Fqlw7mfkd6BrptlqUZs+H9FOSPXb1dvcDgTQvGNWE3BV
	 oSl6tdotuhEE9w08oN3wJ9qnVxiMCInw6u+l2aLaZEbtR72ISA95fk0x5BpSD37TQZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032074;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=2BBELYhCMddswVp+I1i1GaEY1rmh7Oq9SINSVGx+T58=;
	b=g5v0R1SpB/CfoFpNEqEXqGQQgRj1irIwzm2leNvZyduKGC/BoCRh4jdodMDr5tWTqfe6
	 7A4Iky0ko6V1RJdfsGzrLGTfqtZofgnlh5+CYEISnkh5bgzppAvTUXlcCOo5c0pcVZbaK
	 K4JBblu3hmxVHpV2oeUTE1aQFOqzuMHtDuy5YIMNdsqyemc9RqyhudtGrXoiYjt3wVQvN
	 +kWFR97mfSeruX/GIgz20iUWV/afnFlihFtROpAUME1pxweZymNYhHHi86Ia8YZr+tPs4
	 5F2lZxGQwxX8+QoYcUsw0dHmIPsELKxwvsqLt/gPpDKDw/49eEe5prNif3SN1l+kkAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=DcB1RKMa;
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=bZ35DBy9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.10
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5CF606A338
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 23:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5CF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=DcB1RKMa;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=bZ35DBy9
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797032073;
	 b=B+VXDNbNnba2o6tYP2uu3keyRGIcWuhhkooYNBlAq0hocJsjE7BIbwqhbM4RN9Z1z33boDBdpR
	  QTBtL5XZxi15prW86aXS7L0nFX64nFYSA5dhEfaf5FiikVMx03fI4Hc8VftE6KSRvjKojuVuAj
	  0TFwt/f4hA6zO0ZHtsjiXgz/zlQ3EVH+xK89mqBwrLAmAqaRCzO10/6iSKTsN2/YcYJVEQ1ukZ
	  xMFko9pJDO6IeCdpV+3Vci54+y+f27YKSbQqoYxmkXjhWJtnElgVyHrlPoUxqtaDGZtJEGC4Ks
	  E0sya56/WLJjyGnJRKYWn5fQhuAc2ErmQXZ4GGT8vMf64w==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1797032073;
	bh=tcFg4McYJY05s8112UP1QqH4YtaxnjznSR6qwTUB2/Y=;
	h=Cc:To:In-Reply-To:References:Message-ID:Content-Transfer-Encoding:
	  Content-Type:MIME-Version:Subject:Date:From:DKIM-Signature:DKIM-Signature;
	b=Zj6KqVfpeh8KnDmin3ebmOBNydrhs/grKmzD5Ij4GrRqMLiwgd5i113wOZ9u9oIR18xFS6Pw7Y
	  sPW/u/qpVKiWbnzEBGvesvZgxx2KYZD+PYgmMgLCp83p2F1olhGX5KdYSgGsJtDun3SvPRtMzg
	  V1TgKs3GCzU6NfRUPv0xHRH6zEN6f4kOROak8K59oDiPzWiWSqW8nI2Fl0nenGAsHiSqk1VobC
	  IjAaBlsMZCkRdiV5pYhAt2uDGzcEz3Jq3QCyAIVIEu4alTB4uyCDETZSP++myq2XxUAEGnrBUU
	  AjgxFe2P3NmjQXhOQRVyjoH9x60RiAOuvpIUsrZhL0pG1Q==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject
	:Date:From:Reply-To:List-Unsubscribe;
	bh=2BBELYhCMddswVp+I1i1GaEY1rmh7Oq9SINSVGx+T58=; b=DcB1RKMaHn7Z2PbrdlylFOdCo8
	N1OMlyCQwqxs8Ay7BUJRYjTp00US+ChYdUWEGwusvlN9CKQSfHs9djN6+FNPckaf40dzXoIFDsCG1
	avcMFeqK9HAt8lxv8/F1vRcnQSuSzyN55t0/7j/YUdYlRs2iGX7LoVUgz28B4hLB0TFE=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA8A-00000006WHD-2Cws
	for linux-spi@vger.kernel.org;
	Fri, 11 Dec 2026 23:34:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Cc:To:Subject:Date:From:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=2BBELYhCMddswVp+I1i1GaEY1rmh7Oq9SINSVGx+T58=; b=bZ35DBy9g4soG2UIOxddnzTFnA
	ZdIKmlUuwRXlnmijnLhMl2XU3bUdos89CHYo126BkqLFffFnXLEytdb2plG3gB6K1ElSTgB0zUfFE
	/KJ6Dq0DGvSj+McQahIKf/dkmfdDOKoBYw91uXUlnkt6G8TbNi3KamfRDQZ7GTEVdBEA=;
Received: from [79.28.115.6] (port=65129 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xcA85-000000001nt-3hZH;
	Fri, 11 Dec 2026 23:34:22 +0000
From: Francesco Valla <francesco@valla.it>
Date: Sat, 12 Dec 2026 00:34:00 +0100
Subject: [PATCH v2 2/9] spi: virtio: mark virtio_device_id array as const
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
Message-Id: <20261212-b4-spi-virtio-cleanup-v2-2-4c0cf8ad5a94@valla.it>
References: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
In-Reply-To: <20261212-b4-spi-virtio-cleanup-v2-0-4c0cf8ad5a94@valla.it>
To: Mark Brown <broonie@kernel.org>
Cc: virtualization@lists.linux.dev, linux-spi@vger.kernel.org, 
 "Michael S. Tsirkin" <mst@redhat.com>, Francesco Valla <francesco@valla.it>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=706; i=francesco@valla.it;
 h=from:subject:message-id; bh=tcFg4McYJY05s8112UP1QqH4YtaxnjznSR6qwTUB2/Y=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkyHZUMjCz3Fu45eLp9jahGpW/nx5mCrLWxH6xOKM8K3
 K/Bxzevo5SFQYyLQVZMkSVk3Y17e+aaf0vbwPgIZg4rE9gQLk4BmIjWQUaGO8qbfUSdjt66bnpK
 YL9LYVfa7onrpE4U/wiILHS2zLmTxsgwI7jeP3vfGtubT/ddbL7E91d0bdm2jFeCbo8LZth+SLX
 gBgA=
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
X-SGantispam-id: e7a1aaf8b4e7ec0820226e4a5fa9a9f7
X-AntiAbuse: ID - e7a1aaf8b4e7ec0820226e4a5fa9a9f7
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xcA8A-00000006WHD-2Cws-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

The virtio_device_id array for the driver can be const as it is
never modified, mark it as such.

Signed-off-by: Francesco Valla <francesco@valla.it>
---
 drivers/spi/spi-virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
index f70b59add224..00862ba3b447 100644
--- a/drivers/spi/spi-virtio.c
+++ b/drivers/spi/spi-virtio.c
@@ -419,7 +419,7 @@ static int virtio_spi_restore(struct virtio_device *vdev)
 	return ret;
 }
 
-static struct virtio_device_id virtio_spi_id_table[] = {
+static const struct virtio_device_id virtio_spi_id_table[] = {
 	{ VIRTIO_ID_SPI, VIRTIO_DEV_ANY_ID },
 	{}
 };

-- 
2.56.1

