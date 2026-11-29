import SceneKit
import UIKit

/// Soft HT SoftScrollFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJNBlooms(on: root)
        addJJNStems(on: root)
        addJJNLeaves(on: root)
        addJJNBees(on: root)
        addJJNDew(on: root)
        addJJNGrass(on: root)
        addJJNButterfly(on: root)
        addJJNStone(on: root)
        addJJNSoil(on: root)
        addJJNCloth(on: root)
        addJJNBase(on: root)
        addJJNShadow(on: root)
        polishSoftScrollFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJJNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJNStems(on root: SCNNode) {
        if root.childNode(withName: "htJJNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJNBees(on root: SCNNode) {
        if root.childNode(withName: "htJJNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJNDew(on root: SCNNode) {
        if root.childNode(withName: "htJJNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJNStone(on root: SCNNode) {
        if root.childNode(withName: "htJJNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJNBase(on root: SCNNode) {
        if root.childNode(withName: "htJJNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softScrollFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
