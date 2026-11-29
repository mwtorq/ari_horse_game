import SceneKit
import UIKit

/// Soft HT SoftFlickerNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlickerNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRZBlooms(on: root)
        addDRZStems(on: root)
        addDRZLeaves(on: root)
        addDRZBees(on: root)
        addDRZDew(on: root)
        addDRZGrass(on: root)
        addDRZButterfly(on: root)
        addDRZStone(on: root)
        addDRZSoil(on: root)
        addDRZCloth(on: root)
        addDRZBase(on: root)
        addDRZShadow(on: root)
        polishSoftFlickerNestMossCrestMaterials(on: root)
    }

    private static func addDRZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlickerNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRZStems(on root: SCNNode) {
        if root.childNode(withName: "htDRZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlickerNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlickerNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRZBees(on root: SCNNode) {
        if root.childNode(withName: "htDRZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlickerNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRZDew(on root: SCNNode) {
        if root.childNode(withName: "htDRZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlickerNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlickerNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlickerNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRZStone(on root: SCNNode) {
        if root.childNode(withName: "htDRZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlickerNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlickerNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlickerNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRZBase(on root: SCNNode) {
        if root.childNode(withName: "htDRZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlickerNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlickerNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlickerNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
