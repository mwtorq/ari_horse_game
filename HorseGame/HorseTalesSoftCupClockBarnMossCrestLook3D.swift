import SceneKit
import UIKit

/// Soft HT SoftCupClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDABlooms(on: root)
        addJDAStems(on: root)
        addJDALeaves(on: root)
        addJDABees(on: root)
        addJDADew(on: root)
        addJDAGrass(on: root)
        addJDAButterfly(on: root)
        addJDAStone(on: root)
        addJDASoil(on: root)
        addJDACloth(on: root)
        addJDABase(on: root)
        addJDAShadow(on: root)
        polishSoftCupClockBarnMossCrestMaterials(on: root)
    }

    private static func addJDABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDAStems(on root: SCNNode) {
        if root.childNode(withName: "htJDAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDABees(on root: SCNNode) {
        if root.childNode(withName: "htJDABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDADew(on root: SCNNode) {
        if root.childNode(withName: "htJDADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDAStone(on root: SCNNode) {
        if root.childNode(withName: "htJDAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDASoil(on root: SCNNode) {
        if root.childNode(withName: "htJDASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDACloth(on root: SCNNode) {
        if root.childNode(withName: "htJDACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDABase(on root: SCNNode) {
        if root.childNode(withName: "htJDABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCupClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
