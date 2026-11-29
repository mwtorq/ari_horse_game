import SceneKit
import UIKit

/// Soft HT SoftBergamot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBergamotLook3D {

    static func applyAll(on root: SCNNode) {
        addBrgBlooms(on: root)
        addBrgStems(on: root)
        addBrgLeaves(on: root)
        addBrgBees(on: root)
        addBrgDew(on: root)
        addBrgGrass(on: root)
        addBrgButterfly(on: root)
        addBrgStone(on: root)
        addBrgSoil(on: root)
        addBrgCloth(on: root)
        addBrgBase(on: root)
        addBrgShadow(on: root)
        polishSoftBergamotMaterials(on: root)
    }

    private static func addBrgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBrgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBergamotBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrgStems(on root: SCNNode) {
        if root.childNode(withName: "htBrgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBergamotStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBrgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBergamotLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBrgBees(on root: SCNNode) {
        if root.childNode(withName: "htBrgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBergamotBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrgDew(on root: SCNNode) {
        if root.childNode(withName: "htBrgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBergamotDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBrgGrass(on root: SCNNode) {
        if root.childNode(withName: "htBrgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBergamotGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBrgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBrgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBergamotButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrgStone(on root: SCNNode) {
        if root.childNode(withName: "htBrgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBergamotStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrgSoil(on root: SCNNode) {
        if root.childNode(withName: "htBrgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBergamotSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrgCloth(on root: SCNNode) {
        if root.childNode(withName: "htBrgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBergamotCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrgBase(on root: SCNNode) {
        if root.childNode(withName: "htBrgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBergamotBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrgShadow(on root: SCNNode) {
        if root.childNode(withName: "htBrgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrgShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBergamotShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBergamotMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
