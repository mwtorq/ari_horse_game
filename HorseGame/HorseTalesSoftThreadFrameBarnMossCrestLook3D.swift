import SceneKit
import UIKit

/// Soft HT SoftThreadFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZNBlooms(on: root)
        addJZNStems(on: root)
        addJZNLeaves(on: root)
        addJZNBees(on: root)
        addJZNDew(on: root)
        addJZNGrass(on: root)
        addJZNButterfly(on: root)
        addJZNStone(on: root)
        addJZNSoil(on: root)
        addJZNCloth(on: root)
        addJZNBase(on: root)
        addJZNShadow(on: root)
        polishSoftThreadFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJZNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZNStems(on root: SCNNode) {
        if root.childNode(withName: "htJZNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZNBees(on root: SCNNode) {
        if root.childNode(withName: "htJZNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZNDew(on root: SCNNode) {
        if root.childNode(withName: "htJZNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZNStone(on root: SCNNode) {
        if root.childNode(withName: "htJZNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZNBase(on root: SCNNode) {
        if root.childNode(withName: "htJZNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softThreadFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
