import SceneKit
import UIKit

/// Soft HT SoftJumpDescendBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpDescendBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEXBlooms(on: root)
        addHEXStems(on: root)
        addHEXLeaves(on: root)
        addHEXBees(on: root)
        addHEXDew(on: root)
        addHEXGrass(on: root)
        addHEXButterfly(on: root)
        addHEXStone(on: root)
        addHEXSoil(on: root)
        addHEXCloth(on: root)
        addHEXBase(on: root)
        addHEXShadow(on: root)
        polishSoftJumpDescendBarnMossCrestMaterials(on: root)
    }

    private static func addHEXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpDescendBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEXStems(on root: SCNNode) {
        if root.childNode(withName: "htHEXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpDescendBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpDescendBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEXBees(on root: SCNNode) {
        if root.childNode(withName: "htHEXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpDescendBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEXDew(on root: SCNNode) {
        if root.childNode(withName: "htHEXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpDescendBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpDescendBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpDescendBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEXStone(on root: SCNNode) {
        if root.childNode(withName: "htHEXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpDescendBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpDescendBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpDescendBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEXBase(on root: SCNNode) {
        if root.childNode(withName: "htHEXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpDescendBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softJumpDescendBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpDescendBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
