import SceneKit
import UIKit

/// Soft HT SoftSashWhiteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashWhiteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISPBlooms(on: root)
        addISPStems(on: root)
        addISPLeaves(on: root)
        addISPBees(on: root)
        addISPDew(on: root)
        addISPGrass(on: root)
        addISPButterfly(on: root)
        addISPStone(on: root)
        addISPSoil(on: root)
        addISPCloth(on: root)
        addISPBase(on: root)
        addISPShadow(on: root)
        polishSoftSashWhiteBarnMossCrestMaterials(on: root)
    }

    private static func addISPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashWhiteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISPStems(on root: SCNNode) {
        if root.childNode(withName: "htISPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashWhiteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashWhiteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISPBees(on root: SCNNode) {
        if root.childNode(withName: "htISPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashWhiteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISPDew(on root: SCNNode) {
        if root.childNode(withName: "htISPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashWhiteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISPGrass(on root: SCNNode) {
        if root.childNode(withName: "htISPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashWhiteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashWhiteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISPStone(on root: SCNNode) {
        if root.childNode(withName: "htISPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashWhiteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISPSoil(on root: SCNNode) {
        if root.childNode(withName: "htISPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSashWhiteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISPCloth(on root: SCNNode) {
        if root.childNode(withName: "htISPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSashWhiteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISPBase(on root: SCNNode) {
        if root.childNode(withName: "htISPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSashWhiteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISPShadow(on root: SCNNode) {
        if root.childNode(withName: "htISPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSashWhiteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashWhiteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
