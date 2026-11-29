import SceneKit
import UIKit

/// Soft HT SoftPloverNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPloverNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBaxBlooms(on: root)
        addBaxStems(on: root)
        addBaxLeaves(on: root)
        addBaxBees(on: root)
        addBaxDew(on: root)
        addBaxGrass(on: root)
        addBaxButterfly(on: root)
        addBaxStone(on: root)
        addBaxSoil(on: root)
        addBaxCloth(on: root)
        addBaxBase(on: root)
        addBaxShadow(on: root)
        polishSoftPloverNestMossCrestMaterials(on: root)
    }

    private static func addBaxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBaxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPloverNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaxStems(on root: SCNNode) {
        if root.childNode(withName: "htBaxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPloverNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBaxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBaxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPloverNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBaxBees(on root: SCNNode) {
        if root.childNode(withName: "htBaxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPloverNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaxDew(on root: SCNNode) {
        if root.childNode(withName: "htBaxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPloverNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBaxGrass(on root: SCNNode) {
        if root.childNode(withName: "htBaxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPloverNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBaxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBaxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPloverNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBaxStone(on root: SCNNode) {
        if root.childNode(withName: "htBaxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPloverNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBaxSoil(on root: SCNNode) {
        if root.childNode(withName: "htBaxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPloverNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaxCloth(on root: SCNNode) {
        if root.childNode(withName: "htBaxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPloverNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaxBase(on root: SCNNode) {
        if root.childNode(withName: "htBaxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPloverNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBaxShadow(on root: SCNNode) {
        if root.childNode(withName: "htBaxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBaxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPloverNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPloverNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
