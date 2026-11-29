import SceneKit
import UIKit

/// Soft HT SoftVetKitBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMJBlooms(on: root)
        addHMJStems(on: root)
        addHMJLeaves(on: root)
        addHMJBees(on: root)
        addHMJDew(on: root)
        addHMJGrass(on: root)
        addHMJButterfly(on: root)
        addHMJStone(on: root)
        addHMJSoil(on: root)
        addHMJCloth(on: root)
        addHMJBase(on: root)
        addHMJShadow(on: root)
        polishSoftVetKitBucketMossCrestMaterials(on: root)
    }

    private static func addHMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMJStems(on root: SCNNode) {
        if root.childNode(withName: "htHMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMJBees(on root: SCNNode) {
        if root.childNode(withName: "htHMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMJDew(on root: SCNNode) {
        if root.childNode(withName: "htHMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMJStone(on root: SCNNode) {
        if root.childNode(withName: "htHMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMJBase(on root: SCNNode) {
        if root.childNode(withName: "htHMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
