import SceneKit
import UIKit

/// Soft HT SoftCertificateSealMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateSealMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIDBlooms(on: root)
        addJIDStems(on: root)
        addJIDLeaves(on: root)
        addJIDBees(on: root)
        addJIDDew(on: root)
        addJIDGrass(on: root)
        addJIDButterfly(on: root)
        addJIDStone(on: root)
        addJIDSoil(on: root)
        addJIDCloth(on: root)
        addJIDBase(on: root)
        addJIDShadow(on: root)
        polishSoftCertificateSealMossCrestMaterials(on: root)
    }

    private static func addJIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateSealMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIDStems(on root: SCNNode) {
        if root.childNode(withName: "htJIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateSealMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateSealMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIDBees(on root: SCNNode) {
        if root.childNode(withName: "htJIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateSealMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIDDew(on root: SCNNode) {
        if root.childNode(withName: "htJIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateSealMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateSealMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateSealMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIDStone(on root: SCNNode) {
        if root.childNode(withName: "htJIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateSealMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateSealMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateSealMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIDBase(on root: SCNNode) {
        if root.childNode(withName: "htJIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateSealMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateSealMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateSealMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
