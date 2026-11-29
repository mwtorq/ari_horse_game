import SceneKit
import UIKit

/// Soft HT Starfish accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesStarfishLook3D {

    static func applyAll(on root: SCNNode) {
        addStarBody(on: root)
        addStarArms(on: root)
        addStarSpots(on: root)
        addStarSand(on: root)
        addStarShells(on: root)
        addStarPebbles(on: root)
        addStarKelp(on: root)
        addStarBabies(on: root)
        addStarBubbles(on: root)
        addStarCloth(on: root)
        addStarBase(on: root)
        addStarShadow(on: root)
        polishStarfishMaterials(on: root)
    }

    private static func addStarBody(on root: SCNNode) {
        if root.childNode(withName: "htStarBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarBody"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.starfishBody()
        b.position = SCNVector3(p.x - 0.6, 0.06, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addStarArms(on root: SCNNode) {
        if root.childNode(withName: "htStarArms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarArms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let a = GeometryKit3D.starfishArm(index: i)
            a.position = SCNVector3(p.x - 0.6, 0.06, p.z + 0.3)
            a.eulerAngles.y = Float(i) * 1.256
            group.addChildNode(a)
        }
        root.addChildNode(group)
    }

    private static func addStarSpots(on root: SCNNode) {
        if root.childNode(withName: "htStarSpots", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarSpots"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let s = GeometryKit3D.starfishSpot(index: i)
            let ang = Float(i) * 1.256
            s.position = SCNVector3(p.x - 0.6 + cos(ang) * 0.08, 0.08, p.z + 0.3 + sin(ang) * 0.08)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addStarSand(on root: SCNNode) {
        if root.childNode(withName: "htStarSand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarSand"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.starfishSand()
        s.position = SCNVector3(p.x - 0.6, 0.02, p.z + 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addStarShells(on root: SCNNode) {
        if root.childNode(withName: "htStarShells", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarShells"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let s = GeometryKit3D.starfishShell(index: i)
            s.position = SCNVector3(p.x - 0.8 + Float(i) * 0.12, 0.06, p.z + 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addStarPebbles(on root: SCNNode) {
        if root.childNode(withName: "htStarPebbles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarPebbles"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let p2 = GeometryKit3D.starfishPebble(index: i)
            p2.position = SCNVector3(p.x - 0.75 + Float(i) * 0.1, 0.04, p.z + 0.2)
            group.addChildNode(p2)
        }
        root.addChildNode(group)
    }

    private static func addStarKelp(on root: SCNNode) {
        if root.childNode(withName: "htStarKelp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarKelp"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let k = GeometryKit3D.starfishKelp(index: i)
            k.position = SCNVector3(p.x - 0.45 + Float(i) * 0.1, 0.12, p.z + 0.2)
            group.addChildNode(k)
        }
        root.addChildNode(group)
    }

    private static func addStarBabies(on root: SCNNode) {
        if root.childNode(withName: "htStarBabies", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarBabies"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.starfishBaby(index: i)
            b.position = SCNVector3(p.x - 0.4 + Float(i) * 0.15, 0.05, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addStarBubbles(on root: SCNNode) {
        if root.childNode(withName: "htStarBubbles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarBubbles"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.starfishBubble(index: i)
            b.position = SCNVector3(p.x - 0.55 + Float(i) * 0.05, 0.15 + Float(i) * 0.04, p.z + 0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addStarCloth(on root: SCNNode) {
        if root.childNode(withName: "htStarCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.starfishCloth()
        c.position = SCNVector3(p.x - 0.6, 0.03, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addStarBase(on root: SCNNode) {
        if root.childNode(withName: "htStarBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.starfishBase()
        b.position = SCNVector3(p.x - 0.6, 0.01, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addStarShadow(on root: SCNNode) {
        if root.childNode(withName: "htStarShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStarShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.starfishShadow()
        sh.position = SCNVector3(p.x - 0.6, 0.005, p.z + 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishStarfishMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
