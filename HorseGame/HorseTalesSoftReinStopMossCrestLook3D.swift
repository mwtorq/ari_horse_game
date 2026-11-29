import SceneKit
import UIKit

/// Soft HT SoftReinStopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinStopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBIBlooms(on: root)
        addBBIStems(on: root)
        addBBILeaves(on: root)
        addBBIBees(on: root)
        addBBIDew(on: root)
        addBBIGrass(on: root)
        addBBIButterfly(on: root)
        addBBIStone(on: root)
        addBBISoil(on: root)
        addBBICloth(on: root)
        addBBIBase(on: root)
        addBBIShadow(on: root)
        polishSoftReinStopMossCrestMaterials(on: root)
    }

    private static func addBBIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinStopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBIStems(on root: SCNNode) {
        if root.childNode(withName: "htBBIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinStopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinStopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBIBees(on root: SCNNode) {
        if root.childNode(withName: "htBBIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinStopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBIDew(on root: SCNNode) {
        if root.childNode(withName: "htBBIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinStopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinStopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinStopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBIStone(on root: SCNNode) {
        if root.childNode(withName: "htBBIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinStopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBISoil(on root: SCNNode) {
        if root.childNode(withName: "htBBISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinStopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBICloth(on root: SCNNode) {
        if root.childNode(withName: "htBBICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinStopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBIBase(on root: SCNNode) {
        if root.childNode(withName: "htBBIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinStopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinStopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinStopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
