import SceneKit
import UIKit

/// Soft HT SoftJumpPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDXBlooms(on: root)
        addHDXStems(on: root)
        addHDXLeaves(on: root)
        addHDXBees(on: root)
        addHDXDew(on: root)
        addHDXGrass(on: root)
        addHDXButterfly(on: root)
        addHDXStone(on: root)
        addHDXSoil(on: root)
        addHDXCloth(on: root)
        addHDXBase(on: root)
        addHDXShadow(on: root)
        polishSoftJumpPinBarnMossCrestMaterials(on: root)
    }

    private static func addHDXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDXStems(on root: SCNNode) {
        if root.childNode(withName: "htHDXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDXBees(on root: SCNNode) {
        if root.childNode(withName: "htHDXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDXDew(on root: SCNNode) {
        if root.childNode(withName: "htHDXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDXStone(on root: SCNNode) {
        if root.childNode(withName: "htHDXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDXBase(on root: SCNNode) {
        if root.childNode(withName: "htHDXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJumpPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
