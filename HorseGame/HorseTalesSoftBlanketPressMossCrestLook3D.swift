import SceneKit
import UIKit

/// Soft HT SoftBlanketPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRJBlooms(on: root)
        addHRJStems(on: root)
        addHRJLeaves(on: root)
        addHRJBees(on: root)
        addHRJDew(on: root)
        addHRJGrass(on: root)
        addHRJButterfly(on: root)
        addHRJStone(on: root)
        addHRJSoil(on: root)
        addHRJCloth(on: root)
        addHRJBase(on: root)
        addHRJShadow(on: root)
        polishSoftBlanketPressMossCrestMaterials(on: root)
    }

    private static func addHRJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRJStems(on root: SCNNode) {
        if root.childNode(withName: "htHRJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRJBees(on root: SCNNode) {
        if root.childNode(withName: "htHRJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRJDew(on root: SCNNode) {
        if root.childNode(withName: "htHRJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRJStone(on root: SCNNode) {
        if root.childNode(withName: "htHRJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRJBase(on root: SCNNode) {
        if root.childNode(withName: "htHRJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlanketPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
