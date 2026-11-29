import SceneKit
import UIKit

/// Soft HT SoftMineralBlockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMineralBlockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPXBlooms(on: root)
        addFPXStems(on: root)
        addFPXLeaves(on: root)
        addFPXBees(on: root)
        addFPXDew(on: root)
        addFPXGrass(on: root)
        addFPXButterfly(on: root)
        addFPXStone(on: root)
        addFPXSoil(on: root)
        addFPXCloth(on: root)
        addFPXBase(on: root)
        addFPXShadow(on: root)
        polishSoftMineralBlockBarnMossCrestMaterials(on: root)
    }

    private static func addFPXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMineralBlockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPXStems(on root: SCNNode) {
        if root.childNode(withName: "htFPXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMineralBlockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMineralBlockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPXBees(on root: SCNNode) {
        if root.childNode(withName: "htFPXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMineralBlockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPXDew(on root: SCNNode) {
        if root.childNode(withName: "htFPXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMineralBlockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMineralBlockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMineralBlockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPXStone(on root: SCNNode) {
        if root.childNode(withName: "htFPXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMineralBlockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMineralBlockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMineralBlockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPXBase(on root: SCNNode) {
        if root.childNode(withName: "htFPXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMineralBlockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMineralBlockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMineralBlockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
