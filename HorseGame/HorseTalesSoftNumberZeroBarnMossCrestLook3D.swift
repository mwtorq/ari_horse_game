import SceneKit
import UIKit

/// Soft HT SoftNumberZeroBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberZeroBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINNBlooms(on: root)
        addINNStems(on: root)
        addINNLeaves(on: root)
        addINNBees(on: root)
        addINNDew(on: root)
        addINNGrass(on: root)
        addINNButterfly(on: root)
        addINNStone(on: root)
        addINNSoil(on: root)
        addINNCloth(on: root)
        addINNBase(on: root)
        addINNShadow(on: root)
        polishSoftNumberZeroBarnMossCrestMaterials(on: root)
    }

    private static func addINNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberZeroBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINNStems(on root: SCNNode) {
        if root.childNode(withName: "htINNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberZeroBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberZeroBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINNBees(on root: SCNNode) {
        if root.childNode(withName: "htINNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberZeroBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINNDew(on root: SCNNode) {
        if root.childNode(withName: "htINNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberZeroBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINNGrass(on root: SCNNode) {
        if root.childNode(withName: "htINNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberZeroBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberZeroBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINNStone(on root: SCNNode) {
        if root.childNode(withName: "htINNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberZeroBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINNSoil(on root: SCNNode) {
        if root.childNode(withName: "htINNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberZeroBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINNCloth(on root: SCNNode) {
        if root.childNode(withName: "htINNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberZeroBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINNBase(on root: SCNNode) {
        if root.childNode(withName: "htINNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberZeroBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINNShadow(on root: SCNNode) {
        if root.childNode(withName: "htINNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNumberZeroBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberZeroBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
