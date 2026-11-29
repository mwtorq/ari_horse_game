import SceneKit
import UIKit

/// Soft HT SoftTileCutterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTileCutterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGQBlooms(on: root)
        addDGQStems(on: root)
        addDGQLeaves(on: root)
        addDGQBees(on: root)
        addDGQDew(on: root)
        addDGQGrass(on: root)
        addDGQButterfly(on: root)
        addDGQStone(on: root)
        addDGQSoil(on: root)
        addDGQCloth(on: root)
        addDGQBase(on: root)
        addDGQShadow(on: root)
        polishSoftTileCutterMossCrestMaterials(on: root)
    }

    private static func addDGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTileCutterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGQStems(on root: SCNNode) {
        if root.childNode(withName: "htDGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTileCutterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTileCutterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGQBees(on root: SCNNode) {
        if root.childNode(withName: "htDGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTileCutterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGQDew(on root: SCNNode) {
        if root.childNode(withName: "htDGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTileCutterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTileCutterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTileCutterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGQStone(on root: SCNNode) {
        if root.childNode(withName: "htDGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTileCutterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTileCutterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTileCutterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGQBase(on root: SCNNode) {
        if root.childNode(withName: "htDGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTileCutterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTileCutterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTileCutterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
