import SceneKit
import UIKit

/// Soft HT SoftHydraulicFilterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHydraulicFilterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQZBlooms(on: root)
        addCQZStems(on: root)
        addCQZLeaves(on: root)
        addCQZBees(on: root)
        addCQZDew(on: root)
        addCQZGrass(on: root)
        addCQZButterfly(on: root)
        addCQZStone(on: root)
        addCQZSoil(on: root)
        addCQZCloth(on: root)
        addCQZBase(on: root)
        addCQZShadow(on: root)
        polishSoftHydraulicFilterMossCrestMaterials(on: root)
    }

    private static func addCQZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHydraulicFilterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQZStems(on root: SCNNode) {
        if root.childNode(withName: "htCQZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHydraulicFilterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHydraulicFilterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQZBees(on root: SCNNode) {
        if root.childNode(withName: "htCQZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHydraulicFilterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQZDew(on root: SCNNode) {
        if root.childNode(withName: "htCQZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHydraulicFilterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHydraulicFilterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHydraulicFilterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQZStone(on root: SCNNode) {
        if root.childNode(withName: "htCQZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHydraulicFilterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHydraulicFilterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHydraulicFilterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQZBase(on root: SCNNode) {
        if root.childNode(withName: "htCQZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHydraulicFilterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHydraulicFilterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHydraulicFilterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
