import SceneKit
import UIKit

/// Soft HT SoftAnvilStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnvilStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASNBlooms(on: root)
        addASNStems(on: root)
        addASNLeaves(on: root)
        addASNBees(on: root)
        addASNDew(on: root)
        addASNGrass(on: root)
        addASNButterfly(on: root)
        addASNStone(on: root)
        addASNSoil(on: root)
        addASNCloth(on: root)
        addASNBase(on: root)
        addASNShadow(on: root)
        polishSoftAnvilStandMossCrestMaterials(on: root)
    }

    private static func addASNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnvilStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASNStems(on root: SCNNode) {
        if root.childNode(withName: "htASNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnvilStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnvilStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASNBees(on root: SCNNode) {
        if root.childNode(withName: "htASNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnvilStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASNDew(on root: SCNNode) {
        if root.childNode(withName: "htASNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnvilStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASNGrass(on root: SCNNode) {
        if root.childNode(withName: "htASNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnvilStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnvilStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASNStone(on root: SCNNode) {
        if root.childNode(withName: "htASNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnvilStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASNSoil(on root: SCNNode) {
        if root.childNode(withName: "htASNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAnvilStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASNCloth(on root: SCNNode) {
        if root.childNode(withName: "htASNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAnvilStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASNBase(on root: SCNNode) {
        if root.childNode(withName: "htASNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAnvilStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASNShadow(on root: SCNNode) {
        if root.childNode(withName: "htASNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAnvilStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnvilStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
