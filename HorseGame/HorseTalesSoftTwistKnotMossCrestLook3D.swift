import SceneKit
import UIKit

/// Soft HT SoftTwistKnotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwistKnotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJNBlooms(on: root)
        addDJNStems(on: root)
        addDJNLeaves(on: root)
        addDJNBees(on: root)
        addDJNDew(on: root)
        addDJNGrass(on: root)
        addDJNButterfly(on: root)
        addDJNStone(on: root)
        addDJNSoil(on: root)
        addDJNCloth(on: root)
        addDJNBase(on: root)
        addDJNShadow(on: root)
        polishSoftTwistKnotMossCrestMaterials(on: root)
    }

    private static func addDJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwistKnotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJNStems(on root: SCNNode) {
        if root.childNode(withName: "htDJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwistKnotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwistKnotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJNBees(on root: SCNNode) {
        if root.childNode(withName: "htDJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwistKnotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJNDew(on root: SCNNode) {
        if root.childNode(withName: "htDJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwistKnotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwistKnotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwistKnotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJNStone(on root: SCNNode) {
        if root.childNode(withName: "htDJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwistKnotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwistKnotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwistKnotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJNBase(on root: SCNNode) {
        if root.childNode(withName: "htDJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwistKnotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwistKnotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwistKnotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
