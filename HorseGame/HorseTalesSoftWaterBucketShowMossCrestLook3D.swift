import SceneKit
import UIKit

/// Soft HT SoftWaterBucketShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterBucketShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTXBlooms(on: root)
        addFTXStems(on: root)
        addFTXLeaves(on: root)
        addFTXBees(on: root)
        addFTXDew(on: root)
        addFTXGrass(on: root)
        addFTXButterfly(on: root)
        addFTXStone(on: root)
        addFTXSoil(on: root)
        addFTXCloth(on: root)
        addFTXBase(on: root)
        addFTXShadow(on: root)
        polishSoftWaterBucketShowMossCrestMaterials(on: root)
    }

    private static func addFTXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterBucketShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTXStems(on root: SCNNode) {
        if root.childNode(withName: "htFTXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterBucketShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterBucketShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTXBees(on root: SCNNode) {
        if root.childNode(withName: "htFTXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterBucketShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTXDew(on root: SCNNode) {
        if root.childNode(withName: "htFTXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterBucketShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterBucketShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterBucketShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTXStone(on root: SCNNode) {
        if root.childNode(withName: "htFTXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterBucketShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterBucketShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterBucketShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTXBase(on root: SCNNode) {
        if root.childNode(withName: "htFTXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterBucketShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWaterBucketShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterBucketShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
