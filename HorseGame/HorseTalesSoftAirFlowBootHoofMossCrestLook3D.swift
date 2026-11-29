import SceneKit
import UIKit

/// Soft HT SoftAirFlowBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirFlowBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCCBlooms(on: root)
        addFCCStems(on: root)
        addFCCLeaves(on: root)
        addFCCBees(on: root)
        addFCCDew(on: root)
        addFCCGrass(on: root)
        addFCCButterfly(on: root)
        addFCCStone(on: root)
        addFCCSoil(on: root)
        addFCCCloth(on: root)
        addFCCBase(on: root)
        addFCCShadow(on: root)
        polishSoftAirFlowBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirFlowBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCCStems(on root: SCNNode) {
        if root.childNode(withName: "htFCCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirFlowBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirFlowBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCCBees(on root: SCNNode) {
        if root.childNode(withName: "htFCCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirFlowBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCCDew(on root: SCNNode) {
        if root.childNode(withName: "htFCCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirFlowBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirFlowBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirFlowBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCCStone(on root: SCNNode) {
        if root.childNode(withName: "htFCCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirFlowBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirFlowBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirFlowBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCCBase(on root: SCNNode) {
        if root.childNode(withName: "htFCCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirFlowBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAirFlowBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirFlowBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
