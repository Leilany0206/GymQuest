import { useRouter } from 'expo-router';
import React, { useEffect } from 'react';
import { Image, ImageBackground, StatusBar, StyleSheet, View } from "react-native";

const backgroundImage = require('../assets/images/background.jpg'); 
const logoImage = require('../assets/images/logo_azul.png'); 

export default function Index() {
  const router = useRouter(); 

    // Usar useEffect para ejecutar código al montar el componente
    useEffect(() => {
        // temporizador
        const timer = setTimeout(() => {
            router.replace('/signin');
        }, 3000); 

        return () => clearTimeout(timer);
    }, []); 
    
  return(
    <ImageBackground 
      source={backgroundImage} 
      resizeMode="cover"
      style={styles.imageBackground}
    >
    <View style={styles.overlay} /> 

     <StatusBar barStyle="light-content" backgroundColor="transparent" translucent />
      
      {/* Contenedor logo */}
      <View style={styles.contentContainer}>
        <Image
          source={logoImage}
          style={styles.logoImage} // Se aplica un nuevo estilo para el tamaño y forma
          resizeMode="contain" // Asegura que la imagen se ajuste sin cortarse
        />
        
      </View>
    </ImageBackground>
  );
}

const styles = StyleSheet.create({
  imageBackground: {
    flex: 1,
    width: '100%',
    height: '100%',
    justifyContent: "center",
    alignItems: "center",
  },
  overlay: {
    ...StyleSheet.absoluteFillObject,
    backgroundColor: 'rgba(0, 0, 0, 0.45)',
  },
  contentContainer: {
    flex: 1,
    justifyContent: "center",
    alignItems: "center",
  },

  logoImage: {
    width: 300, 
    height: 150, 
    marginBottom: 20, 
  }
});