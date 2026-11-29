import SceneKit
import UIKit

/// Soft HT SoftNigellaSeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNigellaSeedLook3D {

    static func applyAll(on root: SCNNode) {
        addNgsBlooms(on: root)
        addNgsStems(on: root)
        addNgsLeaves(on: root)
        addNgsBees(on: root)
        addNgsDew(on: root)
        addNgsGrass(on: root)
        addNgsButterfly(on: root)
        addNgsStone(on: root)
        addNgsSoil(on: root)
        addNgsCloth(on: root)
        addNgsBase(on: root)
        addNgsShadow(on: root)
        polishSoftNigellaSeedMaterials(on: root)
    }

    private static func addNgsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNgsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNigellaSeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNgsStems(on root: SCNNode) {
        if root.childNode(withName: "htNgsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNigellaSeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNgsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNgsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNigellaSeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNgsBees(on root: SCNNode) {
        if root.childNode(withName: "htNgsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNigellaSeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNgsDew(on root: SCNNode) {
        if root.childNode(withName: "htNgsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNigellaSeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNgsGrass(on root: SCNNode) {
        if root.childNode(withName: "htNgsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNigellaSeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNgsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNgsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNigellaSeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNgsStone(on root: SCNNode) {
        if root.childNode(withName: "htNgsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNigellaSeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNgsSoil(on root: SCNNode) {
        if root.childNode(withName: "htNgsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNigellaSeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNgsCloth(on root: SCNNode) {
        if root.childNode(withName: "htNgsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNigellaSeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNgsBase(on root: SCNNode) {
        if root.childNode(withName: "htNgsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNigellaSeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNgsShadow(on root: SCNNode) {
        if root.childNode(withName: "htNgsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNgsShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNigellaSeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNigellaSeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
