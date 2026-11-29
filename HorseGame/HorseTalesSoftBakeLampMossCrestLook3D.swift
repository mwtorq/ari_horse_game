import SceneKit
import UIKit

/// Soft HT SoftBakeLampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBakeLampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERNBlooms(on: root)
        addERNStems(on: root)
        addERNLeaves(on: root)
        addERNBees(on: root)
        addERNDew(on: root)
        addERNGrass(on: root)
        addERNButterfly(on: root)
        addERNStone(on: root)
        addERNSoil(on: root)
        addERNCloth(on: root)
        addERNBase(on: root)
        addERNShadow(on: root)
        polishSoftBakeLampMossCrestMaterials(on: root)
    }

    private static func addERNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBakeLampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERNStems(on root: SCNNode) {
        if root.childNode(withName: "htERNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBakeLampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBakeLampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERNBees(on root: SCNNode) {
        if root.childNode(withName: "htERNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBakeLampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERNDew(on root: SCNNode) {
        if root.childNode(withName: "htERNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBakeLampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERNGrass(on root: SCNNode) {
        if root.childNode(withName: "htERNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBakeLampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBakeLampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERNStone(on root: SCNNode) {
        if root.childNode(withName: "htERNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBakeLampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERNSoil(on root: SCNNode) {
        if root.childNode(withName: "htERNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBakeLampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERNCloth(on root: SCNNode) {
        if root.childNode(withName: "htERNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBakeLampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERNBase(on root: SCNNode) {
        if root.childNode(withName: "htERNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBakeLampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERNShadow(on root: SCNNode) {
        if root.childNode(withName: "htERNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERNShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBakeLampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBakeLampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
