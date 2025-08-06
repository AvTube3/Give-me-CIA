function love.load()
    etat = "accueil"
    message = {}
    choix = ""
    setEtat(etat)
end

function setEtat(nvEtat)
    etat = nvEtat
    message = {}
    if etat == "accueil" then
        message = {
            "Bienvenue à l'aéroport international AirBOURGET !",
            "Tu es ici pour une visite spéciale.",
            "Où veux-tu aller ?",
            "1. La tour de contrôle",
            "2. Le terminal passagers",
            "3. Le tarmac"
        }

    elseif etat == "tour" then
        message = {
            "👨‍✈️ Tour de contrôle",
            "1. Autoriser un avion à atterrir",
            "2. Observer les radars"
        }

    elseif etat == "terminal" then
        message = {
            "🧳 Terminal passagers",
            "1. Passer les contrôles de sécurité",
            "2. Aller à la salle d'embarquement"
        }

    elseif etat == "tarmac" then
        message = {
            "🚧 Tarmac",
            "1. Faire le plein d’un avion",
            "2. Observer le chargement des bagages"
        }

    elseif etat == "fin" then
        message = {
            "👏 Fin de la visite !",
            "Appuie sur A pour recommencer."
        }
    end
end

function love.draw()
    love.graphics.setColor(255, 255, 255)
    for i, ligne in ipairs(message) do
        love.graphics.print(ligne, 10, 10 + i * 15)
    end
end

function love.keypressed(key)
    if etat == "accueil" then
        if key == "1" then setEtat("tour")
        elseif key == "2" then setEtat("terminal")
        elseif key == "3" then setEtat("tarmac") end

    elseif etat == "tour" then
        if key == "1" then message = {"🛬 Un avion vient d’atterrir en toute sécurité. Bravo !"}
        elseif key == "2" then message = {"📡 Tu observes les radars. Plein de petits points verts !"} end
        etat = "fin"

    elseif etat == "terminal" then
        if key == "1" then message = {"🔍 Tu passes les contrôles sans problème."}
        elseif key == "2" then message = {"🛫 Un avion embarque pour New York. Quelle ambiance !"} end
        etat = "fin"

    elseif etat == "tarmac" then
        if key == "1" then message = {"⛽ Tu fais le plein d’un Airbus A320. Il est prêt !"}
        elseif key == "2" then message = {"🎒 Tu vois les valises chargées dans la soute."} end
        etat = "fin"

    elseif etat == "fin" and key == "a" then
        setEtat("accueil")
    end
end