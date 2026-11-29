import SceneKit
import UIKit

/// Soft HT SoftRatchetSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRatchetSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVMBlooms(on: root)
        addCVMStems(on: root)
        addCVMLeaves(on: root)
        addCVMBees(on: root)
        addCVMDew(on: root)
        addCVMGrass(on: root)
        addCVMButterfly(on: root)
        addCVMStone(on: root)
        addCVMSoil(on: root)
        addCVMCloth(on: root)
        addCVMBase(on: root)
        addCVMShadow(on: root)
        polishSoftRatchetSetMossCrestMaterials(on: root)
    }

    private static func addCVMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRatchetSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVMStems(on root: SCNNode) {
        if root.childNode(withName: "htCVMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRatchetSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRatchetSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVMBees(on root: SCNNode) {
        if root.childNode(withName: "htCVMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRatchetSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVMDew(on root: SCNNode) {
        if root.childNode(withName: "htCVMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRatchetSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVMGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRatchetSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRatchetSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVMStone(on root: SCNNode) {
        if root.childNode(withName: "htCVMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRatchetSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVMSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRatchetSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVMCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRatchetSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVMBase(on root: SCNNode) {
        if root.childNode(withName: "htCVMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRatchetSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVMShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVMShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRatchetSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRatchetSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
