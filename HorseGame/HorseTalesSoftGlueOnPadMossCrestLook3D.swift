import SceneKit
import UIKit

/// Soft HT SoftGlueOnPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlueOnPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZNBlooms(on: root)
        addEZNStems(on: root)
        addEZNLeaves(on: root)
        addEZNBees(on: root)
        addEZNDew(on: root)
        addEZNGrass(on: root)
        addEZNButterfly(on: root)
        addEZNStone(on: root)
        addEZNSoil(on: root)
        addEZNCloth(on: root)
        addEZNBase(on: root)
        addEZNShadow(on: root)
        polishSoftGlueOnPadMossCrestMaterials(on: root)
    }

    private static func addEZNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlueOnPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZNStems(on root: SCNNode) {
        if root.childNode(withName: "htEZNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlueOnPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlueOnPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZNBees(on root: SCNNode) {
        if root.childNode(withName: "htEZNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlueOnPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZNDew(on root: SCNNode) {
        if root.childNode(withName: "htEZNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlueOnPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZNGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlueOnPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlueOnPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZNStone(on root: SCNNode) {
        if root.childNode(withName: "htEZNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlueOnPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZNSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlueOnPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZNCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlueOnPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZNBase(on root: SCNNode) {
        if root.childNode(withName: "htEZNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlueOnPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZNShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGlueOnPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlueOnPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
