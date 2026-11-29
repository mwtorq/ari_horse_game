import SceneKit
import UIKit

/// Soft HT SoftStiltNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStiltNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMJBlooms(on: root)
        addBMJStems(on: root)
        addBMJLeaves(on: root)
        addBMJBees(on: root)
        addBMJDew(on: root)
        addBMJGrass(on: root)
        addBMJButterfly(on: root)
        addBMJStone(on: root)
        addBMJSoil(on: root)
        addBMJCloth(on: root)
        addBMJBase(on: root)
        addBMJShadow(on: root)
        polishSoftStiltNestMossCrestMaterials(on: root)
    }

    private static func addBMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStiltNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMJStems(on root: SCNNode) {
        if root.childNode(withName: "htBMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStiltNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStiltNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMJBees(on root: SCNNode) {
        if root.childNode(withName: "htBMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStiltNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMJDew(on root: SCNNode) {
        if root.childNode(withName: "htBMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStiltNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStiltNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStiltNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMJStone(on root: SCNNode) {
        if root.childNode(withName: "htBMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStiltNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStiltNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStiltNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMJBase(on root: SCNNode) {
        if root.childNode(withName: "htBMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStiltNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMJShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStiltNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStiltNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
