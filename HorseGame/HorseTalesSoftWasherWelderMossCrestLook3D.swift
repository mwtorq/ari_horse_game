import SceneKit
import UIKit

/// Soft HT SoftWasherWelderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWasherWelderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETJBlooms(on: root)
        addETJStems(on: root)
        addETJLeaves(on: root)
        addETJBees(on: root)
        addETJDew(on: root)
        addETJGrass(on: root)
        addETJButterfly(on: root)
        addETJStone(on: root)
        addETJSoil(on: root)
        addETJCloth(on: root)
        addETJBase(on: root)
        addETJShadow(on: root)
        polishSoftWasherWelderMossCrestMaterials(on: root)
    }

    private static func addETJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWasherWelderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETJStems(on root: SCNNode) {
        if root.childNode(withName: "htETJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWasherWelderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWasherWelderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETJBees(on root: SCNNode) {
        if root.childNode(withName: "htETJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWasherWelderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETJDew(on root: SCNNode) {
        if root.childNode(withName: "htETJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWasherWelderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETJGrass(on root: SCNNode) {
        if root.childNode(withName: "htETJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWasherWelderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWasherWelderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETJStone(on root: SCNNode) {
        if root.childNode(withName: "htETJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWasherWelderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETJSoil(on root: SCNNode) {
        if root.childNode(withName: "htETJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWasherWelderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETJCloth(on root: SCNNode) {
        if root.childNode(withName: "htETJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWasherWelderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETJBase(on root: SCNNode) {
        if root.childNode(withName: "htETJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWasherWelderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETJShadow(on root: SCNNode) {
        if root.childNode(withName: "htETJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWasherWelderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWasherWelderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
