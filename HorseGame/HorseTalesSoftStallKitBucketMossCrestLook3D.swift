import SceneKit
import UIKit

/// Soft HT SoftStallKitBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJABlooms(on: root)
        addHJAStems(on: root)
        addHJALeaves(on: root)
        addHJABees(on: root)
        addHJADew(on: root)
        addHJAGrass(on: root)
        addHJAButterfly(on: root)
        addHJAStone(on: root)
        addHJASoil(on: root)
        addHJACloth(on: root)
        addHJABase(on: root)
        addHJAShadow(on: root)
        polishSoftStallKitBucketMossCrestMaterials(on: root)
    }

    private static func addHJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJAStems(on root: SCNNode) {
        if root.childNode(withName: "htHJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJABees(on root: SCNNode) {
        if root.childNode(withName: "htHJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJADew(on root: SCNNode) {
        if root.childNode(withName: "htHJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJAStone(on root: SCNNode) {
        if root.childNode(withName: "htHJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJASoil(on root: SCNNode) {
        if root.childNode(withName: "htHJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJACloth(on root: SCNNode) {
        if root.childNode(withName: "htHJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJABase(on root: SCNNode) {
        if root.childNode(withName: "htHJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallKitBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
