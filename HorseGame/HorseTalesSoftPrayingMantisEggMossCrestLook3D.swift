import SceneKit
import UIKit

/// Soft HT SoftPrayingMantisEggMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrayingMantisEggMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDROBlooms(on: root)
        addDROStems(on: root)
        addDROLeaves(on: root)
        addDROBees(on: root)
        addDRODew(on: root)
        addDROGrass(on: root)
        addDROButterfly(on: root)
        addDROStone(on: root)
        addDROSoil(on: root)
        addDROCloth(on: root)
        addDROBase(on: root)
        addDROShadow(on: root)
        polishSoftPrayingMantisEggMossCrestMaterials(on: root)
    }

    private static func addDROBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDROBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrayingMantisEggMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDROStems(on root: SCNNode) {
        if root.childNode(withName: "htDROStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrayingMantisEggMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDROLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDROLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrayingMantisEggMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDROBees(on root: SCNNode) {
        if root.childNode(withName: "htDROBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrayingMantisEggMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRODew(on root: SCNNode) {
        if root.childNode(withName: "htDRODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrayingMantisEggMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDROGrass(on root: SCNNode) {
        if root.childNode(withName: "htDROGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrayingMantisEggMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDROButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDROButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrayingMantisEggMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDROStone(on root: SCNNode) {
        if root.childNode(withName: "htDROStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrayingMantisEggMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDROSoil(on root: SCNNode) {
        if root.childNode(withName: "htDROSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrayingMantisEggMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDROCloth(on root: SCNNode) {
        if root.childNode(withName: "htDROCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrayingMantisEggMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDROBase(on root: SCNNode) {
        if root.childNode(withName: "htDROBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrayingMantisEggMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDROShadow(on root: SCNNode) {
        if root.childNode(withName: "htDROShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDROShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPrayingMantisEggMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrayingMantisEggMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
