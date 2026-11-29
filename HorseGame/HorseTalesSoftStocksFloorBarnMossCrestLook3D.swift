import SceneKit
import UIKit

/// Soft HT SoftStocksFloorBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStocksFloorBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGETBlooms(on: root)
        addGETStems(on: root)
        addGETLeaves(on: root)
        addGETBees(on: root)
        addGETDew(on: root)
        addGETGrass(on: root)
        addGETButterfly(on: root)
        addGETStone(on: root)
        addGETSoil(on: root)
        addGETCloth(on: root)
        addGETBase(on: root)
        addGETShadow(on: root)
        polishSoftStocksFloorBarnMossCrestMaterials(on: root)
    }

    private static func addGETBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGETBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStocksFloorBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGETStems(on root: SCNNode) {
        if root.childNode(withName: "htGETStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStocksFloorBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGETLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGETLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStocksFloorBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGETBees(on root: SCNNode) {
        if root.childNode(withName: "htGETBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStocksFloorBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGETDew(on root: SCNNode) {
        if root.childNode(withName: "htGETDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStocksFloorBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGETGrass(on root: SCNNode) {
        if root.childNode(withName: "htGETGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStocksFloorBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGETButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGETButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStocksFloorBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGETStone(on root: SCNNode) {
        if root.childNode(withName: "htGETStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStocksFloorBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGETSoil(on root: SCNNode) {
        if root.childNode(withName: "htGETSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStocksFloorBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGETCloth(on root: SCNNode) {
        if root.childNode(withName: "htGETCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStocksFloorBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGETBase(on root: SCNNode) {
        if root.childNode(withName: "htGETBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStocksFloorBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGETShadow(on root: SCNNode) {
        if root.childNode(withName: "htGETShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGETShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStocksFloorBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStocksFloorBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
