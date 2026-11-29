import SceneKit
import UIKit

/// Soft HT SoftCertificateHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHMBlooms(on: root)
        addJHMStems(on: root)
        addJHMLeaves(on: root)
        addJHMBees(on: root)
        addJHMDew(on: root)
        addJHMGrass(on: root)
        addJHMButterfly(on: root)
        addJHMStone(on: root)
        addJHMSoil(on: root)
        addJHMCloth(on: root)
        addJHMBase(on: root)
        addJHMShadow(on: root)
        polishSoftCertificateHookBarnMossCrestMaterials(on: root)
    }

    private static func addJHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHMStems(on root: SCNNode) {
        if root.childNode(withName: "htJHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHMBees(on root: SCNNode) {
        if root.childNode(withName: "htJHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHMDew(on root: SCNNode) {
        if root.childNode(withName: "htJHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHMStone(on root: SCNNode) {
        if root.childNode(withName: "htJHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificateHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificateHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHMBase(on root: SCNNode) {
        if root.childNode(withName: "htJHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificateHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificateHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
