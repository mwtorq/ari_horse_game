import SceneKit
import UIKit

/// Soft HT SoftCarrierPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarrierPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOOBlooms(on: root)
        addBOOStems(on: root)
        addBOOLeaves(on: root)
        addBOOBees(on: root)
        addBOODew(on: root)
        addBOOGrass(on: root)
        addBOOButterfly(on: root)
        addBOOStone(on: root)
        addBOOSoil(on: root)
        addBOOCloth(on: root)
        addBOOBase(on: root)
        addBOOShadow(on: root)
        polishSoftCarrierPigeonMossCrestMaterials(on: root)
    }

    private static func addBOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarrierPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOOStems(on root: SCNNode) {
        if root.childNode(withName: "htBOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarrierPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarrierPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOOBees(on root: SCNNode) {
        if root.childNode(withName: "htBOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarrierPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOODew(on root: SCNNode) {
        if root.childNode(withName: "htBOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarrierPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarrierPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarrierPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOOStone(on root: SCNNode) {
        if root.childNode(withName: "htBOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarrierPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarrierPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarrierPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOOBase(on root: SCNNode) {
        if root.childNode(withName: "htBOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarrierPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCarrierPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarrierPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
