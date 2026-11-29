import SceneKit
import UIKit

/// Soft HT SoftStocksBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStocksBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGERBlooms(on: root)
        addGERStems(on: root)
        addGERLeaves(on: root)
        addGERBees(on: root)
        addGERDew(on: root)
        addGERGrass(on: root)
        addGERButterfly(on: root)
        addGERStone(on: root)
        addGERSoil(on: root)
        addGERCloth(on: root)
        addGERBase(on: root)
        addGERShadow(on: root)
        polishSoftStocksBarnMossCrestMaterials(on: root)
    }

    private static func addGERBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGERBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStocksBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGERStems(on root: SCNNode) {
        if root.childNode(withName: "htGERStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStocksBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGERLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGERLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStocksBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGERBees(on root: SCNNode) {
        if root.childNode(withName: "htGERBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStocksBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGERDew(on root: SCNNode) {
        if root.childNode(withName: "htGERDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStocksBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGERGrass(on root: SCNNode) {
        if root.childNode(withName: "htGERGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStocksBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGERButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGERButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStocksBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGERStone(on root: SCNNode) {
        if root.childNode(withName: "htGERStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStocksBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGERSoil(on root: SCNNode) {
        if root.childNode(withName: "htGERSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStocksBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGERCloth(on root: SCNNode) {
        if root.childNode(withName: "htGERCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStocksBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGERBase(on root: SCNNode) {
        if root.childNode(withName: "htGERBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStocksBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGERShadow(on root: SCNNode) {
        if root.childNode(withName: "htGERShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGERShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStocksBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStocksBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
