import SceneKit
import UIKit

/// Soft HT SoftRollBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSLBlooms(on: root)
        addJSLStems(on: root)
        addJSLLeaves(on: root)
        addJSLBees(on: root)
        addJSLDew(on: root)
        addJSLGrass(on: root)
        addJSLButterfly(on: root)
        addJSLStone(on: root)
        addJSLSoil(on: root)
        addJSLCloth(on: root)
        addJSLBase(on: root)
        addJSLShadow(on: root)
        polishSoftRollBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJSLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSLStems(on root: SCNNode) {
        if root.childNode(withName: "htJSLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSLBees(on root: SCNNode) {
        if root.childNode(withName: "htJSLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSLDew(on root: SCNNode) {
        if root.childNode(withName: "htJSLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSLStone(on root: SCNNode) {
        if root.childNode(withName: "htJSLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSLBase(on root: SCNNode) {
        if root.childNode(withName: "htJSLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRollBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
