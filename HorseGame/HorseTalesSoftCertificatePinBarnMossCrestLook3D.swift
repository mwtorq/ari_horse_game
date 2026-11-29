import SceneKit
import UIKit

/// Soft HT SoftCertificatePinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificatePinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIJBlooms(on: root)
        addJIJStems(on: root)
        addJIJLeaves(on: root)
        addJIJBees(on: root)
        addJIJDew(on: root)
        addJIJGrass(on: root)
        addJIJButterfly(on: root)
        addJIJStone(on: root)
        addJIJSoil(on: root)
        addJIJCloth(on: root)
        addJIJBase(on: root)
        addJIJShadow(on: root)
        polishSoftCertificatePinBarnMossCrestMaterials(on: root)
    }

    private static func addJIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificatePinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIJStems(on root: SCNNode) {
        if root.childNode(withName: "htJIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificatePinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificatePinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIJBees(on root: SCNNode) {
        if root.childNode(withName: "htJIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificatePinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIJDew(on root: SCNNode) {
        if root.childNode(withName: "htJIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificatePinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificatePinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificatePinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIJStone(on root: SCNNode) {
        if root.childNode(withName: "htJIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificatePinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificatePinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificatePinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIJBase(on root: SCNNode) {
        if root.childNode(withName: "htJIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificatePinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCertificatePinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificatePinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
