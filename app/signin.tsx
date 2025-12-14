import React, { memo, useCallback, useState } from 'react'; // 1. IMPORTAR memo y useCallback
import {
  Alert,
  Image,
  ImageBackground,
  KeyboardAvoidingView,
  Platform,
  ScrollView,
  StyleSheet,
  Switch,
  Text,
  TextInput,
  TouchableOpacity,
  View,
} from 'react-native';

const backgroundImage = require('../assets/images/background.jpg');
const logoImage = require('../assets/images/logo_azul.png');
const API_URL = 'http://192.168.1.68:3000'; 

// Componente para el formulario de Registro (Sign Up)
const SignUpForm = memo(({ username, setUsername, gymId, setGymId, email, setEmail, password, setPassword, confirmPassword, setConfirmPassword, handleSignUp }) => (
  <View style={styles.formContainer}>
    {/* Nombre de usuario */}
    <TextInput
      style={styles.input}
      placeholder="Nombre de usuario"
      placeholderTextColor="#5a5a5a"
      value={username} 
      onChangeText={setUsername} 
    />

    {/* ID Gimnasio */}
    <TextInput
      style={styles.input}
      placeholder="ID Gimnasio"
      placeholderTextColor="#5a5a5a"
      keyboardType="numeric"
      value={gymId}
      onChangeText={setGymId}
    />

    {/* Correo electrónico */}
    <TextInput
      style={styles.input}
      placeholder="Correo electrónico"
      placeholderTextColor="#5a5a5a"
      keyboardType="email-address"
      value={email}
      onChangeText={setEmail}
    />

    {/* Contraseña 1 */}
    <TextInput
      style={styles.input}
      placeholder="Contraseña"
      placeholderTextColor="#5a5a5a"
      secureTextEntry
      value={password}
      onChangeText={setPassword}
    />

    {/* Contraseña 2 */}
    <TextInput
      style={styles.input}
      placeholder="Confirmar Contraseña"
      placeholderTextColor="#5a5a5a"
      secureTextEntry
      value={confirmPassword}
      onChangeText={setConfirmPassword}
    />

    {/* Botón Registrarse - CONEXIÓN: Llama a handleSignUp */}
    <TouchableOpacity style={styles.actionButton} onPress={handleSignUp}>
      <Text style={styles.actionButtonText}>Registrarse</Text>
    </TouchableOpacity>
  </View>
));

// Componente para el formulario de Inicio de Sesión (Login)
const LoginForm = memo(({ loginUsername, setLoginUsername, loginPassword, setLoginPassword, rememberMe, toggleSwitch }) => (
  <View style={styles.formContainer}>
    {/* Nombre de usuario */}
    <TextInput
      style={styles.input}
      placeholder="Nombre de usuario"
      placeholderTextColor="#5a5a5a"
      value={loginUsername}
      onChangeText={setLoginUsername}
    />

    {/* Contraseña */}
    <TextInput
      style={styles.input}
      placeholder="Contraseña"
      placeholderTextColor="#5a5a5a"
      secureTextEntry
      value={loginPassword}
      onChangeText={setLoginPassword}
    />

    {/* Checkbox (Recuérdame) */}
    <View style={styles.checkboxContainer}>
      <Switch
        trackColor={{ false: '#767577', true: '#51E4FF' }}
        thumbColor={rememberMe ? '#f4f3f4' : '#f4f3f4'}
        ios_backgroundColor="#3e3e3e"
        onValueChange={toggleSwitch}
        value={rememberMe}
        style={styles.switch}
      />
      <Text style={styles.checkboxLabel}>Recuérdame en este dispositivo</Text>
    </View>

    {/* Botón Ingresar */}
    <TouchableOpacity style={styles.actionButton}>
      <Text style={styles.actionButtonText}>Ingresar</Text>
    </TouchableOpacity>
  </View>
));


// --- Componente Principal ---
export default function Index() {
  const [activeTab, setActiveTab] = useState('SignUp');
  const [rememberMe, setRememberMe] = useState(false);
  
  // ESTADOS PARA LOS CAMPOS DE REGISTRO (SIGN UP)
  const [username, setUsername] = useState('');
  const [gymId, setGymId] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  
  // ESTADOS PARA LOS CAMPOS DE INICIO DE SESIÓN (LOGIN) 
  const [loginUsername, setLoginUsername] = useState('');
  const [loginPassword, setLoginPassword] = useState('');

  // toggleSwitch se envuelve en useCallback para estabilidad de las props
  const toggleSwitch = useCallback(() => setRememberMe(previousState => !previousState), []);

  // FUNCIÓN PARA ENVIAR DATOS A LA API 
  const handleSignUp = useCallback(async () => {
    // 1. Validación básica en el cliente
    if (!username || !email || !password || !confirmPassword || !gymId) {
      Alert.alert('Error', 'Todos los campos son obligatorios.');
      return;
    }
    if (password !== confirmPassword) {
      Alert.alert('Error', 'Las contraseñas no coinciden.');
      return;
    }

    const registrationData = {
      nombre: username,      
      gimnasio_id: gymId,    
      email: email,
      password: password,
    };

    try {
      const response = await fetch(`${API_URL}/api/usuarios`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify(registrationData),
      });

      const data = await response.json();

      if (response.ok) {
        Alert.alert('Éxito', '¡Registro completado! Ya puedes iniciar sesión.');
        
        // Limpiar formulario y cambiar a Login
        setUsername('');
        setEmail('');
        setPassword('');
        setConfirmPassword('');
        setGymId('');
        setActiveTab('Login');
      } else {
        Alert.alert('Error de Registro', data.message || 'Ocurrió un error inesperado en el servidor.');
      }
    } catch (error) {
      console.error('Error de conexión o de JSON al registrar:', error);
      Alert.alert('Error de Conexión', 'No se pudo conectar al servidor. Revisa tu red o la API.');
    }
  }, [username, gymId, email, password, confirmPassword, setActiveTab]); // Dependencias para useCallback

  return (
    <ImageBackground source={backgroundImage} style={styles.background}>
      <KeyboardAvoidingView
        style={styles.keyboardContainer}
        behavior={Platform.OS === 'ios' ? 'padding' : 'height'} 
      >
        <ScrollView contentContainerStyle={styles.scrollContent}>
          <View style={styles.overlay}>
            <Image source={logoImage} style={styles.logo} resizeMode="contain" />

            <View style={styles.tabContainer}>
              <TouchableOpacity
                style={[styles.tabButton, activeTab === 'SignUp' && styles.activeTabButton]}
                onPress={() => setActiveTab('SignUp')}
              >
                <Text style={[styles.tabText, activeTab === 'SignUp' && styles.activeTabText]}>
                  Sign Up
                </Text>
              </TouchableOpacity>
              <TouchableOpacity
                style={[styles.tabButton, activeTab === 'Login' && styles.activeTabButton]}
                onPress={() => setActiveTab('Login')}
              >
                <Text style={[styles.tabText, activeTab === 'Login' && styles.activeTabText]}>
                  Login
                </Text>
              </TouchableOpacity>
            </View>

            {activeTab === 'SignUp' ? (
              <SignUpForm 
                username={username} setUsername={setUsername}
                gymId={gymId} setGymId={setGymId}
                email={email} setEmail={setEmail}
                password={password} setPassword={setPassword}
                confirmPassword={confirmPassword} setConfirmPassword={setConfirmPassword}
                handleSignUp={handleSignUp}
              />
            ) : (
              <LoginForm 
                loginUsername={loginUsername} setLoginUsername={setLoginUsername}
                loginPassword={loginPassword} setLoginPassword={setLoginPassword}
                rememberMe={rememberMe}
                toggleSwitch={toggleSwitch}
              />
            )}
            
          </View>
        </ScrollView>
      </KeyboardAvoidingView>
    </ImageBackground>
  );
}

// Estilos 
const styles = StyleSheet.create({
  background: {
    flex: 1,
    width: '100%',
    height: '100%',
  },
  keyboardContainer: {
    flex: 1,
  },
  scrollContent: {
    flexGrow: 1,
    justifyContent: 'center',
    alignItems: 'center',
  },
  overlay: {
    backgroundColor: 'rgba(0, 0, 0, 0.4)',
    flex: 1,
    width: '100%',
    alignItems: 'center',
    paddingVertical: 80,
    paddingHorizontal: 20,
  },
  logo: {
    width: 200,
    height: 60,
    marginBottom: 40,
  },
  tabContainer: {
    flexDirection: 'row',
    backgroundColor: 'rgba(255, 255, 255, 0.2)',
    borderRadius: 30,
    marginBottom: 30,
    width: '80%',
    overflow: 'hidden',
  },
  tabButton: {
    flex: 1,
    paddingVertical: 12,
    alignItems: 'center',
    borderRadius: 30,
    backgroundColor: 'transparent',
  },
  activeTabButton: {
    backgroundColor: 'white',
  },
  tabText: {
    color: 'white',
    fontWeight: '600',
    fontSize: 16,
  },
  activeTabText: {
    color: '#51E4FF',
    fontWeight: 'bold',
  },
  formContainer: {
    width: '100%',
    alignItems: 'center',
    paddingBottom: 20,
  },
  input: {
    backgroundColor: 'rgba(255, 255, 255, 0.9)',
    width: '80%',
    padding: 15,
    borderRadius: 10,
    marginBottom: 15,
    fontSize: 16,
    color: '#333',
  },
  actionButton: {
    backgroundColor: '#51E4FF',
    width: '80%',
    padding: 15,
    borderRadius: 30,
    alignItems: 'center',
    marginTop: 20,
    shadowColor: '#000521',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.25,
    shadowRadius: 3.84,
    elevation: 5,
  },
  actionButtonText: {
    color: 'white',
    fontSize: 18,
    fontWeight: 'bold',
  },
  checkboxContainer: {
    flexDirection: 'row',
    alignItems: 'center',
    width: '80%',
    marginBottom: 15,
    justifyContent: 'flex-start',
  },
  switch: {
    transform: [{ scaleX: 0.8 }, { scaleY: 0.8 }],
    marginRight: 5,
  },
  checkboxLabel: {
    color: 'white',
    fontSize: 14,
    marginLeft: 5,
  },
});