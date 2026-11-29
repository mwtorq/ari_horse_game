import SceneKit
import UIKit

/// Soft HT picnic accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPicnicLook3D {

    static func applyAll(on root: SCNNode) {
        addBlanket(on: root)
        addBasket(on: root)
        addPlates(on: root)
        addJug(on: root)
        addCushions(on: root)
        addFruitBowl(on: root)
        addUmbrella(on: root)
        addLantern(on: root)
        addCooler(on: root)
        addCutlery(on: root)
        addBreadBoard(on: root)
        addWineGlasses(on: root)
        polishPicnicMaterials(on: root)
    }

    private static func addBlanket(on root: SCNNode) {
        if root.childNode(withName: "htPicnicBlanket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicBlanket"
        let p = WorldCoords3D.place(.lawn)
        let blanket = GeometryKit3D.picnicBlanket()
        blanket.position = SCNVector3(p.x - 3.0, 0.02, p.z + 2.0)
        group.addChildNode(blanket)
        root.addChildNode(group)
    }

    private static func addBasket(on root: SCNNode) {
        if root.childNode(withName: "htPicnicBasket", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicBasket"
        let p = WorldCoords3D.place(.lawn)
        let basket = GeometryKit3D.picnicBasket()
        basket.position = SCNVector3(p.x - 2.5, 0, p.z + 2.3)
        group.addChildNode(basket)
        root.addChildNode(group)
    }

    private static func addPlates(on root: SCNNode) {
        if root.childNode(withName: "htPicnicPlates", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicPlates"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let plate = GeometryKit3D.picnicPlate(index: i)
            plate.position = SCNVector3(p.x - 3.2 + Float(i) * 0.35, 0.05, p.z + 1.7)
            group.addChildNode(plate)
        }
        root.addChildNode(group)
    }

    private static func addJug(on root: SCNNode) {
        if root.childNode(withName: "htPicnicJug", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicJug"
        let p = WorldCoords3D.place(.lawn)
        let jug = GeometryKit3D.picnicJug()
        jug.position = SCNVector3(p.x - 2.2, 0, p.z + 1.8)
        group.addChildNode(jug)
        root.addChildNode(group)
    }

    private static func addCushions(on root: SCNNode) {
        if root.childNode(withName: "htPicnicCushions", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicCushions"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let c = GeometryKit3D.picnicCushion(index: i)
            c.position = SCNVector3(p.x - 3.5 + Float(i) * 0.8, 0.05, p.z + 2.5)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addFruitBowl(on root: SCNNode) {
        if root.childNode(withName: "htPicnicFruit", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicFruit"
        let p = WorldCoords3D.place(.lawn)
        let bowl = GeometryKit3D.picnicFruitBowl()
        bowl.position = SCNVector3(p.x - 2.8, 0.05, p.z + 1.5)
        group.addChildNode(bowl)
        root.addChildNode(group)
    }

    private static func addUmbrella(on root: SCNNode) {
        if root.childNode(withName: "htPicnicUmbrella", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicUmbrella"
        let p = WorldCoords3D.place(.lawn)
        let umb = GeometryKit3D.picnicUmbrella()
        umb.position = SCNVector3(p.x - 3.0, 0, p.z + 2.0)
        group.addChildNode(umb)
        root.addChildNode(group)
    }

    private static func addLantern(on root: SCNNode) {
        if root.childNode(withName: "htPicnicLantern", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicLantern"
        let p = WorldCoords3D.place(.lawn)
        let lan = GeometryKit3D.picnicLantern()
        lan.position = SCNVector3(p.x - 2.0, 0, p.z + 2.5)
        group.addChildNode(lan)
        root.addChildNode(group)
    }

    private static func addCooler(on root: SCNNode) {
        if root.childNode(withName: "htPicnicCooler", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicCooler"
        let p = WorldCoords3D.place(.lawn)
        let cooler = GeometryKit3D.picnicCooler()
        cooler.position = SCNVector3(p.x - 1.8, 0, p.z + 1.8)
        group.addChildNode(cooler)
        root.addChildNode(group)
    }

    private static func addCutlery(on root: SCNNode) {
        if root.childNode(withName: "htPicnicCutlery", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicCutlery"
        let p = WorldCoords3D.place(.lawn)
        let cut = GeometryKit3D.picnicCutleryRoll()
        cut.position = SCNVector3(p.x - 3.3, 0.05, p.z + 1.9)
        group.addChildNode(cut)
        root.addChildNode(group)
    }

    private static func addBreadBoard(on root: SCNNode) {
        if root.childNode(withName: "htPicnicBread", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicBread"
        let p = WorldCoords3D.place(.lawn)
        let bread = GeometryKit3D.picnicBreadBoard()
        bread.position = SCNVector3(p.x - 2.6, 0.05, p.z + 1.4)
        group.addChildNode(bread)
        root.addChildNode(group)
    }

    private static func addWineGlasses(on root: SCNNode) {
        if root.childNode(withName: "htPicnicGlasses", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htPicnicGlasses"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let g = GeometryKit3D.picnicWineGlass(index: i)
            g.position = SCNVector3(p.x - 2.4 + Float(i) * 0.2, 0.05, p.z + 1.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func polishPicnicMaterials(on root: SCNNode) {
        let names = [
            "htPicnicBlanket", "htPicnicBasket", "htPicnicPlates", "htPicnicJug",
            "htPicnicCushions", "htPicnicFruit", "htPicnicUmbrella", "htPicnicLantern",
            "htPicnicCooler", "htPicnicCutlery", "htPicnicBread", "htPicnicGlasses",
        ]
        for name in names {
            guard let node = root.childNode(withName: name, recursively: false) else { continue }
            node.enumerateChildNodes { child, _ in
                guard let geo = child.geometry else { return }
                for mat in geo.materials {
                    mat.roughness.contents = NSNumber(value: 0.88)
                    mat.metalness.contents = NSNumber(value: 0.05)
                }
            }
        }
    }
}
