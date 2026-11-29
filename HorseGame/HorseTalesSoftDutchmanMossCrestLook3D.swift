import SceneKit
import UIKit

/// Soft HT SoftDutchmanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDutchmanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXajBlooms(on: root)
        addXajStems(on: root)
        addXajLeaves(on: root)
        addXajBees(on: root)
        addXajDew(on: root)
        addXajGrass(on: root)
        addXajButterfly(on: root)
        addXajStone(on: root)
        addXajSoil(on: root)
        addXajCloth(on: root)
        addXajBase(on: root)
        addXajShadow(on: root)
        polishSoftDutchmanMossCrestMaterials(on: root)
    }

    private static func addXajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDutchmanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXajStems(on root: SCNNode) {
        if root.childNode(withName: "htXajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDutchmanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDutchmanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXajBees(on root: SCNNode) {
        if root.childNode(withName: "htXajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDutchmanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXajDew(on root: SCNNode) {
        if root.childNode(withName: "htXajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDutchmanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXajGrass(on root: SCNNode) {
        if root.childNode(withName: "htXajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDutchmanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDutchmanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXajStone(on root: SCNNode) {
        if root.childNode(withName: "htXajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDutchmanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXajSoil(on root: SCNNode) {
        if root.childNode(withName: "htXajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDutchmanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXajCloth(on root: SCNNode) {
        if root.childNode(withName: "htXajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDutchmanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXajBase(on root: SCNNode) {
        if root.childNode(withName: "htXajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDutchmanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXajShadow(on root: SCNNode) {
        if root.childNode(withName: "htXajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXajShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDutchmanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDutchmanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
