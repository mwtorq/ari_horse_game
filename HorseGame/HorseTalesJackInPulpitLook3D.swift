import SceneKit
import UIKit

/// Soft HT JackInPulpit accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesJackInPulpitLook3D {

    static func applyAll(on root: SCNNode) {
        addJipBlooms(on: root)
        addJipStems(on: root)
        addJipLeaves(on: root)
        addJipBees(on: root)
        addJipDew(on: root)
        addJipGrass(on: root)
        addJipButterfly(on: root)
        addJipStone(on: root)
        addJipSoil(on: root)
        addJipCloth(on: root)
        addJipBase(on: root)
        addJipShadow(on: root)
        polishJackInPulpitMaterials(on: root)
    }

    private static func addJipBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJipBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.jackInPulpitBloom(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i % 4) * 0.12, 0.25, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJipStems(on root: SCNNode) {
        if root.childNode(withName: "htJipStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.jackInPulpitStem(index: i)
            st.position = SCNVector3(p.x + -0.6 + Float(i % 4) * 0.12, 0.12, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJipLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJipLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.jackInPulpitLeaf(index: i)
            l.position = SCNVector3(p.x + -0.65 + Float(i) * 0.12, 0.28, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJipBees(on root: SCNNode) {
        if root.childNode(withName: "htJipBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.jackInPulpitBee(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i) * 0.12, 0.35, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJipDew(on root: SCNNode) {
        if root.childNode(withName: "htJipDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.jackInPulpitDew(index: i)
            d.position = SCNVector3(p.x + -0.55 + Float(i) * 0.08, 0.14, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJipGrass(on root: SCNNode) {
        if root.childNode(withName: "htJipGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.jackInPulpitGrass(index: i)
            g.position = SCNVector3(p.x + -0.7 + Float(i) * 0.1, 0.27, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJipButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJipButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.jackInPulpitButterfly(index: i)
            b.position = SCNVector3(p.x + -0.45 + Float(i) * 0.2, 0.41, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJipStone(on root: SCNNode) {
        if root.childNode(withName: "htJipStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.jackInPulpitStone(index: i)
            st.position = SCNVector3(p.x + -0.75 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJipSoil(on root: SCNNode) {
        if root.childNode(withName: "htJipSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.jackInPulpitSoil()
        so.position = SCNVector3(p.x + -0.45, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addJipCloth(on root: SCNNode) {
        if root.childNode(withName: "htJipCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.jackInPulpitCloth()
        c.position = SCNVector3(p.x + -0.45, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addJipBase(on root: SCNNode) {
        if root.childNode(withName: "htJipBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.jackInPulpitBase()
        b.position = SCNVector3(p.x + -0.45, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addJipShadow(on root: SCNNode) {
        if root.childNode(withName: "htJipShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJipShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.jackInPulpitShadow()
        sh.position = SCNVector3(p.x + -0.45, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishJackInPulpitMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
