import SceneKit
import UIKit

/// Soft HT SoftNeedleDriverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleDriverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDQBlooms(on: root)
        addGDQStems(on: root)
        addGDQLeaves(on: root)
        addGDQBees(on: root)
        addGDQDew(on: root)
        addGDQGrass(on: root)
        addGDQButterfly(on: root)
        addGDQStone(on: root)
        addGDQSoil(on: root)
        addGDQCloth(on: root)
        addGDQBase(on: root)
        addGDQShadow(on: root)
        polishSoftNeedleDriverBarnMossCrestMaterials(on: root)
    }

    private static func addGDQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleDriverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDQStems(on root: SCNNode) {
        if root.childNode(withName: "htGDQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleDriverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleDriverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDQBees(on root: SCNNode) {
        if root.childNode(withName: "htGDQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleDriverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDQDew(on root: SCNNode) {
        if root.childNode(withName: "htGDQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleDriverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleDriverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleDriverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDQStone(on root: SCNNode) {
        if root.childNode(withName: "htGDQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleDriverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleDriverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleDriverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDQBase(on root: SCNNode) {
        if root.childNode(withName: "htGDQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleDriverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNeedleDriverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleDriverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
