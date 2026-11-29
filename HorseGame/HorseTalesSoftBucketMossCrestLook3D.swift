import SceneKit
import UIKit

/// Soft HT SoftBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBjwBlooms(on: root)
        addBjwStems(on: root)
        addBjwLeaves(on: root)
        addBjwBees(on: root)
        addBjwDew(on: root)
        addBjwGrass(on: root)
        addBjwButterfly(on: root)
        addBjwStone(on: root)
        addBjwSoil(on: root)
        addBjwCloth(on: root)
        addBjwBase(on: root)
        addBjwShadow(on: root)
        polishSoftBucketMossCrestMaterials(on: root)
    }

    private static func addBjwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBjwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBjwStems(on root: SCNNode) {
        if root.childNode(withName: "htBjwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBjwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBjwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBjwBees(on root: SCNNode) {
        if root.childNode(withName: "htBjwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBjwDew(on root: SCNNode) {
        if root.childNode(withName: "htBjwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBjwGrass(on root: SCNNode) {
        if root.childNode(withName: "htBjwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBjwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBjwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBjwStone(on root: SCNNode) {
        if root.childNode(withName: "htBjwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBjwSoil(on root: SCNNode) {
        if root.childNode(withName: "htBjwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBjwCloth(on root: SCNNode) {
        if root.childNode(withName: "htBjwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBjwBase(on root: SCNNode) {
        if root.childNode(withName: "htBjwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBjwShadow(on root: SCNNode) {
        if root.childNode(withName: "htBjwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBjwShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
