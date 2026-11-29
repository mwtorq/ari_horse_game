import SceneKit
import UIKit

/// Soft HT SoftRectalProbeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRectalProbeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGXBlooms(on: root)
        addGGXStems(on: root)
        addGGXLeaves(on: root)
        addGGXBees(on: root)
        addGGXDew(on: root)
        addGGXGrass(on: root)
        addGGXButterfly(on: root)
        addGGXStone(on: root)
        addGGXSoil(on: root)
        addGGXCloth(on: root)
        addGGXBase(on: root)
        addGGXShadow(on: root)
        polishSoftRectalProbeBarnMossCrestMaterials(on: root)
    }

    private static func addGGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRectalProbeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGXStems(on root: SCNNode) {
        if root.childNode(withName: "htGGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRectalProbeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRectalProbeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGXBees(on root: SCNNode) {
        if root.childNode(withName: "htGGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRectalProbeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGXDew(on root: SCNNode) {
        if root.childNode(withName: "htGGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRectalProbeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRectalProbeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRectalProbeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGXStone(on root: SCNNode) {
        if root.childNode(withName: "htGGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRectalProbeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRectalProbeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRectalProbeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGXBase(on root: SCNNode) {
        if root.childNode(withName: "htGGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRectalProbeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRectalProbeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRectalProbeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
