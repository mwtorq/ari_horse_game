import SceneKit
import UIKit

/// Soft HT SoftMagpieMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagpieMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOwqBlooms(on: root)
        addOwqStems(on: root)
        addOwqLeaves(on: root)
        addOwqBees(on: root)
        addOwqDew(on: root)
        addOwqGrass(on: root)
        addOwqButterfly(on: root)
        addOwqStone(on: root)
        addOwqSoil(on: root)
        addOwqCloth(on: root)
        addOwqBase(on: root)
        addOwqShadow(on: root)
        polishSoftMagpieMossCrestMaterials(on: root)
    }

    private static func addOwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagpieMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwqStems(on root: SCNNode) {
        if root.childNode(withName: "htOwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagpieMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagpieMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOwqBees(on root: SCNNode) {
        if root.childNode(withName: "htOwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagpieMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwqDew(on root: SCNNode) {
        if root.childNode(withName: "htOwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagpieMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htOwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagpieMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagpieMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOwqStone(on root: SCNNode) {
        if root.childNode(withName: "htOwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagpieMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htOwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMagpieMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htOwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMagpieMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwqBase(on root: SCNNode) {
        if root.childNode(withName: "htOwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMagpieMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htOwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOwqShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMagpieMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagpieMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
