import SceneKit
import UIKit

/// Soft HT SoftDryadsSaddleCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryadsSaddleCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAooBlooms(on: root)
        addAooStems(on: root)
        addAooLeaves(on: root)
        addAooBees(on: root)
        addAooDew(on: root)
        addAooGrass(on: root)
        addAooButterfly(on: root)
        addAooStone(on: root)
        addAooSoil(on: root)
        addAooCloth(on: root)
        addAooBase(on: root)
        addAooShadow(on: root)
        polishSoftDryadsSaddleCrestMaterials(on: root)
    }

    private static func addAooBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAooBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryadsSaddleCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAooStems(on root: SCNNode) {
        if root.childNode(withName: "htAooStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryadsSaddleCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAooLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAooLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryadsSaddleCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAooBees(on root: SCNNode) {
        if root.childNode(withName: "htAooBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryadsSaddleCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAooDew(on root: SCNNode) {
        if root.childNode(withName: "htAooDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryadsSaddleCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAooGrass(on root: SCNNode) {
        if root.childNode(withName: "htAooGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryadsSaddleCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAooButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAooButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryadsSaddleCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAooStone(on root: SCNNode) {
        if root.childNode(withName: "htAooStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryadsSaddleCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAooSoil(on root: SCNNode) {
        if root.childNode(withName: "htAooSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDryadsSaddleCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAooCloth(on root: SCNNode) {
        if root.childNode(withName: "htAooCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDryadsSaddleCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAooBase(on root: SCNNode) {
        if root.childNode(withName: "htAooBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDryadsSaddleCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAooShadow(on root: SCNNode) {
        if root.childNode(withName: "htAooShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAooShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDryadsSaddleCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryadsSaddleCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
