import SceneKit
import UIKit

/// Soft HT SoftChampionSashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionSashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBZBlooms(on: root)
        addJBZStems(on: root)
        addJBZLeaves(on: root)
        addJBZBees(on: root)
        addJBZDew(on: root)
        addJBZGrass(on: root)
        addJBZButterfly(on: root)
        addJBZStone(on: root)
        addJBZSoil(on: root)
        addJBZCloth(on: root)
        addJBZBase(on: root)
        addJBZShadow(on: root)
        polishSoftChampionSashMossCrestMaterials(on: root)
    }

    private static func addJBZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionSashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBZStems(on root: SCNNode) {
        if root.childNode(withName: "htJBZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionSashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionSashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBZBees(on root: SCNNode) {
        if root.childNode(withName: "htJBZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionSashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBZDew(on root: SCNNode) {
        if root.childNode(withName: "htJBZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionSashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionSashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionSashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBZStone(on root: SCNNode) {
        if root.childNode(withName: "htJBZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionSashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChampionSashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChampionSashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBZBase(on root: SCNNode) {
        if root.childNode(withName: "htJBZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChampionSashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChampionSashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionSashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
