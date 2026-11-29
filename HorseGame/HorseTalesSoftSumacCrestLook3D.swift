import SceneKit
import UIKit

/// Soft HT SoftSumacCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSumacCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSuoBlooms(on: root)
        addSuoStems(on: root)
        addSuoLeaves(on: root)
        addSuoBees(on: root)
        addSuoDew(on: root)
        addSuoGrass(on: root)
        addSuoButterfly(on: root)
        addSuoStone(on: root)
        addSuoSoil(on: root)
        addSuoCloth(on: root)
        addSuoBase(on: root)
        addSuoShadow(on: root)
        polishSoftSumacCrestMaterials(on: root)
    }

    private static func addSuoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSuoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSumacCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuoStems(on root: SCNNode) {
        if root.childNode(withName: "htSuoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSumacCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSuoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSuoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSumacCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSuoBees(on root: SCNNode) {
        if root.childNode(withName: "htSuoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSumacCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuoDew(on root: SCNNode) {
        if root.childNode(withName: "htSuoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSumacCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSuoGrass(on root: SCNNode) {
        if root.childNode(withName: "htSuoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSumacCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSuoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSuoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSumacCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSuoStone(on root: SCNNode) {
        if root.childNode(withName: "htSuoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSumacCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSuoSoil(on root: SCNNode) {
        if root.childNode(withName: "htSuoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSumacCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuoCloth(on root: SCNNode) {
        if root.childNode(withName: "htSuoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSumacCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuoBase(on root: SCNNode) {
        if root.childNode(withName: "htSuoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSumacCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSuoShadow(on root: SCNNode) {
        if root.childNode(withName: "htSuoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSuoShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSumacCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSumacCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
