import SceneKit
import UIKit

/// Soft HT SoftBoreGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoreGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFRBlooms(on: root)
        addEFRStems(on: root)
        addEFRLeaves(on: root)
        addEFRBees(on: root)
        addEFRDew(on: root)
        addEFRGrass(on: root)
        addEFRButterfly(on: root)
        addEFRStone(on: root)
        addEFRSoil(on: root)
        addEFRCloth(on: root)
        addEFRBase(on: root)
        addEFRShadow(on: root)
        polishSoftBoreGaugeMossCrestMaterials(on: root)
    }

    private static func addEFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoreGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFRStems(on root: SCNNode) {
        if root.childNode(withName: "htEFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoreGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoreGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFRBees(on root: SCNNode) {
        if root.childNode(withName: "htEFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoreGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFRDew(on root: SCNNode) {
        if root.childNode(withName: "htEFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoreGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoreGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoreGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFRStone(on root: SCNNode) {
        if root.childNode(withName: "htEFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoreGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoreGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoreGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFRBase(on root: SCNNode) {
        if root.childNode(withName: "htEFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoreGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBoreGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoreGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
