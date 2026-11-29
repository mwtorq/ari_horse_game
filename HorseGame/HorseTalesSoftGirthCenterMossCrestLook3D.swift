import SceneKit
import UIKit

/// Soft HT SoftGirthCenterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthCenterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVMBlooms(on: root)
        addHVMStems(on: root)
        addHVMLeaves(on: root)
        addHVMBees(on: root)
        addHVMDew(on: root)
        addHVMGrass(on: root)
        addHVMButterfly(on: root)
        addHVMStone(on: root)
        addHVMSoil(on: root)
        addHVMCloth(on: root)
        addHVMBase(on: root)
        addHVMShadow(on: root)
        polishSoftGirthCenterMossCrestMaterials(on: root)
    }

    private static func addHVMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthCenterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVMStems(on root: SCNNode) {
        if root.childNode(withName: "htHVMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthCenterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthCenterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVMBees(on root: SCNNode) {
        if root.childNode(withName: "htHVMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthCenterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVMDew(on root: SCNNode) {
        if root.childNode(withName: "htHVMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthCenterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthCenterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthCenterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVMStone(on root: SCNNode) {
        if root.childNode(withName: "htHVMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthCenterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthCenterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthCenterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVMBase(on root: SCNNode) {
        if root.childNode(withName: "htHVMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthCenterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGirthCenterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthCenterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
