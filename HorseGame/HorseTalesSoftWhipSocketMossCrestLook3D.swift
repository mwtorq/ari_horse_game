import SceneKit
import UIKit

/// Soft HT SoftWhipSocketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhipSocketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTfqBlooms(on: root)
        addTfqStems(on: root)
        addTfqLeaves(on: root)
        addTfqBees(on: root)
        addTfqDew(on: root)
        addTfqGrass(on: root)
        addTfqButterfly(on: root)
        addTfqStone(on: root)
        addTfqSoil(on: root)
        addTfqCloth(on: root)
        addTfqBase(on: root)
        addTfqShadow(on: root)
        polishSoftWhipSocketMossCrestMaterials(on: root)
    }

    private static func addTfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhipSocketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTfqStems(on root: SCNNode) {
        if root.childNode(withName: "htTfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhipSocketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhipSocketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTfqBees(on root: SCNNode) {
        if root.childNode(withName: "htTfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhipSocketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTfqDew(on root: SCNNode) {
        if root.childNode(withName: "htTfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhipSocketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htTfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhipSocketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhipSocketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTfqStone(on root: SCNNode) {
        if root.childNode(withName: "htTfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhipSocketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htTfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhipSocketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htTfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhipSocketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTfqBase(on root: SCNNode) {
        if root.childNode(withName: "htTfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhipSocketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htTfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTfqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWhipSocketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhipSocketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
