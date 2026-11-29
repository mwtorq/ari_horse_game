import SceneKit
import UIKit

/// Soft HT SoftDressageBellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDressageBellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOQBlooms(on: root)
        addFOQStems(on: root)
        addFOQLeaves(on: root)
        addFOQBees(on: root)
        addFOQDew(on: root)
        addFOQGrass(on: root)
        addFOQButterfly(on: root)
        addFOQStone(on: root)
        addFOQSoil(on: root)
        addFOQCloth(on: root)
        addFOQBase(on: root)
        addFOQShadow(on: root)
        polishSoftDressageBellMossCrestMaterials(on: root)
    }

    private static func addFOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDressageBellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOQStems(on root: SCNNode) {
        if root.childNode(withName: "htFOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDressageBellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDressageBellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOQBees(on root: SCNNode) {
        if root.childNode(withName: "htFOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDressageBellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOQDew(on root: SCNNode) {
        if root.childNode(withName: "htFOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDressageBellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDressageBellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDressageBellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOQStone(on root: SCNNode) {
        if root.childNode(withName: "htFOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDressageBellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDressageBellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDressageBellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOQBase(on root: SCNNode) {
        if root.childNode(withName: "htFOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDressageBellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDressageBellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDressageBellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
