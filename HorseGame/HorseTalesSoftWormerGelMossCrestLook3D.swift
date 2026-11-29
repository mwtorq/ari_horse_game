import SceneKit
import UIKit

/// Soft HT SoftWormerGelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWormerGelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTDBlooms(on: root)
        addBTDStems(on: root)
        addBTDLeaves(on: root)
        addBTDBees(on: root)
        addBTDDew(on: root)
        addBTDGrass(on: root)
        addBTDButterfly(on: root)
        addBTDStone(on: root)
        addBTDSoil(on: root)
        addBTDCloth(on: root)
        addBTDBase(on: root)
        addBTDShadow(on: root)
        polishSoftWormerGelMossCrestMaterials(on: root)
    }

    private static func addBTDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWormerGelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTDStems(on root: SCNNode) {
        if root.childNode(withName: "htBTDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWormerGelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWormerGelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTDBees(on root: SCNNode) {
        if root.childNode(withName: "htBTDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWormerGelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTDDew(on root: SCNNode) {
        if root.childNode(withName: "htBTDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWormerGelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWormerGelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWormerGelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTDStone(on root: SCNNode) {
        if root.childNode(withName: "htBTDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWormerGelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWormerGelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWormerGelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTDBase(on root: SCNNode) {
        if root.childNode(withName: "htBTDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWormerGelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWormerGelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWormerGelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
