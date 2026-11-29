import SceneKit
import UIKit

/// Soft HT SoftNettleBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNettleBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addNtbBlooms(on: root)
        addNtbStems(on: root)
        addNtbLeaves(on: root)
        addNtbBees(on: root)
        addNtbDew(on: root)
        addNtbGrass(on: root)
        addNtbButterfly(on: root)
        addNtbStone(on: root)
        addNtbSoil(on: root)
        addNtbCloth(on: root)
        addNtbBase(on: root)
        addNtbShadow(on: root)
        polishSoftNettleBloomMaterials(on: root)
    }

    private static func addNtbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNtbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNettleBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtbStems(on root: SCNNode) {
        if root.childNode(withName: "htNtbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNettleBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNtbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNettleBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNtbBees(on root: SCNNode) {
        if root.childNode(withName: "htNtbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNettleBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtbDew(on root: SCNNode) {
        if root.childNode(withName: "htNtbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNettleBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNtbGrass(on root: SCNNode) {
        if root.childNode(withName: "htNtbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNettleBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNtbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNtbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNettleBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtbStone(on root: SCNNode) {
        if root.childNode(withName: "htNtbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNettleBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtbSoil(on root: SCNNode) {
        if root.childNode(withName: "htNtbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtbCloth(on root: SCNNode) {
        if root.childNode(withName: "htNtbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtbBase(on root: SCNNode) {
        if root.childNode(withName: "htNtbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtbShadow(on root: SCNNode) {
        if root.childNode(withName: "htNtbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNettleBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
