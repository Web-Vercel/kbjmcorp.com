import styles from './PublicAccess.module.css';

export default function OfficeContacts({locale}:{locale:'zh'|'en'}){
 const zh=locale==='zh';
 return <div className={styles.contactDetails}>
  <section className={styles.office} aria-labelledby="china-office-title">
   <h3 id="china-office-title" className={styles.officeTitle}>{zh?'中国办公室':'China office'}</h3>
   <address>
    <p className={styles.officeCompany} lang="zh-CN">深圳市智点未来信息科技有限公司</p>
    <p>{zh?'地址：':'Address: '}{zh?'广东省深圳市南山区前海深港合作区南山街道前湾一路285号5楼':'5th Floor, No. 285 Qianwan 1st Road, Nanshan Subdistrict, Qianhai Shenzhen–Hong Kong Cooperation Zone, Nanshan District, Shenzhen, Guangdong, China'}</p>
    <p>{zh?'电话：':'Phone: '}<a href="tel:+8613976007282">13976007282</a></p>
    <p>{zh?'电邮：':'Email: '}<a href="mailto:china@kbjmcorp.com">china@kbjmcorp.com</a></p>
   </address>
  </section>
  <section className={styles.office} aria-labelledby="hong-kong-office-title">
   <h3 id="hong-kong-office-title" className={styles.officeTitle}>{zh?'香港办公室':'Hong Kong office'}</h3>
   <address>
    <p>{zh?'地址：':'Address: '}<span lang="en">Unit 2904-05, 29/F, Universal Trade Centre, 3 Arbuthnot Road<br/>Central, Hong Kong S.A.R</span></p>
    <p>{zh?'电话：':'Phone: '}<a href="tel:+85247075699">+852 4707 5699</a></p>
    <p>{zh?'电邮：':'Email: '}<a href="mailto:hk@kbjmcorp.com">hk@kbjmcorp.com</a></p>
   </address>
  </section>
  <section className={styles.office} aria-labelledby="canada-office-title">
   <h3 id="canada-office-title" className={styles.officeTitle}>{zh?'加拿大办公室':'Canada office'}</h3>
   <address>
    <p>{zh?'地址：':'Address: '}F14, Royal Bank Canada Building, 885 West Georgia Street, Vancouver, BC, Canada</p>
    <p>{zh?'电话：':'Phone: '}<a href="tel:+17789885513">778-988-5513</a></p>
    <p>{zh?'电邮：':'Email: '}<a href="mailto:canada@kbjmcorp.com">canada@kbjmcorp.com</a></p>
   </address>
  </section>
 </div>;
}
