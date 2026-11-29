import SceneKit
import UIKit

/// Soft HT SoftRoundoverBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundoverBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDEMBlooms(on: root)
        addDEMStems(on: root)
        addDEMLeaves(on: root)
        addDEMBees(on: root)
        addDEMDew(on: root)
        addDEMGrass(on: root)
        addDEMButterfly(on: root)
        addDEMStone(on: root)
        addDEMSoil(on: root)
        addDEMCloth(on: root)
        addDEMBase(on: root)
        addDEMShadow(on: root)
        polishSoftRoundoverBitMossCrestMaterials(on: root)
    }

    private static func addDEMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDEMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundoverBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEMStems(on root: SCNNode) {
        if root.childNode(withName: "htDEMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundoverBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDEMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundoverBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDEMBees(on root: SCNNode) {
        if root.childNode(withName: "htDEMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundoverBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEMDew(on root: SCNNode) {
        if root.childNode(withName: "htDEMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundoverBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDEMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDEMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundoverBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDEMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDEMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundoverBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDEMStone(on root: SCNNode) {
        if root.childNode(withName: "htDEMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundoverBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDEMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDEMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundoverBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDEMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundoverBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEMBase(on root: SCNNode) {
        if root.childNode(withName: "htDEMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundoverBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDEMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDEMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDEMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRoundoverBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundoverBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
