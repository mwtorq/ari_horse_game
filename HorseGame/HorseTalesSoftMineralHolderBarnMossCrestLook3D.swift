import SceneKit
import UIKit

/// Soft HT SoftMineralHolderBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMineralHolderBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYNBlooms(on: root)
        addFYNStems(on: root)
        addFYNLeaves(on: root)
        addFYNBees(on: root)
        addFYNDew(on: root)
        addFYNGrass(on: root)
        addFYNButterfly(on: root)
        addFYNStone(on: root)
        addFYNSoil(on: root)
        addFYNCloth(on: root)
        addFYNBase(on: root)
        addFYNShadow(on: root)
        polishSoftMineralHolderBarnMossCrestMaterials(on: root)
    }

    private static func addFYNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMineralHolderBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYNStems(on root: SCNNode) {
        if root.childNode(withName: "htFYNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMineralHolderBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMineralHolderBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYNBees(on root: SCNNode) {
        if root.childNode(withName: "htFYNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMineralHolderBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYNDew(on root: SCNNode) {
        if root.childNode(withName: "htFYNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMineralHolderBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMineralHolderBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMineralHolderBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYNStone(on root: SCNNode) {
        if root.childNode(withName: "htFYNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMineralHolderBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMineralHolderBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMineralHolderBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYNBase(on root: SCNNode) {
        if root.childNode(withName: "htFYNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMineralHolderBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMineralHolderBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMineralHolderBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
