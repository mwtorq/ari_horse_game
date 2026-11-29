import SceneKit
import UIKit

/// Soft HT SoftHoofClearBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofClearBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSWBlooms(on: root)
        addFSWStems(on: root)
        addFSWLeaves(on: root)
        addFSWBees(on: root)
        addFSWDew(on: root)
        addFSWGrass(on: root)
        addFSWButterfly(on: root)
        addFSWStone(on: root)
        addFSWSoil(on: root)
        addFSWCloth(on: root)
        addFSWBase(on: root)
        addFSWShadow(on: root)
        polishSoftHoofClearBarnMossCrestMaterials(on: root)
    }

    private static func addFSWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofClearBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSWStems(on root: SCNNode) {
        if root.childNode(withName: "htFSWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofClearBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofClearBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSWBees(on root: SCNNode) {
        if root.childNode(withName: "htFSWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofClearBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSWDew(on root: SCNNode) {
        if root.childNode(withName: "htFSWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofClearBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofClearBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofClearBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSWStone(on root: SCNNode) {
        if root.childNode(withName: "htFSWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofClearBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofClearBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofClearBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSWBase(on root: SCNNode) {
        if root.childNode(withName: "htFSWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofClearBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHoofClearBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofClearBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
