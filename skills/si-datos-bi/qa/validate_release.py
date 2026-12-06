#!/usr/bin/env python3
"""QA estructural y de datos sin dependencias. No ejecuta PostgreSQL, M ni DAX."""
import argparse, csv, datetime as dt, hashlib, json, re, sqlite3, xml.etree.ElementTree as ET
from pathlib import Path
from collections import defaultdict
from decimal import Decimal
BASE=Path(__file__).resolve().parents[1]

def check(ok,msg):
    if not ok: raise ValueError(msg)
def load(p): return json.loads(p.read_text(encoding='utf-8'))
def csvrows(p):
    with p.open(encoding='utf-8-sig',newline='') as f: return list(csv.DictReader(f))
def inventory(p):
    return {str(f.relative_to(p)).replace('\\','/'):{'bytes':f.stat().st_size,'sha256':hashlib.sha256(f.read_bytes()).hexdigest()} for f in sorted(p.rglob('*')) if f.is_file() and f.name!='manifest.json'}
def safe(p,rel):
    check(isinstance(rel,str) and '\\' not in rel and not rel.startswith('/') and '..' not in Path(rel).parts and (p/rel).is_file() and (p/rel).resolve().is_relative_to(p.resolve()),f'Ruta inválida: {rel}')
def validate(version,refresh=False):
    check(bool(re.fullmatch(r'\d+\.\d+\.\d+',version)),'Versión inválida'); p=BASE/('v'+version); m=load(p/'manifest.json')
    check(m['version']==version and m['base_path']==f'skills/si-datos-bi/v{version}' and m['schema_version']==1 and m['repo']=='paulcardel/sistemas-de-informacion' and m['ref']=='main' and m['orchestrator_protocol']==1,'Manifiesto incompatible')
    if refresh:
        m['archivos']=inventory(p); (p/'manifest.json').write_text(json.dumps(m,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
    check(m['archivos']==inventory(p),'Inventario/hash divergente')
    for k in ('master','catalogo','indice','indice_ampliado','figuras','fuentes','visuales','continuidad'): safe(p,m[k])
    cat=load(p/m['catalogo']); ids={f'BD{i:02d}' for i in range(1,5)}|{f'PBI{i:02d}' for i in range(1,17)}
    check(len(cat)==20 and {x['id'] for x in cat}==ids and set(m['modulos'])==ids,'Cobertura de módulos')
    for x in cat:
        check(m['modulos'][x['id']]==x['archivo'] and x['temas'],'Módulo incoherente'); safe(p,x['archivo'])
        for r in x['recursos']: safe(p,r)
    for f in (p/'visuales').glob('*.svg'): ET.parse(f)
    ctr=load(p/'datos/controles.json')
    for name,first,last in [('canonico','2026-01-01','2026-12-31'),('extendido','2025-01-01','2026-12-31')]:
        q=p/'datos'/name; cl,pr,dates,rows=[csvrows(q/(s+'.csv')) for s in ('dim_cliente','dim_producto','dim_fecha','fact_venta')]; c=ctr[name]
        for r,k in [(cl,'idcliente'),(pr,'idproducto'),(dates,'fecha'),(rows,'iddetalle')]: check(len({v[k] for v in r})==len(r) and all(v[k] for v in r),'Clave inválida')
        start,end=map(dt.date.fromisoformat,(first,last)); check({r['fecha'] for r in dates}=={str(start+dt.timedelta(days=i)) for i in range((end-start).days+1)},'Calendario incompleto')
        names={r['idcliente']:r['nombre'] for r in cl}; prods={r['idproducto'] for r in pr}; days={r['fecha'] for r in dates}; byclient={n:Decimal(0) for n in names.values()}; byyear=defaultdict(Decimal); bymonth=defaultdict(Decimal); byorder=defaultdict(Decimal); units=0; costs=Decimal(0); orderkeys={}
        for r in rows:
            check(r['idcliente'] in names and r['idproducto'] in prods and r['fecha'] in days,'FK inválida'); quantity=int(r['cantidad']); price=Decimal(r['precioventa']); check(quantity>0 and price>=0,'Dominio inválido'); units+=quantity; v=quantity*price; byclient[names[r['idcliente']]]+=v; byyear[r['fecha'][:4]]+=v; bymonth[r['fecha'][:7]]+=v; byorder[r['idpedido']]+=v
            key=(r['idcliente'],r['fecha']); check(orderkeys.setdefault(r['idpedido'],key)==key,'Cabecera de pedido inconsistente')
            if name=='extendido': check(r['fechaentrega'] in days and r['fechaentrega']>=r['fecha'] and Decimal(r['costounitario'])>=0,'Entrega/costo inválido'); costs+=quantity*Decimal(r['costounitario'])
        check(len(rows)==c['lineas'] and len(byorder)==c['pedidos_con_lineas'] and units==c['unidades'] and sum(byclient.values())==c['ventas'],'Totales distintos')
        for key,value in [('ventas_cliente',byclient),('ventas_anio',byyear),('ventas_mes',bymonth),('ventas_pedido',byorder)]: check(dict(value)==c[key],key+' distinto')
        if name=='extendido': check(costs==c['costos'] and c['ventas']-costs==c['margen'],'Costos/margen distinto')
        print(f'{name}: {len(rows)} líneas, {c["ventas"]} USD, {len(dates)} fechas; controles OK')
    # Compare the SQL seed inserts with CSV tables using a local SQLite adapter for the INSERT statements only.
    # This checks literal data parity, not PostgreSQL syntax, DDL, views or behavior.
    db=sqlite3.connect(':memory:')
    def seed(filename, schema, table, csvname, expected):
        txt=(p/'sql'/filename).read_text(); pattern=rf'INSERT INTO {schema}\.{table}\s*\(([^)]+)\)\s*VALUES\s*(.*?);'; match=re.search(pattern,txt,re.S|re.I); check(match is not None,'INSERT ausente: '+table)
        cols=[x.strip() for x in match[1].split(',')]; db.execute('DROP TABLE IF EXISTS tmp'); db.execute('CREATE TABLE tmp ('+','.join('"'+x+'" TEXT' for x in cols)+')'); db.execute('INSERT INTO tmp VALUES '+match[2]); actual=db.execute('SELECT * FROM tmp').fetchall(); check(sorted(actual)==sorted(tuple(str(r[x]) for x in cols) for r in expected),f'CSV/SQL divergente: {csvname}')
    for tab in ('dim_cliente','dim_producto','fact_venta'): seed('06_caso_extendido.sql','bi_ext',tab,tab,csvrows(p/'datos/extendido'/f'{tab}.csv'))
    for tab,ctab in [('clientes','dim_cliente'),('productos','dim_producto')]: seed('02_carga_canonica.sql','horizonte',tab,ctab,csvrows(p/'datos/canonico'/f'{ctab}.csv'))
    rows=csvrows(p/'datos/canonico/fact_venta.csv'); orders={r['idpedido']:{'idpedido':r['idpedido'],'idcliente':r['idcliente'],'fechapedido':r['fecha']} for r in rows}; seed('02_carga_canonica.sql','horizonte','pedidos','pedidos',list(orders.values())); seed('02_carga_canonica.sql','horizonte','detallepedido','fact_venta',rows)
    print('7 INSERT SQL comparados con CSV: OK (SQLite, solo literales). SVG XML, inventario y rutas OK. No es prueba nativa PostgreSQL/M/DAX.')
    print(f'Release {version}: {len(m["archivos"])+1} archivos; {len(cat)} módulos; {sum(len(x["temas"]) for x in cat)} entradas base; {sum(len(x.get("alias_ampliados",[])) for x in cat)} grupos de alias ampliados.')
if __name__=='__main__':
    a=argparse.ArgumentParser(); a.add_argument('--version'); a.add_argument('--refresh',action='store_true'); args=a.parse_args(); ch=load(BASE/'stable.json'); v=ch['active_release']; check(ch['schema_version']==1 and ch['repo']=='paulcardel/sistemas-de-informacion' and ch['ref']=='main' and ch['base_path']==f'skills/si-datos-bi/v{v}' and ch['manifest']=='manifest.json' and ch['min_orchestrator_protocol']==1,'Canal inválido'); check(not args.refresh or args.version,'--refresh requiere --version explícita'); validate(args.version or v,args.refresh)
