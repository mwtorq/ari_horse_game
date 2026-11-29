import SceneKit
import UIKit

/// Soft HT SoftJumpBrushBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpBrushBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHEMBlooms(on: root)
        addHEMStems(on: root)
        addHEMLeaves(on: root)
        addHEMBees(on: root)
        addHEMDew(on: root)
        addHEMGrass(on: root)
        addHEMButterfly(on: root)
        addHEMStone(on: root)
        addHEMSoil(on: root)
        addHEMCloth(on: root)
        addHEMBase(on: root)
        addHEMShadow(on: root)
        polishSoftJumpBrushBarnMossCrestMaterials(on: root)
    }

    private static func addHEMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHEMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpBrushBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEMStems(on root: SCNNode) {
        if root.childNode(withName: "htHEMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpBrushBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHEMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpBrushBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHEMBees(on root: SCNNode) {
        if root.childNode(withName: "htHEMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpBrushBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEMDew(on root: SCNNode) {
        if root.childNode(withName: "htHEMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpBrushBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHEMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHEMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpBrushBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHEMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHEMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpBrushBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHEMStone(on root: SCNNode) {
        if root.childNode(withName: "htHEMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpBrushBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHEMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHEMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpBrushBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHEMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpBrushBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEMBase(on root: SCNNode) {
        if root.childNode(withName: "htHEMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpBrushBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHEMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHEMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHEMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softJumpBrushBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpBrushBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
