import SceneKit
import UIKit

/// Soft HT SoftAshPanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAshPanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXqeBlooms(on: root)
        addXqeStems(on: root)
        addXqeLeaves(on: root)
        addXqeBees(on: root)
        addXqeDew(on: root)
        addXqeGrass(on: root)
        addXqeButterfly(on: root)
        addXqeStone(on: root)
        addXqeSoil(on: root)
        addXqeCloth(on: root)
        addXqeBase(on: root)
        addXqeShadow(on: root)
        polishSoftAshPanMossCrestMaterials(on: root)
    }

    private static func addXqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAshPanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXqeStems(on root: SCNNode) {
        if root.childNode(withName: "htXqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAshPanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAshPanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXqeBees(on root: SCNNode) {
        if root.childNode(withName: "htXqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAshPanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXqeDew(on root: SCNNode) {
        if root.childNode(withName: "htXqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAshPanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htXqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAshPanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAshPanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXqeStone(on root: SCNNode) {
        if root.childNode(withName: "htXqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAshPanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htXqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAshPanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htXqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAshPanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXqeBase(on root: SCNNode) {
        if root.childNode(withName: "htXqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAshPanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htXqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXqeShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAshPanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAshPanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
