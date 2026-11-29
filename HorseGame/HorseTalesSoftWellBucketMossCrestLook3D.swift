import SceneKit
import UIKit

/// Soft HT SoftWellBucketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWellBucketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPqeBlooms(on: root)
        addPqeStems(on: root)
        addPqeLeaves(on: root)
        addPqeBees(on: root)
        addPqeDew(on: root)
        addPqeGrass(on: root)
        addPqeButterfly(on: root)
        addPqeStone(on: root)
        addPqeSoil(on: root)
        addPqeCloth(on: root)
        addPqeBase(on: root)
        addPqeShadow(on: root)
        polishSoftWellBucketMossCrestMaterials(on: root)
    }

    private static func addPqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWellBucketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqeStems(on root: SCNNode) {
        if root.childNode(withName: "htPqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWellBucketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWellBucketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPqeBees(on root: SCNNode) {
        if root.childNode(withName: "htPqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWellBucketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqeDew(on root: SCNNode) {
        if root.childNode(withName: "htPqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWellBucketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htPqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWellBucketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWellBucketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqeStone(on root: SCNNode) {
        if root.childNode(withName: "htPqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWellBucketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htPqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWellBucketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htPqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWellBucketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqeBase(on root: SCNNode) {
        if root.childNode(withName: "htPqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWellBucketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htPqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqeShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWellBucketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWellBucketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
