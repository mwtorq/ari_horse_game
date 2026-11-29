import SceneKit
import UIKit

/// Soft HT SoftJumpWaterBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpWaterBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHELBlooms(on: root)
        addHELStems(on: root)
        addHELLeaves(on: root)
        addHELBees(on: root)
        addHELDew(on: root)
        addHELGrass(on: root)
        addHELButterfly(on: root)
        addHELStone(on: root)
        addHELSoil(on: root)
        addHELCloth(on: root)
        addHELBase(on: root)
        addHELShadow(on: root)
        polishSoftJumpWaterBarnMossCrestMaterials(on: root)
    }

    private static func addHELBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHELBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpWaterBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHELStems(on root: SCNNode) {
        if root.childNode(withName: "htHELStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpWaterBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHELLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHELLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpWaterBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHELBees(on root: SCNNode) {
        if root.childNode(withName: "htHELBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpWaterBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHELDew(on root: SCNNode) {
        if root.childNode(withName: "htHELDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpWaterBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHELGrass(on root: SCNNode) {
        if root.childNode(withName: "htHELGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpWaterBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHELButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHELButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpWaterBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHELStone(on root: SCNNode) {
        if root.childNode(withName: "htHELStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpWaterBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHELSoil(on root: SCNNode) {
        if root.childNode(withName: "htHELSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpWaterBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHELCloth(on root: SCNNode) {
        if root.childNode(withName: "htHELCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpWaterBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHELBase(on root: SCNNode) {
        if root.childNode(withName: "htHELBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpWaterBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHELShadow(on root: SCNNode) {
        if root.childNode(withName: "htHELShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHELShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJumpWaterBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpWaterBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
