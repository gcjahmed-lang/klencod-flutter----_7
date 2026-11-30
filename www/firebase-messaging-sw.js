importScripts('https://www.gstatic.com/firebasejs/10.12.2/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.12.2/firebase-messaging-compat.js');
firebase.initializeApp({apiKey:"AIzaSyD7f6PTn5vEsEddCtmTdj3EDVGAnRjm-_A",authDomain:"toktokgo-65af3.firebaseapp.com",projectId:"toktokgo-65af3",storageBucket:"toktokgo-65af3.firebasestorage.app",messagingSenderId:"586951920995",appId:"1:586951920995:web:6995f3d5b9fded3e16d756"});
const messaging = firebase.messaging();
messaging.onBackgroundMessage((payload) => {
  self.registration.showNotification(payload.notification.title || 'طلب جديد 🛺', {
    body: payload.notification.body || 'في طلب توكتوك جديد',
    icon: 'https://cdn-icons-png.flaticon.com/512/744/744465.png'
  });
});