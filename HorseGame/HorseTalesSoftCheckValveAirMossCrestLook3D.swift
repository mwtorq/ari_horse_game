import SceneKit
import UIKit

/// Soft HT SoftCheckValveAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCheckValveAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEMCBlooms(on: root)
        addEMCStems(on: root)
        addEMCLeaves(on: root)
        addEMCBees(on: root)
        addEMCDew(on: root)
        addEMCGrass(on: root)
        addEMCButterfly(on: root)
        addEMCStone(on: root)
        addEMCSoil(on: root)
        addEMCCloth(on: root)
        addEMCBase(on: root)
        addEMCShadow(on: root)
        polishSoftCheckValveAirMossCrestMaterials(on: root)
    }

    private static func addEMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCheckValveAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMCStems(on root: SCNNode) {
        if root.childNode(withName: "htEMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCheckValveAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCheckValveAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEMCBees(on root: SCNNode) {
        if root.childNode(withName: "htEMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCheckValveAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMCDew(on root: SCNNode) {
        if root.childNode(withName: "htEMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCheckValveAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCheckValveAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCheckValveAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEMCStone(on root: SCNNode) {
        if root.childNode(withName: "htEMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCheckValveAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCheckValveAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCheckValveAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMCBase(on root: SCNNode) {
        if root.childNode(withName: "htEMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCheckValveAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEMCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCheckValveAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCheckValveAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
