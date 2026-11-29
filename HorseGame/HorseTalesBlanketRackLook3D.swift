import SceneKit
import UIKit

/// Soft HT blanketrack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesBlanketRackLook3D {

    static func applyAll(on root: SCNNode) {
        addPosts(on: root)
        addRails(on: root)
        addFolds(on: root)
        addPads(on: root)
        addCooler(on: root)
        addClips(on: root)
        addTray(on: root)
        addBrush(on: root)
        addPlate(on: root)
        addMat(on: root)
        addRolls(on: root)
        addShadow(on: root)
        polishBlanketRackMaterials(on: root)
    

    }
    private static func addPosts(on root: SCNNode) {
        if root.childNode(withName: "htBlanketPosts", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketPosts"
        let p = WorldCoords3D.place(.garyTack)
        let posts = GeometryKit3D.blanketRackPosts()
        posts.position = SCNVector3(p.x - 1.5, 0, p.z + 1.5)
        group.addChildNode(posts)
        root.addChildNode(group)
    

    }
    private static func addRails(on root: SCNNode) {
        if root.childNode(withName: "htBlanketRails", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketRails"
        let p = WorldCoords3D.place(.garyTack)
        let rails = GeometryKit3D.blanketRackRails()
        rails.position = SCNVector3(p.x - 1.5, 0, p.z + 1.5)
        group.addChildNode(rails)
        root.addChildNode(group)
    

    }
    private static func addFolds(on root: SCNNode) {
        if root.childNode(withName: "htBlanketFolds", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketFolds"
        let p = WorldCoords3D.place(.garyTack)
        for i in 0..<4 {
            let f = GeometryKit3D.blanketFold(index: i)
            f.position = SCNVector3(p.x - 1.5, 0.5 + Float(i % 3) * 0.35, p.z + 1.5)
            f.eulerAngles.y = Float(i) * 0.05
            group.addChildNode(f)
        }
        root.addChildNode(group)
    

    }
    private static func addPads(on root: SCNNode) {
        if root.childNode(withName: "htBlanketPads", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketPads"
        let p = WorldCoords3D.place(.garyTack)
        for i in 0..<2 {
            let pad = GeometryKit3D.blanketSaddlePad(index: i)
            pad.position = SCNVector3(p.x - 1.5, 0.85 + Float(i) * 0.1, p.z + 1.55)
            group.addChildNode(pad)
        }
        root.addChildNode(group)
    

    }
    private static func addCooler(on root: SCNNode) {
        if root.childNode(withName: "htBlanketCooler", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketCooler"
        let p = WorldCoords3D.place(.garyTack)
        let c = GeometryKit3D.blanketCoolerSheet()
        c.position = SCNVector3(p.x - 1.5, 1.2, p.z + 1.5)
        group.addChildNode(c)
        root.addChildNode(group)
    

    }
    private static func addClips(on root: SCNNode) {
        if root.childNode(withName: "htBlanketClips", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketClips"
        let p = WorldCoords3D.place(.garyTack)
        for i in 0..<3 {
            let c = GeometryKit3D.blanketClip(index: i)
            c.position = SCNVector3(p.x - 2.0 + Float(i) * 0.5, 0.55 + Float(i) * 0.35, p.z + 1.45)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    

    }
    private static func addTray(on root: SCNNode) {
        if root.childNode(withName: "htBlanketTray", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketTray"
        let p = WorldCoords3D.place(.garyTack)
        let t = GeometryKit3D.blanketBootTray()
        t.position = SCNVector3(p.x - 2.2, 0, p.z + 1.5)
        group.addChildNode(t)
        root.addChildNode(group)
    

    }
    private static func addBrush(on root: SCNNode) {
        if root.childNode(withName: "htBlanketBrush", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketBrush"
        let p = WorldCoords3D.place(.garyTack)
        let b = GeometryKit3D.blanketBrushHook()
        b.position = SCNVector3(p.x - 0.9, 0.9, p.z + 1.4)
        group.addChildNode(b)
        root.addChildNode(group)
    

    }
    private static func addPlate(on root: SCNNode) {
        if root.childNode(withName: "htBlanketPlate", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketPlate"
        let p = WorldCoords3D.place(.garyTack)
        let pl = GeometryKit3D.blanketNamePlate()
        pl.position = SCNVector3(p.x - 1.5, 1.45, p.z + 1.4)
        group.addChildNode(pl)
        root.addChildNode(group)
    

    }
    private static func addMat(on root: SCNNode) {
        if root.childNode(withName: "htBlanketMat", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketMat"
        let p = WorldCoords3D.place(.garyTack)
        let m = GeometryKit3D.blanketFloorMat()
        m.position = SCNVector3(p.x - 1.5, 0, p.z + 1.5)
        group.addChildNode(m)
        root.addChildNode(group)
    

    }
    private static func addRolls(on root: SCNNode) {
        if root.childNode(withName: "htBlanketRolls", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketRolls"
        let p = WorldCoords3D.place(.garyTack)
        for i in 0..<2 {
            let r = GeometryKit3D.blanketSpareRoll(index: i)
            r.position = SCNVector3(p.x - 0.8, 0.1 + Float(i) * 0.2, p.z + 1.8)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    

    }
    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlanketShadow", recursively: false) != nil { return }
        let group = SCNNode()
        group.name = "htBlanketShadow"
        let p = WorldCoords3D.place(.garyTack)
        let s = GeometryKit3D.blanketRackShadow()
        s.position = SCNVector3(p.x - 1.5, 0.01, p.z + 1.5)
        group.addChildNode(s)
        root.addChildNode(group)
    

    }
    private static func polishBlanketRackMaterials(on root: SCNNode) {
        let names: Set<String> = [
            "htBlanketPosts",
            "htBlanketRails",
            "htBlanketFolds",
            "htBlanketPads",
            "htBlanketCooler",
            "htBlanketClips",
            "htBlanketTray",
            "htBlanketBrush",
            "htBlanketPlate",
            "htBlanketMat",
            "htBlanketRolls",
            "htBlanketShadow",
        ]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, names.contains(n) || n.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            if let m = node.geometry?.firstMaterial {
                m.roughness.contents = NSNumber(value: max((m.roughness.contents as? NSNumber)?.doubleValue ?? 0.75, 0.55))
            }
        }
    }
}
