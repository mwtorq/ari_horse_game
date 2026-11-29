import SceneKit
import UIKit

/// Soft HT SoftLadleHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLadleHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVMBlooms(on: root)
        addDVMStems(on: root)
        addDVMLeaves(on: root)
        addDVMBees(on: root)
        addDVMDew(on: root)
        addDVMGrass(on: root)
        addDVMButterfly(on: root)
        addDVMStone(on: root)
        addDVMSoil(on: root)
        addDVMCloth(on: root)
        addDVMBase(on: root)
        addDVMShadow(on: root)
        polishSoftLadleHookMossCrestMaterials(on: root)
    }

    private static func addDVMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLadleHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVMStems(on root: SCNNode) {
        if root.childNode(withName: "htDVMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLadleHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLadleHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVMBees(on root: SCNNode) {
        if root.childNode(withName: "htDVMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLadleHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVMDew(on root: SCNNode) {
        if root.childNode(withName: "htDVMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLadleHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLadleHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLadleHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVMStone(on root: SCNNode) {
        if root.childNode(withName: "htDVMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLadleHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLadleHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLadleHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVMBase(on root: SCNNode) {
        if root.childNode(withName: "htDVMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLadleHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLadleHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLadleHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
