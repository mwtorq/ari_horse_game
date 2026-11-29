import SceneKit
import UIKit

/// Soft HT SoftEdgerToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgerToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDHTBlooms(on: root)
        addDHTStems(on: root)
        addDHTLeaves(on: root)
        addDHTBees(on: root)
        addDHTDew(on: root)
        addDHTGrass(on: root)
        addDHTButterfly(on: root)
        addDHTStone(on: root)
        addDHTSoil(on: root)
        addDHTCloth(on: root)
        addDHTBase(on: root)
        addDHTShadow(on: root)
        polishSoftEdgerToolMossCrestMaterials(on: root)
    }

    private static func addDHTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDHTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgerToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHTStems(on root: SCNNode) {
        if root.childNode(withName: "htDHTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgerToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDHTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgerToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDHTBees(on root: SCNNode) {
        if root.childNode(withName: "htDHTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgerToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHTDew(on root: SCNNode) {
        if root.childNode(withName: "htDHTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgerToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDHTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDHTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgerToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDHTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDHTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgerToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDHTStone(on root: SCNNode) {
        if root.childNode(withName: "htDHTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgerToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDHTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDHTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgerToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDHTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgerToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHTBase(on root: SCNNode) {
        if root.childNode(withName: "htDHTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgerToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDHTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDHTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDHTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgerToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgerToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
