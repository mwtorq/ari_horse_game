import SceneKit
import UIKit

/// Soft HT SoftBarbPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarbPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPMBlooms(on: root)
        addBPMStems(on: root)
        addBPMLeaves(on: root)
        addBPMBees(on: root)
        addBPMDew(on: root)
        addBPMGrass(on: root)
        addBPMButterfly(on: root)
        addBPMStone(on: root)
        addBPMSoil(on: root)
        addBPMCloth(on: root)
        addBPMBase(on: root)
        addBPMShadow(on: root)
        polishSoftBarbPigeonMossCrestMaterials(on: root)
    }

    private static func addBPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarbPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPMStems(on root: SCNNode) {
        if root.childNode(withName: "htBPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarbPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarbPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPMBees(on root: SCNNode) {
        if root.childNode(withName: "htBPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarbPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPMDew(on root: SCNNode) {
        if root.childNode(withName: "htBPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarbPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarbPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarbPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPMStone(on root: SCNNode) {
        if root.childNode(withName: "htBPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarbPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarbPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarbPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPMBase(on root: SCNNode) {
        if root.childNode(withName: "htBPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarbPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarbPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarbPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
