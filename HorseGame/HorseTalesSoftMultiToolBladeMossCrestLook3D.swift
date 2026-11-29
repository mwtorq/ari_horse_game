import SceneKit
import UIKit

/// Soft HT SoftMultiToolBladeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMultiToolBladeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDOBlooms(on: root)
        addDDOStems(on: root)
        addDDOLeaves(on: root)
        addDDOBees(on: root)
        addDDODew(on: root)
        addDDOGrass(on: root)
        addDDOButterfly(on: root)
        addDDOStone(on: root)
        addDDOSoil(on: root)
        addDDOCloth(on: root)
        addDDOBase(on: root)
        addDDOShadow(on: root)
        polishSoftMultiToolBladeMossCrestMaterials(on: root)
    }

    private static func addDDOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMultiToolBladeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDOStems(on root: SCNNode) {
        if root.childNode(withName: "htDDOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMultiToolBladeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMultiToolBladeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDOBees(on root: SCNNode) {
        if root.childNode(withName: "htDDOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMultiToolBladeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDODew(on root: SCNNode) {
        if root.childNode(withName: "htDDODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMultiToolBladeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMultiToolBladeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMultiToolBladeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDOStone(on root: SCNNode) {
        if root.childNode(withName: "htDDOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMultiToolBladeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMultiToolBladeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMultiToolBladeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDOBase(on root: SCNNode) {
        if root.childNode(withName: "htDDOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMultiToolBladeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMultiToolBladeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMultiToolBladeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
