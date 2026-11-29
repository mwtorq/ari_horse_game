import SceneKit
import UIKit

/// Soft HT SoftCropJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLHBlooms(on: root)
        addFLHStems(on: root)
        addFLHLeaves(on: root)
        addFLHBees(on: root)
        addFLHDew(on: root)
        addFLHGrass(on: root)
        addFLHButterfly(on: root)
        addFLHStone(on: root)
        addFLHSoil(on: root)
        addFLHCloth(on: root)
        addFLHBase(on: root)
        addFLHShadow(on: root)
        polishSoftCropJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFLHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLHStems(on root: SCNNode) {
        if root.childNode(withName: "htFLHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLHBees(on root: SCNNode) {
        if root.childNode(withName: "htFLHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLHDew(on root: SCNNode) {
        if root.childNode(withName: "htFLHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLHStone(on root: SCNNode) {
        if root.childNode(withName: "htFLHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLHBase(on root: SCNNode) {
        if root.childNode(withName: "htFLHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCropJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
