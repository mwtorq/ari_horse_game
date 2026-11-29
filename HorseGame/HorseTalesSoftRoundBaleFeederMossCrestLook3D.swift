import SceneKit
import UIKit

/// Soft HT SoftRoundBaleFeederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundBaleFeederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYJBlooms(on: root)
        addFYJStems(on: root)
        addFYJLeaves(on: root)
        addFYJBees(on: root)
        addFYJDew(on: root)
        addFYJGrass(on: root)
        addFYJButterfly(on: root)
        addFYJStone(on: root)
        addFYJSoil(on: root)
        addFYJCloth(on: root)
        addFYJBase(on: root)
        addFYJShadow(on: root)
        polishSoftRoundBaleFeederMossCrestMaterials(on: root)
    }

    private static func addFYJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundBaleFeederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYJStems(on root: SCNNode) {
        if root.childNode(withName: "htFYJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundBaleFeederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundBaleFeederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYJBees(on root: SCNNode) {
        if root.childNode(withName: "htFYJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundBaleFeederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYJDew(on root: SCNNode) {
        if root.childNode(withName: "htFYJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundBaleFeederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundBaleFeederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundBaleFeederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYJStone(on root: SCNNode) {
        if root.childNode(withName: "htFYJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundBaleFeederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundBaleFeederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundBaleFeederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYJBase(on root: SCNNode) {
        if root.childNode(withName: "htFYJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundBaleFeederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRoundBaleFeederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundBaleFeederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
