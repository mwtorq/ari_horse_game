import SceneKit
import UIKit

/// Soft HT SoftOxbowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOxbowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVpiBlooms(on: root)
        addVpiStems(on: root)
        addVpiLeaves(on: root)
        addVpiBees(on: root)
        addVpiDew(on: root)
        addVpiGrass(on: root)
        addVpiButterfly(on: root)
        addVpiStone(on: root)
        addVpiSoil(on: root)
        addVpiCloth(on: root)
        addVpiBase(on: root)
        addVpiShadow(on: root)
        polishSoftOxbowMossCrestMaterials(on: root)
    }

    private static func addVpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOxbowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVpiStems(on root: SCNNode) {
        if root.childNode(withName: "htVpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOxbowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOxbowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVpiBees(on root: SCNNode) {
        if root.childNode(withName: "htVpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOxbowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVpiDew(on root: SCNNode) {
        if root.childNode(withName: "htVpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOxbowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htVpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOxbowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOxbowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVpiStone(on root: SCNNode) {
        if root.childNode(withName: "htVpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOxbowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htVpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOxbowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htVpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOxbowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVpiBase(on root: SCNNode) {
        if root.childNode(withName: "htVpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOxbowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htVpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVpiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOxbowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOxbowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
