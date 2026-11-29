import SceneKit
import UIKit

/// Soft HT SoftSemolinaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSemolinaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAELBlooms(on: root)
        addAELStems(on: root)
        addAELLeaves(on: root)
        addAELBees(on: root)
        addAELDew(on: root)
        addAELGrass(on: root)
        addAELButterfly(on: root)
        addAELStone(on: root)
        addAELSoil(on: root)
        addAELCloth(on: root)
        addAELBase(on: root)
        addAELShadow(on: root)
        polishSoftSemolinaRowMossCrestMaterials(on: root)
    }

    private static func addAELBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAELBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSemolinaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAELStems(on root: SCNNode) {
        if root.childNode(withName: "htAELStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSemolinaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAELLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAELLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSemolinaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAELBees(on root: SCNNode) {
        if root.childNode(withName: "htAELBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSemolinaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAELDew(on root: SCNNode) {
        if root.childNode(withName: "htAELDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSemolinaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAELGrass(on root: SCNNode) {
        if root.childNode(withName: "htAELGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSemolinaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAELButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAELButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSemolinaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAELStone(on root: SCNNode) {
        if root.childNode(withName: "htAELStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSemolinaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAELSoil(on root: SCNNode) {
        if root.childNode(withName: "htAELSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSemolinaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAELCloth(on root: SCNNode) {
        if root.childNode(withName: "htAELCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSemolinaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAELBase(on root: SCNNode) {
        if root.childNode(withName: "htAELBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSemolinaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAELShadow(on root: SCNNode) {
        if root.childNode(withName: "htAELShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAELShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSemolinaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSemolinaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
