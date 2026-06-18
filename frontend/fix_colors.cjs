const fs = require('fs');
const files = [
  'src/pages/admin/Dashboard.jsx',
  'src/pages/admin/AdminUsers.jsx',
  'src/pages/admin/AdminProducts.jsx',
  'src/pages/admin/AdminProductNew.jsx',
  'src/pages/admin/AdminOrders.jsx'
];

files.forEach(f => {
  let content = fs.readFileSync(f, 'utf8');
  
  // Basic replacements
  content = content.replace(/color:\s*'#fff'/g, "color: '#333'");
  content = content.replace(/color:\s*'#a0aec0'/g, "color: '#666'");
  content = content.replace(/color:\s*'#718096'/g, "color: '#666'");
  
  // Fix AdminUsers button text color
  if (f.includes('AdminUsers.jsx')) {
    content = content.replace(/background:\s*u\.isAdmin\s*\?\s*'#10b981'\s*:\s*'#4b5563',\s*color:\s*'#333',/, "background: u.isAdmin ? '#10b981' : '#4b5563',\n                      color: '#fff',");
  }
  
  // Fix AdminOrders inline ternary for status
  if (f.includes('AdminOrders.jsx')) {
    content = content.replace(/'#ef4444'\s*:\s*'#fff'/g, "'#ef4444' : '#333'");
  }

  fs.writeFileSync(f, content);
});
console.log('Fixed colors');
