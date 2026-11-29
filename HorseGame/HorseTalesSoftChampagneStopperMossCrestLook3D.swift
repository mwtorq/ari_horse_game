import SceneKit
import UIKit

/// Soft HT SoftChampagneStopperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampagneStopperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYCBlooms(on: root)
        addDYCStems(on: root)
        addDYCLeaves(on: root)
        addDYCBees(on: root)
        addDYCDew(on: root)
        addDYCGrass(on: root)
        addDYCButterfly(on: root)
        addDYCStone(on: root)
        addDYCSoil(on: root)
        addDYCCloth(on: root)
        addDYCBase(on: root)
        addDYCShadow(on: root)
        polishSoftChampagneStopperMossCrestMaterials(on: root)
    }

    private static func addDYCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampagneStopperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYCStems(on root: SCNNode) {
        if root.childNode(withName: "htDYCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampagneStopperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampagneStopperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYCBees(on root: SCNNode) {
        if root.childNode(withName: "htDYCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampagneStopperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYCDew(on root: SCNNode) {
        if root.childNode(withName: "htDYCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampagneStopperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYCGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampagneStopperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampagneStopperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYCStone(on root: SCNNode) {
        if root.childNode(withName: "htDYCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampagneStopperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYCSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampagneStopperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYCCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampagneStopperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYCBase(on root: SCNNode) {
        if root.childNode(withName: "htDYCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampagneStopperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYCShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChampagneStopperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampagneStopperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
