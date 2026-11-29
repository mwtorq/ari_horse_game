import SceneKit
import UIKit

/// Soft HT SoftBucketShowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBucketShowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGASBlooms(on: root)
        addGASStems(on: root)
        addGASLeaves(on: root)
        addGASBees(on: root)
        addGASDew(on: root)
        addGASGrass(on: root)
        addGASButterfly(on: root)
        addGASStone(on: root)
        addGASSoil(on: root)
        addGASCloth(on: root)
        addGASBase(on: root)
        addGASShadow(on: root)
        polishSoftBucketShowBarnMossCrestMaterials(on: root)
    }

    private static func addGASBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGASBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBucketShowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGASStems(on root: SCNNode) {
        if root.childNode(withName: "htGASStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBucketShowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGASLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGASLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBucketShowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGASBees(on root: SCNNode) {
        if root.childNode(withName: "htGASBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBucketShowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGASDew(on root: SCNNode) {
        if root.childNode(withName: "htGASDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBucketShowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGASGrass(on root: SCNNode) {
        if root.childNode(withName: "htGASGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBucketShowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGASButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGASButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBucketShowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGASStone(on root: SCNNode) {
        if root.childNode(withName: "htGASStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBucketShowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGASSoil(on root: SCNNode) {
        if root.childNode(withName: "htGASSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBucketShowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGASCloth(on root: SCNNode) {
        if root.childNode(withName: "htGASCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBucketShowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGASBase(on root: SCNNode) {
        if root.childNode(withName: "htGASBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBucketShowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGASShadow(on root: SCNNode) {
        if root.childNode(withName: "htGASShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGASShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBucketShowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBucketShowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
