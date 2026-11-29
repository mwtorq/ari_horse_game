import SceneKit
import UIKit

/// Soft HT SoftCutOffHardyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCutOffHardyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCCMBlooms(on: root)
        addCCMStems(on: root)
        addCCMLeaves(on: root)
        addCCMBees(on: root)
        addCCMDew(on: root)
        addCCMGrass(on: root)
        addCCMButterfly(on: root)
        addCCMStone(on: root)
        addCCMSoil(on: root)
        addCCMCloth(on: root)
        addCCMBase(on: root)
        addCCMShadow(on: root)
        polishSoftCutOffHardyMossCrestMaterials(on: root)
    }

    private static func addCCMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCCMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCutOffHardyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCMStems(on root: SCNNode) {
        if root.childNode(withName: "htCCMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCutOffHardyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCCMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCutOffHardyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCCMBees(on root: SCNNode) {
        if root.childNode(withName: "htCCMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCutOffHardyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCMDew(on root: SCNNode) {
        if root.childNode(withName: "htCCMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCutOffHardyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCCMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCCMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCutOffHardyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCCMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCCMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCutOffHardyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCCMStone(on root: SCNNode) {
        if root.childNode(withName: "htCCMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCutOffHardyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCCMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCCMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCutOffHardyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCCMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCutOffHardyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCMBase(on root: SCNNode) {
        if root.childNode(withName: "htCCMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCutOffHardyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCCMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCCMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCCMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCutOffHardyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCutOffHardyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
