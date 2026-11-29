import SceneKit
import UIKit

/// Soft HT SoftCertificateStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJILBlooms(on: root)
        addJILStems(on: root)
        addJILLeaves(on: root)
        addJILBees(on: root)
        addJILDew(on: root)
        addJILGrass(on: root)
        addJILButterfly(on: root)
        addJILStone(on: root)
        addJILSoil(on: root)
        addJILCloth(on: root)
        addJILBase(on: root)
        addJILShadow(on: root)
        polishSoftCertificateStandBarnMossCrestMaterials(on: root)
    }

    private static func addJILBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJILBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJILStems(on root: SCNNode) {
        if root.childNode(withName: "htJILStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJILLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJILLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJILBees(on root: SCNNode) {
        if root.childNode(withName: "htJILBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJILDew(on root: SCNNode) {
        if root.childNode(withName: "htJILDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJILGrass(on root: SCNNode) {
        if root.childNode(withName: "htJILGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJILButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJILButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJILStone(on root: SCNNode) {
        if root.childNode(withName: "htJILStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJILSoil(on root: SCNNode) {
        if root.childNode(withName: "htJILSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJILCloth(on root: SCNNode) {
        if root.childNode(withName: "htJILCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJILBase(on root: SCNNode) {
        if root.childNode(withName: "htJILBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJILShadow(on root: SCNNode) {
        if root.childNode(withName: "htJILShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJILShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCertificateStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
