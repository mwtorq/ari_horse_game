import SceneKit
import UIKit

/// Soft HT SoftCertificateCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJICBlooms(on: root)
        addJICStems(on: root)
        addJICLeaves(on: root)
        addJICBees(on: root)
        addJICDew(on: root)
        addJICGrass(on: root)
        addJICButterfly(on: root)
        addJICStone(on: root)
        addJICSoil(on: root)
        addJICCloth(on: root)
        addJICBase(on: root)
        addJICShadow(on: root)
        polishSoftCertificateCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJICStems(on root: SCNNode) {
        if root.childNode(withName: "htJICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJICBees(on root: SCNNode) {
        if root.childNode(withName: "htJICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJICDew(on root: SCNNode) {
        if root.childNode(withName: "htJICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJICGrass(on root: SCNNode) {
        if root.childNode(withName: "htJICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJICStone(on root: SCNNode) {
        if root.childNode(withName: "htJICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJICSoil(on root: SCNNode) {
        if root.childNode(withName: "htJICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJICCloth(on root: SCNNode) {
        if root.childNode(withName: "htJICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJICBase(on root: SCNNode) {
        if root.childNode(withName: "htJICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJICShadow(on root: SCNNode) {
        if root.childNode(withName: "htJICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJICShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
