import SceneKit
import UIKit

/// Soft HT SoftCertificateTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHSBlooms(on: root)
        addJHSStems(on: root)
        addJHSLeaves(on: root)
        addJHSBees(on: root)
        addJHSDew(on: root)
        addJHSGrass(on: root)
        addJHSButterfly(on: root)
        addJHSStone(on: root)
        addJHSSoil(on: root)
        addJHSCloth(on: root)
        addJHSBase(on: root)
        addJHSShadow(on: root)
        polishSoftCertificateTagBarnMossCrestMaterials(on: root)
    }

    private static func addJHSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHSStems(on root: SCNNode) {
        if root.childNode(withName: "htJHSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHSBees(on root: SCNNode) {
        if root.childNode(withName: "htJHSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHSDew(on root: SCNNode) {
        if root.childNode(withName: "htJHSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHSStone(on root: SCNNode) {
        if root.childNode(withName: "htJHSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHSBase(on root: SCNNode) {
        if root.childNode(withName: "htJHSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
