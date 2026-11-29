import SceneKit
import UIKit

/// Soft HT SoftHalterPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRUBlooms(on: root)
        addHRUStems(on: root)
        addHRULeaves(on: root)
        addHRUBees(on: root)
        addHRUDew(on: root)
        addHRUGrass(on: root)
        addHRUButterfly(on: root)
        addHRUStone(on: root)
        addHRUSoil(on: root)
        addHRUCloth(on: root)
        addHRUBase(on: root)
        addHRUShadow(on: root)
        polishSoftHalterPadMossCrestMaterials(on: root)
    }

    private static func addHRUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRUStems(on root: SCNNode) {
        if root.childNode(withName: "htHRUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRUBees(on root: SCNNode) {
        if root.childNode(withName: "htHRUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRUDew(on root: SCNNode) {
        if root.childNode(withName: "htHRUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRUStone(on root: SCNNode) {
        if root.childNode(withName: "htHRUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRUBase(on root: SCNNode) {
        if root.childNode(withName: "htHRUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
