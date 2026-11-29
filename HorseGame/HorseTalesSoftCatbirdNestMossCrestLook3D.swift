import SceneKit
import UIKit

/// Soft HT SoftCatbirdNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatbirdNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIJBlooms(on: root)
        addBIJStems(on: root)
        addBIJLeaves(on: root)
        addBIJBees(on: root)
        addBIJDew(on: root)
        addBIJGrass(on: root)
        addBIJButterfly(on: root)
        addBIJStone(on: root)
        addBIJSoil(on: root)
        addBIJCloth(on: root)
        addBIJBase(on: root)
        addBIJShadow(on: root)
        polishSoftCatbirdNestMossCrestMaterials(on: root)
    }

    private static func addBIJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatbirdNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIJStems(on root: SCNNode) {
        if root.childNode(withName: "htBIJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatbirdNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatbirdNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIJBees(on root: SCNNode) {
        if root.childNode(withName: "htBIJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatbirdNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIJDew(on root: SCNNode) {
        if root.childNode(withName: "htBIJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatbirdNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatbirdNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatbirdNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIJStone(on root: SCNNode) {
        if root.childNode(withName: "htBIJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatbirdNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCatbirdNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCatbirdNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIJBase(on root: SCNNode) {
        if root.childNode(withName: "htBIJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCatbirdNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIJShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCatbirdNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatbirdNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
