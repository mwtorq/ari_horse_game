import SceneKit
import UIKit

/// Soft HT SoftNeckGaiterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeckGaiterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTJBlooms(on: root)
        addDTJStems(on: root)
        addDTJLeaves(on: root)
        addDTJBees(on: root)
        addDTJDew(on: root)
        addDTJGrass(on: root)
        addDTJButterfly(on: root)
        addDTJStone(on: root)
        addDTJSoil(on: root)
        addDTJCloth(on: root)
        addDTJBase(on: root)
        addDTJShadow(on: root)
        polishSoftNeckGaiterMossCrestMaterials(on: root)
    }

    private static func addDTJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeckGaiterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTJStems(on root: SCNNode) {
        if root.childNode(withName: "htDTJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeckGaiterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeckGaiterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTJBees(on root: SCNNode) {
        if root.childNode(withName: "htDTJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeckGaiterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTJDew(on root: SCNNode) {
        if root.childNode(withName: "htDTJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeckGaiterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeckGaiterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeckGaiterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTJStone(on root: SCNNode) {
        if root.childNode(withName: "htDTJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeckGaiterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeckGaiterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeckGaiterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTJBase(on root: SCNNode) {
        if root.childNode(withName: "htDTJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeckGaiterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNeckGaiterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeckGaiterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
