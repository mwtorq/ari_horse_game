import SceneKit
import UIKit

/// Soft HT SoftCertificateBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHJBlooms(on: root)
        addJHJStems(on: root)
        addJHJLeaves(on: root)
        addJHJBees(on: root)
        addJHJDew(on: root)
        addJHJGrass(on: root)
        addJHJButterfly(on: root)
        addJHJStone(on: root)
        addJHJSoil(on: root)
        addJHJCloth(on: root)
        addJHJBase(on: root)
        addJHJShadow(on: root)
        polishSoftCertificateBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHJStems(on root: SCNNode) {
        if root.childNode(withName: "htJHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHJBees(on root: SCNNode) {
        if root.childNode(withName: "htJHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHJDew(on root: SCNNode) {
        if root.childNode(withName: "htJHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHJStone(on root: SCNNode) {
        if root.childNode(withName: "htJHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHJBase(on root: SCNNode) {
        if root.childNode(withName: "htJHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCertificateBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
