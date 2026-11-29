import SceneKit
import UIKit

/// Soft HT SoftLightHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLightHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYPBlooms(on: root)
        addBYPStems(on: root)
        addBYPLeaves(on: root)
        addBYPBees(on: root)
        addBYPDew(on: root)
        addBYPGrass(on: root)
        addBYPButterfly(on: root)
        addBYPStone(on: root)
        addBYPSoil(on: root)
        addBYPCloth(on: root)
        addBYPBase(on: root)
        addBYPShadow(on: root)
        polishSoftLightHarnessMossCrestMaterials(on: root)
    }

    private static func addBYPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLightHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYPStems(on root: SCNNode) {
        if root.childNode(withName: "htBYPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLightHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLightHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYPBees(on root: SCNNode) {
        if root.childNode(withName: "htBYPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLightHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYPDew(on root: SCNNode) {
        if root.childNode(withName: "htBYPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLightHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLightHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLightHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYPStone(on root: SCNNode) {
        if root.childNode(withName: "htBYPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLightHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLightHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLightHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYPBase(on root: SCNNode) {
        if root.childNode(withName: "htBYPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLightHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLightHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLightHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
