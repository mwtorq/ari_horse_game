import SceneKit
import UIKit

/// Soft HT SoftAftercoolerAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAftercoolerAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMMBlooms(on: root)
        addEMMStems(on: root)
        addEMMLeaves(on: root)
        addEMMBees(on: root)
        addEMMDew(on: root)
        addEMMGrass(on: root)
        addEMMButterfly(on: root)
        addEMMStone(on: root)
        addEMMSoil(on: root)
        addEMMCloth(on: root)
        addEMMBase(on: root)
        addEMMShadow(on: root)
        polishSoftAftercoolerAirMossCrestMaterials(on: root)
    }

    private static func addEMMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAftercoolerAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMMStems(on root: SCNNode) {
        if root.childNode(withName: "htEMMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAftercoolerAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAftercoolerAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMMBees(on root: SCNNode) {
        if root.childNode(withName: "htEMMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAftercoolerAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMMDew(on root: SCNNode) {
        if root.childNode(withName: "htEMMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAftercoolerAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAftercoolerAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAftercoolerAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMMStone(on root: SCNNode) {
        if root.childNode(withName: "htEMMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAftercoolerAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAftercoolerAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAftercoolerAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMMBase(on root: SCNNode) {
        if root.childNode(withName: "htEMMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAftercoolerAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAftercoolerAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAftercoolerAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
