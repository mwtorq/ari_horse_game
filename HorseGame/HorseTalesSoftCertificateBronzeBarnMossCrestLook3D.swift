import SceneKit
import UIKit

/// Soft HT SoftCertificateBronzeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateBronzeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHIBlooms(on: root)
        addJHIStems(on: root)
        addJHILeaves(on: root)
        addJHIBees(on: root)
        addJHIDew(on: root)
        addJHIGrass(on: root)
        addJHIButterfly(on: root)
        addJHIStone(on: root)
        addJHISoil(on: root)
        addJHICloth(on: root)
        addJHIBase(on: root)
        addJHIShadow(on: root)
        polishSoftCertificateBronzeBarnMossCrestMaterials(on: root)
    }

    private static func addJHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateBronzeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHIStems(on root: SCNNode) {
        if root.childNode(withName: "htJHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateBronzeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateBronzeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHIBees(on root: SCNNode) {
        if root.childNode(withName: "htJHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateBronzeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHIDew(on root: SCNNode) {
        if root.childNode(withName: "htJHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateBronzeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateBronzeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateBronzeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHIStone(on root: SCNNode) {
        if root.childNode(withName: "htJHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateBronzeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHISoil(on root: SCNNode) {
        if root.childNode(withName: "htJHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateBronzeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHICloth(on root: SCNNode) {
        if root.childNode(withName: "htJHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateBronzeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHIBase(on root: SCNNode) {
        if root.childNode(withName: "htJHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateBronzeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCertificateBronzeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateBronzeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
