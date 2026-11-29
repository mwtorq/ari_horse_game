import SceneKit
import UIKit

/// Soft HT SoftSaddleBlanketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleBlanketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGycBlooms(on: root)
        addGycStems(on: root)
        addGycLeaves(on: root)
        addGycBees(on: root)
        addGycDew(on: root)
        addGycGrass(on: root)
        addGycButterfly(on: root)
        addGycStone(on: root)
        addGycSoil(on: root)
        addGycCloth(on: root)
        addGycBase(on: root)
        addGycShadow(on: root)
        polishSoftSaddleBlanketMossCrestMaterials(on: root)
    }

    private static func addGycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleBlanketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGycStems(on root: SCNNode) {
        if root.childNode(withName: "htGycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleBlanketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleBlanketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGycBees(on root: SCNNode) {
        if root.childNode(withName: "htGycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleBlanketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGycDew(on root: SCNNode) {
        if root.childNode(withName: "htGycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleBlanketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGycGrass(on root: SCNNode) {
        if root.childNode(withName: "htGycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleBlanketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleBlanketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGycStone(on root: SCNNode) {
        if root.childNode(withName: "htGycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleBlanketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGycSoil(on root: SCNNode) {
        if root.childNode(withName: "htGycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleBlanketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGycCloth(on root: SCNNode) {
        if root.childNode(withName: "htGycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleBlanketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGycBase(on root: SCNNode) {
        if root.childNode(withName: "htGycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleBlanketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGycShadow(on root: SCNNode) {
        if root.childNode(withName: "htGycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGycShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSaddleBlanketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleBlanketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
