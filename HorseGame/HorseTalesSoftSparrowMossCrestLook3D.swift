import SceneKit
import UIKit

/// Soft HT SoftSparrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSparrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQwqBlooms(on: root)
        addQwqStems(on: root)
        addQwqLeaves(on: root)
        addQwqBees(on: root)
        addQwqDew(on: root)
        addQwqGrass(on: root)
        addQwqButterfly(on: root)
        addQwqStone(on: root)
        addQwqSoil(on: root)
        addQwqCloth(on: root)
        addQwqBase(on: root)
        addQwqShadow(on: root)
        polishSoftSparrowMossCrestMaterials(on: root)
    }

    private static func addQwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSparrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQwqStems(on root: SCNNode) {
        if root.childNode(withName: "htQwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSparrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSparrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQwqBees(on root: SCNNode) {
        if root.childNode(withName: "htQwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSparrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQwqDew(on root: SCNNode) {
        if root.childNode(withName: "htQwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSparrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htQwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSparrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSparrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQwqStone(on root: SCNNode) {
        if root.childNode(withName: "htQwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSparrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htQwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htQwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQwqBase(on root: SCNNode) {
        if root.childNode(withName: "htQwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htQwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSparrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSparrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
