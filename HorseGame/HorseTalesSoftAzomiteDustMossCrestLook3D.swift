import SceneKit
import UIKit

/// Soft HT SoftAzomiteDustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAzomiteDustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQRBlooms(on: root)
        addDQRStems(on: root)
        addDQRLeaves(on: root)
        addDQRBees(on: root)
        addDQRDew(on: root)
        addDQRGrass(on: root)
        addDQRButterfly(on: root)
        addDQRStone(on: root)
        addDQRSoil(on: root)
        addDQRCloth(on: root)
        addDQRBase(on: root)
        addDQRShadow(on: root)
        polishSoftAzomiteDustMossCrestMaterials(on: root)
    }

    private static func addDQRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAzomiteDustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQRStems(on root: SCNNode) {
        if root.childNode(withName: "htDQRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAzomiteDustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAzomiteDustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQRBees(on root: SCNNode) {
        if root.childNode(withName: "htDQRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAzomiteDustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQRDew(on root: SCNNode) {
        if root.childNode(withName: "htDQRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAzomiteDustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAzomiteDustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAzomiteDustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQRStone(on root: SCNNode) {
        if root.childNode(withName: "htDQRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAzomiteDustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAzomiteDustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAzomiteDustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQRBase(on root: SCNNode) {
        if root.childNode(withName: "htDQRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAzomiteDustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAzomiteDustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAzomiteDustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
