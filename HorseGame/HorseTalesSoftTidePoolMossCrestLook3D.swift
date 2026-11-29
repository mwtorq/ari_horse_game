import SceneKit
import UIKit

/// Soft HT SoftTidePoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTidePoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSejBlooms(on: root)
        addSejStems(on: root)
        addSejLeaves(on: root)
        addSejBees(on: root)
        addSejDew(on: root)
        addSejGrass(on: root)
        addSejButterfly(on: root)
        addSejStone(on: root)
        addSejSoil(on: root)
        addSejCloth(on: root)
        addSejBase(on: root)
        addSejShadow(on: root)
        polishSoftTidePoolMossCrestMaterials(on: root)
    }

    private static func addSejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTidePoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSejStems(on root: SCNNode) {
        if root.childNode(withName: "htSejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTidePoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTidePoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSejBees(on root: SCNNode) {
        if root.childNode(withName: "htSejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTidePoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSejDew(on root: SCNNode) {
        if root.childNode(withName: "htSejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTidePoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSejGrass(on root: SCNNode) {
        if root.childNode(withName: "htSejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTidePoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTidePoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSejStone(on root: SCNNode) {
        if root.childNode(withName: "htSejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTidePoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSejSoil(on root: SCNNode) {
        if root.childNode(withName: "htSejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTidePoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSejCloth(on root: SCNNode) {
        if root.childNode(withName: "htSejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTidePoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSejBase(on root: SCNNode) {
        if root.childNode(withName: "htSejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTidePoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSejShadow(on root: SCNNode) {
        if root.childNode(withName: "htSejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSejShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTidePoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTidePoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
