import SceneKit
import UIKit

/// Soft HT SoftGraniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGraniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYouBlooms(on: root)
        addYouStems(on: root)
        addYouLeaves(on: root)
        addYouBees(on: root)
        addYouDew(on: root)
        addYouGrass(on: root)
        addYouButterfly(on: root)
        addYouStone(on: root)
        addYouSoil(on: root)
        addYouCloth(on: root)
        addYouBase(on: root)
        addYouShadow(on: root)
        polishSoftGraniteMossCrestMaterials(on: root)
    }

    private static func addYouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGraniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYouStems(on root: SCNNode) {
        if root.childNode(withName: "htYouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGraniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGraniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYouBees(on root: SCNNode) {
        if root.childNode(withName: "htYouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGraniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYouDew(on root: SCNNode) {
        if root.childNode(withName: "htYouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGraniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYouGrass(on root: SCNNode) {
        if root.childNode(withName: "htYouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGraniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGraniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYouStone(on root: SCNNode) {
        if root.childNode(withName: "htYouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGraniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYouSoil(on root: SCNNode) {
        if root.childNode(withName: "htYouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGraniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYouCloth(on root: SCNNode) {
        if root.childNode(withName: "htYouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGraniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYouBase(on root: SCNNode) {
        if root.childNode(withName: "htYouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGraniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYouShadow(on root: SCNNode) {
        if root.childNode(withName: "htYouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYouShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGraniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGraniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
