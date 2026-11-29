import SceneKit
import UIKit

/// Soft HT SoftQuickDisconnectAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuickDisconnectAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENIBlooms(on: root)
        addENIStems(on: root)
        addENILeaves(on: root)
        addENIBees(on: root)
        addENIDew(on: root)
        addENIGrass(on: root)
        addENIButterfly(on: root)
        addENIStone(on: root)
        addENISoil(on: root)
        addENICloth(on: root)
        addENIBase(on: root)
        addENIShadow(on: root)
        polishSoftQuickDisconnectAirMossCrestMaterials(on: root)
    }

    private static func addENIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuickDisconnectAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENIStems(on root: SCNNode) {
        if root.childNode(withName: "htENIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuickDisconnectAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENILeaves(on root: SCNNode) {
        if root.childNode(withName: "htENILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuickDisconnectAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENIBees(on root: SCNNode) {
        if root.childNode(withName: "htENIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuickDisconnectAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENIDew(on root: SCNNode) {
        if root.childNode(withName: "htENIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuickDisconnectAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENIGrass(on root: SCNNode) {
        if root.childNode(withName: "htENIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuickDisconnectAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuickDisconnectAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENIStone(on root: SCNNode) {
        if root.childNode(withName: "htENIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuickDisconnectAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENISoil(on root: SCNNode) {
        if root.childNode(withName: "htENISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuickDisconnectAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENICloth(on root: SCNNode) {
        if root.childNode(withName: "htENICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuickDisconnectAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENIBase(on root: SCNNode) {
        if root.childNode(withName: "htENIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuickDisconnectAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENIShadow(on root: SCNNode) {
        if root.childNode(withName: "htENIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softQuickDisconnectAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuickDisconnectAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
