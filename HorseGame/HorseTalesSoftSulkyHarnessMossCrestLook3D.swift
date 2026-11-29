import SceneKit
import UIKit

/// Soft HT SoftSulkyHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSulkyHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZABlooms(on: root)
        addBZAStems(on: root)
        addBZALeaves(on: root)
        addBZABees(on: root)
        addBZADew(on: root)
        addBZAGrass(on: root)
        addBZAButterfly(on: root)
        addBZAStone(on: root)
        addBZASoil(on: root)
        addBZACloth(on: root)
        addBZABase(on: root)
        addBZAShadow(on: root)
        polishSoftSulkyHarnessMossCrestMaterials(on: root)
    }

    private static func addBZABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSulkyHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZAStems(on root: SCNNode) {
        if root.childNode(withName: "htBZAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSulkyHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSulkyHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZABees(on root: SCNNode) {
        if root.childNode(withName: "htBZABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSulkyHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZADew(on root: SCNNode) {
        if root.childNode(withName: "htBZADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSulkyHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSulkyHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSulkyHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZAStone(on root: SCNNode) {
        if root.childNode(withName: "htBZAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSulkyHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZASoil(on root: SCNNode) {
        if root.childNode(withName: "htBZASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSulkyHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZACloth(on root: SCNNode) {
        if root.childNode(withName: "htBZACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSulkyHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZABase(on root: SCNNode) {
        if root.childNode(withName: "htBZABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSulkyHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSulkyHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSulkyHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
