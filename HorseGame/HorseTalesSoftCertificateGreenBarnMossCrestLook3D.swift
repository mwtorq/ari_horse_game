import SceneKit
import UIKit

/// Soft HT SoftCertificateGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHLBlooms(on: root)
        addJHLStems(on: root)
        addJHLLeaves(on: root)
        addJHLBees(on: root)
        addJHLDew(on: root)
        addJHLGrass(on: root)
        addJHLButterfly(on: root)
        addJHLStone(on: root)
        addJHLSoil(on: root)
        addJHLCloth(on: root)
        addJHLBase(on: root)
        addJHLShadow(on: root)
        polishSoftCertificateGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHLStems(on root: SCNNode) {
        if root.childNode(withName: "htJHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHLBees(on root: SCNNode) {
        if root.childNode(withName: "htJHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHLDew(on root: SCNNode) {
        if root.childNode(withName: "htJHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHLStone(on root: SCNNode) {
        if root.childNode(withName: "htJHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHLBase(on root: SCNNode) {
        if root.childNode(withName: "htJHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCertificateGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
