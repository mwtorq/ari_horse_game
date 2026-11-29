import SceneKit
import UIKit

/// Soft HT SoftDentalBucketBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDentalBucketBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEIBlooms(on: root)
        addGEIStems(on: root)
        addGEILeaves(on: root)
        addGEIBees(on: root)
        addGEIDew(on: root)
        addGEIGrass(on: root)
        addGEIButterfly(on: root)
        addGEIStone(on: root)
        addGEISoil(on: root)
        addGEICloth(on: root)
        addGEIBase(on: root)
        addGEIShadow(on: root)
        polishSoftDentalBucketBarnMossCrestMaterials(on: root)
    }

    private static func addGEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEIBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDentalBucketBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEIStems(on root: SCNNode) {
        if root.childNode(withName: "htGEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEIStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDentalBucketBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEILeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDentalBucketBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEIBees(on root: SCNNode) {
        if root.childNode(withName: "htGEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEIBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDentalBucketBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEIDew(on root: SCNNode) {
        if root.childNode(withName: "htGEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEIDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDentalBucketBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEIGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDentalBucketBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEIButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDentalBucketBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEIStone(on root: SCNNode) {
        if root.childNode(withName: "htGEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEIStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDentalBucketBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEISoil(on root: SCNNode) {
        if root.childNode(withName: "htGEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEISoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDentalBucketBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEICloth(on root: SCNNode) {
        if root.childNode(withName: "htGEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEICloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDentalBucketBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEIBase(on root: SCNNode) {
        if root.childNode(withName: "htGEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEIBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDentalBucketBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEIShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDentalBucketBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDentalBucketBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
