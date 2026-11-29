import SceneKit
import UIKit

/// Soft HT SoftMagnifierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMagnifierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJsiBlooms(on: root)
        addJsiStems(on: root)
        addJsiLeaves(on: root)
        addJsiBees(on: root)
        addJsiDew(on: root)
        addJsiGrass(on: root)
        addJsiButterfly(on: root)
        addJsiStone(on: root)
        addJsiSoil(on: root)
        addJsiCloth(on: root)
        addJsiBase(on: root)
        addJsiShadow(on: root)
        polishSoftMagnifierMossCrestMaterials(on: root)
    }

    private static func addJsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMagnifierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJsiStems(on root: SCNNode) {
        if root.childNode(withName: "htJsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMagnifierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMagnifierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJsiBees(on root: SCNNode) {
        if root.childNode(withName: "htJsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMagnifierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJsiDew(on root: SCNNode) {
        if root.childNode(withName: "htJsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMagnifierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htJsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMagnifierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMagnifierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJsiStone(on root: SCNNode) {
        if root.childNode(withName: "htJsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMagnifierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htJsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMagnifierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htJsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMagnifierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJsiBase(on root: SCNNode) {
        if root.childNode(withName: "htJsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMagnifierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htJsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMagnifierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMagnifierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
