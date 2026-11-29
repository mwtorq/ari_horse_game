import SceneKit
import UIKit

/// Soft HT SoftBatHousePanelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBatHousePanelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRVBlooms(on: root)
        addDRVStems(on: root)
        addDRVLeaves(on: root)
        addDRVBees(on: root)
        addDRVDew(on: root)
        addDRVGrass(on: root)
        addDRVButterfly(on: root)
        addDRVStone(on: root)
        addDRVSoil(on: root)
        addDRVCloth(on: root)
        addDRVBase(on: root)
        addDRVShadow(on: root)
        polishSoftBatHousePanelMossCrestMaterials(on: root)
    }

    private static func addDRVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBatHousePanelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRVStems(on root: SCNNode) {
        if root.childNode(withName: "htDRVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBatHousePanelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBatHousePanelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRVBees(on root: SCNNode) {
        if root.childNode(withName: "htDRVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBatHousePanelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRVDew(on root: SCNNode) {
        if root.childNode(withName: "htDRVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBatHousePanelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBatHousePanelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBatHousePanelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRVStone(on root: SCNNode) {
        if root.childNode(withName: "htDRVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBatHousePanelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBatHousePanelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBatHousePanelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRVBase(on root: SCNNode) {
        if root.childNode(withName: "htDRVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBatHousePanelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBatHousePanelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBatHousePanelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
