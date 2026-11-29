import SceneKit
import UIKit

/// Soft HT SoftWashRackBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFJBlooms(on: root)
        addHFJStems(on: root)
        addHFJLeaves(on: root)
        addHFJBees(on: root)
        addHFJDew(on: root)
        addHFJGrass(on: root)
        addHFJButterfly(on: root)
        addHFJStone(on: root)
        addHFJSoil(on: root)
        addHFJCloth(on: root)
        addHFJBase(on: root)
        addHFJShadow(on: root)
        polishSoftWashRackBucketMossCrestMaterials(on: root)
    }

    private static func addHFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFJStems(on root: SCNNode) {
        if root.childNode(withName: "htHFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFJBees(on root: SCNNode) {
        if root.childNode(withName: "htHFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFJDew(on root: SCNNode) {
        if root.childNode(withName: "htHFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFJStone(on root: SCNNode) {
        if root.childNode(withName: "htHFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFJBase(on root: SCNNode) {
        if root.childNode(withName: "htHFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWashRackBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
