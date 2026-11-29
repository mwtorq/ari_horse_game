import SceneKit
import UIKit

/// Soft HT SoftBarnExitSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnExitSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPNBlooms(on: root)
        addGPNStems(on: root)
        addGPNLeaves(on: root)
        addGPNBees(on: root)
        addGPNDew(on: root)
        addGPNGrass(on: root)
        addGPNButterfly(on: root)
        addGPNStone(on: root)
        addGPNSoil(on: root)
        addGPNCloth(on: root)
        addGPNBase(on: root)
        addGPNShadow(on: root)
        polishSoftBarnExitSignMossCrestMaterials(on: root)
    }

    private static func addGPNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnExitSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPNStems(on root: SCNNode) {
        if root.childNode(withName: "htGPNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnExitSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnExitSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPNBees(on root: SCNNode) {
        if root.childNode(withName: "htGPNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnExitSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPNDew(on root: SCNNode) {
        if root.childNode(withName: "htGPNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnExitSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnExitSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnExitSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPNStone(on root: SCNNode) {
        if root.childNode(withName: "htGPNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnExitSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnExitSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnExitSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPNBase(on root: SCNNode) {
        if root.childNode(withName: "htGPNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnExitSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnExitSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnExitSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
