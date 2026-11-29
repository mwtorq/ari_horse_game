import SceneKit
import UIKit

/// Soft HT SoftOrbitalPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrbitalPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIZBlooms(on: root)
        addDIZStems(on: root)
        addDIZLeaves(on: root)
        addDIZBees(on: root)
        addDIZDew(on: root)
        addDIZGrass(on: root)
        addDIZButterfly(on: root)
        addDIZStone(on: root)
        addDIZSoil(on: root)
        addDIZCloth(on: root)
        addDIZBase(on: root)
        addDIZShadow(on: root)
        polishSoftOrbitalPadMossCrestMaterials(on: root)
    }

    private static func addDIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrbitalPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIZStems(on root: SCNNode) {
        if root.childNode(withName: "htDIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrbitalPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrbitalPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIZBees(on root: SCNNode) {
        if root.childNode(withName: "htDIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrbitalPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIZDew(on root: SCNNode) {
        if root.childNode(withName: "htDIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrbitalPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrbitalPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrbitalPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIZStone(on root: SCNNode) {
        if root.childNode(withName: "htDIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrbitalPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrbitalPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrbitalPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIZBase(on root: SCNNode) {
        if root.childNode(withName: "htDIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrbitalPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrbitalPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrbitalPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
