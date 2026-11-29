import SceneKit
import UIKit

/// Soft HT SoftHairbrushHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHairbrushHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZABlooms(on: root)
        addDZAStems(on: root)
        addDZALeaves(on: root)
        addDZABees(on: root)
        addDZADew(on: root)
        addDZAGrass(on: root)
        addDZAButterfly(on: root)
        addDZAStone(on: root)
        addDZASoil(on: root)
        addDZACloth(on: root)
        addDZABase(on: root)
        addDZAShadow(on: root)
        polishSoftHairbrushHookMossCrestMaterials(on: root)
    }

    private static func addDZABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHairbrushHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZAStems(on root: SCNNode) {
        if root.childNode(withName: "htDZAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHairbrushHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHairbrushHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZABees(on root: SCNNode) {
        if root.childNode(withName: "htDZABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHairbrushHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZADew(on root: SCNNode) {
        if root.childNode(withName: "htDZADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHairbrushHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHairbrushHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHairbrushHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZAStone(on root: SCNNode) {
        if root.childNode(withName: "htDZAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHairbrushHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZASoil(on root: SCNNode) {
        if root.childNode(withName: "htDZASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHairbrushHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZACloth(on root: SCNNode) {
        if root.childNode(withName: "htDZACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHairbrushHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZABase(on root: SCNNode) {
        if root.childNode(withName: "htDZABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHairbrushHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHairbrushHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHairbrushHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
