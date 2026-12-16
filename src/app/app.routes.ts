import { Routes } from '@angular/router';
import { HomeComponent } from './pages/home/home.component';
import { AboutComponent } from './pages/about/about.component';

export const routes: Routes = [
  { path: '', component: HomeComponent, title: 'ExamWalaPaper' },
  { path: 'about', component: AboutComponent, title: 'About Us | ExamWalaPaper' },
  { path: '**', redirectTo: '' }
];
