import SceneKit
import UIKit

/// Soft HT SoftDiatomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiatomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addImjBlooms(on: root)
        addImjStems(on: root)
        addImjLeaves(on: root)
        addImjBees(on: root)
        addImjDew(on: root)
        addImjGrass(on: root)
        addImjButterfly(on: root)
        addImjStone(on: root)
        addImjSoil(on: root)
        addImjCloth(on: root)
        addImjBase(on: root)
        addImjShadow(on: root)
        polishSoftDiatomMossCrestMaterials(on: root)
    }

    private static func addImjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htImjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiatomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImjStems(on root: SCNNode) {
        if root.childNode(withName: "htImjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiatomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htImjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiatomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addImjBees(on root: SCNNode) {
        if root.childNode(withName: "htImjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiatomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImjDew(on root: SCNNode) {
        if root.childNode(withName: "htImjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiatomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addImjGrass(on root: SCNNode) {
        if root.childNode(withName: "htImjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiatomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addImjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htImjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiatomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addImjStone(on root: SCNNode) {
        if root.childNode(withName: "htImjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiatomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addImjSoil(on root: SCNNode) {
        if root.childNode(withName: "htImjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiatomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImjCloth(on root: SCNNode) {
        if root.childNode(withName: "htImjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiatomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImjBase(on root: SCNNode) {
        if root.childNode(withName: "htImjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiatomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addImjShadow(on root: SCNNode) {
        if root.childNode(withName: "htImjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htImjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiatomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiatomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
