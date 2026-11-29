import SceneKit
import UIKit

/// Soft HT SoftCertificateBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHNBlooms(on: root)
        addJHNStems(on: root)
        addJHNLeaves(on: root)
        addJHNBees(on: root)
        addJHNDew(on: root)
        addJHNGrass(on: root)
        addJHNButterfly(on: root)
        addJHNStone(on: root)
        addJHNSoil(on: root)
        addJHNCloth(on: root)
        addJHNBase(on: root)
        addJHNShadow(on: root)
        polishSoftCertificateBagBarnMossCrestMaterials(on: root)
    }

    private static func addJHNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHNStems(on root: SCNNode) {
        if root.childNode(withName: "htJHNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHNBees(on root: SCNNode) {
        if root.childNode(withName: "htJHNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHNDew(on root: SCNNode) {
        if root.childNode(withName: "htJHNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHNStone(on root: SCNNode) {
        if root.childNode(withName: "htJHNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHNBase(on root: SCNNode) {
        if root.childNode(withName: "htJHNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCertificateBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
