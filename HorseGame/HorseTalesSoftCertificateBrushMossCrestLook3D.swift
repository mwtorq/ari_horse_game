import SceneKit
import UIKit

/// Soft HT SoftCertificateBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCertificateBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHOBlooms(on: root)
        addJHOStems(on: root)
        addJHOLeaves(on: root)
        addJHOBees(on: root)
        addJHODew(on: root)
        addJHOGrass(on: root)
        addJHOButterfly(on: root)
        addJHOStone(on: root)
        addJHOSoil(on: root)
        addJHOCloth(on: root)
        addJHOBase(on: root)
        addJHOShadow(on: root)
        polishSoftCertificateBrushMossCrestMaterials(on: root)
    }

    private static func addJHOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCertificateBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHOStems(on root: SCNNode) {
        if root.childNode(withName: "htJHOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCertificateBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCertificateBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHOBees(on root: SCNNode) {
        if root.childNode(withName: "htJHOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCertificateBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHODew(on root: SCNNode) {
        if root.childNode(withName: "htJHODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCertificateBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCertificateBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCertificateBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHOStone(on root: SCNNode) {
        if root.childNode(withName: "htJHOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCertificateBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHOBase(on root: SCNNode) {
        if root.childNode(withName: "htJHOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCertificateBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCertificateBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
