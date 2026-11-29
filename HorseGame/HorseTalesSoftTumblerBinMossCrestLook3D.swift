import SceneKit
import UIKit

/// Soft HT SoftTumblerBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTumblerBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOQBlooms(on: root)
        addDOQStems(on: root)
        addDOQLeaves(on: root)
        addDOQBees(on: root)
        addDOQDew(on: root)
        addDOQGrass(on: root)
        addDOQButterfly(on: root)
        addDOQStone(on: root)
        addDOQSoil(on: root)
        addDOQCloth(on: root)
        addDOQBase(on: root)
        addDOQShadow(on: root)
        polishSoftTumblerBinMossCrestMaterials(on: root)
    }

    private static func addDOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTumblerBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOQStems(on root: SCNNode) {
        if root.childNode(withName: "htDOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTumblerBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTumblerBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOQBees(on root: SCNNode) {
        if root.childNode(withName: "htDOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTumblerBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOQDew(on root: SCNNode) {
        if root.childNode(withName: "htDOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTumblerBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTumblerBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTumblerBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOQStone(on root: SCNNode) {
        if root.childNode(withName: "htDOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTumblerBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOQBase(on root: SCNNode) {
        if root.childNode(withName: "htDOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTumblerBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTumblerBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
