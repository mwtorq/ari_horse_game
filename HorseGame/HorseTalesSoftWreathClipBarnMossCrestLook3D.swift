import SceneKit
import UIKit

/// Soft HT SoftWreathClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFWBlooms(on: root)
        addJFWStems(on: root)
        addJFWLeaves(on: root)
        addJFWBees(on: root)
        addJFWDew(on: root)
        addJFWGrass(on: root)
        addJFWButterfly(on: root)
        addJFWStone(on: root)
        addJFWSoil(on: root)
        addJFWCloth(on: root)
        addJFWBase(on: root)
        addJFWShadow(on: root)
        polishSoftWreathClipBarnMossCrestMaterials(on: root)
    }

    private static func addJFWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFWStems(on root: SCNNode) {
        if root.childNode(withName: "htJFWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFWBees(on root: SCNNode) {
        if root.childNode(withName: "htJFWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFWDew(on root: SCNNode) {
        if root.childNode(withName: "htJFWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFWGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFWStone(on root: SCNNode) {
        if root.childNode(withName: "htJFWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFWSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFWCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFWBase(on root: SCNNode) {
        if root.childNode(withName: "htJFWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFWShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWreathClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
