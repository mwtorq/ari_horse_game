import SceneKit
import UIKit

/// Soft HT SoftHotWalkerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHotWalkerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASXBlooms(on: root)
        addASXStems(on: root)
        addASXLeaves(on: root)
        addASXBees(on: root)
        addASXDew(on: root)
        addASXGrass(on: root)
        addASXButterfly(on: root)
        addASXStone(on: root)
        addASXSoil(on: root)
        addASXCloth(on: root)
        addASXBase(on: root)
        addASXShadow(on: root)
        polishSoftHotWalkerMossCrestMaterials(on: root)
    }

    private static func addASXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHotWalkerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASXStems(on root: SCNNode) {
        if root.childNode(withName: "htASXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHotWalkerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHotWalkerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASXBees(on root: SCNNode) {
        if root.childNode(withName: "htASXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHotWalkerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASXDew(on root: SCNNode) {
        if root.childNode(withName: "htASXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHotWalkerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASXGrass(on root: SCNNode) {
        if root.childNode(withName: "htASXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHotWalkerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHotWalkerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASXStone(on root: SCNNode) {
        if root.childNode(withName: "htASXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHotWalkerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASXSoil(on root: SCNNode) {
        if root.childNode(withName: "htASXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHotWalkerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASXCloth(on root: SCNNode) {
        if root.childNode(withName: "htASXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHotWalkerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASXBase(on root: SCNNode) {
        if root.childNode(withName: "htASXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHotWalkerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASXShadow(on root: SCNNode) {
        if root.childNode(withName: "htASXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHotWalkerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHotWalkerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
