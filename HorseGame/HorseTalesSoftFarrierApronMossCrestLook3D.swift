import SceneKit
import UIKit

/// Soft HT SoftFarrierApronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFarrierApronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASQBlooms(on: root)
        addASQStems(on: root)
        addASQLeaves(on: root)
        addASQBees(on: root)
        addASQDew(on: root)
        addASQGrass(on: root)
        addASQButterfly(on: root)
        addASQStone(on: root)
        addASQSoil(on: root)
        addASQCloth(on: root)
        addASQBase(on: root)
        addASQShadow(on: root)
        polishSoftFarrierApronMossCrestMaterials(on: root)
    }

    private static func addASQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFarrierApronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASQStems(on root: SCNNode) {
        if root.childNode(withName: "htASQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFarrierApronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFarrierApronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASQBees(on root: SCNNode) {
        if root.childNode(withName: "htASQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFarrierApronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASQDew(on root: SCNNode) {
        if root.childNode(withName: "htASQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFarrierApronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASQGrass(on root: SCNNode) {
        if root.childNode(withName: "htASQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFarrierApronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFarrierApronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASQStone(on root: SCNNode) {
        if root.childNode(withName: "htASQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFarrierApronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASQSoil(on root: SCNNode) {
        if root.childNode(withName: "htASQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierApronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASQCloth(on root: SCNNode) {
        if root.childNode(withName: "htASQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierApronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASQBase(on root: SCNNode) {
        if root.childNode(withName: "htASQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierApronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASQShadow(on root: SCNNode) {
        if root.childNode(withName: "htASQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASQShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFarrierApronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFarrierApronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
