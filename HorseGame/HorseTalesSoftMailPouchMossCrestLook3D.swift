import SceneKit
import UIKit

/// Soft HT SoftMailPouchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMailPouchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKfqBlooms(on: root)
        addKfqStems(on: root)
        addKfqLeaves(on: root)
        addKfqBees(on: root)
        addKfqDew(on: root)
        addKfqGrass(on: root)
        addKfqButterfly(on: root)
        addKfqStone(on: root)
        addKfqSoil(on: root)
        addKfqCloth(on: root)
        addKfqBase(on: root)
        addKfqShadow(on: root)
        polishSoftMailPouchMossCrestMaterials(on: root)
    }

    private static func addKfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMailPouchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKfqStems(on root: SCNNode) {
        if root.childNode(withName: "htKfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMailPouchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMailPouchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKfqBees(on root: SCNNode) {
        if root.childNode(withName: "htKfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMailPouchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKfqDew(on root: SCNNode) {
        if root.childNode(withName: "htKfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMailPouchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htKfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMailPouchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMailPouchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKfqStone(on root: SCNNode) {
        if root.childNode(withName: "htKfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMailPouchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htKfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMailPouchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htKfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMailPouchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKfqBase(on root: SCNNode) {
        if root.childNode(withName: "htKfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMailPouchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htKfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKfqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMailPouchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMailPouchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
