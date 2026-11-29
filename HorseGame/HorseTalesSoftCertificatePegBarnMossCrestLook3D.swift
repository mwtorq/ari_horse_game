import SceneKit
import UIKit

/// Soft HT SoftCertificatePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificatePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHWBlooms(on: root)
        addJHWStems(on: root)
        addJHWLeaves(on: root)
        addJHWBees(on: root)
        addJHWDew(on: root)
        addJHWGrass(on: root)
        addJHWButterfly(on: root)
        addJHWStone(on: root)
        addJHWSoil(on: root)
        addJHWCloth(on: root)
        addJHWBase(on: root)
        addJHWShadow(on: root)
        polishSoftCertificatePegBarnMossCrestMaterials(on: root)
    }

    private static func addJHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificatePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHWStems(on root: SCNNode) {
        if root.childNode(withName: "htJHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificatePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificatePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHWBees(on root: SCNNode) {
        if root.childNode(withName: "htJHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificatePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHWDew(on root: SCNNode) {
        if root.childNode(withName: "htJHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificatePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificatePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificatePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHWStone(on root: SCNNode) {
        if root.childNode(withName: "htJHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificatePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificatePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificatePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHWBase(on root: SCNNode) {
        if root.childNode(withName: "htJHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificatePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCertificatePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificatePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
