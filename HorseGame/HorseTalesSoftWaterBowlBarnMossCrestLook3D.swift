import SceneKit
import UIKit

/// Soft HT SoftWaterBowlBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterBowlBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWYBlooms(on: root)
        addGWYStems(on: root)
        addGWYLeaves(on: root)
        addGWYBees(on: root)
        addGWYDew(on: root)
        addGWYGrass(on: root)
        addGWYButterfly(on: root)
        addGWYStone(on: root)
        addGWYSoil(on: root)
        addGWYCloth(on: root)
        addGWYBase(on: root)
        addGWYShadow(on: root)
        polishSoftWaterBowlBarnMossCrestMaterials(on: root)
    }

    private static func addGWYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterBowlBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWYStems(on root: SCNNode) {
        if root.childNode(withName: "htGWYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterBowlBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterBowlBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWYBees(on root: SCNNode) {
        if root.childNode(withName: "htGWYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterBowlBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWYDew(on root: SCNNode) {
        if root.childNode(withName: "htGWYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterBowlBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterBowlBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterBowlBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWYStone(on root: SCNNode) {
        if root.childNode(withName: "htGWYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterBowlBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterBowlBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterBowlBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWYBase(on root: SCNNode) {
        if root.childNode(withName: "htGWYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterBowlBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWaterBowlBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterBowlBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
