import SceneKit
import UIKit

/// Soft HT SoftDiplomaClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOMBlooms(on: root)
        addJOMStems(on: root)
        addJOMLeaves(on: root)
        addJOMBees(on: root)
        addJOMDew(on: root)
        addJOMGrass(on: root)
        addJOMButterfly(on: root)
        addJOMStone(on: root)
        addJOMSoil(on: root)
        addJOMCloth(on: root)
        addJOMBase(on: root)
        addJOMShadow(on: root)
        polishSoftDiplomaClipBarnMossCrestMaterials(on: root)
    }

    private static func addJOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOMStems(on root: SCNNode) {
        if root.childNode(withName: "htJOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOMBees(on root: SCNNode) {
        if root.childNode(withName: "htJOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOMDew(on root: SCNNode) {
        if root.childNode(withName: "htJOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOMStone(on root: SCNNode) {
        if root.childNode(withName: "htJOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOMBase(on root: SCNNode) {
        if root.childNode(withName: "htJOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
