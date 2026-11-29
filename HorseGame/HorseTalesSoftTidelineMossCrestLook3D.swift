import SceneKit
import UIKit

/// Soft HT SoftTidelineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTidelineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYpiBlooms(on: root)
        addYpiStems(on: root)
        addYpiLeaves(on: root)
        addYpiBees(on: root)
        addYpiDew(on: root)
        addYpiGrass(on: root)
        addYpiButterfly(on: root)
        addYpiStone(on: root)
        addYpiSoil(on: root)
        addYpiCloth(on: root)
        addYpiBase(on: root)
        addYpiShadow(on: root)
        polishSoftTidelineMossCrestMaterials(on: root)
    }

    private static func addYpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTidelineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYpiStems(on root: SCNNode) {
        if root.childNode(withName: "htYpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTidelineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTidelineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYpiBees(on root: SCNNode) {
        if root.childNode(withName: "htYpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTidelineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYpiDew(on root: SCNNode) {
        if root.childNode(withName: "htYpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTidelineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htYpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTidelineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTidelineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYpiStone(on root: SCNNode) {
        if root.childNode(withName: "htYpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTidelineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htYpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTidelineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htYpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTidelineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYpiBase(on root: SCNNode) {
        if root.childNode(withName: "htYpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTidelineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htYpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYpiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTidelineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTidelineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
