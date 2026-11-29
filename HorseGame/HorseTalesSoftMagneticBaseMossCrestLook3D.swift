import SceneKit
import UIKit

/// Soft HT SoftMagneticBaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagneticBaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFPBlooms(on: root)
        addEFPStems(on: root)
        addEFPLeaves(on: root)
        addEFPBees(on: root)
        addEFPDew(on: root)
        addEFPGrass(on: root)
        addEFPButterfly(on: root)
        addEFPStone(on: root)
        addEFPSoil(on: root)
        addEFPCloth(on: root)
        addEFPBase(on: root)
        addEFPShadow(on: root)
        polishSoftMagneticBaseMossCrestMaterials(on: root)
    }

    private static func addEFPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagneticBaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFPStems(on root: SCNNode) {
        if root.childNode(withName: "htEFPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagneticBaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagneticBaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFPBees(on root: SCNNode) {
        if root.childNode(withName: "htEFPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagneticBaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFPDew(on root: SCNNode) {
        if root.childNode(withName: "htEFPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagneticBaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagneticBaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagneticBaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFPStone(on root: SCNNode) {
        if root.childNode(withName: "htEFPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagneticBaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMagneticBaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMagneticBaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFPBase(on root: SCNNode) {
        if root.childNode(withName: "htEFPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMagneticBaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMagneticBaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagneticBaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
