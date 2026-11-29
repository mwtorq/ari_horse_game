import SceneKit
import UIKit

/// Soft HT SoftHotCocoaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHotCocoaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYyjBlooms(on: root)
        addYyjStems(on: root)
        addYyjLeaves(on: root)
        addYyjBees(on: root)
        addYyjDew(on: root)
        addYyjGrass(on: root)
        addYyjButterfly(on: root)
        addYyjStone(on: root)
        addYyjSoil(on: root)
        addYyjCloth(on: root)
        addYyjBase(on: root)
        addYyjShadow(on: root)
        polishSoftHotCocoaMossCrestMaterials(on: root)
    }

    private static func addYyjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYyjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHotCocoaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYyjStems(on root: SCNNode) {
        if root.childNode(withName: "htYyjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHotCocoaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYyjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYyjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHotCocoaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYyjBees(on root: SCNNode) {
        if root.childNode(withName: "htYyjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHotCocoaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYyjDew(on root: SCNNode) {
        if root.childNode(withName: "htYyjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHotCocoaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYyjGrass(on root: SCNNode) {
        if root.childNode(withName: "htYyjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHotCocoaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYyjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYyjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHotCocoaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYyjStone(on root: SCNNode) {
        if root.childNode(withName: "htYyjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHotCocoaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYyjSoil(on root: SCNNode) {
        if root.childNode(withName: "htYyjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHotCocoaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYyjCloth(on root: SCNNode) {
        if root.childNode(withName: "htYyjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHotCocoaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYyjBase(on root: SCNNode) {
        if root.childNode(withName: "htYyjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHotCocoaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYyjShadow(on root: SCNNode) {
        if root.childNode(withName: "htYyjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYyjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHotCocoaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHotCocoaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
