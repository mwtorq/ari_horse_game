import SceneKit
import UIKit

/// Soft HT SoftWoolCardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoolCardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYpjBlooms(on: root)
        addYpjStems(on: root)
        addYpjLeaves(on: root)
        addYpjBees(on: root)
        addYpjDew(on: root)
        addYpjGrass(on: root)
        addYpjButterfly(on: root)
        addYpjStone(on: root)
        addYpjSoil(on: root)
        addYpjCloth(on: root)
        addYpjBase(on: root)
        addYpjShadow(on: root)
        polishSoftWoolCardMossCrestMaterials(on: root)
    }

    private static func addYpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoolCardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYpjStems(on root: SCNNode) {
        if root.childNode(withName: "htYpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoolCardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoolCardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYpjBees(on root: SCNNode) {
        if root.childNode(withName: "htYpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoolCardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYpjDew(on root: SCNNode) {
        if root.childNode(withName: "htYpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoolCardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htYpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoolCardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoolCardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYpjStone(on root: SCNNode) {
        if root.childNode(withName: "htYpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoolCardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htYpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWoolCardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htYpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWoolCardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYpjBase(on root: SCNNode) {
        if root.childNode(withName: "htYpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWoolCardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htYpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWoolCardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoolCardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
