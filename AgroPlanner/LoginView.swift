import SwiftUI

// Fuera del View para que el compilador no tenga problemas de inferencia
enum LoginModo { case login, registro }

struct LoginModoTab: Identifiable {
    let id: Int
    let label: String
    let modo: LoginModo
}

private let loginModoTabs: [LoginModoTab] = [
    LoginModoTab(id: 0, label: "Iniciar sesión", modo: .login),
    LoginModoTab(id: 1, label: "Crear cuenta",   modo: .registro),
]

// MARK: - LoginView (Sheet)
struct LoginView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss

    typealias Modo = LoginModo
    @State private var modo: Modo = .login
    @State private var email    = ""
    @State private var nombre   = ""
    @State private var password = ""
    @State private var showPass = false
    @State private var shake    = false
    @State private var errorMsg = ""

    @State private var usuariosGuardados: [(nombre: String, email: String)] = []
    @State private var showUserPicker = false

    // MARK: - body (dividido para evitar type-check timeout)
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 0) {
                    headerSection
                    selectorTabs
                    formSection
                }
            }
            .background(Color.white.ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") { dismiss() }.foregroundColor(.agroGreen)
                }
            }
            .onAppear { cargarUsuarios() }
        }
    }

    // MARK: - Header
    @ViewBuilder
    private var headerSection: some View {
        ZStack {
            LinearGradient(
                colors: [Color.agroGreen, Color.agroGreenDark],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
            VStack(spacing: 8) {
                ZStack {
                    Circle().fill(Color.white.opacity(0.18)).frame(width: 80, height: 80)
                    Image(systemName: "leaf.circle.fill")
                        .resizable().scaledToFit().frame(width: 52, height: 52)
                        .foregroundColor(.white)
                }
                Text("AgroPlanner")
                    .font(.system(size: 26, weight: .black))
                    .foregroundColor(.white).tracking(0.5)
                Text(modo == .login
                     ? "Accede a tus estadísticas y datos guardados"
                     : "Crea tu cuenta gratis y guarda tu progreso")
                    .font(.system(size: 13)).foregroundColor(.white.opacity(0.85))
                    .multilineTextAlignment(.center).padding(.horizontal, 32)
            }
            .padding(.vertical, 36)
        }
    }

    // MARK: - Selector tabs
    @ViewBuilder
    private var selectorTabs: some View {
        HStack(spacing: 0) {
            ForEach(loginModoTabs) { tab in
                modoTabButton(tab: tab)
            }
        }
        .background(Color.white)
        .overlay(
            Rectangle().frame(height: 1).foregroundColor(Color.agroGreen.opacity(0.15)),
            alignment: .bottom
        )
    }

    // MARK: - Formulario completo
    @ViewBuilder
    private var formSection: some View {
        VStack(spacing: 16) {
            savedAccountsPicker
            registroNombreField
            emailField
            passwordField
            errorBanner
            mainActionButton
            dividerSection
            switchModoButton
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 28)
    }

    // MARK: - Cuentas guardadas (solo login)
    @ViewBuilder
    private var savedAccountsPicker: some View {
        if modo == .login && !usuariosGuardados.isEmpty {
            VStack(alignment: .leading, spacing: 6) {
                Text("CUENTAS GUARDADAS")
                    .font(.system(size: 10, weight: .black))
                    .foregroundColor(.agroGreenDark)
                    .tracking(1)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(usuariosGuardados, id: \.email) { usuario in
                            savedUserChip(usuario: usuario)
                        }
                    }
                    .padding(.horizontal, 2)
                }
                .padding(.vertical, 4)
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.agroGreenBg.opacity(0.5))
                    .overlay(RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.agroGreen.opacity(0.2), lineWidth: 1))
            )
        }
    }

    // MARK: - Chip de usuario guardado
    @ViewBuilder
    private func savedUserChip(usuario: (nombre: String, email: String)) -> some View {
        let isSelected = email == usuario.email
        Button(action: {
            email  = usuario.email
            nombre = usuario.nombre
        }) {
            VStack(spacing: 4) {
                ZStack {
                    Circle()
                        .fill(isSelected ? Color.agroGreen : Color.agroGreenBg)
                        .frame(width: 44, height: 44)
                    Text(String(usuario.nombre.prefix(1)).uppercased())
                        .font(.system(size: 18, weight: .black))
                        .foregroundColor(isSelected ? .white : .agroGreenDark)
                }
                Text(usuario.nombre)
                    .font(.system(size: 10, weight: .semibold))
                    .foregroundColor(.agroTextDark)
                    .lineLimit(1)
                    .frame(maxWidth: 64)
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 10)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? Color.agroGreen.opacity(0.12) : Color.white.opacity(0.7))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(isSelected ? Color.agroGreen.opacity(0.6) : Color.gray.opacity(0.2),
                                    lineWidth: 1.2)
                    )
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Campo nombre (solo registro)
    @ViewBuilder
    private var registroNombreField: some View {
        if modo == .registro {
            AgroTextField(icon: "person.fill",
                          placeholder: "Nombre completo",
                          text: $nombre)
        }
    }

    // MARK: - Campo email
    @ViewBuilder
    private var emailField: some View {
        AgroTextField(icon: "envelope.fill",
                      placeholder: "Correo electrónico",
                      text: $email,
                      keyboard: .emailAddress)
    }

    // MARK: - Campo contraseña
    @ViewBuilder
    private var passwordField: some View {
        HStack(spacing: 12) {
            Image(systemName: "lock.fill")
                .foregroundColor(.agroGreen).frame(width: 20)
            Group {
                if showPass { TextField("Contraseña", text: $password) }
                else        { SecureField("Contraseña", text: $password) }
            }
            .font(.system(size: 15))
            Button(action: { showPass.toggle() }) {
                Image(systemName: showPass ? "eye.slash" : "eye")
                    .foregroundColor(.gray.opacity(0.6))
            }
        }
        .padding(.horizontal, 16).padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.agroGreenBg.opacity(0.6))
                .overlay(RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.agroGreen.opacity(0.25), lineWidth: 1))
        )
    }

    // MARK: - Banner de error
    @ViewBuilder
    private var errorBanner: some View {
        if !errorMsg.isEmpty {
            HStack(spacing: 6) {
                Image(systemName: "exclamationmark.circle.fill").foregroundColor(.red)
                Text(errorMsg).font(.system(size: 13)).foregroundColor(.red)
            }
            .offset(x: shake ? -8 : 0)
        }
    }

    // MARK: - Botón principal
    @ViewBuilder
    private var mainActionButton: some View {
        Button(action: handleAction) {
            HStack(spacing: 8) {
                Image(systemName: modo == .login
                      ? "arrow.right.circle.fill"
                      : "checkmark.circle.fill")
                Text(modo == .login ? "Entrar" : "Crear cuenta")
                    .font(.system(size: 16, weight: .bold))
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                LinearGradient(colors: [Color.agroGreen, Color.agroGreenDark],
                               startPoint: .leading, endPoint: .trailing)
                .cornerRadius(14)
            )
            .shadow(color: Color.agroGreenDark.opacity(0.30), radius: 6, x: 0, y: 4)
        }
    }

    // MARK: - Divisor
    @ViewBuilder
    private var dividerSection: some View {
        HStack {
            Rectangle().fill(Color.gray.opacity(0.20)).frame(height: 1)
            Text("o continúa con").font(.system(size: 12)).foregroundColor(.gray)
            Rectangle().fill(Color.gray.opacity(0.20)).frame(height: 1)
        }
    }

    // MARK: - Botones sociales
    

    // MARK: - Cambiar modo
    @ViewBuilder
    private var switchModoButton: some View {
        Button(action: {
            withAnimation { modo = modo == .login ? .registro : .login; errorMsg = "" }
            cargarUsuarios()
        }) {
            HStack(spacing: 4) {
                Text(modo == .login ? "¿No tienes cuenta?" : "¿Ya tienes cuenta?")
                    .foregroundColor(.gray)
                Text(modo == .login ? "Regístrate" : "Inicia sesión")
                    .foregroundColor(.agroGreen).fontWeight(.semibold)
            }
            .font(.system(size: 13))
        }
        .padding(.top, 4)
    }

    // MARK: - Tab helper
    @ViewBuilder
    private func modoTabButton(tab: LoginModoTab) -> some View {
        let isSelected = modo == tab.modo
        Button(action: {
            withAnimation(.spring(response: 0.3)) {
                modo = tab.modo
                errorMsg = ""
            }
            if tab.modo == .login { cargarUsuarios() }
        }) {
            Text(tab.label)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(isSelected ? .agroGreenDark : .gray)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(isSelected ? Color.agroGreenBg : Color.white.opacity(0.01))
        }
    }

    // MARK: - Acciones

    private func cargarUsuarios() {
        usuariosGuardados = DatabaseManager.shared.getAllUsers()
    }

    private func handleAction() {
        errorMsg = ""
        let emailTrim  = email.trimmingCharacters(in: .whitespaces).lowercased()
        let nombreTrim = nombre.trimmingCharacters(in: .whitespaces)

        guard emailTrim.contains("@"), emailTrim.contains(".") else {
            errorMsg = "Ingresa un correo válido"
            triggerShake(); return
        }
        guard password.count >= 6 else {
            errorMsg = "La contraseña debe tener al menos 6 caracteres"
            triggerShake(); return
        }

        if modo == .registro {
            guard !nombreTrim.isEmpty else {
                errorMsg = "Ingresa tu nombre completo"
                triggerShake(); return
            }
            if DatabaseManager.shared.userExists(email: emailTrim) {
                errorMsg = "Este correo ya está registrado. Inicia sesión."
                triggerShake(); return
            }
            let _ = DatabaseManager.shared.registerUser(email: emailTrim, nombre: nombreTrim, password: password)
            appState.iniciarSesion(email: emailTrim, nombre: nombreTrim, cuentaNueva: true)

        } else {
            if let user = DatabaseManager.shared.loginUser(email: emailTrim, password: password) {
                appState.iniciarSesion(email: user.email, nombre: user.nombre)
            } else {
                errorMsg = "Correo o contraseña incorrectos"
                triggerShake(); return
            }
        }
        dismiss()
    }

    private func triggerShake() {
        withAnimation(.default.repeatCount(3, autoreverses: true).speed(4)) { shake = true }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { shake = false }
    }
}

// MARK: - Componentes de apoyo

struct AgroTextField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    var keyboard: UIKeyboardType = .default

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundColor(.agroGreen).frame(width: 20)
            TextField(placeholder, text: $text)
                .keyboardType(keyboard).autocapitalization(.none).font(.system(size: 15))
        }
        .padding(.horizontal, 16).padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.agroGreenBg.opacity(0.6))
                .overlay(RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.agroGreen.opacity(0.25), lineWidth: 1))
        )
    }
}

struct SocialButton: View {
    let icon: String; let label: String; let color: Color
    var body: some View {
        Button(action: {}) {
            HStack(spacing: 8) {
                Image(systemName: icon).foregroundColor(color)
                Text(label).font(.system(size: 14, weight: .semibold)).foregroundColor(.agroTextDark)
            }
            .frame(maxWidth: .infinity).padding(.vertical, 13)
            .background(
                RoundedRectangle(cornerRadius: 12).fill(Color.white)
                    .overlay(RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.22), lineWidth: 1))
                    .shadow(color: .black.opacity(0.04), radius: 4, x: 0, y: 2)
            )
        }
    }
}
