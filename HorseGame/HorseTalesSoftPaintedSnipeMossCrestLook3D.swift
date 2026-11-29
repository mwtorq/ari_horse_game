import SceneKit
import UIKit

/// Soft HT SoftPaintedSnipeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintedSnipeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMPBlooms(on: root)
        addBMPStems(on: root)
        addBMPLeaves(on: root)
        addBMPBees(on: root)
        addBMPDew(on: root)
        addBMPGrass(on: root)
        addBMPButterfly(on: root)
        addBMPStone(on: root)
        addBMPSoil(on: root)
        addBMPCloth(on: root)
        addBMPBase(on: root)
        addBMPShadow(on: root)
        polishSoftPaintedSnipeMossCrestMaterials(on: root)
    }

    private static func addBMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintedSnipeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMPStems(on root: SCNNode) {
        if root.childNode(withName: "htBMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintedSnipeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintedSnipeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMPBees(on root: SCNNode) {
        if root.childNode(withName: "htBMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintedSnipeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMPDew(on root: SCNNode) {
        if root.childNode(withName: "htBMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintedSnipeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintedSnipeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintedSnipeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMPStone(on root: SCNNode) {
        if root.childNode(withName: "htBMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintedSnipeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintedSnipeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintedSnipeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMPBase(on root: SCNNode) {
        if root.childNode(withName: "htBMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintedSnipeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaintedSnipeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintedSnipeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
