import SceneKit
import UIKit

/// Soft HT SoftRollPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSYBlooms(on: root)
        addJSYStems(on: root)
        addJSYLeaves(on: root)
        addJSYBees(on: root)
        addJSYDew(on: root)
        addJSYGrass(on: root)
        addJSYButterfly(on: root)
        addJSYStone(on: root)
        addJSYSoil(on: root)
        addJSYCloth(on: root)
        addJSYBase(on: root)
        addJSYShadow(on: root)
        polishSoftRollPegBarnMossCrestMaterials(on: root)
    }

    private static func addJSYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSYStems(on root: SCNNode) {
        if root.childNode(withName: "htJSYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSYBees(on root: SCNNode) {
        if root.childNode(withName: "htJSYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSYDew(on root: SCNNode) {
        if root.childNode(withName: "htJSYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSYStone(on root: SCNNode) {
        if root.childNode(withName: "htJSYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSYBase(on root: SCNNode) {
        if root.childNode(withName: "htJSYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRollPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
