import SceneKit
import UIKit

/// Soft HT SoftStockPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStockPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEQBlooms(on: root)
        addBEQStems(on: root)
        addBEQLeaves(on: root)
        addBEQBees(on: root)
        addBEQDew(on: root)
        addBEQGrass(on: root)
        addBEQButterfly(on: root)
        addBEQStone(on: root)
        addBEQSoil(on: root)
        addBEQCloth(on: root)
        addBEQBase(on: root)
        addBEQShadow(on: root)
        polishSoftStockPinMossCrestMaterials(on: root)
    }

    private static func addBEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStockPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEQStems(on root: SCNNode) {
        if root.childNode(withName: "htBEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStockPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStockPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEQBees(on root: SCNNode) {
        if root.childNode(withName: "htBEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStockPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEQDew(on root: SCNNode) {
        if root.childNode(withName: "htBEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStockPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStockPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStockPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEQStone(on root: SCNNode) {
        if root.childNode(withName: "htBEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStockPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStockPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStockPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEQBase(on root: SCNNode) {
        if root.childNode(withName: "htBEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStockPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStockPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStockPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
