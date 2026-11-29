import SceneKit
import UIKit

/// Soft HT SoftCornerJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornerJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNXBlooms(on: root)
        addFNXStems(on: root)
        addFNXLeaves(on: root)
        addFNXBees(on: root)
        addFNXDew(on: root)
        addFNXGrass(on: root)
        addFNXButterfly(on: root)
        addFNXStone(on: root)
        addFNXSoil(on: root)
        addFNXCloth(on: root)
        addFNXBase(on: root)
        addFNXShadow(on: root)
        polishSoftCornerJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFNXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornerJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNXStems(on root: SCNNode) {
        if root.childNode(withName: "htFNXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornerJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornerJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNXBees(on root: SCNNode) {
        if root.childNode(withName: "htFNXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornerJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNXDew(on root: SCNNode) {
        if root.childNode(withName: "htFNXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornerJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornerJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornerJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNXStone(on root: SCNNode) {
        if root.childNode(withName: "htFNXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornerJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCornerJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCornerJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNXBase(on root: SCNNode) {
        if root.childNode(withName: "htFNXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCornerJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCornerJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornerJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
