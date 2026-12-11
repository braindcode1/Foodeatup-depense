"""Visuels de la fiche Google Play : icône 512, image de présentation 1024×500,
7 captures téléphone 1080×1920 (vraies captures de l'application dans un téléphone + phrase).
python3 tool/play_store.py  →  store/google-play/"""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter, ImageFont

R = Path(__file__).resolve().parents[1]
SORTIE = R / 'store/google-play'
POLICE = '/home/user/stockvisionai/resources/fonts/print/Manrope-Bold.ttf'
if not Path(POLICE).exists():
    POLICE = '/opt/flutter/bin/cache/artifacts/material_fonts/Roboto-Black.ttf'
BLEU, NUIT, ORANGE, BLANC = (0, 123, 255), (0, 52, 107), (255, 165, 0), (255, 255, 255)


def police(t):
    return ImageFont.truetype(POLICE, t)


def degrade(w, h, a=(0, 123, 255), b=(0, 52, 107)):
    im = Image.new('RGB', (w, h))
    d = ImageDraw.Draw(im)
    for y in range(h):
        k = y / max(h - 1, 1)
        d.line([(0, y), (w, y)], fill=tuple(int(a[i] + (b[i] - a[i]) * k) for i in range(3)))
    return im


def texte_centre(d, w, y, txt, taille, couleur=BLANC, larg_max=None):
    f = police(taille)
    lignes, cur = [], ''
    for mot in txt.split():
        essai = (cur + ' ' + mot).strip()
        if d.textlength(essai, font=f) <= (larg_max or w - 120):
            cur = essai
        else:
            lignes.append(cur)
            cur = mot
    lignes.append(cur)
    for l in lignes:
        d.text(((w - d.textlength(l, font=f)) / 2, y), l, font=f, fill=couleur)
        y += int(taille * 1.18)
    return y


def telephone(capture, hauteur):
    """La capture dans un téléphone dessiné (bord noir arrondi, encoche)."""
    brut = Image.open(capture).convert('RGB')
    # Barre d'état (heure, réseau, batterie) au-dessus de la capture : l'encoche ne cache plus le titre.
    bande = int(brut.width * 0.115)
    c = Image.new('RGB', (brut.width, brut.height + bande), brut.getpixel((brut.width // 2, 4)))
    c.paste(brut, (0, bande))
    dc = ImageDraw.Draw(c)
    fonce = sum(brut.getpixel((brut.width // 2, 4))) < 380
    encre = BLANC if fonce else (17, 24, 39)
    dc.text((int(brut.width * 0.09), int(bande * 0.32)), '9:41', font=police(int(bande * 0.36)), fill=encre)
    xb = brut.width * 0.83
    dc.rounded_rectangle([xb, bande * 0.4, xb + bande * 0.55, bande * 0.66], radius=6, outline=encre, width=4)
    dc.rounded_rectangle([xb + 6, bande * 0.4 + 6, xb + bande * 0.42, bande * 0.66 - 6], radius=3, fill=encre)
    for k in range(4):
        hh = bande * (0.1 + 0.06 * k)
        x0 = xb - bande * 0.6 + k * bande * 0.11
        dc.rectangle([x0, bande * 0.66 - hh, x0 + bande * 0.07, bande * 0.66], fill=encre)
    l = int(hauteur * c.width / c.height)
    c = c.resize((l, hauteur), Image.LANCZOS)
    b = 22
    W, H = l + 2 * b, hauteur + 2 * b
    cadre = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(cadre)
    d.rounded_rectangle([0, 0, W - 1, H - 1], radius=78, fill=(17, 24, 39, 255))
    masque = Image.new('L', (l, hauteur), 0)
    ImageDraw.Draw(masque).rounded_rectangle([0, 0, l - 1, hauteur - 1], radius=58, fill=255)
    cadre.paste(c, (b, b), masque)
    d.rounded_rectangle([W / 2 - 70, b + 14, W / 2 + 70, b + 40], radius=13, fill=(17, 24, 39, 255))
    return cadre


def ombre(fond, objet, x, y):
    o = Image.new('RGBA', fond.size, (0, 0, 0, 0))
    alpha = objet.split()[-1].point(lambda v: 110 if v else 0)
    o.paste((0, 20, 50, 255), (x + 10, y + 30), alpha)
    fond.alpha_composite(o.filter(ImageFilter.GaussianBlur(28)))
    fond.alpha_composite(objet, (x, y))


ECRANS = [
    ('01-accueil', 'Vos dépenses du mois', 'À payer, factures manquantes, TVA : tout est là.'),
    ('05-scanner', 'Photographiez la facture', 'FoodEatUp la lit et la range pour vous.'),
    ('02-depenses', 'Chaque achat, rangé', 'Payée ou à payer, facture jointe ou non.'),
    ('03-fournisseurs', 'Vos fournisseurs, complets', 'SIRET, TVA, dernières factures.'),
    ('04-comptable', 'Le mois prêt pour le comptable', 'Ce qui manque, puis un envoi en un geste.'),
    ('00-connexion', 'Essayez sans compte', 'Le mode démo montre un restaurant fictif.'),
    ('06-reglages', 'Vos données restent à vous', 'Connexion sécurisée, aucune publicité.'),
]


def captures():
    for i, (nom, titre, sous) in enumerate(ECRANS, 1):
        W, H = 1080, 1920
        fond = degrade(W, H).convert('RGBA')
        d = ImageDraw.Draw(fond)
        y = texte_centre(d, W, 100, titre, 68)
        texte_centre(d, W, y + 18, sous, 38, couleur=(220, 235, 255))
        tel = telephone(R / f'tool/captures-play/{nom}.png', 1440)
        ombre(fond, tel, (W - tel.width) // 2, H - tel.height - 40)
        fond.convert('RGB').save(SORTIE / f'telephone-{i:02d}.png')


def icone():
    im = Image.new('RGBA', (512, 512), BLEU + (255,))
    rond = Image.new('L', (512, 512), 0)
    ImageDraw.Draw(rond).ellipse([56, 56, 456, 456], fill=255)
    im.paste((255, 255, 255, 255), (0, 0), rond)
    chef = Image.open(R / 'assets/images/chef.png').convert('RGBA')
    h = 330
    chef = chef.resize((int(h * chef.width / chef.height), h), Image.LANCZOS)
    im.alpha_composite(chef, ((512 - chef.width) // 2, 92))
    im.convert('RGB').save(SORTIE / 'icone-512.png')


def presentation():
    W, H = 1024, 500
    fond = degrade(W, H).convert('RGBA')
    d = ImageDraw.Draw(fond)
    mot = Image.open(R / 'assets/images/logo.png').convert('RGBA')
    mot = Image.merge('RGBA', (*Image.new('RGB', mot.size, BLANC).split(), mot.split()[-1]))
    mot = mot.resize((420, int(420 * mot.height / mot.width)), Image.LANCZOS)
    fond.alpha_composite(mot, (60, 120))
    f = police(22)
    d.rounded_rectangle([60, 192, 60 + d.textlength('DÉPENSE', font=f) + 36, 230], radius=19, fill=ORANGE)
    d.text((78, 197), 'DÉPENSE', font=f, fill=NUIT)
    y = 258
    for l in ['Vos factures,', 'rangées pour', 'le comptable.']:
        d.text((60, y), l, font=police(46), fill=BLANC)
        y += 54
    tel = telephone(R / 'tool/captures-play/01-accueil.png', 560)
    tel = tel.rotate(-8, expand=True, resample=Image.BICUBIC)
    ombre(fond, tel, 600, 40)
    chef = Image.open(R / 'assets/images/chef.png').convert('RGBA')
    chef = chef.resize((int(150 * chef.width / chef.height), 150), Image.LANCZOS)
    fond.alpha_composite(chef, (880, 320))
    fond.convert('RGB').save(SORTIE / 'banniere-1024x500.png')


SORTIE.mkdir(parents=True, exist_ok=True)
captures()
icone()
presentation()
print('ok')
