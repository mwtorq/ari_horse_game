import SceneKit
import UIKit

/// Soft HT SoftJumpSwedishBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpSwedishBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEVBlooms(on: root)
        addHEVStems(on: root)
        addHEVLeaves(on: root)
        addHEVBees(on: root)
        addHEVDew(on: root)
        addHEVGrass(on: root)
        addHEVButterfly(on: root)
        addHEVStone(on: root)
        addHEVSoil(on: root)
        addHEVCloth(on: root)
        addHEVBase(on: root)
        addHEVShadow(on: root)
        polishSoftJumpSwedishBarnMossCrestMaterials(on: root)
    }

    private static func addHEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpSwedishBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEVStems(on root: SCNNode) {
        if root.childNode(withName: "htHEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpSwedishBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpSwedishBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEVBees(on root: SCNNode) {
        if root.childNode(withName: "htHEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpSwedishBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEVDew(on root: SCNNode) {
        if root.childNode(withName: "htHEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpSwedishBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpSwedishBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpSwedishBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEVStone(on root: SCNNode) {
        if root.childNode(withName: "htHEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpSwedishBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpSwedishBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpSwedishBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEVBase(on root: SCNNode) {
        if root.childNode(withName: "htHEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpSwedishBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpSwedishBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpSwedishBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
