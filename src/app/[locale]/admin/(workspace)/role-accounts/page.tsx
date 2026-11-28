import AccountAccessWorkspace from '@/components/live-access/AccountAccessWorkspace';
export const dynamic='force-dynamic';
export const metadata={title:'外部业务账号权限 | 智点未来',robots:{index:false,follow:false}};
export default function Page(props:{params:Promise<{locale:string}>}){return <AccountAccessWorkspace {...props}/>;}
