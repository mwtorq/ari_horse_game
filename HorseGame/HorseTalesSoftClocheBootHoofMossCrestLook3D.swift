import SceneKit
import UIKit

/// Soft HT SoftClocheBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClocheBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCMBlooms(on: root)
        addFCMStems(on: root)
        addFCMLeaves(on: root)
        addFCMBees(on: root)
        addFCMDew(on: root)
        addFCMGrass(on: root)
        addFCMButterfly(on: root)
        addFCMStone(on: root)
        addFCMSoil(on: root)
        addFCMCloth(on: root)
        addFCMBase(on: root)
        addFCMShadow(on: root)
        polishSoftClocheBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softClocheBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCMStems(on root: SCNNode) {
        if root.childNode(withName: "htFCMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softClocheBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softClocheBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCMBees(on root: SCNNode) {
        if root.childNode(withName: "htFCMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softClocheBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCMDew(on root: SCNNode) {
        if root.childNode(withName: "htFCMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softClocheBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softClocheBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softClocheBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCMStone(on root: SCNNode) {
        if root.childNode(withName: "htFCMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softClocheBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClocheBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClocheBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCMBase(on root: SCNNode) {
        if root.childNode(withName: "htFCMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClocheBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClocheBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClocheBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
