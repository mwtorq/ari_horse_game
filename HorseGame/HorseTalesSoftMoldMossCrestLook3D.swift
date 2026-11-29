import SceneKit
import UIKit

/// Soft HT SoftMoldMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMoldMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVejBlooms(on: root)
        addVejStems(on: root)
        addVejLeaves(on: root)
        addVejBees(on: root)
        addVejDew(on: root)
        addVejGrass(on: root)
        addVejButterfly(on: root)
        addVejStone(on: root)
        addVejSoil(on: root)
        addVejCloth(on: root)
        addVejBase(on: root)
        addVejShadow(on: root)
        polishSoftMoldMossCrestMaterials(on: root)
    }

    private static func addVejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMoldMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVejStems(on root: SCNNode) {
        if root.childNode(withName: "htVejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMoldMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMoldMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVejBees(on root: SCNNode) {
        if root.childNode(withName: "htVejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMoldMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVejDew(on root: SCNNode) {
        if root.childNode(withName: "htVejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMoldMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVejGrass(on root: SCNNode) {
        if root.childNode(withName: "htVejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMoldMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMoldMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVejStone(on root: SCNNode) {
        if root.childNode(withName: "htVejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMoldMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVejSoil(on root: SCNNode) {
        if root.childNode(withName: "htVejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoldMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVejCloth(on root: SCNNode) {
        if root.childNode(withName: "htVejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoldMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVejBase(on root: SCNNode) {
        if root.childNode(withName: "htVejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoldMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVejShadow(on root: SCNNode) {
        if root.childNode(withName: "htVejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVejShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMoldMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMoldMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
