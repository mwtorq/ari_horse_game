import SceneKit
import UIKit

/// Soft HT SoftWaterBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUTBlooms(on: root)
        addAUTStems(on: root)
        addAUTLeaves(on: root)
        addAUTBees(on: root)
        addAUTDew(on: root)
        addAUTGrass(on: root)
        addAUTButterfly(on: root)
        addAUTStone(on: root)
        addAUTSoil(on: root)
        addAUTCloth(on: root)
        addAUTBase(on: root)
        addAUTShadow(on: root)
        polishSoftWaterBucketMossCrestMaterials(on: root)
    }

    private static func addAUTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUTStems(on root: SCNNode) {
        if root.childNode(withName: "htAUTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUTBees(on root: SCNNode) {
        if root.childNode(withName: "htAUTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUTDew(on root: SCNNode) {
        if root.childNode(withName: "htAUTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUTStone(on root: SCNNode) {
        if root.childNode(withName: "htAUTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUTBase(on root: SCNNode) {
        if root.childNode(withName: "htAUTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
