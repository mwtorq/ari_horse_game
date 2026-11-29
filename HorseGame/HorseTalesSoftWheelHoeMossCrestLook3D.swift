import SceneKit
import UIKit

/// Soft HT SoftWheelHoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWheelHoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMMBlooms(on: root)
        addDMMStems(on: root)
        addDMMLeaves(on: root)
        addDMMBees(on: root)
        addDMMDew(on: root)
        addDMMGrass(on: root)
        addDMMButterfly(on: root)
        addDMMStone(on: root)
        addDMMSoil(on: root)
        addDMMCloth(on: root)
        addDMMBase(on: root)
        addDMMShadow(on: root)
        polishSoftWheelHoeMossCrestMaterials(on: root)
    }

    private static func addDMMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWheelHoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMMStems(on root: SCNNode) {
        if root.childNode(withName: "htDMMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWheelHoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWheelHoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMMBees(on root: SCNNode) {
        if root.childNode(withName: "htDMMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWheelHoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMMDew(on root: SCNNode) {
        if root.childNode(withName: "htDMMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWheelHoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWheelHoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWheelHoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMMStone(on root: SCNNode) {
        if root.childNode(withName: "htDMMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWheelHoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelHoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelHoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMMBase(on root: SCNNode) {
        if root.childNode(withName: "htDMMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelHoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWheelHoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWheelHoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
