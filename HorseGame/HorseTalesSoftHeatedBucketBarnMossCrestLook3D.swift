import SceneKit
import UIKit

/// Soft HT SoftHeatedBucketBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeatedBucketBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQDBlooms(on: root)
        addFQDStems(on: root)
        addFQDLeaves(on: root)
        addFQDBees(on: root)
        addFQDDew(on: root)
        addFQDGrass(on: root)
        addFQDButterfly(on: root)
        addFQDStone(on: root)
        addFQDSoil(on: root)
        addFQDCloth(on: root)
        addFQDBase(on: root)
        addFQDShadow(on: root)
        polishSoftHeatedBucketBarnMossCrestMaterials(on: root)
    }

    private static func addFQDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeatedBucketBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQDStems(on root: SCNNode) {
        if root.childNode(withName: "htFQDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeatedBucketBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeatedBucketBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQDBees(on root: SCNNode) {
        if root.childNode(withName: "htFQDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeatedBucketBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQDDew(on root: SCNNode) {
        if root.childNode(withName: "htFQDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeatedBucketBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeatedBucketBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeatedBucketBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQDStone(on root: SCNNode) {
        if root.childNode(withName: "htFQDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeatedBucketBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHeatedBucketBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHeatedBucketBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQDBase(on root: SCNNode) {
        if root.childNode(withName: "htFQDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHeatedBucketBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHeatedBucketBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeatedBucketBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
