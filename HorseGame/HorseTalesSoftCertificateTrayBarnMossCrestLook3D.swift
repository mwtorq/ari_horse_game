import SceneKit
import UIKit

/// Soft HT SoftCertificateTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIKBlooms(on: root)
        addJIKStems(on: root)
        addJIKLeaves(on: root)
        addJIKBees(on: root)
        addJIKDew(on: root)
        addJIKGrass(on: root)
        addJIKButterfly(on: root)
        addJIKStone(on: root)
        addJIKSoil(on: root)
        addJIKCloth(on: root)
        addJIKBase(on: root)
        addJIKShadow(on: root)
        polishSoftCertificateTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJIKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIKStems(on root: SCNNode) {
        if root.childNode(withName: "htJIKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIKBees(on root: SCNNode) {
        if root.childNode(withName: "htJIKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIKDew(on root: SCNNode) {
        if root.childNode(withName: "htJIKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIKGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIKStone(on root: SCNNode) {
        if root.childNode(withName: "htJIKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIKSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIKCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIKBase(on root: SCNNode) {
        if root.childNode(withName: "htJIKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIKShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCertificateTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
