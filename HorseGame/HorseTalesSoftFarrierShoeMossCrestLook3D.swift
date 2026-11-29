import SceneKit
import UIKit

/// Soft HT SoftFarrierShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMXBlooms(on: root)
        addHMXStems(on: root)
        addHMXLeaves(on: root)
        addHMXBees(on: root)
        addHMXDew(on: root)
        addHMXGrass(on: root)
        addHMXButterfly(on: root)
        addHMXStone(on: root)
        addHMXSoil(on: root)
        addHMXCloth(on: root)
        addHMXBase(on: root)
        addHMXShadow(on: root)
        polishSoftFarrierShoeMossCrestMaterials(on: root)
    }

    private static func addHMXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMXStems(on root: SCNNode) {
        if root.childNode(withName: "htHMXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMXBees(on root: SCNNode) {
        if root.childNode(withName: "htHMXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMXDew(on root: SCNNode) {
        if root.childNode(withName: "htHMXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMXStone(on root: SCNNode) {
        if root.childNode(withName: "htHMXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMXBase(on root: SCNNode) {
        if root.childNode(withName: "htHMXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFarrierShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
