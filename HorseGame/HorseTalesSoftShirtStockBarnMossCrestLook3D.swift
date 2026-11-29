import SceneKit
import UIKit

/// Soft HT SoftShirtStockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtStockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJYBlooms(on: root)
        addIJYStems(on: root)
        addIJYLeaves(on: root)
        addIJYBees(on: root)
        addIJYDew(on: root)
        addIJYGrass(on: root)
        addIJYButterfly(on: root)
        addIJYStone(on: root)
        addIJYSoil(on: root)
        addIJYCloth(on: root)
        addIJYBase(on: root)
        addIJYShadow(on: root)
        polishSoftShirtStockBarnMossCrestMaterials(on: root)
    }

    private static func addIJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtStockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJYStems(on root: SCNNode) {
        if root.childNode(withName: "htIJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtStockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtStockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJYBees(on root: SCNNode) {
        if root.childNode(withName: "htIJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtStockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJYDew(on root: SCNNode) {
        if root.childNode(withName: "htIJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtStockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtStockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtStockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJYStone(on root: SCNNode) {
        if root.childNode(withName: "htIJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtStockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtStockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtStockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJYBase(on root: SCNNode) {
        if root.childNode(withName: "htIJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtStockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShirtStockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtStockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
