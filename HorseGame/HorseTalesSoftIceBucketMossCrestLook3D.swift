import SceneKit
import UIKit

/// Soft HT SoftIceBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVXBlooms(on: root)
        addDVXStems(on: root)
        addDVXLeaves(on: root)
        addDVXBees(on: root)
        addDVXDew(on: root)
        addDVXGrass(on: root)
        addDVXButterfly(on: root)
        addDVXStone(on: root)
        addDVXSoil(on: root)
        addDVXCloth(on: root)
        addDVXBase(on: root)
        addDVXShadow(on: root)
        polishSoftIceBucketMossCrestMaterials(on: root)
    }

    private static func addDVXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVXStems(on root: SCNNode) {
        if root.childNode(withName: "htDVXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVXBees(on root: SCNNode) {
        if root.childNode(withName: "htDVXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVXDew(on root: SCNNode) {
        if root.childNode(withName: "htDVXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVXStone(on root: SCNNode) {
        if root.childNode(withName: "htDVXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIceBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIceBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVXBase(on root: SCNNode) {
        if root.childNode(withName: "htDVXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIceBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIceBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
