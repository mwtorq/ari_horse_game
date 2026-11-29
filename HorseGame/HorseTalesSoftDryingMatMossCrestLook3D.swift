import SceneKit
import UIKit

/// Soft HT SoftDryingMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryingMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYOBlooms(on: root)
        addDYOStems(on: root)
        addDYOLeaves(on: root)
        addDYOBees(on: root)
        addDYODew(on: root)
        addDYOGrass(on: root)
        addDYOButterfly(on: root)
        addDYOStone(on: root)
        addDYOSoil(on: root)
        addDYOCloth(on: root)
        addDYOBase(on: root)
        addDYOShadow(on: root)
        polishSoftDryingMatMossCrestMaterials(on: root)
    }

    private static func addDYOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryingMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYOStems(on root: SCNNode) {
        if root.childNode(withName: "htDYOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryingMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryingMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYOBees(on root: SCNNode) {
        if root.childNode(withName: "htDYOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryingMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYODew(on root: SCNNode) {
        if root.childNode(withName: "htDYODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryingMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryingMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryingMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYOStone(on root: SCNNode) {
        if root.childNode(withName: "htDYOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryingMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryingMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryingMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYOBase(on root: SCNNode) {
        if root.childNode(withName: "htDYOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryingMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDryingMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryingMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
