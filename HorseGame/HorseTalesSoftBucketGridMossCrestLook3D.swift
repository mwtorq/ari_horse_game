import SceneKit
import UIKit

/// Soft HT SoftBucketGridMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBucketGridMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIJBlooms(on: root)
        addDIJStems(on: root)
        addDIJLeaves(on: root)
        addDIJBees(on: root)
        addDIJDew(on: root)
        addDIJGrass(on: root)
        addDIJButterfly(on: root)
        addDIJStone(on: root)
        addDIJSoil(on: root)
        addDIJCloth(on: root)
        addDIJBase(on: root)
        addDIJShadow(on: root)
        polishSoftBucketGridMossCrestMaterials(on: root)
    }

    private static func addDIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBucketGridMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIJStems(on root: SCNNode) {
        if root.childNode(withName: "htDIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBucketGridMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBucketGridMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIJBees(on root: SCNNode) {
        if root.childNode(withName: "htDIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBucketGridMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIJDew(on root: SCNNode) {
        if root.childNode(withName: "htDIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBucketGridMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBucketGridMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBucketGridMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIJStone(on root: SCNNode) {
        if root.childNode(withName: "htDIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBucketGridMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBucketGridMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBucketGridMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIJBase(on root: SCNNode) {
        if root.childNode(withName: "htDIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBucketGridMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBucketGridMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBucketGridMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
