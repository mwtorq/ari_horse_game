import SceneKit
import UIKit

/// Soft HT SoftTurntablePaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurntablePaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOOBlooms(on: root)
        addEOOStems(on: root)
        addEOOLeaves(on: root)
        addEOOBees(on: root)
        addEOODew(on: root)
        addEOOGrass(on: root)
        addEOOButterfly(on: root)
        addEOOStone(on: root)
        addEOOSoil(on: root)
        addEOOCloth(on: root)
        addEOOBase(on: root)
        addEOOShadow(on: root)
        polishSoftTurntablePaintMossCrestMaterials(on: root)
    }

    private static func addEOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurntablePaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOOStems(on root: SCNNode) {
        if root.childNode(withName: "htEOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurntablePaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurntablePaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOOBees(on root: SCNNode) {
        if root.childNode(withName: "htEOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurntablePaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOODew(on root: SCNNode) {
        if root.childNode(withName: "htEOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurntablePaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurntablePaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurntablePaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOOStone(on root: SCNNode) {
        if root.childNode(withName: "htEOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurntablePaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurntablePaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurntablePaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOOBase(on root: SCNNode) {
        if root.childNode(withName: "htEOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurntablePaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurntablePaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurntablePaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
