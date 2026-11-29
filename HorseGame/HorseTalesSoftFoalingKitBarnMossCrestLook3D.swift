import SceneKit
import UIKit

/// Soft HT SoftFoalingKitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalingKitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCJBlooms(on: root)
        addGCJStems(on: root)
        addGCJLeaves(on: root)
        addGCJBees(on: root)
        addGCJDew(on: root)
        addGCJGrass(on: root)
        addGCJButterfly(on: root)
        addGCJStone(on: root)
        addGCJSoil(on: root)
        addGCJCloth(on: root)
        addGCJBase(on: root)
        addGCJShadow(on: root)
        polishSoftFoalingKitBarnMossCrestMaterials(on: root)
    }

    private static func addGCJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalingKitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCJStems(on root: SCNNode) {
        if root.childNode(withName: "htGCJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalingKitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalingKitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCJBees(on root: SCNNode) {
        if root.childNode(withName: "htGCJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalingKitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCJDew(on root: SCNNode) {
        if root.childNode(withName: "htGCJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalingKitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalingKitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalingKitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCJStone(on root: SCNNode) {
        if root.childNode(withName: "htGCJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalingKitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalingKitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalingKitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCJBase(on root: SCNNode) {
        if root.childNode(withName: "htGCJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalingKitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFoalingKitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalingKitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
