import SceneKit
import UIKit

/// Soft HT SoftOreganoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOreganoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQejBlooms(on: root)
        addQejStems(on: root)
        addQejLeaves(on: root)
        addQejBees(on: root)
        addQejDew(on: root)
        addQejGrass(on: root)
        addQejButterfly(on: root)
        addQejStone(on: root)
        addQejSoil(on: root)
        addQejCloth(on: root)
        addQejBase(on: root)
        addQejShadow(on: root)
        polishSoftOreganoMossCrestMaterials(on: root)
    }

    private static func addQejBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQejBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOreganoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQejStems(on root: SCNNode) {
        if root.childNode(withName: "htQejStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOreganoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQejLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQejLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOreganoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQejBees(on root: SCNNode) {
        if root.childNode(withName: "htQejBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOreganoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQejDew(on root: SCNNode) {
        if root.childNode(withName: "htQejDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOreganoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQejGrass(on root: SCNNode) {
        if root.childNode(withName: "htQejGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOreganoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQejButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQejButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOreganoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQejStone(on root: SCNNode) {
        if root.childNode(withName: "htQejStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOreganoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQejSoil(on root: SCNNode) {
        if root.childNode(withName: "htQejSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOreganoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQejCloth(on root: SCNNode) {
        if root.childNode(withName: "htQejCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOreganoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQejBase(on root: SCNNode) {
        if root.childNode(withName: "htQejBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOreganoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQejShadow(on root: SCNNode) {
        if root.childNode(withName: "htQejShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQejShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOreganoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOreganoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
