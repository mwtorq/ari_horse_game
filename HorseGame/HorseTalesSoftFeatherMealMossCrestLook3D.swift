import SceneKit
import UIKit

/// Soft HT SoftFeatherMealMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeatherMealMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQVBlooms(on: root)
        addDQVStems(on: root)
        addDQVLeaves(on: root)
        addDQVBees(on: root)
        addDQVDew(on: root)
        addDQVGrass(on: root)
        addDQVButterfly(on: root)
        addDQVStone(on: root)
        addDQVSoil(on: root)
        addDQVCloth(on: root)
        addDQVBase(on: root)
        addDQVShadow(on: root)
        polishSoftFeatherMealMossCrestMaterials(on: root)
    }

    private static func addDQVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeatherMealMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQVStems(on root: SCNNode) {
        if root.childNode(withName: "htDQVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeatherMealMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeatherMealMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQVBees(on root: SCNNode) {
        if root.childNode(withName: "htDQVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeatherMealMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQVDew(on root: SCNNode) {
        if root.childNode(withName: "htDQVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeatherMealMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeatherMealMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeatherMealMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQVStone(on root: SCNNode) {
        if root.childNode(withName: "htDQVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeatherMealMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeatherMealMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeatherMealMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQVBase(on root: SCNNode) {
        if root.childNode(withName: "htDQVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeatherMealMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFeatherMealMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeatherMealMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
