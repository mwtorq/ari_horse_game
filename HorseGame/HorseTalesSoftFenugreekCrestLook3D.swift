import SceneKit
import UIKit

/// Soft HT SoftFenugreekCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenugreekCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFnhBlooms(on: root)
        addFnhStems(on: root)
        addFnhLeaves(on: root)
        addFnhBees(on: root)
        addFnhDew(on: root)
        addFnhGrass(on: root)
        addFnhButterfly(on: root)
        addFnhStone(on: root)
        addFnhSoil(on: root)
        addFnhCloth(on: root)
        addFnhBase(on: root)
        addFnhShadow(on: root)
        polishSoftFenugreekCrestMaterials(on: root)
    }

    private static func addFnhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFnhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenugreekCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnhStems(on root: SCNNode) {
        if root.childNode(withName: "htFnhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenugreekCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFnhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFnhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenugreekCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFnhBees(on root: SCNNode) {
        if root.childNode(withName: "htFnhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenugreekCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnhDew(on root: SCNNode) {
        if root.childNode(withName: "htFnhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenugreekCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFnhGrass(on root: SCNNode) {
        if root.childNode(withName: "htFnhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenugreekCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFnhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFnhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenugreekCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnhStone(on root: SCNNode) {
        if root.childNode(withName: "htFnhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenugreekCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFnhSoil(on root: SCNNode) {
        if root.childNode(withName: "htFnhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenugreekCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnhCloth(on root: SCNNode) {
        if root.childNode(withName: "htFnhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenugreekCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnhBase(on root: SCNNode) {
        if root.childNode(withName: "htFnhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenugreekCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnhShadow(on root: SCNNode) {
        if root.childNode(withName: "htFnhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnhShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenugreekCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenugreekCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
