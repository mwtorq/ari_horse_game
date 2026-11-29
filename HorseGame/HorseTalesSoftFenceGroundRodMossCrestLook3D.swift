import SceneKit
import UIKit

/// Soft HT SoftFenceGroundRodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceGroundRodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXNBlooms(on: root)
        addFXNStems(on: root)
        addFXNLeaves(on: root)
        addFXNBees(on: root)
        addFXNDew(on: root)
        addFXNGrass(on: root)
        addFXNButterfly(on: root)
        addFXNStone(on: root)
        addFXNSoil(on: root)
        addFXNCloth(on: root)
        addFXNBase(on: root)
        addFXNShadow(on: root)
        polishSoftFenceGroundRodMossCrestMaterials(on: root)
    }

    private static func addFXNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceGroundRodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXNStems(on root: SCNNode) {
        if root.childNode(withName: "htFXNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceGroundRodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceGroundRodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXNBees(on root: SCNNode) {
        if root.childNode(withName: "htFXNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceGroundRodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXNDew(on root: SCNNode) {
        if root.childNode(withName: "htFXNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceGroundRodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceGroundRodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceGroundRodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXNStone(on root: SCNNode) {
        if root.childNode(withName: "htFXNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceGroundRodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceGroundRodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceGroundRodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXNBase(on root: SCNNode) {
        if root.childNode(withName: "htFXNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceGroundRodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFenceGroundRodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceGroundRodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
