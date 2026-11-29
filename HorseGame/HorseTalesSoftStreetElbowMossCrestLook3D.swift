import SceneKit
import UIKit

/// Soft HT SoftStreetElbowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStreetElbowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSRBlooms(on: root)
        addCSRStems(on: root)
        addCSRLeaves(on: root)
        addCSRBees(on: root)
        addCSRDew(on: root)
        addCSRGrass(on: root)
        addCSRButterfly(on: root)
        addCSRStone(on: root)
        addCSRSoil(on: root)
        addCSRCloth(on: root)
        addCSRBase(on: root)
        addCSRShadow(on: root)
        polishSoftStreetElbowMossCrestMaterials(on: root)
    }

    private static func addCSRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStreetElbowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSRStems(on root: SCNNode) {
        if root.childNode(withName: "htCSRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStreetElbowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStreetElbowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSRBees(on root: SCNNode) {
        if root.childNode(withName: "htCSRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStreetElbowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSRDew(on root: SCNNode) {
        if root.childNode(withName: "htCSRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStreetElbowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStreetElbowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStreetElbowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSRStone(on root: SCNNode) {
        if root.childNode(withName: "htCSRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStreetElbowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStreetElbowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStreetElbowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSRBase(on root: SCNNode) {
        if root.childNode(withName: "htCSRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStreetElbowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSRShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStreetElbowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStreetElbowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
