import SceneKit
import UIKit

/// Soft HT SoftOilDrainPanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOilDrainPanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECMBlooms(on: root)
        addECMStems(on: root)
        addECMLeaves(on: root)
        addECMBees(on: root)
        addECMDew(on: root)
        addECMGrass(on: root)
        addECMButterfly(on: root)
        addECMStone(on: root)
        addECMSoil(on: root)
        addECMCloth(on: root)
        addECMBase(on: root)
        addECMShadow(on: root)
        polishSoftOilDrainPanMossCrestMaterials(on: root)
    }

    private static func addECMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softOilDrainPanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECMStems(on root: SCNNode) {
        if root.childNode(withName: "htECMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softOilDrainPanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softOilDrainPanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECMBees(on root: SCNNode) {
        if root.childNode(withName: "htECMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softOilDrainPanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECMDew(on root: SCNNode) {
        if root.childNode(withName: "htECMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softOilDrainPanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECMGrass(on root: SCNNode) {
        if root.childNode(withName: "htECMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softOilDrainPanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softOilDrainPanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECMStone(on root: SCNNode) {
        if root.childNode(withName: "htECMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softOilDrainPanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECMSoil(on root: SCNNode) {
        if root.childNode(withName: "htECMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOilDrainPanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECMCloth(on root: SCNNode) {
        if root.childNode(withName: "htECMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOilDrainPanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECMBase(on root: SCNNode) {
        if root.childNode(withName: "htECMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOilDrainPanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECMShadow(on root: SCNNode) {
        if root.childNode(withName: "htECMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softOilDrainPanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOilDrainPanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
