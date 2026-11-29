import SceneKit
import UIKit

/// Soft HT SoftWashRackPickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackPickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFZBlooms(on: root)
        addHFZStems(on: root)
        addHFZLeaves(on: root)
        addHFZBees(on: root)
        addHFZDew(on: root)
        addHFZGrass(on: root)
        addHFZButterfly(on: root)
        addHFZStone(on: root)
        addHFZSoil(on: root)
        addHFZCloth(on: root)
        addHFZBase(on: root)
        addHFZShadow(on: root)
        polishSoftWashRackPickMossCrestMaterials(on: root)
    }

    private static func addHFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackPickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFZStems(on root: SCNNode) {
        if root.childNode(withName: "htHFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackPickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackPickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFZBees(on root: SCNNode) {
        if root.childNode(withName: "htHFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackPickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFZDew(on root: SCNNode) {
        if root.childNode(withName: "htHFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackPickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackPickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackPickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFZStone(on root: SCNNode) {
        if root.childNode(withName: "htHFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackPickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackPickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackPickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFZBase(on root: SCNNode) {
        if root.childNode(withName: "htHFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackPickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackPickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackPickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
