import SceneKit
import UIKit

/// Soft HT SoftCompostHeapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompostHeapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJwiBlooms(on: root)
        addJwiStems(on: root)
        addJwiLeaves(on: root)
        addJwiBees(on: root)
        addJwiDew(on: root)
        addJwiGrass(on: root)
        addJwiButterfly(on: root)
        addJwiStone(on: root)
        addJwiSoil(on: root)
        addJwiCloth(on: root)
        addJwiBase(on: root)
        addJwiShadow(on: root)
        polishSoftCompostHeapMossCrestMaterials(on: root)
    }

    private static func addJwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompostHeapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwiStems(on root: SCNNode) {
        if root.childNode(withName: "htJwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompostHeapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompostHeapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJwiBees(on root: SCNNode) {
        if root.childNode(withName: "htJwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompostHeapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwiDew(on root: SCNNode) {
        if root.childNode(withName: "htJwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompostHeapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htJwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompostHeapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompostHeapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwiStone(on root: SCNNode) {
        if root.childNode(withName: "htJwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompostHeapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htJwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompostHeapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htJwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompostHeapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwiBase(on root: SCNNode) {
        if root.childNode(withName: "htJwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompostHeapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htJwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompostHeapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompostHeapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
