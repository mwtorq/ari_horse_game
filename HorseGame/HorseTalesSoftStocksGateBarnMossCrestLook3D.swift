import SceneKit
import UIKit

/// Soft HT SoftStocksGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStocksGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGESBlooms(on: root)
        addGESStems(on: root)
        addGESLeaves(on: root)
        addGESBees(on: root)
        addGESDew(on: root)
        addGESGrass(on: root)
        addGESButterfly(on: root)
        addGESStone(on: root)
        addGESSoil(on: root)
        addGESCloth(on: root)
        addGESBase(on: root)
        addGESShadow(on: root)
        polishSoftStocksGateBarnMossCrestMaterials(on: root)
    }

    private static func addGESBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGESBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStocksGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGESStems(on root: SCNNode) {
        if root.childNode(withName: "htGESStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStocksGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGESLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGESLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStocksGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGESBees(on root: SCNNode) {
        if root.childNode(withName: "htGESBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStocksGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGESDew(on root: SCNNode) {
        if root.childNode(withName: "htGESDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStocksGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGESGrass(on root: SCNNode) {
        if root.childNode(withName: "htGESGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStocksGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGESButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGESButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStocksGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGESStone(on root: SCNNode) {
        if root.childNode(withName: "htGESStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStocksGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGESSoil(on root: SCNNode) {
        if root.childNode(withName: "htGESSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStocksGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGESCloth(on root: SCNNode) {
        if root.childNode(withName: "htGESCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStocksGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGESBase(on root: SCNNode) {
        if root.childNode(withName: "htGESBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStocksGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGESShadow(on root: SCNNode) {
        if root.childNode(withName: "htGESShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGESShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStocksGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStocksGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
