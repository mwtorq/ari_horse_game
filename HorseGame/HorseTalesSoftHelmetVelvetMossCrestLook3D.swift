import SceneKit
import UIKit

/// Soft HT SoftHelmetVelvetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetVelvetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKJBlooms(on: root)
        addFKJStems(on: root)
        addFKJLeaves(on: root)
        addFKJBees(on: root)
        addFKJDew(on: root)
        addFKJGrass(on: root)
        addFKJButterfly(on: root)
        addFKJStone(on: root)
        addFKJSoil(on: root)
        addFKJCloth(on: root)
        addFKJBase(on: root)
        addFKJShadow(on: root)
        polishSoftHelmetVelvetMossCrestMaterials(on: root)
    }

    private static func addFKJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetVelvetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKJStems(on root: SCNNode) {
        if root.childNode(withName: "htFKJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetVelvetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetVelvetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKJBees(on root: SCNNode) {
        if root.childNode(withName: "htFKJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetVelvetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKJDew(on root: SCNNode) {
        if root.childNode(withName: "htFKJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetVelvetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetVelvetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetVelvetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKJStone(on root: SCNNode) {
        if root.childNode(withName: "htFKJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetVelvetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetVelvetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetVelvetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKJBase(on root: SCNNode) {
        if root.childNode(withName: "htFKJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetVelvetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHelmetVelvetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetVelvetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
