import SceneKit
import UIKit

/// Soft HT SoftSandDollarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandDollarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAejBlooms(on: root)
        addAejStems(on: root)
        addAejLeaves(on: root)
        addAejBees(on: root)
        addAejDew(on: root)
        addAejGrass(on: root)
        addAejButterfly(on: root)
        addAejStone(on: root)
        addAejSoil(on: root)
        addAejCloth(on: root)
        addAejBase(on: root)
        addAejShadow(on: root)
        polishSoftSandDollarMossCrestMaterials(on: root)
    }

    private static func addAejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandDollarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAejStems(on root: SCNNode) {
        if root.childNode(withName: "htAejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandDollarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandDollarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAejBees(on root: SCNNode) {
        if root.childNode(withName: "htAejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandDollarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAejDew(on root: SCNNode) {
        if root.childNode(withName: "htAejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandDollarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAejGrass(on root: SCNNode) {
        if root.childNode(withName: "htAejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandDollarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandDollarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAejStone(on root: SCNNode) {
        if root.childNode(withName: "htAejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandDollarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAejSoil(on root: SCNNode) {
        if root.childNode(withName: "htAejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandDollarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAejCloth(on root: SCNNode) {
        if root.childNode(withName: "htAejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandDollarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAejBase(on root: SCNNode) {
        if root.childNode(withName: "htAejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandDollarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAejShadow(on root: SCNNode) {
        if root.childNode(withName: "htAejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAejShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandDollarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandDollarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
