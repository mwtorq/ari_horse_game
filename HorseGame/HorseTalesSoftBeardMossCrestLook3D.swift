import SceneKit
import UIKit

/// Soft HT SoftBeardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSsiBlooms(on: root)
        addSsiStems(on: root)
        addSsiLeaves(on: root)
        addSsiBees(on: root)
        addSsiDew(on: root)
        addSsiGrass(on: root)
        addSsiButterfly(on: root)
        addSsiStone(on: root)
        addSsiSoil(on: root)
        addSsiCloth(on: root)
        addSsiBase(on: root)
        addSsiShadow(on: root)
        polishSoftBeardMossCrestMaterials(on: root)
    }

    private static func addSsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsiStems(on root: SCNNode) {
        if root.childNode(withName: "htSsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsiBees(on root: SCNNode) {
        if root.childNode(withName: "htSsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsiDew(on root: SCNNode) {
        if root.childNode(withName: "htSsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsiStone(on root: SCNNode) {
        if root.childNode(withName: "htSsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsiBase(on root: SCNNode) {
        if root.childNode(withName: "htSsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBeardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
